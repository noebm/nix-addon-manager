{
  lib,
  mkAddon,
  fetchurl,
}:

mkAddon {
  pname = "goonberg-terminal";
  version = "0.64.0";

  srcs = [
    (fetchurl {
      url = "https://edge.forgecdn.net/files/10050/239/GoonbergTerminal-0.64.0.zip";
      hash = "sha256-1hg7KjFrKNy892jXiaVoYZUt9XpNn/Mf5yF201ebkXw=";
    })
  ];

  postInstall = ''
    patch -d "$out/share/wow-addons" -p1 < ${./fix-overview-resize.patch}
  '';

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
