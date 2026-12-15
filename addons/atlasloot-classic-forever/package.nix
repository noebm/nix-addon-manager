{
  lib,
  mkAddon,
  fetchurl,
  libarchive,
}:

mkAddon {
  pname = "atlasloot-classic-forever";
  version = "1.7.0";

  srcs = [
    (fetchurl {
      url = "https://edge.forgecdn.net/files/10315/211/AtlasLoot-Classic-Forever-1.7.0-151226-16001.zip";
      hash = "sha256-x78OT38PHy9+X3AvnuDwJmOXOsiU225ryh1O2eRjFKU=";
    })
  ];

  passthru.mainAddon = "AtlasLootClassic";

  nativeBuildInputs = [ libarchive ];

  addonDirectories = [
      "AtlasBIStooltips"
      "AtlasLootClassic"
      "AtlasLootClassic_BiS"
      "AtlasLootClassic_Collections"
      "AtlasLootClassic_Crafting"
      "AtlasLootClassic_Data"
      "AtlasLootClassic_DungeonsAndRaids"
      "AtlasLootClassic_Factions"
      "AtlasLootClassic_Options"
      "AtlasLootClassic_PvP"
    ];
  gameCompatibility = {
    flavor = "forever";
    interface = 16001;
  };

  installPhase = ''
    runHook preInstall

    mkdir -p "$out/share/wow-addons"
    for archive in $srcs; do
      bsdtar -xf "$archive" -s '|\\|/|g' -C "$out/share/wow-addons"
    done

    runHook postInstall
  '';

  meta = {
    displayName = "AtlasLoot Classic Forever";
    description = "AtlasLoot loot tables and best-in-slot lists for WoW Forever";
    homepage = "https://www.curseforge.com/wow/addons/atlasloot-forever";
    license = lib.licenses.gpl2Only;
  };
}
