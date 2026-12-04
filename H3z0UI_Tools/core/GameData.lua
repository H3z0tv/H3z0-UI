-- Game data packs: everything patch-sensitive (classes, spells, talents,
-- quests, dungeons, auras, gear weights) registers here with its version,
-- source and confidence, so /h3z0ui probe can show what's loaded and
-- tools/patch_update.py can compare packs between versions.
--
-- SC:RegisterData(id, meta, data)
--   meta = { version = "YYYY-MM-DD" or build, source = "...", build = "1.60.1.70532",
--            confidence = "verified"|"published"|"reference"|"unverified",
--            affects = { "Combat", "GearSense", ... },   -- modules that read it
--            tests = { "classes.py", ... } }            -- suites that cover it
-- Packs never fetch anything: all data ships inside the addon.

local SC = H3z0UI_SB
SC.GameData = { packs = {}, order = {} }

SC.confidence = {
  verified = "Checked on the live client",
  published = "From published Forever data, not yet checked in game",
  reference = "Classic-era reference, may differ on Forever",
  unverified = "Unverified",
}

function SC:RegisterData(id, meta, data)
  meta = type(meta) == "table" and meta or {}
  if not SC.GameData.packs[id] then table.insert(SC.GameData.order, id) end
  SC.GameData.packs[id] = { id = id, meta = meta, data = data }
  return data
end

function SC:Data(id)
  local p = SC.GameData.packs[id]
  return p and p.data
end

function SC:DataMeta(id)
  local p = SC.GameData.packs[id]
  return p and p.meta
end
