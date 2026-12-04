{
  lib,
  mkAddon,
  fetchurl,
}:

mkAddon {
  pname = "goonberg-terminal";
  version = "0.61.1";

  srcs = [
    (fetchurl {
      url = "https://edge.forgecdn.net/files/10039/905/GoonbergTerminal-0.61.1.zip";
      hash = "sha256-3roFEVqNpF3Ej5G7hB87EkXNIo/sKgWVyv2qWgunp+g=";
    })
  ];

  addonDirectories = [
    "GoonbergShare"
    "GoonbergTerminal"
  ];
  gameCompatibility = {
    flavor = "forever";
    interface = 16001;
  };

  meta = {
    displayName = "Goonberg Terminal";
    description = "A trading terminal for the Auction House: price charts, deals, alerts, crafting profit, quick buy and quick sell. Built for WoW Forever.";
    homepage = "https://www.curseforge.com/wow/addons/goonberg-terminal";
    license = lib.licenses.unfree;
  };
}
