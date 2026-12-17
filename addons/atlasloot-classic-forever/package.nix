{
  lib,
  mkAddon,
  fetchurl,
  libarchive,
}:

mkAddon {
  pname = "atlasloot-classic-forever";
  version = "1.7.2";

  srcs = [
    (fetchurl {
      url = "https://edge.forgecdn.net/files/10368/494/AtlasLoot-Classic-Forever-1.7.2-171226-16002.zip";
      hash = "sha256-zNoGHbXsi1CgRckg6EMyI1CSzx2M3V9KiI74xxB0L4c=";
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
