{
  lib,
  mkAddon,
  fetchurl,
}:

mkAddon {
  pname = "books-on-map-forever";
  version = "2.5.2";

  srcs = [
    (fetchurl {
      url = "https://edge.forgecdn.net/files/10552/362/Books_on_map_Foreverv2.5.2.zip";
      hash = "sha256-beOV291NIb4sIxP+PIqinf7wxc3oXQvOsbgbBOkOpsI=";
    })
  ];

  addonDirectories = [ "Books_on_map_Forever" ];
  gameCompatibility = {
    flavor = "forever";
    interface = 16001;
  };

  meta = {
    displayName = "Books on Map Forever";
    description = "Library book locations and collection tracking for WoW Forever";
    homepage = "https://www.curseforge.com/wow/addons/books-on-map-forever";
    license = lib.licenses.unfree;
  };
}
