{
  lib,
  mkAddon,
  fetchurl,
}:

mkAddon {
  pname = "books-on-map-forever";
  version = "2.5.1";

  srcs = [
    (fetchurl {
      url = "https://edge.forgecdn.net/files/10418/495/Books_on_map_Foreverv2.5.1.zip";
      hash = "sha256-NM/CMIA0PwQwnN2UtwSbA1GQmfhYLYBchrPJl7cEVXA=";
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
