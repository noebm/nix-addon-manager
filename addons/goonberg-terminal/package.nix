{
  lib,
  mkAddon,
  fetchurl,
}:

mkAddon {
  pname = "goonberg-terminal";
  version = "0.65.0";

  srcs = [
    (fetchurl {
      url = "https://edge.forgecdn.net/files/10066/650/GoonbergTerminal-0.65.0.zip";
      hash = "sha256-pvw9M/CDtlJxVhZzLsmr3siy2FjP1DrA2v07UE5JCKw=";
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
