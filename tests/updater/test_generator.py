import io
import tempfile
import unittest
from pathlib import Path
from unittest.mock import patch

from addon_manager.updater.generate import generate, main, parse_link


class GeneratorTests(unittest.TestCase):
    @patch("addon_manager.updater.generate.generate", return_value="generated package\n")
    def test_output_creates_parents_and_refuses_overwrite(self, generate):
        with tempfile.TemporaryDirectory() as directory:
            output = Path(directory) / "addons" / "example" / "package.nix"
            with patch(
                "sys.argv",
                [
                    "generate-addon",
                    "https://www.curseforge.com/wow/addons/example",
                    "--output",
                    str(output),
                ],
            ):
                main()
                self.assertEqual(output.read_text(), "generated package\n")

                with (
                    patch("sys.stderr", new_callable=io.StringIO),
                    self.assertRaises(SystemExit) as error,
                ):
                    main()

                self.assertEqual(error.exception.code, 1)
                self.assertEqual(output.read_text(), "generated package\n")

    def test_links(self):
        self.assertEqual(
            parse_link("https://www.curseforge.com/wow/addons/example/files/1234"),
            ("example", 1234),
        )
        self.assertEqual(
            parse_link("https://www.curseforge.com/wow/addons/example/"),
            ("example", None),
        )
        with self.assertRaises(ValueError):
            parse_link("https://example.com/wow/addons/example")

    @patch(
        "addon_manager.updater.generate.download",
        return_value=("sha256-test", {"Example", "Example_Config"}, "1.2"),
    )
    @patch("addon_manager.updater.generate._api.request_json")
    @patch("addon_manager.updater.generate._api.pages")
    def test_generate(self, pages, request, download):
        pages.return_value = [
            {
                "id": 42,
                "slug": "example",
                "name": "Example ${name}",
                "summary": 'A "quoted" addon',
            }
        ]
        request.return_value = {
            "data": {
                "id": 1234,
                "gameVersions": ["1.60.1"],
                "fileDate": "2026-01-01",
                "fileName": "Example.zip",
            }
        }
        result = generate(
            "https://www.curseforge.com/wow/addons/example/files/1234",
            interface=16001,
            flavor="forever",
            main_addon="Example",
        )
        self.assertIn('version = "1.2";', result)
        self.assertIn("https://edge.forgecdn.net/files/1/234/Example.zip", result)
        self.assertIn('displayName = "Example \\${name}";', result)
        self.assertIn('addonDirectories = [ "Example" "Example_Config" ];', result)
        self.assertIn("interface = 16001;", result)
        self.assertIn('passthru.mainAddon = "Example";', result)

        project = pages.return_value[0]
        release = request.return_value["data"]
        stable = {**release, "releaseType": 1, "isAvailable": True}
        beta = {**stable, "id": 9999, "releaseType": 2, "fileDate": "2026-02-01"}
        pages.side_effect = [[project], [stable, beta]]
        result = generate("https://www.curseforge.com/wow/addons/example")
        self.assertIn("/files/1/234/Example.zip", result)
        self.assertNotIn("gameCompatibility", result)

        pages.side_effect = [[project], [beta]]
        with self.assertRaisesRegex(ValueError, "no available stable releases"):
            generate("https://www.curseforge.com/wow/addons/example")

        pages.side_effect = None
        pages.return_value = [None, project]
        download.return_value = ("sha256-test", {"Example"}, None)
        with self.assertRaisesRegex(ValueError, "no TOC version"):
            generate("https://www.curseforge.com/wow/addons/example/files/1234")


if __name__ == "__main__":
    unittest.main()
