{
  lib,
  mkAddon,
  fetchurl,
}:

mkAddon {
  pname = "books-on-map-forever";
  version = "2.4.7";

  srcs = [
    (fetchurl {
      url = "https://edge.forgecdn.net/files/10208/64/Books_on_map_Foreverv2.4.7.zip";
      hash = "sha256-5hwLgkheGj5HrtaHkkQiHYt+eQ9xd4QbdCxLhiEAZ4I=";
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
