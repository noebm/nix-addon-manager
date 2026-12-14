import unittest
from dataclasses import asdict

from addon_manager.client import Client, GameFlavor


class ClientTests(unittest.TestCase):
    def test_interface_inference_and_toc_profile(self):
        for interface, flavor, game, family, alias in (
            (16001, GameFlavor.FOREVER, "Camelot", "Mainline", "Forever"),
            (120107, GameFlavor.RETAIL, "Standard", "Mainline", None),
            (50504, GameFlavor.CLASSIC, "Mists", "Classic", None),
            (40402, GameFlavor.CLASSIC, "Cata", "Classic", None),
            (38002, GameFlavor.CLASSIC, "Wrath", "Classic", None),
            (20506, GameFlavor.CLASSIC, "TBC", "Classic", None),
            (11509, GameFlavor.CLASSIC_ERA, "Vanilla", "Classic", None),
        ):
            with self.subTest(interface=interface):
                client = Client.from_interface(interface)
                self.assertEqual(client, Client(flavor, interface))
                self.assertEqual(
                    (client.game, client.family, client.alias), (game, family, alias)
                )

    def test_identity_serializes_without_derived_toc_fields(self):
        client = Client(flavor="forever", interface=16001)
        self.assertIs(client.flavor, GameFlavor.FOREVER)
        self.assertEqual(asdict(client), {"flavor": "forever", "interface": 16001})

    def test_unsupported_interface(self):
        with self.assertRaisesRegex(ValueError, "Unsupported client interface"):
            Client.from_interface(0)
