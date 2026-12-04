-- Class quests Stormcall tracks, warns about and schedules.
-- Sources (researched 1 Nov 2026):
--   Wowhead Forever quest DB (IDs 1516-1536, 1531/1532, 5648-5651)
--   warcrafttavern.com Dwarf Shaman totem quests guide (Forever-new chain)
--   kami-labs.fr level-30 Shaman weapon quest guide; Blizzard beta notes 8 Oct
-- qids lists every ID in a chain; the last one is the final turn-in.
-- "conf" says how sure each entry is. Coordinates are only given where a
-- source lists them; otherwise the quest explorer records them in game.

local J = H3z0UI_SB.Journey

J:RegisterClassQuests("SHAMAN", {
  -- Orc and Troll
  { "Call of Earth", 4, races = "Orc,Troll", qids = { 1516, 1517, 1518 }, conf = "authoritative", critical = true,
    start = { npc = "Canaga Earthcaller", zone = "Durotar" },
    unlocks = "Earth Totem and Stoneskin Totem",
    reward = "Earth Totem, Stoneskin Totem",
    steps = { "Bring 2 Felstalker Hooves from Felstalkers to the north", "Drink the Earth Sapta at Spirit Rock, at the end of the Hidden Path to the south-west", "Bring Rough Quartz back to Canaga" },
    note = "Three-part chain in the Valley of Trials." },
  -- Tauren
  { "Call of Earth", 4, races = "Tauren", qids = { 1519, 1520, 1521 }, conf = "authoritative", critical = true,
    start = { npc = "Seer Ravenfeather", zone = "Mulgore" },
    unlocks = "Earth Totem and Stoneskin Totem", reward = "Earth Totem, Stoneskin Totem",
    note = "Starts in Camp Narache." },
  -- Dwarf (new in Forever)
  { "Call of Earth", 4, races = "Dwarf", forever = true, qids = { 96243, 94373, 94374, 94375 }, conf = "external", critical = true,
    start = { npc = "Teo Hammerstorm", zone = "Dun Morogh", x = 28.8, y = 66.2 },
    unlocks = "Earth Totem", note = "Forever's Dwarf Shaman chain, starting in Anvilmar." },

  { "Call of Fire", 10, faction = "Horde", races = "Orc,Troll,Tauren", qids = { 1522, 1523, 2983, 2984, 1524, 1525, 1526, 1527 }, conf = "authoritative", critical = true,
    start = { npc = "your Shaman trainer (Swart in Razor Hill, Searn Firewarder in Orgrimmar)" },
    unlocks = "Fire Totem and Searing Totem", reward = "Fire Totem, Searing Totem",
    steps = { "Kranal Fiss, north of the Crossroads", "Telf Joolam at the Shrine of the Dormant Flame, Durotar", "Fire Tar from Razormane spellcasters in the eastern Barrens", "Reagent Pouch from Burning Blade cultists in the cave north-east of Razor Hill", "Drink the Fire Sapta and use the Brazier of the Dormant Flame" },
    note = "Runs between Durotar and the Barrens; fits the 10-14 route." },
  { "Call of Fire", 10, races = "Dwarf", forever = true, conf = "external", critical = true,
    start = { npc = "Bruegs Kindleborn", zone = "Dun Morogh" },
    steps = { "Braldir Ashmantle, Loch Modan 32.0, 66.3" }, unlocks = "Fire Totem" },

  { "Call of Water", 20, faction = "Horde", races = "Orc,Troll,Tauren", guide = "CS_CLASS_SHAMAN_CALL_OF_WATER_HORDE", qids = { 1528, 1529, 2985, 2986, 1530, 1535, 1536, 1534, 220, 63, 100, 96 }, conf = "authoritative", critical = true,
    start = { npc = "your Shaman trainer" },
    unlocks = "Water Totem and Healing Stream Totem", reward = "Water Totem, Healing Stream Totem",
    steps = { "Brine, Southern Barrens", "Islen Waterseer and the Minor Manifestation of Water (Classic chain)" },
    note = "Long chain. Fit it into the Barrens/Stonetalon route at 20-23." },
  { "Call of Water", 20, races = "Dwarf", forever = true, conf = "external", critical = true, qids = { 94494, 94495, 94497, 94499, 94500, 94501, 94502, 94503, 94505 },
    start = { npc = "Norric Lochthane", zone = "Loch Modan", x = 41.9, y = 19.0 },
    steps = { "Hervdana Saegrund, Wetlands 65.7, 76.4" }, unlocks = "Water Totem" },

  { "Call of Air", 30, faction = "Horde", races = "Orc,Troll,Tauren", guide = "CS_CLASS_SHAMAN_CALL_OF_AIR_HORDE", qids = { 1531, 1532 }, anyDone = true, conf = "authoritative", critical = true,
    start = { npc = "your Shaman trainer" },
    steps = { "Prate Cloudseer, east Thousand Needles (hiding in a hole)" },
    unlocks = "Air Totem", reward = "Air Totem",
    note = "Required before The Tempest's Weapons chain." },
  { "Call of Air", 30, races = "Dwarf", forever = true, conf = "external", critical = true, qids = { 94789 }, final = false,
    start = { npc = "Veyric Thundervein", zone = "Arathi Highlands", x = 59.8, y = 27.6 }, unlocks = "Air Totem" },

  -- New in Forever: level 30 weapon chain. IDs from the route data; Horde
  -- and Alliance have separate IDs, so each faction only matches its own.
  { "Elemental Aid", 30, forever = true, faction = "Horde", qids = { 79360 }, conf = "external", prereq = { "Call of Air" }, detour = "high", dungeon = "Razorfen Kraul", group = "dungeon",
    guide = "CS_CLASS_SHAMAN_CALL_OF_AIR_HORDE", start = { npc = "Rau Cliffrunner", zone = "Thousand Needles" },
    steps = { "Kill Charlga Razorflank in Razorfen Kraul for the Tattered Note" },
    note = "Start of the new Shaman weapon chain ending in The Tempest's Weapons." },
  { "Eyes on the Sky", 30, forever = true, faction = "Horde", qids = { 79364 }, conf = "external", prereq = { "Elemental Aid" },
    guide = "CS_CLASS_SHAMAN_CALL_OF_AIR_HORDE", start = { npc = "Rau Cliffrunner", zone = "Thousand Needles" },
    steps = { "Talk to Prate Cloudseer in Thousand Needles" } },
  { "Storm, Earth, and Fire", 30, forever = true, faction = "Horde", qids = { 79361 }, conf = "external", prereq = { "Eyes on the Sky" }, detour = "high",
    zones = { "Desolace", "Dustwallow Marsh", "Swamp of Sorrows", "Badlands" },
    start = { npc = "Bath'rah the Windwatcher", zone = "Alterac Mountains" },
    useBy = 44,   -- the chain ends in an item level 40 weapon
    guide = "CS_CLASS_SHAMAN_CALL_OF_AIR_HORDE",
    steps = { "Collect 20 totems, 5 each from Dustwallow murlocs, Desolace centaurs, Swamp of Sorrows Lost Ones and Badlands troggs (about 25% drop rate)" },
    note = "Collect the totems while questing those zones instead of making special trips." },
  { "Heed My Call", 30, forever = true, faction = "Horde", qids = { 79366 }, conf = "external", prereq = { "Storm, Earth, and Fire" }, group = "elite",
    guide = "CS_CLASS_SHAMAN_CALL_OF_AIR_HORDE",
    steps = { "Elite wave event at the Thousand Needles steam pools (Eye of the Tempest)" },
    note = "Bring your duo partner; it's an elite fight." },
  { "The Tempest's Weapons", 30, forever = true, faction = "Horde", qids = { 79442 }, conf = "external", prereq = { "Heed My Call" }, critical = true,
    guide = "CS_CLASS_SHAMAN_CALL_OF_AIR_HORDE", start = { npc = "Bath'rah the Windwatcher", zone = "Alterac Mountains" },
    reward = "Choose: Rage of the Storm (2H mace, Enhancement), Lightning's Grasp (fist, Elemental) or Tidebringer's Claw (fist, Restoration). Elementalist's Guard shield is included. All item level 40, bind on pickup",
    unlocks = "an item level 40 weapon",
    note = "Pick the weapon for the spec you'll play next: Rage of the Storm for Enhancement, Lightning's Grasp for Elemental." },
  { "Elemental Aid", 30, forever = true, faction = "Alliance", qids = { 96264 }, conf = "external", prereq = { "Call of Air" },
    start = { npc = "Veyric Thunderhame", zone = "Arathi Highlands" } },
  { "Storm, Earth, and Fire", 30, forever = true, faction = "Alliance", qids = { 79358 }, conf = "external", prereq = { "Elemental Aid" } },
  { "Heed My Call", 30, forever = true, faction = "Alliance", qids = { 96135 }, conf = "external", prereq = { "Storm, Earth, and Fire" } },
  { "The Tempest's Weapons", 30, forever = true, faction = "Alliance", qids = { 96016 }, conf = "external", prereq = { "Heed My Call" }, critical = true,
    unlocks = "an item level 40 weapon" },
})

J:RegisterClassQuests("PRIEST", {
  { "In Favor of Spirituality", 4, races = "Troll", qid = 5649, conf = "authoritative",
    start = { npc = "Ken'jai", zone = "Durotar" }, note = "Leads to Garments of Spirituality." },
  { "Garments of Spirituality", 4, races = "Troll", qid = 5648, conf = "authoritative", prereq = { "In Favor of Spirituality" },
    start = { npc = "Tai'jin", zone = "Durotar" },
    steps = { "Heal Grunt Kor'ja south of Razor Hill with Lesser Heal rank 2, then buff her with Power Word: Fortitude" },
    reward = "Juju Hex Robes" },
  { "In Favor of Darkness", 4, races = "Scourge", qid = 5651, conf = "authoritative",
    start = { npc = "Dark Cleric Duesten", zone = "Tirisfal Glades" }, note = "Leads to Garments of Darkness." },
  { "Garments of Darkness", 4, races = "Scourge", qid = 5650, conf = "authoritative", prereq = { "In Favor of Darkness" },
    start = { npc = "Dark Cleric Beryl", zone = "Tirisfal Glades" }, note = "Shield and heal a wounded Deathguard." },
  { "Garments of the Light", 4, races = "Human,Dwarf", qids = { 5624, 5625 }, anyDone = true, conf = "authoritative", note = "Priest robe quest." },
  { "Garments of the Moon", 4, races = "NightElf", qid = 5621, conf = "authoritative", note = "Priest robe quest." },
})

-- Warrior, Hunter and Druid placeholders (no quest IDs) were replaced by
-- Polestar's class routes: Guides/ClassQuestsPolestar.lua.
