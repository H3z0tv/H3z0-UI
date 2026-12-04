-- Character roles: what each character is for, as the Account tab shows it and Market's Send to alts reads it.
--
-- Two sources, kept apart:
--   DETECTED  a profession the character has learned (Ledger records them: c.professions). Read-only.
--   MANUAL    a role the player assigned (c.roles[id] = true). Works before the profession is trained.
-- A character can have any number of both.
--
-- Storage (compatible with every earlier version, no migration step): c.roles stays one table of
-- id -> true. The ids that existed before keep their keys (bank, auction, crafter, gatherer) and the three
-- old profession roles keep theirs as an alias: assigning Enchanting writes BOTH "enchanting" and the old
-- "enchanter" key (Tailoring: "tailor", Alchemy: "alchemist"), clearing removes both, and either key is read
-- as the assignment. So a build from before this one still sees every role that was set.
--
-- Send to alts (Market) uses Roles:Rank, documented there.

local SC = H3z0UI_SB

local R = {}
SC.Roles = R

-- id, label, profession name as the game's skill list spells it.
R.professions = {
  { "alchemy", "Alchemy", "Alchemy" }, { "blacksmithing", "Blacksmithing", "Blacksmithing" },
  { "enchanting", "Enchanting", "Enchanting" }, { "engineering", "Engineering", "Engineering" },
  { "herbalism", "Herbalism", "Herbalism" }, { "leatherworking", "Leatherworking", "Leatherworking" },
  { "mining", "Mining", "Mining" }, { "skinning", "Skinning", "Skinning" }, { "tailoring", "Tailoring", "Tailoring" },
  { "cooking", "Cooking", "Cooking" }, { "firstaid", "First Aid", "First Aid" }, { "fishing", "Fishing", "Fishing" },
}
-- Not in the list: Jewelcrafting, Inscription, Archaeology. Forever is a Classic-era client and none of them exists
-- there (the skill list scan, the profession data and the planner cover exactly these twelve).
R.general = {
  { "bank", "Bank alt" }, { "auction", "Auctions" }, { "crafter", "Crafter" }, { "gatherer", "Gatherer" },
}
-- Old key -> new id (and back, for writing).
R.legacy = { enchanter = "enchanting", tailor = "tailoring", alchemist = "alchemy" }
R.legacyKey = { enchanting = "enchanter", tailoring = "tailor", alchemy = "alchemist" }

R.label, R.profName, R.byProfName, R.isProfession, R.ids = {}, {}, {}, {}, {}
for _, p in ipairs(R.professions) do
  R.label[p[1]] = p[2]; R.profName[p[1]] = p[3]; R.byProfName[p[3]] = p[1]; R.isProfession[p[1]] = true
  table.insert(R.ids, p[1])
end
for _, g in ipairs(R.general) do R.label[g[1]] = g[2]; table.insert(R.ids, g[1]) end

-- Any id or old key -> the current id (nil when unknown).
function R:Id(key)
  key = R.legacy[key] or key
  return R.label[key] and key or nil
end

local function store(c) return type(c) == "table" and type(c.roles) == "table" and c.roles or nil end

function R:Manual(c, id)
  local s = store(c); id = R:Id(id)
  if not s or not id then return false end
  return (s[id] or s[R.legacyKey[id] or ""]) and true or false
end

function R:Detected(c, id)
  id = R:Id(id)
  local name = id and R.profName[id]
  if not name or type(c) ~= "table" then return false end
  for _, pr in ipairs(c.professions or {}) do if pr.name == name then return true, pr.skill or 0 end end
  return false
end

-- Assigned by the player, or (for a profession) learned.
function R:Has(c, id) return R:Manual(c, id) or (R:Detected(c, id)) and true or false end

function R:Set(c, id, on)
  id = R:Id(id)
  if not id or type(c) ~= "table" then return false end
  c.roles = type(c.roles) == "table" and c.roles or {}
  local v = on and true or nil
  c.roles[id] = v
  local old = R.legacyKey[id]
  if old then c.roles[old] = v end
  return true
end

function R:Toggle(c, id)
  id = R:Id(id)
  if not id then return false end
  R:Set(c, id, not R:Manual(c, id))
  return R:Manual(c, id)
end

-- The assigned roles, in list order (professions, then general) with old keys folded in.
function R:ManualList(c)
  local out = {}
  for _, id in ipairs(R.ids) do if R:Manual(c, id) then table.insert(out, id) end end
  return out
end

function R:ManualProfessions(c)
  local out = {}
  for _, p in ipairs(R.professions) do if R:Manual(c, p[1]) then table.insert(out, p[1]) end end
  return out
end

-- Profession NAMES this character counts for, assigned or detected.
function R:ProfessionNames(c)
  local out = {}
  for _, p in ipairs(R.professions) do if R:Has(c, p[1]) then table.insert(out, p[3]) end end
  return out
end

-- How well a character fits a profession for Send to alts: tier, skill (nil when it has no such role).
--   1  assigned by the player: the player's choice wins over what is detected
--   2  detected on a character that has no assigned profession at all (nobody said it is for something else)
--   3  detected on a character the player assigned other professions: a fallback only
-- Skill is the detected skill (0 when not trained yet). Lower tier first, then higher skill.
function R:Rank(c, id)
  id = R:Id(id)
  if not id or not R.isProfession[id] then return nil end
  local det, skill = R:Detected(c, id)
  if R:Manual(c, id) then return 1, det and skill or 0 end
  if det then return (#R:ManualProfessions(c) == 0) and 2 or 3, skill end
  return nil
end
