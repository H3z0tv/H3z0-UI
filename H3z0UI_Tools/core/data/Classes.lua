-- Class and specialization reference: roles, races, armor, interrupts,
-- dispels, defensives and crowd control for all nine classes.
-- This is DATA ONLY; ClassInfo.lua reads it. Patch-sensitive.
--
-- Races: Forever's race/class combinations, from talentsforever.com's
-- data export (CC BY 4.0, 30 Oct 2026), matching Warcraft Tavern's Forever
-- races guide and Blizzard's Skyborne article. Source file:
-- tools/data/sources/races/RACES.txt. Published, not live-verified.
-- Everything else: Classic-era reference unless a class pack's Forever spell
-- data (forevercalc, CC BY 4.0) lists the spell, in which case ClassInfo
-- takes the level from there and marks it "published". Nothing here is
-- live-verified yet.
--
-- Fields:
--   races      = { Horde = {...}, Alliance = {...} } (client race tokens)
--   armor      = { [level] = best armor type from that level }
--   specs      = { name = { role = "tank"|"healer"|"melee"|"ranged"|"caster", roles = { extra roles },
--                           tree = talent tree name when it differs from the spec name } }
--   interrupts = { { spell, level, talent?, pet?, kind = "interrupt"|"stun"|"silence", note } }
--   dispels    = { offensive = { [type] = { { spell, level, talent?, pet? } } },
--                  friendly  = { [type] = { ... } } }
--     types: Magic, Curse, Poison, Disease, Enrage (Enrage = soothe/tranquilize effects)
--   defensives, cc = spell names (shown only if you know them)

local SC = H3z0UI_SB

local H, A = "Horde", "Alliance"
-- Skyborne is new in Forever, on both factions (Windshaper for the Horde,
-- High Order for the Alliance). No source gives its client race token yet;
-- "Skyborne" is a guess to confirm in game with UnitRace("player").
local SKY = "Skyborne"

local classes = {
  WARRIOR = {
    races = { [H] = { "Orc", "Scourge", "Tauren", "Troll", SKY }, [A] = { "Human", "Dwarf", "NightElf", "Gnome", SKY } },
    resource = "Rage", armor = { [1] = "Mail", [40] = "Plate" },
    specs = { Arms = { role = "melee" }, Fury = { role = "melee" }, Protection = { role = "tank" } },
    interrupts = {
      { spell = "Shield Bash", level = 12, kind = "interrupt", note = "Needs a shield; Battle or Defensive Stance." },
      { spell = "Pummel", level = 38, kind = "interrupt", note = "Berserker Stance." },
    },
    dispels = { offensive = { Magic = { { spell = "Shield Slam", level = 40, talent = true, note = "Protection capstone; may remove one Magic effect (Forever talent text)." } } }, friendly = {} },
    defensives = { "Shield Wall", "Last Stand", "Shield Block", "Retaliation", "Berserker Rage" },
    cc = { "Hamstring", "Intimidating Shout", "Concussion Blow", "Piercing Howl" },
  },
  PALADIN = {
    races = { [H] = { "Scourge" }, [A] = { "Human", "Dwarf" } },
    resource = "Mana", armor = { [1] = "Mail", [40] = "Plate" },
    specs = { Holy = { role = "healer" }, Protection = { role = "tank" }, Retribution = { role = "melee" } },
    interrupts = { { spell = "Hammer of Justice", level = 8, kind = "stun", note = "A stun: stops the cast." } },
    dispels = { offensive = {}, friendly = {
      Poison = { { spell = "Purify", level = 8 }, { spell = "Cleanse", level = 42 } },
      Disease = { { spell = "Purify", level = 8 }, { spell = "Cleanse", level = 42 } },
      Magic = { { spell = "Cleanse", level = 42 } },
    } },
    defensives = { "Divine Protection", "Divine Shield", "Blessing of Protection", "Lay on Hands", "Blessing of Freedom" },
    cc = { "Hammer of Justice", "Repentance", "Turn Undead" },
  },
  HUNTER = {
    races = { [H] = { "Orc", "Tauren", "Troll", SKY }, [A] = { "Human", "Dwarf", "NightElf", SKY } },
    resource = "Mana", armor = { [1] = "Leather", [40] = "Mail" },
    specs = { ["Beast Mastery"] = { role = "ranged" }, Marksmanship = { role = "ranged" }, Survival = { role = "ranged" } },
    interrupts = { { spell = "Scatter Shot", level = 30, talent = true, kind = "stun", note = "Marksmanship talent; disorients." } },
    dispels = { offensive = { Enrage = { { spell = "Tranquilizing Shot", level = 60, note = "Removes frenzy effects." } } }, friendly = {} },
    defensives = { "Feign Death", "Deterrence", "Disengage", "Aspect of the Monkey" },
    cc = { "Freezing Trap", "Scare Beast", "Concussive Shot", "Wing Clip", "Scatter Shot" },
  },
  ROGUE = {
    races = { [H] = { "Orc", "Scourge", "Troll", SKY }, [A] = { "Human", "Dwarf", "NightElf", "Gnome", SKY } },
    resource = "Energy", armor = { [1] = "Leather" },
    specs = { Assassination = { role = "melee" }, Combat = { role = "melee" }, Subtlety = { role = "melee" } },
    interrupts = { { spell = "Kick", level = 12, kind = "interrupt" }, { spell = "Kidney Shot", level = 30, kind = "stun" } },
    dispels = { offensive = {}, friendly = {} },
    defensives = { "Evasion", "Vanish", "Sprint" },
    cc = { "Sap", "Gouge", "Blind", "Cheap Shot", "Kidney Shot" },
  },
  PRIEST = {
    races = { [H] = { "Scourge", "Troll" }, [A] = { "Human", "Dwarf", "NightElf", "Gnome" } },
    resource = "Mana", armor = { [1] = "Cloth" },
    specs = { Discipline = { role = "healer" }, Holy = { role = "healer" }, Shadow = { role = "caster" } },
    interrupts = { { spell = "Silence", level = 30, talent = true, kind = "silence", note = "Shadow talent." } },
    dispels = {
      offensive = { Magic = { { spell = "Dispel Magic", level = 18 } } },
      friendly = {
        Magic = { { spell = "Dispel Magic", level = 18 } },
        Disease = { { spell = "Cure Disease", level = 14 }, { spell = "Abolish Disease", level = 32 } },
      },
    },
    defensives = { "Power Word: Shield", "Fade", "Psychic Scream", "Desperate Prayer", "Fear Ward" },
    cc = { "Psychic Scream", "Mind Control", "Shackle Undead", "Mind Soothe" },
  },
  SHAMAN = {
    races = { [H] = { "Orc", "Tauren", "Troll", SKY }, [A] = { "Dwarf" } },
    resource = "Mana", armor = { [1] = "Leather", [40] = "Mail" },
    specs = { Elemental = { role = "caster" }, Enhancement = { role = "melee" }, Restoration = { role = "healer" } },
    interrupts = { { spell = "Earth Shock", level = 4, kind = "interrupt", note = "Shares the Shock cooldown." } },
    dispels = {
      offensive = { Magic = { { spell = "Purge", level = 12 } } },
      friendly = {
        Poison = { { spell = "Cure Poison", level = 16 }, { spell = "Poison Cleansing Totem", level = 22 } },
        Disease = { { spell = "Cure Disease", level = 22 }, { spell = "Disease Cleansing Totem", level = 38 } },
      },
    },
    defensives = { "Grounding Totem", "Tremor Totem", "Stoneclaw Totem", "Earthbind Totem", "Healing Wave" },
    cc = { "Frost Shock", "Earthbind Totem" },
  },
  MAGE = {
    races = { [H] = { "Orc", "Scourge", "Troll" }, [A] = { "Human", "Gnome", SKY } },
    resource = "Mana", armor = { [1] = "Cloth" },
    specs = { Arcane = { role = "caster" }, Fire = { role = "caster" }, Frost = { role = "caster" } },
    interrupts = { { spell = "Counterspell", level = 24, kind = "interrupt", note = "Also locks the school for a few seconds." } },
    dispels = { offensive = {}, friendly = { Curse = { { spell = "Remove Lesser Curse", level = 18 } } } },
    defensives = { "Ice Block", "Ice Barrier", "Mana Shield", "Blink", "Frost Nova" },
    cc = { "Polymorph", "Frost Nova", "Cone of Cold", "Counterspell" },
  },
  WARLOCK = {
    races = { [H] = { "Orc", "Scourge", "Troll" }, [A] = { "Human", "Gnome" } },
    resource = "Mana", armor = { [1] = "Cloth" },
    specs = { Affliction = { role = "caster" }, Demonology = { role = "caster" }, Destruction = { role = "caster" } },
    interrupts = { { spell = "Spell Lock", level = 30, pet = "Felhunter", kind = "interrupt", note = "Felhunter ability." } },
    dispels = {
      offensive = { Magic = { { spell = "Devour Magic", level = 30, pet = "Felhunter" } } },
      friendly = { Magic = { { spell = "Devour Magic", level = 30, pet = "Felhunter" } } },
    },
    defensives = { "Shadow Ward", "Death Coil", "Fear", "Howl of Terror", "Create Soulstone" },
    cc = { "Fear", "Howl of Terror", "Banish", "Death Coil", "Seduction", "Curse of Exhaustion" },
  },
  DRUID = {
    races = { [H] = { "Tauren", SKY }, [A] = { "NightElf", SKY } },
    resource = "Mana", armor = { [1] = "Leather" },
    specs = { Balance = { role = "caster" }, Feral = { role = "melee", roles = { "tank" }, tree = "Feral Combat" }, Restoration = { role = "healer" } },
    interrupts = { { spell = "Bash", level = 14, kind = "stun", note = "Bear Form." }, { spell = "Feral Charge", level = 20, talent = true, kind = "interrupt", note = "Feral talent, Bear Form." } },
    dispels = {
      offensive = { Enrage = { { spell = "Soothe Animal", level = 22, note = "Beasts only; calms rather than removes." } } },
      friendly = {
        Curse = { { spell = "Remove Curse", level = 24 } },
        Poison = { { spell = "Cure Poison", level = 14 }, { spell = "Abolish Poison", level = 26 } },
      },
    },
    defensives = { "Barkskin", "Frenzied Regeneration", "Dash", "Travel Form" },
    cc = { "Entangling Roots", "Hibernate", "Bash" },
  },
}

SC:RegisterData("classes", {
  version = "2026-11-02", source = "Races: talentsforever.com data export (CC BY 4.0). Abilities: Classic-era reference, levels replaced by Forever spell data",
  confidence = "reference", affects = { "Combat", "Training", "Auras", "Gear Lens", "Plates", "PvP", "Encounters", "Pathfinder" },
  tests = { "classes.py", "foundation.py" },
}, classes)
