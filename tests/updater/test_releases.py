import io
import os
import unittest
from unittest.mock import patch

from addon_manager.updater.log import configure_logging, logger
from addon_manager.updater import releases
from addon_manager.updater.releases import _api


class RetrievalTests(unittest.TestCase):
    def test_curseforge_missing_url_uses_file_id_and_encoded_filename(self):
        current = {
            "id": 9650001,
            "gameVersions": ["1.60.1"],
            "fileDate": "2026-01-01",
        }
        project = {
            "id": 123,
            "slug": "addon",
            "latestFilesIndexes": [
                {"fileId": 9650016, "gameVersion": "1.60.1", "releaseType": 1}
            ],
        }
        for metadata in ({}, {"downloadUrl": None}, {"downloadUrl": ""}):
            latest = dict(
                current,
                id=9650016,
                fileDate="2026-02-01",
                releaseType=1,
                isAvailable=True,
                fileName="Addon 2+#.zip",
                **metadata,
            )
            with (
                self.subTest(metadata=metadata),
                patch.object(
                    _api,
                    "request_json",
                    side_effect=[
                        {"data": [project]},
                        {"data": current},
                        {"data": latest},
                    ],
                ),
                patch("sys.stderr", new_callable=io.StringIO) as warnings,
            ):
                result = releases.Retriever().retrieve(
                    "https://edge.forgecdn.net/files/9650/1/Addon.zip",
                    homepage="https://www.curseforge.com/wow/addons/addon",
                )

            self.assertEqual(
                result,
                releases.Release(
                    url="https://edge.forgecdn.net/files/9650/16/Addon%202%2B%23.zip"
                ),
            )
            self.assertEqual(warnings.getvalue(), "")

    def test_curseforge_retrieval_skips_invalid_projects_and_returns_release(self):
        current = {
            "id": 1001,
            "gameVersions": ["1.60.1"],
            "fileDate": "2026-01-01",
        }
        latest = dict(
            current,
            id=1002,
            fileDate="2026-02-01",
            releaseType=1,
            isAvailable=True,
            downloadUrl="https://edge.forgecdn.net/files/1/2/Addon.zip",
        )
        project = {
            "id": 123,
            "slug": "addon",
            "latestFilesIndexes": [
                {"fileId": 1002, "gameVersion": "1.60.1", "releaseType": 1}
            ],
        }
        with (
            patch.object(
                _api,
                "request_json",
                side_effect=[
                    {"data": [None, project]},
                    {"data": current},
                    {"data": latest},
                ],
            ),
            patch("sys.stderr", new_callable=io.StringIO) as warnings,
        ):
            result = releases.Retriever().retrieve(
                "https://edge.forgecdn.net/files/1/1/Addon.zip",
                homepage="https://www.curseforge.com/wow/addons/addon",
            )
        self.assertEqual(result, releases.Release(url=latest["downloadUrl"]))
        self.assertIn("Warning:", warnings.getvalue())

    def test_curseforge_missing_download_url_warns_and_keeps_pin(self):
        url = "https://edge.forgecdn.net/files/1/1/Addon.zip"
        current = {
            "id": 1001,
            "gameVersions": ["1.60.1"],
            "fileDate": "2026-01-01",
        }
        project = {
            "id": 123,
            "slug": "addon",
            "latestFilesIndexes": [
                {"fileId": 1002, "gameVersion": "1.60.1", "releaseType": 1}
            ],
        }
        for download_url, actions in (
            (value, actions)
            for value in ({}, {"downloadUrl": None}, {"downloadUrl": ""})
            for actions in ("true", "false")
        ):
            latest = dict(
                current,
                id=1002,
                fileDate="2026-02-01",
                releaseType=1,
                isAvailable=True,
                **download_url,
            )
            with (
                self.subTest(download_url=download_url, actions=actions),
                patch.dict(os.environ, {"GITHUB_ACTIONS": actions}),
                patch.object(logger, "handlers", []),
                patch("sys.stdout", new_callable=io.StringIO) as annotations,
                patch.object(
                    _api,
                    "request_json",
                    side_effect=[
                        {"data": [project]},
                        {"data": current},
                        {"data": latest},
                    ],
                ),
                patch("sys.stderr", new_callable=io.StringIO) as warnings,
            ):
                configure_logging()
                result = releases.Retriever().retrieve(
                    url, homepage="https://www.curseforge.com/wow/addons/addon"
                )
                self.assertEqual(result, releases.Release(url=url))
                message = annotations.getvalue() if actions == "true" else warnings.getvalue()
                self.assertIn("addon", message)
                self.assertIn("1002", message)
                self.assertIn("keeping pinned", message)
                if actions == "true":
                    self.assertTrue(message.startswith("::warning::"))
                    self.assertEqual(warnings.getvalue(), "")
                else:
                    self.assertTrue(message.startswith("Warning:"))
                    self.assertEqual(annotations.getvalue(), "")

    def test_unsupported_sources_and_missing_homepage_fail_before_requests(self):
        retriever = releases.Retriever()
        with patch.object(_api, "request_json") as request:
            for url in (
                "https://example.org/addon.zip",
                "https://edge.forgecdn.net/files/1/1/Addon.zip",
            ):
                with self.subTest(url=url), self.assertRaises(ValueError):
                    retriever.retrieve(url)
            request.assert_not_called()
