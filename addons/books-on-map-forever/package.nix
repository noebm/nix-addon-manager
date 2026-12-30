{
  lib,
  mkAddon,
  fetchurl,
}:

mkAddon {
  pname = "books-on-map-forever";
  version = "3.0.2";

  srcs = [
    (fetchurl {
      url = "https://edge.forgecdn.net/files/10746/809/Books_on_map_Foreverv3.0.2.zip";
      hash = "sha256-mAnkQ0ohDQnygb0XU6DVv01cd2NHPlTCBv/lRT7tCRM=";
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
