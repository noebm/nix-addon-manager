{
  lib,
  mkAddon,
  fetchurl,
}:

mkAddon {
  pname = "books-on-map-forever";
  version = "2.5.3";

  srcs = [
    (fetchurl {
      url = "https://edge.forgecdn.net/files/10653/628/Books_on_map_Foreverv2.5.3.zip";
      hash = "sha256-oYNhbF58UL+P4mNRQPcBh/fEkVYlTufuyu4wvXQcp5k=";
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
