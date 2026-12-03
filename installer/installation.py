"""Manage addon installation state, locking, and recoverable transactions."""

import errno
import fcntl
import json
import os
import shutil
import stat
import uuid
from contextlib import contextmanager
from dataclasses import dataclass, field, replace
from functools import wraps
from inspect import isfunction
from pathlib import Path
from typing import TextIO

from .client import validate_compatibility
from .delta import Operation, generate_plan, is_unchanged
from .generations import Generations
from .installations import installation_id, state_directory, validate_game_path
from .schemas import (
    DirectoryChange,
    InstallationState,
    Manifest,
    OwnedDirectory,
    TransactionJournal,
    directory_name,
)
from .storage import write_json


def selected_directories(manifest: Manifest) -> dict[str, OwnedDirectory]:
    selected = {}
    names = set()
    for package in manifest.packages:
        owner = OwnedDirectory(package.name, package.version, package.path)
        for name in package.directories:
            directory_name(name)
            if name.casefold() in names:
                raise ValueError(f"Conflicting directory ownership: {name}")

            names.add(name.casefold())
            selected[name] = owner

    return selected


def validate_managed_links(
    target: Path,
    previous: dict[str, OwnedDirectory],
    selected: dict[str, OwnedDirectory],
) -> None:
    """Reject unmanaged conflicts and changes to recorded addon links."""
    existing = {path.name.casefold(): path.name for path in target.iterdir()}
    for name in sorted(previous.keys() | selected.keys()):
        destination = target / name
        actual = existing.get(name.casefold())
        if actual is not None and (name not in previous or actual != name):
            raise ValueError(
                f"Unmanaged directory conflict: {actual}; move it aside explicitly"
            )
        if destination.is_symlink():
            expected = Path(previous[name].path) / "share/wow-addons" / name
            if destination.readlink() != expected:
                raise ValueError(f"Unexpected managed link target: {destination}")
        elif destination.exists():
            raise ValueError(f"Expected a managed symlink: {destination}")


def validate_tree(root):
    # Link only validated package trees; reject internal links and special files.
    mode = root.lstat().st_mode
    if not stat.S_ISDIR(mode):
        raise ValueError(f"Expected a real addon directory: {root}")

    for path in root.rglob("*"):
        mode = path.lstat().st_mode
        if not (stat.S_ISDIR(mode) or stat.S_ISREG(mode)):
            raise ValueError(f"Unsafe package content: {path}")


def remove_tree(root):
    if root.is_symlink():
        root.unlink()
        return

    shutil.rmtree(root)


def move_link(source, destination):
    try:
        source.rename(destination)
    except OSError as error:
        if error.errno != errno.EXDEV:
            raise

        destination.symlink_to(source.readlink(), target_is_directory=True)
        source.unlink()


@dataclass(eq=False)
class Installation:
    """Describe a game installation and provide access through lock().

    Attributes:
        game: Resolved game directory containing Interface/AddOns.
        target: Directory where managed addon symlinks are installed.
        control: Per-game state directory outside the game, holding state,
            backups, and generation links.
        transaction: Pending transaction directory containing its journal,
            staged links, and previous links for recovery.
        state_path: JSON record of owned addon directories and the committed
            manifest generation.
    """

    game: Path
    target: Path = field(init=False)
    control: Path = field(init=False)
    transaction: Path = field(init=False)
    state_path: Path = field(init=False)

    def __post_init__(self):
        self.game = validate_game_path(Path(self.game))
        self.target = self.game / "Interface/AddOns"

        self.control = state_directory() / installation_id(self.game)
        if self.control.is_symlink():
            raise ValueError("Manager state directory must not be a symlink")

        if self.control.resolve().is_relative_to(self.game):
            raise ValueError("Manager state must be outside the game directory")

        self.control.mkdir(parents=True, exist_ok=True)
        self.transaction = self.control / "transaction"
        self.state_path = self.control / "state.json"

    @contextmanager
    def lock(self):
        """Yield a LockedInstallation valid only while this context holds the lock."""
        fd = os.open(
            self.control / "lock", os.O_CREAT | os.O_RDWR | os.O_NOFOLLOW, 0o600
        )
        with os.fdopen(fd, "w") as lock:
            try:
                fcntl.flock(lock, fcntl.LOCK_EX | fcntl.LOCK_NB)
            except BlockingIOError:
                raise ValueError(
                    "Another installer is operating on this game directory"
                ) from None

            yield LockedInstallation(self, lock)


def requires_active_lock(cls):
    """Guard public instance methods defined on cls using its _lock file.

    Private methods, properties, and inherited methods are left unchanged.
    The lock file must remain open only for the lifetime of the lock context.
    """

    def guard(method):
        @wraps(method)
        def checked(self, *args, **kwargs):
            if self._lock.closed:
                raise RuntimeError("Installation lock context has exited")

            return method(self, *args, **kwargs)

        return checked

    for name, method in list(vars(cls).items()):
        if not name.startswith("_") and isfunction(method):
            setattr(cls, name, guard(method))

    return cls


@requires_active_lock
@dataclass(eq=False)
class LockedInstallation:
    """Access installation state and transactions while its lock is held.

    Obtain instances through Installation.lock(). Each instance expires when
    its context exits; acquiring a new lock does not reactivate old instances.
    The class decorator checks the lock before every public method call.

    Attributes:
        _installation: Paths of the installation protected by this context.
        _lock: Open file holding this context's lock; closure marks expiry.
    """

    _installation: Installation
    _lock: TextIO = field(repr=False)

    def state(self) -> InstallationState:
        installation = self._installation

        if not installation.state_path.exists():
            return InstallationState()

        return InstallationState.from_dict(
            json.loads(installation.state_path.read_text())
        )

    def generations(self) -> Generations:
        """Access generations using the currently committed installation state."""
        if self._installation.transaction.exists():
            raise ValueError("Interrupted transaction found; run recover first")

        return Generations(self._installation.control, self.state().manifest)

    def _archive_transaction(self, identifier: str) -> None:
        installation = self._installation

        backups = installation.control / "backups"
        backups.mkdir(exist_ok=True)
        installation.transaction.rename(backups / identifier)

    def recover(self) -> None:
        installation = self._installation

        if not installation.transaction.exists():
            return

        journal_path = installation.transaction / "journal.json"
        if not journal_path.exists():
            # No changes to AddOns occur until the journal has been published.
            remove_tree(installation.transaction)
            return

        journal = TransactionJournal.from_dict(json.loads(journal_path.read_text()))
        if self.state().transaction == journal.id:
            self._archive_transaction(journal.id)
            return

        for name, change in journal.changes.items():
            directory_name(name)
            destination = installation.target / name
            backup = installation.transaction / "previous" / name
            if backup.exists() or backup.is_symlink():
                if destination.exists() or destination.is_symlink():
                    remove_tree(destination)
                move_link(backup, destination)
            elif not change.existed and destination.is_symlink():
                remove_tree(destination)

        remove_tree(installation.transaction)

    def reconcile(
        self,
        manifest: Manifest,
        *,
        apply: bool = False,
        manifest_root: Path | None = None,
    ) -> dict[str, Operation]:
        installation = self._installation

        if installation.transaction.exists():
            raise ValueError("Interrupted transaction found; run recover first")

        validate_compatibility(installation.game, manifest)
        selected = selected_directories(manifest)
        state = self.state()
        previous = state.directories

        validate_managed_links(installation.target, previous, selected)

        available = {name for name in previous if (installation.target / name).exists()}
        plan = generate_plan(previous, selected, available)

        if not apply:
            return plan

        if all(is_unchanged(operation) for operation in plan.values()):
            if manifest_root is not None:
                write_json(
                    installation.state_path,
                    replace(
                        state,
                        game=str(installation.game),
                        manifest=str(manifest_root),
                    ),
                )
            return plan

        identifier = uuid.uuid4().hex
        installation.transaction.mkdir()
        staged = installation.transaction / "staged"
        backups = installation.transaction / "previous"
        staged.mkdir()
        backups.mkdir()
        changes = {
            name: DirectoryChange(
                existed=(installation.target / name).exists()
                or (installation.target / name).is_symlink(),
            )
            for name, operation in plan.items()
            if not is_unchanged(operation)
        }
        try:
            for name in changes:
                if name in selected:
                    source = Path(selected[name].path) / "share/wow-addons" / name
                    validate_tree(source)
                    (staged / name).symlink_to(source, target_is_directory=True)

            write_json(
                installation.transaction / "journal.json",
                TransactionJournal(identifier, changes),
            )
            for name, change in changes.items():
                if change.existed:
                    move_link(installation.target / name, backups / name)
                if name in selected:
                    move_link(staged / name, installation.target / name)

            write_json(
                installation.state_path,
                InstallationState(
                    transaction=identifier,
                    directories=selected,
                    game=str(installation.game),
                    manifest=str(manifest_root) if manifest_root else None,
                ),
            )
        except BaseException:
            self.recover()
            raise

        self._archive_transaction(identifier)
        return plan
