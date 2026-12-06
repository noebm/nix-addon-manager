{
  lib,
  mkAddon,
  fetchurl,
}:

mkAddon {
  pname = "goonberg-terminal";
  version = "0.67.1";

  srcs = [
    (fetchurl {
      url = "https://edge.forgecdn.net/files/10090/528/GoonbergTerminal-0.67.1.zip";
      hash = "sha256-fPRw11debk2Hn2D+vdFx4MON5p0hK5s6NuaAktJAPGw=";
    })
  ];

  postInstall = ''
    patch -d "$out/share/wow-addons" -p1 < ${./fix-overview-resize.patch}
  '';

  addonDirectories = [
      "GoonbergShare"
      "GoonbergTerminal"
      "GoonbergTerminal_Seed"
      "GoonbergTerminal_deDE"
      "GoonbergTerminal_esES"
      "GoonbergTerminal_zhCN"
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
