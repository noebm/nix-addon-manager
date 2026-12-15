import unittest

from addon_manager.client import Client
from addon_manager.updater.toc import Toc, select_toc


class TocTests(unittest.TestCase):
    def test_long_metadata_line_preserves_trailing_conditions(self):
        toc = Toc.parse(
            b"## Version: " + b"1" * 2048 + b" [AllowLoadGameType standard]\n"
        )
        self.assertEqual(
            toc.evaluate(Client.from_interface(120107)).version, "1" * 2048
        )
        self.assertIsNone(toc.evaluate(Client.from_interface(16001)).version)

    @staticmethod
    def evaluate_toc(content, client):
        return Toc.parse(content).evaluate(client)

    def test_parsed_toc_can_be_evaluated_for_multiple_clients(self):
        toc = Toc.parse(
            b"## Interface: 120107\n"
            b"## Version: retail\n"
            b"## Interface: 16001 [AllowLoadGameType forever]\n"
            b"## Version: classic [AllowLoadGameType forever]\n"
            b"## AllowLoadGameType: forever\n"
        )
        forever = toc.evaluate(Client.from_interface(16001))
        retail = toc.evaluate(Client.from_interface(120107))
        self.assertEqual(forever.interfaces, {16001})
        self.assertEqual(forever.version, "classic")
        self.assertTrue(forever.allowed)
        self.assertEqual(retail.interfaces, {120107})
        self.assertEqual(retail.version, "retail")
        self.assertFalse(retail.allowed)
        self.assertEqual(toc.evaluate(Client.from_interface(16001)), forever)

    def test_unsupported_conditions_are_rejected_during_evaluation(self):
        toc = Toc.parse(b"## Interface: 16001 [AllowLoadLocale enUS]\n")
        with self.assertRaisesRegex(ValueError, "Unsupported condition"):
            toc.evaluate(Client.from_interface(16001))

    def test_without_client_only_unconditional_metadata_is_evaluated(self):
        toc = Toc.parse(
            b"## Interface: 120107\n## Interface: 16001 [AllowLoadGameType forever]\n"
        )
        self.assertEqual(toc.evaluate(None).interfaces, {120107})

    def test_metadata_parsing(self):
        toc = self.evaluate_toc(
            b"\xef\xbb\xbf# comment\r\n## Interface: 120107, 16001\r\n## Version: v1.2 \r\ncode.lua\r\n",
            Client.from_interface(16001),
        )
        self.assertEqual(toc.interfaces, {120107, 16001})
        self.assertEqual(toc.version, "1.2")
        self.assertTrue(toc.allowed)

    def test_last_interface_and_version_win(self):
        toc = self.evaluate_toc(
            b"## Interface: 16001\n## Interface: 120107\n## Version: 1\n## Version: 2\n",
            Client.from_interface(16001),
        )
        self.assertEqual(toc.interfaces, {120107})
        self.assertEqual(toc.version, "2")

    def test_interface_tokens_are_numbers_not_substrings(self):
        for value in ("v16001", "160010", "abc16001xyz", "", "\n## Version: 16001"):
            with self.subTest(value=value):
                toc = self.evaluate_toc(
                    f"## Interface: {value}\n".encode(), Client.from_interface(16001)
                )
                self.assertNotIn(16001, toc.interfaces)

    def test_game_restrictions_and_aliases(self):
        for directive, allowed in (
            ("AllowLoadGameType: standard", False),
            ("AllowLoadGameType: MAINLINE", True),
            ("AllowLoadGameType: FOREVER", True),
            ("AllowLoadGameType: camelot", True),
            ("AllowLoadGameType: unknown", True),
            ("AllowLoadGameType: standard, unknown", False),
            ("ExcludeLoadGameType: unknown", True),
            ("ExcludeLoadGameType: mainline", False),
            ("ExcludeLoadGameType: forever", False),
            ("AllowLoadGameType: standard\n## AllowLoadGameType: forever", True),
            ("ExcludeLoadGameType: standard\n## ExcludeLoadGameType: forever", False),
        ):
            with self.subTest(directive=directive):
                toc = self.evaluate_toc(
                    f"## Interface: 16001\n## {directive}\n".encode(),
                    Client.from_interface(16001),
                )
                self.assertEqual(toc.allowed, allowed)

    def test_inline_game_conditions_apply_before_metadata_override(self):
        toc = self.evaluate_toc(
            b"## Interface: 120107\n"
            b"## Interface: 16001 [AllowLoadGameType forever][ExcludeLoadGameType standard]\n"
            b"## Interface: 50504 [AllowLoadGameType classic]\n"
            b"## Version: Forever 2 [AllowLoadGameType camelot]\n"
            b"## Version: retail [AllowLoadGameType standard]\n",
            Client.from_interface(16001),
        )
        self.assertEqual(toc.interfaces, {16001})
        self.assertEqual(toc.version, "Forever 2")

    def test_inline_conditions_can_precede_the_metadata_value(self):
        toc = self.evaluate_toc(
            b"## Interface [AllowLoadGameType forever]: 16001\n",
            Client.from_interface(16001),
        )
        self.assertEqual(toc.interfaces, {16001})

    def test_packager_interface_tags_are_not_client_interface_metadata(self):
        toc = self.evaluate_toc(
            b"## Interface-Camelot: 16001\n", Client.from_interface(16001)
        )
        self.assertEqual(toc.interfaces, set())

    def test_client_selection_for_each_supported_game_type(self):
        for interface, game, family in (
            (16001, "Camelot", "Mainline"),
            (120107, "Standard", "Mainline"),
            (50504, "Mists", "Classic"),
            (40402, "Cata", "Classic"),
            (38002, "Wrath", "Classic"),
            (20506, "TBC", "Classic"),
            (11509, "Vanilla", "Classic"),
        ):
            with self.subTest(interface=interface):
                client = Client.from_interface(interface)
                candidates = {f"Test_{family}.toc", "Test.toc", f"Test_{game}.toc"}
                self.assertEqual(
                    select_toc("Test", candidates, client), f"Test_{game}.toc"
                )
                candidates.remove(f"Test_{game}.toc")
                self.assertEqual(
                    select_toc("Test", candidates, client), f"Test_{family}.toc"
                )
                candidates.remove(f"Test_{family}.toc")
                self.assertEqual(select_toc("Test", candidates, client), "Test.toc")

    def test_forever_alias_and_separator_precedence(self):
        client = Client.from_interface(16001)
        candidates = {
            "Test-Camelot.toc",
            "Test_Camelot.toc",
            "Test-Forever.toc",
            "Test_Forever.toc",
            "Test-Mainline.toc",
            "Test_Mainline.toc",
            "Test.toc",
        }
        for expected in (
            "Test-Camelot.toc",
            "Test_Camelot.toc",
            "Test-Forever.toc",
            "Test_Forever.toc",
            "Test-Mainline.toc",
            "Test_Mainline.toc",
            "Test.toc",
        ):
            self.assertEqual(select_toc("Test", candidates, client), expected)
            candidates.remove(expected)
        self.assertIsNone(select_toc("Test", candidates, client))
