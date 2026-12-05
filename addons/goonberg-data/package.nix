{
  lib,
  mkAddon,
  fetchurl,
}:

mkAddon {
  pname = "goonberg-data";
  version = "2026.12.05";

  srcs = [
    (fetchurl {
      url = "https://edge.forgecdn.net/files/10051/486/GoonbergData-2026.12.05.zip";
      hash = "sha256-pJEtXrvzIq8lgAJ4n/pd5MWVV+iY9pGcT122qWAR6h4=";
    })
  ];

  addonDirectories = [
    "GoonbergData_EU_Normal_Alliance"
    "GoonbergData_EU_Normal_Horde"
    "GoonbergData_EU_Normal_Neutral"
    "GoonbergData_EU_PvP_Alliance"
    "GoonbergData_EU_PvP_Horde"
    "GoonbergData_EU_PvP_Neutral"
    "GoonbergData_EU_RoleplayPvP_Alliance"
    "GoonbergData_EU_RoleplayPvP_Horde"
    "GoonbergData_EU_RoleplayPvP_Neutral"
    "GoonbergData_EU_Roleplay_Alliance"
    "GoonbergData_EU_Roleplay_Horde"
    "GoonbergData_EU_Roleplay_Neutral"
    "GoonbergData_US_Normal_Alliance"
    "GoonbergData_US_Normal_Horde"
    "GoonbergData_US_Normal_Neutral"
    "GoonbergData_US_PvP_Alliance"
    "GoonbergData_US_PvP_Horde"
    "GoonbergData_US_PvP_Neutral"
    "GoonbergData_US_RoleplayPvP_Alliance"
    "GoonbergData_US_RoleplayPvP_Horde"
    "GoonbergData_US_RoleplayPvP_Neutral"
    "GoonbergData_US_Roleplay_Alliance"
    "GoonbergData_US_Roleplay_Horde"
    "GoonbergData_US_Roleplay_Neutral"
  ];
  gameCompatibility = {
    flavor = "forever";
    interface = 16001;
  };

  meta = {
    displayName = "Goonberg Data";
    description = "Daily Auction House prices for Goonberg Terminal: every item, every US and EU WoW Forever auction house, no scanning needed.";
    homepage = "https://www.curseforge.com/wow/addons/goonberg-data";
    license = lib.licenses.unfree;
  };
}
