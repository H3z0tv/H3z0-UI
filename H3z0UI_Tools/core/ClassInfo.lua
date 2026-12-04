-- Who the character is and what they can actually do: one service every
-- module asks, built on the class data pack (Data/Classes.lua), the class
-- pack's Forever spell data, the spellbook scan (Training.lua) and the
-- detected spec (Combat.lua). Nothing here is tied to one class or to
-- anyone's personal plan.
--
-- Ability state, everywhere in Stormcall:
--   "known"    in your spellbook (or reported learned by your trainer)
--   "later"    your class learns it at a higher level
--   "trainable" your level allows it but you haven't learned it
--   "talent"   needs a talent you may not have
--   "pet"      needs a pet (e.g. a Felhunter)
--   "none"     your class doesn't have it

local SC = H3z0UI_SB
local U = SC.U
local CI = {}
SC.ClassInfo = CI

function CI:Data(class)
  local all = SC:Data("classes") or {}
  return all[class or (SC.player and SC.player.class)]
end

-- The level your class learns a spell: the class pack's Forever data
-- first (published), then the reference table.
function CI:LearnLevel(name, refLevel)
  local pack = SC.classPack
  for _, e in ipairs((pack and pack.spells) or {}) do
    if e.name == name then return e.level, "published", e end
  end
  return refLevel, "reference"
end

function CI:Knows(name)
  if SC.Training and SC.Training.KnownRank and SC.Training:KnownRank(name) ~= nil then return true end
  return false
end

-- For another class than yours, the state is "reference" (its level).
function CI:AbilityState(a, class)
  if not a then return "none" end
  if class and SC.player and class ~= SC.player.class then return "reference", a.level, "reference" end
  if CI:Knows(a.spell) then return "known" end
  if a.pet then return "pet" end
  local lvl, conf, e = CI:LearnLevel(a.spell, a.level)
  if a.talent or (e and e.talent) then return "talent", lvl, conf end
  if lvl and UnitLevel("player") < lvl then return "later", lvl, conf end
  return "trainable", lvl, conf
end

-- Can you remove an effect of this dispel type, in this direction?
-- direction: "offensive" (enemy buffs) or "friendly" (ally debuffs).
-- Returns the best ability (or nil), its state, and every option.
local stateRank = { known = 1, pet = 2, trainable = 3, talent = 4, later = 5, reference = 6 }
function CI:Remover(direction, dtype, class)
  local d = CI:Data(class)
  local list = d and d.dispels and d.dispels[direction] and d.dispels[direction][dtype]
  if not list or #list == 0 then return nil, "none", {} end
  local best, bestState, opts = nil, nil, {}
  for _, a in ipairs(list) do
    local st, lvl = CI:AbilityState(a, class)
    table.insert(opts, { spell = a.spell, state = st, level = lvl, pet = a.pet, note = a.note })
    if not bestState or stateRank[st] < stateRank[bestState] then best, bestState = a, st end
  end
  return best, bestState, opts
end

function CI:Interrupts(class)
  local d = CI:Data(class)
  local out = {}
  for _, a in ipairs((d and d.interrupts) or {}) do
    local st, lvl, conf = CI:AbilityState(a, class)
    table.insert(out, { spell = a.spell, kind = a.kind, state = st, level = lvl, confidence = conf, note = a.note, pet = a.pet })
  end
  return out
end

-- Role from your current spec; your override wins. Feral can tank.
function CI:Role()
  local o = SC.cdb and SC.cdb.roleOverride
  if o then return o, "manual" end
  local d = CI:Data()
  local spec = SC.Combat and SC.Combat:Spec()
  local s = d and spec and d.specs[spec]
  if s then return s.role, "spec" end
  return nil, "unknown"
end

CI.roles = { tank = "Tank", healer = "Healer", melee = "Melee damage", ranged = "Ranged damage", caster = "Caster damage" }
function CI:SetRole(role)
  if role ~= nil and not CI.roles[role] then return false end
  SC.cdb.roleOverride = role
  SC:Fire("SC_ROLE_CHANGED", CI:Role())
  return true
end

-- Is this class/race/faction combination in the data? true, false, or
-- nil when the data doesn't know the race at all (a new Forever race):
-- nothing is ever switched off because of this, it's information only.
function CI:RaceAllowed(class, race, faction)
  local d = CI:Data(class)
  if not d then return nil end
  for _, r in ipairs((d.races and d.races[faction]) or {}) do if r == race then return true end end
  for _, c in pairs(SC:Data("classes") or {}) do
    for _, list in pairs(c.races or {}) do for _, r in ipairs(list) do if r == race then return false end end end
  end
  return nil
end

function CI:Armor(class, level)
  local d = CI:Data(class)
  local best, at = nil, -1
  for lvl, kind in pairs((d and d.armor) or {}) do
    if lvl <= (level or UnitLevel("player")) and lvl > at then best, at = kind, lvl end
  end
  return best
end

-- Everything in one table, for the probe, modules and tests.
function CI:Me()
  local p = SC.player or {}
  local spec, how
  if SC.Combat then
    spec = SC.Combat:Spec()
    local manual = SC.cdb.specByGroup and SC.cdb.specByGroup[SC.Combat:ActiveGroup()]
    if manual then how = "manual" else local _, h = SC.Combat:Detect(); how = SC.Combat:Detect() and "detected" or (h or "assumed") end
  end
  local role, roleHow = CI:Role()
  return { class = p.class, race = p.race, faction = p.faction, level = UnitLevel("player"), spec = spec, specSource = how,
    role = role, roleSource = roleHow, armor = CI:Armor(p.class) }
end

SC:RegisterSlash("role", "set your role: tank, healer, melee, ranged, caster, or auto", function(arg)
  arg = (arg or ""):lower()
  if arg == "auto" or arg == "" then CI:SetRole(nil) elseif not CI:SetRole(arg) then SC:Print("Roles: tank, healer, melee, ranged, caster, auto.") return end
  local r, how = CI:Role()
  SC:Print("Role: " .. tostring(CI.roles[r] or "unknown") .. (how == "manual" and " (your choice)" or " (from your spec)") .. ".")
end)
