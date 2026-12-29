{
  lib,
  mkAddon,
  fetchurl,
}:

mkAddon {
  pname = "books-on-map-forever";
  version = "3.0.1";

  srcs = [
    (fetchurl {
      url = "https://edge.forgecdn.net/files/10713/591/Books_on_map_Foreverv3.0.1.zip";
      hash = "sha256-bw3vnklt6m3Hmy9+neKZY9C+OjCJ2Zo3PilBMertQU8=";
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
