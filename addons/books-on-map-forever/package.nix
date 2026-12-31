{
  lib,
  mkAddon,
  fetchurl,
}:

mkAddon {
  pname = "books-on-map-forever";
  version = "3.0.3";

  srcs = [
    (fetchurl {
      url = "https://edge.forgecdn.net/files/10777/526/Books_on_map_Foreverv3.0.3.zip";
      hash = "sha256-aKUk4qKi4ZkbzlYPeqC+215qgpRGBzujR+TrAbWLCSw=";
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
