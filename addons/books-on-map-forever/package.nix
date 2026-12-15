{
  lib,
  mkAddon,
  fetchurl,
}:

mkAddon {
  pname = "books-on-map-forever";
  version = "2.4.8";

  srcs = [
    (fetchurl {
      url = "https://edge.forgecdn.net/files/10320/417/Books_on_map_Foreverv2.4.8.zip";
      hash = "sha256-uEgYpQa/f0it6yzEST6UZjmUvZ2PmHJBYRi/xVLym1c=";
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
