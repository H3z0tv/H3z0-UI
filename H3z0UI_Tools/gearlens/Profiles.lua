-- Stormcall GearSense: gear profiles, per class, spec and context.
--
-- Every entry comes from a cited Forever guide (docs/research/GEAR_*.md).
-- No numbers are invented: no source publishes stat weights for Forever,
-- so no profile has weights and GearSense shows no percentages. Every
-- source was written on the beta (level 20-38 caps) and says the level-60
-- order will be revisited after launch (4 Nov 2026); confidence says so.
--
-- priority: tiers in the source's order; stats in one tier are tied.
-- ordered:  false when the source lists stats without an order.
-- caps:     text only, until the client's item stat units are confirmed.
-- conflicts: a short note when sources disagree (shown with the verdict).
-- Specs or contexts with no published list are simply absent: GearSense
-- then says "not enough data".

local SC = H3z0UI_SB
local G = SC.GearSense

local SRC = {
  WT     = { name = "Warcraft Tavern", url = "warcrafttavern.com/forever/guides", date = "Nov 2026 (beta)" },
  WTLVL  = { name = "Warcraft Tavern leveling guide", url = "warcrafttavern.com/forever/guides", date = "beta, level-30 cap" },
  IV     = { name = "Icy Veins", url = "icy-veins.com/wow-forever", date = "25-28 Oct 2026, preliminary" },
  WOWGG  = { name = "wow.gg", url = "wow.gg/guides", date = "1 Oct 2026, levels 1-20" },
  FDB    = { name = "ForeverDB", url = "foreverdb (build 1.60.1.70707)", date = "31 Oct 2026, levels 20-30" },
  FDBPVP = { name = "ForeverDB PvP", url = "foreverdb (build 1.60.1.70707)", date = "31 Oct 2026, low-level PvP" },
}

local function src(...)
  local list, names = {}, {}
  for _, k in ipairs({ ... }) do table.insert(list, SRC[k]); table.insert(names, SRC[k].name .. " (" .. SRC[k].date .. ")") end
  return list, "Source: " .. table.concat(names, "; ")
end

local SPELL_HIT_WT = { text = "Spell hit: 16% miss vs raid bosses, 3% vs your level (Warcraft Tavern; Icy Veins says 17% and 4%)" }
local SPELL_HIT_IV = { text = "Spell hit: 17% vs raid bosses, 6% vs level-62 trash, 4% vs your level (Icy Veins)" }
local MELEE_HIT    = { text = "Melee hit: 9% miss vs raid bosses, 5% vs your level (Warcraft Tavern)" }
local MELEE_HIT_IV = { text = "Melee hit: 8% vs raid bosses (Icy Veins; Wowhead and Warcraft Tavern say 9%)" }
local EXPERTISE    = { text = "Expertise: 6.5% removes a boss's dodge (Icy Veins, Wowhead)" }
local DEFENSE      = { text = "Defense 440 makes you uncrittable by raid bosses" }

local P = {}
local function add(class, spec, context, p, ...)
  p.sources, p.sourceLine = src(...)
  if p.ordered == nil then p.ordered = true end
  p.confidence = p.confidence or "beta-provisional"
  table.insert(P, { class, spec, context, p })
end

---------------------------------------------------------------------------
-- Shaman (docs/research/GEAR_SHAMAN_DRUID.md)
---------------------------------------------------------------------------
add("SHAMAN", "Elemental", "endgame", { caster = true,
  priority = { { "SP" }, { "HIT" }, { "HASTE" }, { "INT" }, { "CRIT" } },
  caps = { HIT = SPELL_HIT_WT }, weapon = { prefer = "1h" } }, "WT")
add("SHAMAN", "Elemental", "leveling", { caster = true,
  priority = { { "SP", "INT" }, { "CRIT" }, { "STA", "SPI" }, { "ARMOR" } }, weapon = { prefer = "1h" } }, "WTLVL")
add("SHAMAN", "Enhancement", "endgame", {
  priority = { { "WDPS" }, { "HIT", "EXP" }, { "STR" }, { "INT" }, { "CRIT" }, { "AGI" } },
  caps = { HIT = MELEE_HIT }, weapon = { prefer = "2h", speed = "slow" },
  notes = { "Mental Dexterity: 1.5 Attack Power per Intellect since the launch notes (was 1)" } }, "WT", "WOWGG")
add("SHAMAN", "Enhancement", "leveling", {
  priority = { { "WDPS" }, { "HIT", "EXP" }, { "STR" }, { "INT" }, { "CRIT" }, { "SP" }, { "AGI" } },
  caps = { HIT = MELEE_HIT }, weapon = { prefer = "2h", speed = "slow" },
  conflicts = "Method.gg ranks Agility first" }, "WTLVL", "WOWGG")
add("SHAMAN", "Restoration", "endgame", { caster = true,
  priority = { { "HEAL", "SP" }, { "INT" }, { "MP5" }, { "SPI" }, { "HASTE" }, { "CRIT" } }, weapon = { prefer = "1h" } }, "WT")

---------------------------------------------------------------------------
-- Druid (docs/research/GEAR_SHAMAN_DRUID.md)
---------------------------------------------------------------------------
add("DRUID", "Balance", "endgame", { caster = true,
  priority = { { "SP" }, { "HIT" }, { "CRIT" }, { "HASTE" }, { "INT" } }, caps = { HIT = SPELL_HIT_WT } }, "WT")
add("DRUID", "Balance", "leveling", { caster = true,
  priority = { { "INT", "SP" }, { "STA", "SPI" }, { "ARMOR" } } }, "WTLVL")
add("DRUID", "Feral", "endgame", {
  priority = { { "HIT" }, { "EXP" }, { "CRIT" }, { "HASTE" }, { "AGI" }, { "STR" }, { "AP", "FAP" } },
  caps = { HIT = { text = "Hit: 9% vs raid bosses; Nature's Reach gives about 4% (Warcraft Tavern)" } },
  conflicts = "Warcraft Tavern's druid overview puts Attack Power first",
  notes = { "Feral attacks scale with weapon damage in Forever" } }, "WT")
add("DRUID", "Feral", "tank", {
  priority = { { "DEF" }, { "DODGE" }, { "ARMOR" }, { "STA" } },
  caps = { DEF = { text = "Defense 440 makes you uncrittable by raid bosses (Warcraft Tavern)" } } }, "WT")
add("DRUID", "Feral", "leveling", {
  priority = { { "STR", "AGI", "AP", "FAP" }, { "STA", "INT", "SPI" }, { "ARMOR" } },
  conflicts = "wow.gg puts weapon damage and hit first" }, "WTLVL")
add("DRUID", "Restoration", "endgame", { caster = true,
  priority = { { "HEAL" }, { "SPI" }, { "HASTE" }, { "CRIT" }, { "INT" } } }, "WT")
add("DRUID", "Restoration", "leveling", { caster = true,
  priority = { { "INT", "HEAL" }, { "STA", "SPI" }, { "ARMOR" } } }, "WTLVL")

---------------------------------------------------------------------------
-- Priest (docs/research/GEAR_PRIEST_MAGE_WARLOCK.md)
---------------------------------------------------------------------------
add("PRIEST", "Discipline", "endgame", { caster = true,
  priority = { { "HEAL" }, { "MP5" }, { "SPI" }, { "INT" }, { "CRIT" } },
  conflicts = "Warcraft Tavern ranks Intellect above MP5" }, "IV")
add("PRIEST", "Discipline", "leveling", { caster = true,
  priority = { { "INT", "SP" }, { "STA", "SPI" }, { "ARMOR" } },
  conflicts = "wow.gg ranks Healing Power first" }, "WTLVL")
add("PRIEST", "Holy", "endgame", { caster = true,
  priority = { { "HEAL" }, { "MP5" }, { "SPI" }, { "INT" }, { "CRIT" } },
  conflicts = "Warcraft Tavern ranks Intellect above MP5",
  notes = { "Spiritual Guidance turns extra Spirit into Healing Power" } }, "IV")
add("PRIEST", "Holy", "leveling", { caster = true,
  priority = { { "INT", "SP" }, { "STA", "SPI" }, { "ARMOR" } },
  conflicts = "wow.gg ranks Healing Power first" }, "WTLVL")
add("PRIEST", "Shadow", "endgame", { caster = true,
  priority = { { "HIT" }, { "SP" }, { "CRIT" }, { "PIERCE" }, { "SPI" } }, schools = { "SHADOW" },
  caps = { HIT = { text = "Hit: 17% vs raid bosses; Shadow Focus gives 5%, 12% from gear (Icy Veins)" } } }, "IV")
add("PRIEST", "Shadow", "leveling", { caster = true,
  priority = { { "INT", "SP" }, { "STA", "SPI" }, { "ARMOR" } },
  conflicts = "wow.gg: Spell Power > Crit > Hit > Intellect" }, "WTLVL")

---------------------------------------------------------------------------
-- Mage (docs/research/GEAR_PRIEST_MAGE_WARLOCK.md)
---------------------------------------------------------------------------
for _, spec in ipairs({ "Arcane", "Fire", "Frost" }) do
  add("MAGE", spec, "endgame", { caster = true, schools = { spec:upper() },
    priority = { { "HIT" }, { "SP" }, { "CRIT" }, { "INT" }, { "MP5" }, { "SPI" } },
    caps = { HIT = SPELL_HIT_IV }, conflicts = "Warcraft Tavern ranks Spell Power above Hit" }, "IV")
end
add("MAGE", "Arcane", "leveling", { caster = true,
  priority = { { "INT" }, { "SP" }, { "SPI" }, { "MP5" }, { "STA" }, { "ARMOR" } },
  conflicts = "wow.gg ranks Hit first" }, "WTLVL")
for _, spec in ipairs({ "Fire", "Frost" }) do
  add("MAGE", spec, "leveling", { caster = true,
    priority = { { "SP" }, { "INT" }, { "MP5" }, { "STA" }, { "SPI" }, { "ARMOR" } },
    conflicts = "wow.gg ranks Hit first" }, "WTLVL")
end

---------------------------------------------------------------------------
-- Warlock (docs/research/GEAR_PRIEST_MAGE_WARLOCK.md)
---------------------------------------------------------------------------
local LOCK_HIT = { text = "Hit: 17% vs raid bosses; 5/5 Suppression gives 5%, 12% from gear (Icy Veins)" }
add("WARLOCK", "Affliction", "endgame", { caster = true, schools = { "SHADOW" },
  priority = { { "HIT" }, { "SP" }, { "CRIT" }, { "HASTE" }, { "INT" } }, caps = { HIT = LOCK_HIT },
  conflicts = "Warcraft Tavern ranks Spell Power and Crit above Hit",
  notes = { "Life Tap scales with Spirit, not Spell Power" } }, "IV")
add("WARLOCK", "Demonology", "endgame", { caster = true, schools = { "SHADOW", "FIRE" },
  priority = { { "HIT" }, { "SP" }, { "CRIT" }, { "HASTE" }, { "INT" } }, caps = { HIT = LOCK_HIT },
  conflicts = "Warcraft Tavern ranks Spell Power above Hit",
  notes = { "Your demon inherits your hit" } }, "IV")
add("WARLOCK", "Destruction", "endgame", { caster = true, schools = { "SHADOW", "FIRE" },
  priority = { { "HIT" }, { "SP" }, { "HASTE" }, { "CRIT" }, { "INT" } }, caps = { HIT = LOCK_HIT },
  conflicts = "Warcraft Tavern: Spell Power > Crit > Hit" }, "IV")
for _, spec in ipairs({ "Affliction", "Demonology", "Destruction" }) do
  add("WARLOCK", spec, "leveling", { caster = true,
    priority = { { "SP" }, { "WDPS" }, { "INT", "SPI" }, { "STA" } },
    notes = { "Wand damage matters until about level 30" } }, "WTLVL")
end

---------------------------------------------------------------------------
-- Warrior (docs/research/GEAR_WARRIOR_PALADIN_HUNTER_ROGUE.md)
---------------------------------------------------------------------------
add("WARRIOR", "Arms", "endgame", {
  priority = { { "WDPS" }, { "HIT" }, { "EXP" }, { "CRIT" }, { "STR" } },
  caps = { HIT = MELEE_HIT_IV, EXP = EXPERTISE }, weapon = { prefer = "2h", speed = "slow" },
  conflicts = "Wowhead: Hit > Expertise > Crit > Strength > Agility" }, "IV")
add("WARRIOR", "Fury", "endgame", {
  priority = { { "WDPS" }, { "HIT" }, { "EXP" }, { "CRIT" }, { "STR" } },
  caps = { HIT = { text = "Hit: 8% for abilities, 27% for dual-wield auto attacks (Icy Veins)" }, EXP = EXPERTISE },
  conflicts = "Wowhead puts weapon skill to 305 first" }, "IV")
add("WARRIOR", "Protection", "endgame", {
  priority = { { "STA" }, { "ARMOR" }, { "AGI" }, { "DODGE", "PARRY", "BLOCK" }, { "DEF" } },
  caps = { DEF = DEFENSE }, conflicts = "Wowhead puts Defense to 440 second" }, "IV")
for _, spec in ipairs({ "Arms", "Fury", "Protection" }) do
  add("WARRIOR", spec, "leveling", {
    priority = { { "WDPS" }, { "STR", "AP" }, { "STA" }, { "AGI" }, { "ARMOR" } },
    weapon = spec == "Arms" and { prefer = "2h", speed = "slow" } or nil,
    conflicts = "wow.gg and ForeverDB rank Hit near the top" }, "WTLVL")
end

---------------------------------------------------------------------------
-- Paladin
---------------------------------------------------------------------------
add("PALADIN", "Holy", "endgame", { caster = true,
  priority = { { "HEAL", "SP" }, { "INT" }, { "SPI" }, { "MP5" }, { "CRIT" } },
  conflicts = "Wowhead: Healing Power > Intellect > Crit > Spirit" }, "IV")
add("PALADIN", "Holy", "leveling", { caster = true,
  priority = { { "HEAL" }, { "INT" }, { "MP5" }, { "SPI" }, { "STA" }, { "CRIT" } } }, "FDB")
add("PALADIN", "Protection", "endgame", {
  priority = { { "STA" }, { "DEF" }, { "SP" }, { "INT" }, { "STR" } },
  caps = { DEF = DEFENSE }, conflicts = "Wowhead's balanced list puts Spell Power second" }, "IV")
add("PALADIN", "Protection", "leveling", {
  priority = { { "SP" }, { "STA" }, { "INT" }, { "STR" }, { "ARMOR" } },
  conflicts = "ForeverDB puts Defense first" }, "WTLVL")
add("PALADIN", "Retribution", "endgame", {
  priority = { { "WDPS" }, { "HIT" }, { "EXP" }, { "SP" }, { "STR" } },
  caps = { HIT = MELEE_HIT_IV, EXP = EXPERTISE }, weapon = { prefer = "2h" },
  conflicts = "Holy Shock builds rank Spell Power above Expertise and want a faster two-hander" }, "IV")
add("PALADIN", "Retribution", "leveling", {
  priority = { { "STR", "AP" }, { "STA" }, { "SP" }, { "INT" }, { "ARMOR" } }, weapon = { prefer = "2h" },
  conflicts = "wow.gg and ForeverDB put weapon damage first" }, "WTLVL")

---------------------------------------------------------------------------
-- Hunter: the ranged weapon is the main slot; a melee weapon is a stat
-- stick (Warcraft Tavern), except for Survival's melee.
---------------------------------------------------------------------------
local HUNTER_HIT = { text = "Hit: 8% vs raid bosses (Icy Veins); 9% at 300 weapon skill (Warcraft Tavern, Wowhead)" }
for _, spec in ipairs({ "Beast Mastery", "Marksmanship", "Survival" }) do
  add("HUNTER", spec, "endgame", {
    priority = { { "WDPS" }, { "HIT" }, { "CRIT" }, { "AGI" }, { "AP", "RAP" } }, caps = { HIT = HUNTER_HIT },
    weaponSlots = spec ~= "Survival" and { [18] = true } or nil,
    conflicts = "Wowhead: Hit > Agility > Crit > Intellect" }, "IV")
end
for _, spec in ipairs({ "Beast Mastery", "Marksmanship" }) do
  add("HUNTER", spec, "leveling", {
    priority = { { "AGI" }, { "AP", "RAP" }, { "CRIT" }, { "INT" }, { "STA", "SPI" }, { "STR" }, { "ARMOR" } },
    notes = { "Careful Aim turns Intellect into Attack Power" } }, "WTLVL")
end
add("HUNTER", "Survival", "leveling", {
  priority = { { "AGI" }, { "AP", "RAP" }, { "CRIT" }, { "STR" }, { "INT" }, { "STA", "SPI" }, { "ARMOR" } } }, "WTLVL")

---------------------------------------------------------------------------
-- Rogue
---------------------------------------------------------------------------
local ROGUE_HIT = { text = "Hit: 8% for abilities, 17% for poisons, 27% for dual-wield auto attacks (Icy Veins, Wowhead)" }
add("ROGUE", "Assassination", "endgame", {
  priority = { { "EXP" }, { "HIT" }, { "AGI" }, { "WDPS" }, { "CRIT" } }, caps = { HIT = ROGUE_HIT, EXP = EXPERTISE },
  weapon = { subtype = "Daggers" }, conflicts = "Wowhead: Hit > Expertise > weapon skill > Agility" }, "IV")
add("ROGUE", "Combat", "endgame", {
  priority = { { "EXP" }, { "HIT" }, { "AGI" }, { "WDPS" }, { "CRIT" } }, caps = { HIT = ROGUE_HIT, EXP = EXPERTISE },
  conflicts = "Wowhead: Hit > Expertise > weapon skill > Agility" }, "IV")
add("ROGUE", "Subtlety", "endgame", {
  priority = { { "WDPS" }, { "EXP" }, { "HIT" }, { "AGI" }, { "AP" }, { "CRIT" }, { "HASTE" }, { "STR" }, { "STA" } },
  caps = { HIT = ROGUE_HIT, EXP = EXPERTISE }, conflicts = "Wowhead: Hit > Expertise > weapon skill > Agility" }, "IV")
for _, spec in ipairs({ "Assassination", "Combat", "Subtlety" }) do
  add("ROGUE", spec, "leveling", {
    priority = { { "CRIT" }, { "AGI" }, { "AP" }, { "STR" }, { "STA" }, { "ARMOR" } },
    weapon = spec == "Assassination" and { subtype = "Daggers" } or nil,
    conflicts = "wow.gg and ForeverDB put weapon damage or Hit first" }, "WTLVL")
end

---------------------------------------------------------------------------
-- PvP: only ForeverDB's low-level lists exist (no level-60 PvP guidance
-- for any class). They're listed without a stated order, so GearSense
-- treats them as unordered: proven upgrades only, otherwise a trade-off.
---------------------------------------------------------------------------
for spec, list in pairs({
  ["WARRIOR:Arms"] = { "WDPS", "STR", "STA", "HIT", "CRIT", "AGI", "ARMOR" },
  ["WARRIOR:Fury"] = { "STR", "STA", "HIT", "CRIT", "WDPS", "AGI", "ARMOR" },
  ["WARRIOR:Protection"] = { "STA", "ARMOR", "STR", "DODGE", "PARRY", "BLOCK", "AGI", "HIT" },
  ["PALADIN:Holy"] = { "STA", "HEAL", "INT", "MP5", "SPI", "CRIT" },
  ["PALADIN:Protection"] = { "STA", "ARMOR", "DEF", "STR", "HIT", "INT" },
  ["PALADIN:Retribution"] = { "WDPS", "STR", "STA", "HIT", "CRIT", "AGI", "INT" },
  ["HUNTER:Beast Mastery"] = { "AGI", "STA", "HIT", "CRIT", "RAP", "INT" },
  ["HUNTER:Marksmanship"] = { "AGI", "STA", "CRIT", "HIT", "RAP", "INT" },
  ["HUNTER:Survival"] = { "AGI", "STA", "HIT", "CRIT", "AP", "DODGE", "PARRY" },
  ["ROGUE:Assassination"] = { "AGI", "STA", "CRIT", "HIT", "AP", "STR" },
  ["ROGUE:Combat"] = { "AGI", "STA", "HIT", "CRIT", "AP", "STR" },
  ["ROGUE:Subtlety"] = { "AGI", "STA", "CRIT", "HIT", "AP", "STR" },
}) do
  local class, name = spec:match("^(%u+):(.+)$")
  add(class, name, "pvp", { priority = { list }, ordered = false, confidence = "beta-provisional" }, "FDBPVP")
end

---------------------------------------------------------------------------
G.profileList = P
function G:LoadProfiles()
  for _, e in ipairs(P) do G:Register(e[1], e[2], e[3], e[4]) end
  local flat = {}
  for _, e in ipairs(P) do
    table.insert(flat, { name = e[1] .. " " .. e[2] .. " " .. e[3], priority = e[4].priority, ordered = e[4].ordered,
      sources = e[4].sourceLine, conflicts = e[4].conflicts })
  end
  SC:RegisterData("gearprofiles", { version = "2026-11-02", source = "Forever beta guides: docs/research/GEAR_*.md",
    confidence = "reference", affects = { "Gear Lens", "Gold Desk", "Pathfinder", "Combat" }, tests = { "gearsense.py" } }, flat)
end
G:LoadProfiles()
