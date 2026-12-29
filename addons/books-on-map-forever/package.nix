{
  lib,
  mkAddon,
  fetchurl,
}:

mkAddon {
  pname = "books-on-map-forever";
  version = "3.0.0";

  srcs = [
    (fetchurl {
      url = "https://edge.forgecdn.net/files/10691/951/Books_on_map_Foreverv3.0.0.zip";
      hash = "sha256-1jvzvhhF11ExBvjNbxIi83TKSPzla5iTVQ5XF5+7gIU=";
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
