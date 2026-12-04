-- Stormcall GearSense: is this item better for *your* build, and why?
--
-- Players read a plain conclusion first ("Likely better", "Trade-off",
-- "Depends on its effect"); how it was reached comes second:
--   1. Ranked stats improve / decrease (dominance): every stat your guide
--      ranks is equal or better (worse). Still only "Likely": weapon speed,
--      effects, talents, sets and unranked stats aren't counted.
--   2. Higher-ranked stats improve / decrease (the guide's order, no
--      numbers): "Possibly better/worse", only when the bulk of the stat
--      points agree; otherwise "Trade-off".
--   3. Published weights: a percentage. No Forever profile has any yet.
-- Something GearSense can't value (an Equip/Use effect, a set, weapon
-- speed for a spec that cares) is a caution: an item effect turns the
-- verdict into "Depends on its effect", and any caution stops Market,
-- Journey and Combat from recommending the item.
-- Anything a profile doesn't cover is "not enough data", never a guess.
--
-- Profiles (Profiles.lua) are data: per class, spec and context (leveling,
-- endgame, pvp), each with its sources. Patch-sensitive; registered as the
-- "gearprofiles" data pack.

local SC = H3z0UI_SB
local U = SC.U
local G = SC.GearSense

G.profiles = G.profiles or {}     -- [CLASS][spec][context] = profile

-- Stat names shown to players. Ratings say "rating": the value is the
-- number the client's item stat API reports, which isn't the percentage a
-- tooltip may show ("Improves your chance to hit by 1.0%"). How rating
-- converts to percent on Forever isn't verified, so GearSense never
-- converts it.
G.statLabel = {
  ITEM_MOD_STRENGTH_SHORT = "Strength", ITEM_MOD_AGILITY_SHORT = "Agility", ITEM_MOD_STAMINA_SHORT = "Stamina",
  ITEM_MOD_INTELLECT_SHORT = "Intellect", ITEM_MOD_SPIRIT_SHORT = "Spirit", ITEM_MOD_ATTACK_POWER_SHORT = "Attack Power",
  ITEM_MOD_RANGED_ATTACK_POWER_SHORT = "Ranged Attack Power", ITEM_MOD_SPELL_POWER_SHORT = "Spell Power",
  ITEM_MOD_SPELL_DAMAGE_DONE_SHORT = "Spell Damage", ITEM_MOD_SPELL_HEALING_DONE_SHORT = "Healing",
  ITEM_MOD_CRIT_RATING_SHORT = "Crit rating", ITEM_MOD_HIT_RATING_SHORT = "Hit rating", ITEM_MOD_SPELL_CRIT_RATING_SHORT = "Spell crit rating",
  ITEM_MOD_SPELL_HIT_RATING_SHORT = "Spell hit rating", ITEM_MOD_MANA_REGENERATION_SHORT = "Mana per 5 sec", ITEM_MOD_POWER_REGEN0_SHORT = "Mana per 5 sec",
  ITEM_MOD_DEFENSE_SKILL_RATING_SHORT = "Defense rating", ITEM_MOD_DODGE_RATING_SHORT = "Dodge rating", ITEM_MOD_PARRY_RATING_SHORT = "Parry rating",
  ITEM_MOD_BLOCK_RATING_SHORT = "Block rating", ITEM_MOD_BLOCK_VALUE_SHORT = "Block value", RESISTANCE0_NAME = "Armor",
  ITEM_MOD_DAMAGE_PER_SECOND_SHORT = "Weapon DPS",
}
-- Resistances make an item situational, not better.
G.resist = { RESISTANCE1_NAME = "Holy", RESISTANCE2_NAME = "Fire", RESISTANCE3_NAME = "Nature", RESISTANCE4_NAME = "Frost", RESISTANCE5_NAME = "Shadow", RESISTANCE6_NAME = "Arcane" }
-- Stats that help keep mana up (for "more damage, less sustain" notes).
G.sustain = { ITEM_MOD_INTELLECT_SHORT = true, ITEM_MOD_SPIRIT_SHORT = true, ITEM_MOD_MANA_REGENERATION_SHORT = true, ITEM_MOD_POWER_REGEN0_SHORT = true }

G.slotFor = SC.Gear.slotFor
G.pairs = { [11] = 12, [13] = 14 }   -- rings and trinkets: compare with the weaker of the two

-- Profiles name stats by token; a token covers every client key that means
-- it (the client splits spell power, crit and hit by type). Which keys the
-- Forever client actually uses is a live-client check: /h3z0ui gear probe.
G.tokens = {
  STR = { "ITEM_MOD_STRENGTH_SHORT" }, AGI = { "ITEM_MOD_AGILITY_SHORT" }, STA = { "ITEM_MOD_STAMINA_SHORT" },
  INT = { "ITEM_MOD_INTELLECT_SHORT" }, SPI = { "ITEM_MOD_SPIRIT_SHORT" },
  AP = { "ITEM_MOD_ATTACK_POWER_SHORT" }, RAP = { "ITEM_MOD_RANGED_ATTACK_POWER_SHORT" },
  SP = { "ITEM_MOD_SPELL_POWER_SHORT", "ITEM_MOD_SPELL_DAMAGE_DONE_SHORT" },
  HEAL = { "ITEM_MOD_SPELL_HEALING_DONE_SHORT" },
  CRIT = { "ITEM_MOD_CRIT_RATING_SHORT", "ITEM_MOD_SPELL_CRIT_RATING_SHORT" },
  HIT = { "ITEM_MOD_HIT_RATING_SHORT", "ITEM_MOD_SPELL_HIT_RATING_SHORT" },
  HASTE = { "ITEM_MOD_HASTE_RATING_SHORT" }, EXP = { "ITEM_MOD_EXPERTISE_RATING_SHORT" },
  MP5 = { "ITEM_MOD_MANA_REGENERATION_SHORT", "ITEM_MOD_POWER_REGEN0_SHORT" },
  PIERCE = { "ITEM_MOD_SPELL_PENETRATION_SHORT" },
  DEF = { "ITEM_MOD_DEFENSE_SKILL_RATING_SHORT" }, DODGE = { "ITEM_MOD_DODGE_RATING_SHORT" }, PARRY = { "ITEM_MOD_PARRY_RATING_SHORT" },
  BLOCK = { "ITEM_MOD_BLOCK_RATING_SHORT" }, BLOCKV = { "ITEM_MOD_BLOCK_VALUE_SHORT" }, ARMOR = { "RESISTANCE0_NAME" },
  WDPS = { "ITEM_MOD_DAMAGE_PER_SECOND_SHORT" }, FAP = { "ITEM_MOD_FERAL_ATTACK_POWER_SHORT" },
}
-- School spell damage counts with Spell Power for the schools a profile
-- names (Icy Veins: 1:1 for that school's spells).
G.schoolKey = function(school) return "ITEM_MOD_" .. school .. "_DAMAGE_DONE_SHORT" end
-- Short names for the guide's stat order ("Spell Power > Hit > Haste").
G.tokenShort = {
  STR = "Strength", AGI = "Agility", STA = "Stamina", INT = "Intellect", SPI = "Spirit", AP = "Attack Power", RAP = "Ranged Attack Power",
  SP = "Spell Power", HEAL = "Healing Power", CRIT = "Crit", HIT = "Hit", HASTE = "Haste", EXP = "Expertise", MP5 = "MP5",
  PIERCE = "Spell Pierce", DEF = "Defense", DODGE = "Dodge", PARRY = "Parry", BLOCK = "Block", BLOCKV = "Block Value", ARMOR = "Armor",
  WDPS = "Weapon DPS", FAP = "Attack Power in forms",
}
-- Names for amounts (the comparison table): ratings say so.
G.tokenLabel = {}
for k, v in pairs(G.tokenShort) do G.tokenLabel[k] = v end
G.ratingToken = { CRIT = true, HIT = true, HASTE = true, EXP = true, DEF = true, DODGE = true, PARRY = true, BLOCK = true }
for k in pairs(G.ratingToken) do G.tokenLabel[k] = G.tokenShort[k] .. " rating" end
G.tokenLabel.MP5, G.tokenLabel.BLOCKV, G.tokenLabel.PIERCE = "Mana per 5 sec", "Block value", "Spell penetration"
-- A stat amount as shown: whole numbers plain, anything else to one decimal.
function G:Num(v, signed)
  v = tonumber(v) or 0
  local whole = math.abs(v - math.floor(v + 0.5)) < 0.05
  local s = whole and string.format("%d", math.floor(v + 0.5)) or string.format("%.1f", v)
  if signed and v > 0 then s = "+" .. s end
  return s
end
function G:IsRating(key) return type(key) == "string" and key:find("_RATING_SHORT$") ~= nil end
G.statLabel.ITEM_MOD_FERAL_ATTACK_POWER_SHORT = "Attack Power in forms"
for _, sc in ipairs({ "HOLY", "FIRE", "NATURE", "FROST", "SHADOW", "ARCANE" }) do
  G.statLabel[G.schoolKey(sc)] = sc:sub(1, 1) .. sc:sub(2):lower() .. " Damage"
end
-- Anything else the client reports (weapon skills, profession skills):
-- a readable name, so it can be shown as "not ranked by your guide".
function G:Label(key)
  if G.statLabel[key] then return G.statLabel[key] end
  local mid = key:match("^ITEM_MOD_(.+)_SHORT$")
  if not mid then return nil end
  mid = mid:gsub("_", " "):lower():gsub("(%a)(%w*)", function(a, b) return a:upper() .. b end)
  return mid
end
G.statLabel.ITEM_MOD_HASTE_RATING_SHORT = "Haste rating"
G.statLabel.ITEM_MOD_EXPERTISE_RATING_SHORT = "Expertise rating"
G.statLabel.ITEM_MOD_SPELL_PENETRATION_SHORT = "Spell penetration"

-- profile = { priority = { {"SP"}, {"HIT"}, ... }, ordered, caps = { HIT = { text } },
--   weapon, caster, sources = { { name, url, date } }, sourceLine, conflicts, confidence }
function G:Register(class, spec, context, profile)
  profile.tiers = {}
  for i, tier in ipairs(profile.priority or {}) do
    local set = {}
    for _, tok in ipairs(tier) do
      for _, key in ipairs(G.tokens[tok] or { tok }) do set[key] = true end
      if tok == "SP" then for _, sc in ipairs(profile.schools or {}) do set[G.schoolKey(sc)] = true end end
    end
    profile.tiers[i] = set
  end
  local caps = {}
  for tok, cap in pairs(profile.caps or {}) do
    for _, key in ipairs(G.tokens[tok] or { tok }) do caps[key] = cap end
  end
  profile.capKeys = caps
  G.profiles[class] = G.profiles[class] or {}
  G.profiles[class][spec] = G.profiles[class][spec] or {}
  profile.class, profile.spec, profile.context = class, spec, context
  G.profiles[class][spec][context] = profile
end

function G:Profile(class, spec, context)
  local c = G.profiles[class or (SC.player and SC.player.class)]
  local s = c and c[spec]
  if not s then return nil end
  return s[context] or (context == "leveling" and s.endgame) or (context == "endgame" and s.leveling) or nil
end

---------------------------------------------------------------------------
-- Reading items
---------------------------------------------------------------------------
local function stats(link)
  local out = {}
  for k, v in pairs(U.ItemStats(link) or {}) do
    local n = U.ReadableNum(v)
    if n then out[k] = n end
  end
  return out
end
G.Stats = stats

-- The equipped item(s) an item would replace.
function G:Equipped(item)
  local slot = item and G.slotFor[item.equipLoc]
  if not slot then return nil end
  local link = GetInventoryItemLink("player", slot)
  local other = G.pairs[slot]
  if other then return link, slot, GetInventoryItemLink("player", other), other end
  return link, slot
end

---------------------------------------------------------------------------
-- One comparison against one profile
---------------------------------------------------------------------------
local function tierOf(p, stat)
  for i, tier in ipairs(p.tiers or {}) do
    if tier[stat] then return i end
  end
  return nil
end

local function relevant(p, stat)
  return tierOf(p, stat) ~= nil or (p.weights and p.weights[stat] ~= nil)
end

local function score(p, st)
  local s = 0
  for k, w in pairs(p.weights or {}) do s = s + (st[k] or 0) * w end
  return s
end

-- How much a stat counts, from where your guide ranks it: the first tier
-- counts most and each later tier a little less. The guide gives an ORDER,
-- not numbers, so this is an estimate of the size of a change, never a
-- simulation; the item tooltip says "estimated" where it matters. Attack
-- power counts half a stat point and armor a fifteenth, as their numbers
-- are bigger per point than the stats they sit beside.
local UNIT = { ITEM_MOD_ATTACK_POWER_SHORT = 0.5, ITEM_MOD_RANGED_ATTACK_POWER_SHORT = 0.5, RESISTANCE0_NAME = 1 / 15 }
local function tierWeight(i) return 1 / (1 + 0.4 * (i - 1)) end
function G:Estimate(p, st)
  local s = 0
  for k, v in pairs(st) do
    local t = tierOf(p, k)
    if t and type(v) == "number" then s = s + v * (UNIT[k] or 1) * tierWeight(t) end
  end
  return s
end

-- Slight, big or major, from the size of the change (percent of what you
-- wear now). An empty slot, or one whose item has nothing your guide
-- ranks, is a major gain.
G.gradeAt = { major = 40, big = 15 }
function G:Grade(pct, empty)
  if empty then return "major" end
  local a = math.abs(pct or 0)
  if a >= G.gradeAt.major then return "major" elseif a >= G.gradeAt.big then return "big" end
  return "slight"
end

-- -> { verdict, level, pct, gains, losses, other, notes }
--   verdict: upgrade | likely-upgrade | tradeoff | likely-downgrade | downgrade | same | no-data
--   level:   dominance | priority | model | none
function G:CompareProfile(p, newSt, oldSt, ctx)
  local r = { profile = p, gains = {}, losses = {}, other = {}, notes = {}, cautions = {}, detail = {} }
  if not p then r.verdict, r.level = "no-data", "none"; return r end
  local keys = {}
  for k in pairs(newSt) do keys[k] = true end
  for k in pairs(oldSt) do keys[k] = true end
  local up, down, upSum, downSum = 0, 0, 0, 0
  for k in pairs(keys) do
    local d = (newSt[k] or 0) - (oldSt[k] or 0)
    local counts = relevant(p, k) and not (k == "ITEM_MOD_DAMAGE_PER_SECOND_SHORT" and p.weaponSlots and not p.weaponSlots[ctx.slot or 0])
    if d ~= 0 and counts then
      local e = { stat = k, delta = d, tier = tierOf(p, k) or 99 }
      if d > 0 then up = up + 1; upSum = upSum + d; table.insert(r.gains, e)
      else down = down + 1; downSum = downSum - d; table.insert(r.losses, e) end
    elseif d ~= 0 and G:Label(k) and not G.resist[k] then
      table.insert(r.other, { stat = k, delta = d, tier = 99 })
    end
  end
  table.sort(r.gains, function(a, b) return a.tier < b.tier or (a.tier == b.tier and a.delta > b.delta) end)
  table.sort(r.losses, function(a, b) return a.tier < b.tier or (a.tier == b.tier and a.delta < b.delta) end)
  table.sort(r.other, function(a, b) return math.abs(a.delta) > math.abs(b.delta) end)
  -- Caps are notes, not maths, until the client's item stat units are
  -- confirmed (Forever shows hit as a flat percentage; untested).
  for stat, cap in pairs(p.capKeys or {}) do
    if (newSt[stat] or 0) ~= (oldSt[stat] or 0) and cap.text and not r.capNoted then r.capNoted = true; table.insert(r.detail, cap.text) end
  end
  -- Model: only with published weights.
  if p.weights and p.weightsSource then
    local sn, so = score(p, newSt), score(p, oldSt)
    r.level = "model"
    r.newScore, r.oldScore = sn, so
    if so > 0 then r.pct = math.floor((sn / so - 1) * 1000 + 0.5) / 10 end
    if sn > so then r.verdict = "upgrade" elseif sn < so then r.verdict = "downgrade" else r.verdict = "same" end
    return r
  end
  -- The size of the change, estimated from the stat order.
  local en, eo = G:Estimate(p, newSt), G:Estimate(p, oldSt)
  local empty = eo <= 0 and en > 0
  r.estNew, r.estOld = en, eo
  r.estPct = eo > 0 and ((en / eo - 1) * 100) or nil
  if up == 0 and down == 0 then r.verdict, r.level = "same", "dominance"
  elseif down == 0 then r.verdict, r.level = "upgrade", "dominance"; r.grade = G:Grade(r.estPct, empty)
  elseif up == 0 then r.verdict, r.level = "downgrade", "dominance"; r.grade = G:Grade(r.estPct, false)
  else
    -- Mixed. The order alone can't weigh a trade (which stat matters most,
    -- not by how much), but the estimate can: a clear gain (6% or more) is
    -- an upgrade, a clear loss a downgrade, anything closer a side-grade.
    local g, l = r.gains[1], r.losses[1]
    r.level = "priority"
    if not p.ordered then r.verdict = "tradeoff"
    -- losing a stat your guide ranks higher than anything gained is never an upgrade (Int and Spirit don't make up for Attack Power
    -- on a Feral druid, however many points), and gaining a higher-ranked stat than anything lost is never a downgrade
    elseif l.tier < g.tier then
      r.verdict = "likely-downgrade"
      if r.estPct and r.estPct <= -15 then r.grade = G:Grade(r.estPct, false) end
    elseif g.tier < l.tier then
      r.verdict = "likely-upgrade"
      if r.estPct and r.estPct >= 6 then r.grade = G:Grade(r.estPct, false) end
    elseif r.estPct and r.estPct >= 6 then r.verdict, r.grade = "likely-upgrade", G:Grade(r.estPct, false)
    elseif r.estPct and r.estPct <= -15 then r.verdict, r.grade = "likely-downgrade", G:Grade(r.estPct, false)   -- slower to call a loss: selling can't be undone
    elseif empty then r.verdict, r.grade = "likely-upgrade", "major"
    elseif g.tier < l.tier and upSum >= downSum and not r.estPct then r.verdict = "likely-upgrade"; r.grade = "slight"
    elseif l.tier < g.tier and downSum >= upSum and not r.estPct then r.verdict = "likely-downgrade"; r.grade = "slight"
    else r.verdict = "tradeoff" end
  end
  if r.estPct and r.grade then table.insert(r.detail, string.format("Estimated %+.0f%% from your stat order (not a simulation)", r.estPct)) end
  return r
end

---------------------------------------------------------------------------
-- The full evaluation: every spec you care about
---------------------------------------------------------------------------
-- Which specs and contexts to judge for: what you play now, your plan,
-- your other talent group, and PvP if a profile exists.
function G:Targets()
  local out, seen = {}, {}
  local C = SC.Combat
  local lvl = UnitLevel("player")
  local ctx = lvl >= 60 and "endgame" or "leveling"
  local function add(spec, context, role)
    if not spec then return end
    local key = spec .. ":" .. context
    if seen[key] then return end
    seen[key] = true
    table.insert(out, { spec = spec, context = context, role = role })
  end
  local active = C and C:Spec()
  -- A spec with a tank list (Feral) judges for the role you've chosen.
  local tanking = active and SC.ClassInfo and SC.ClassInfo.Role and SC.ClassInfo:Role() == "tank"
  if tanking and G.profiles[SC.player and SC.player.class or ""] and G:Profile(nil, active, "tank") then add(active, "tank", "tank") end
  add(active, ctx, "current")
  local prefs = C and C:Prefs() or {}
  if prefs.endgame and prefs.endgame ~= active then add(prefs.endgame, "endgame", "plan") end
  for _, s in ipairs(C and C:InterestSpecs() or {}) do if s ~= active and s ~= prefs.endgame then add(s, ctx, "other") end end
  -- every other spec of your class, so you see who each item is good for (shown only; never keeps an item from selling)
  if G.Get and G:Get("allSpecs") then
    for _, s in ipairs(G.classSpecs and G.classSpecs[SC.player and SC.player.class or ""] or {}) do add(s, ctx, "class") end
  end
  -- PvP only when you ask for it (Options or /h3z0ui gear pvp on).
  if active and G.Get and G:Get("pvp") and G:Profile(nil, active, "pvp") then add(active, "pvp", "pvp") end
  return out
end

G.verdictRank = { upgrade = 1, ["likely-upgrade"] = 2, uncertain = 3, tradeoff = 3, same = 4, ["likely-downgrade"] = 5, downgrade = 6, ["no-data"] = 7 }

-- link -> result = { item, link, slot, equipped, rows = { { spec, context, role, ... CompareProfile result } }, usable, why, situational, set }
function G:Evaluate(link, opts)
  opts = opts or {}
  local item = opts.item or (link and U.ItemInfo(link))
  local res = { link = link, item = item, rows = {} }
  if not item then res.why = "Item not loaded yet"; return res end
  local slot = G.slotFor[item.equipLoc]
  if not slot then res.why = "Not equipment"; return res end
  res.slot = slot
  if (item.reqLevel or 0) > UnitLevel("player") then res.notYet = item.reqLevel end
  if C_PlayerInfo and C_PlayerInfo.CanUseItem and U.Safe(C_PlayerInfo.CanUseItem, link) == false then res.unusable = true end
  -- Armor type, weapon type, shield, relic: what your character can equip.
  if not res.unusable and SC.Gear and SC.Gear.Usable then
    local ok, why = SC.Gear:Usable(item)
    if not ok then res.unusable = true; res.unusableWhy = why end
  end
  -- Nothing to compare for an item you can't equip: no verdict, no "likely
  -- better" line, only why.
  if res.unusable then res.why = res.unusableWhy or "You can't use this item"; return res end
  local new = stats(link)
  res.effects, res.effectsChecked = G:Effects(link)
  for k, name in pairs(G.resist) do if (new[k] or 0) >= 5 then res.situational = (res.situational and (res.situational .. ", ") or "") .. new[k] .. " " .. name .. " resistance" end end
  -- Compare with the item it would replace (the weaker ring/trinket).
  local eq, _, eq2 = G:Equipped(item)
  local old = eq and stats(eq) or {}
  local ctx = { current = opts.current or G:CurrentStats(), slot = slot }
  res.equipped = eq
  local oldEffects = eq and G:Effects(eq) or {}
  G:SetNote(res, link, eq)
  for _, t in ipairs(opts.targets or G:Targets()) do
    local p = G:Profile(nil, t.spec, t.context)
    local useOld = old
    if eq2 then
      local o2 = stats(eq2)
      -- Replace the one this item beats by more (the weaker one).
      local a, b = G:CompareProfile(p, new, old, ctx), G:CompareProfile(p, new, o2, ctx)
      if (G.verdictRank[b.verdict] or 9) < (G.verdictRank[a.verdict] or 9) then useOld = o2; res.equipped = eq2 end
    end
    local r = G:CompareProfile(p, new, useOld, ctx)
    r.spec, r.context, r.role = t.spec, t.context, t.role
    r.itemID = U.Num(tostring(link or ""):match("item:(%d+)"))
    G:Cautions(r, res, item, p, slot, oldEffects)
    if p and p.context ~= t.context then table.insert(r.notes, "Using the " .. (p.context == "endgame" and "level-60" or p.context) .. " list: no " .. t.context .. " list is published") end
    if p and p.caster and r.gains[1] and r.losses[1] then
      local sustainLoss = false
      for _, l in ipairs(r.losses) do if G.sustain[l.stat] then sustainLoss = true end end
      local powerGain = false
      for _, g in ipairs(r.gains) do if not G.sustain[g.stat] then powerGain = true end end
      if sustainLoss and powerGain then table.insert(r.notes, "More power, less mana sustain") end
    end
    if p and p.weapon and slot == 16 then G:WeaponNote(p, item, r) end
    if p and r.other[1] then
      local bits = {}
      for i = 1, math.min(2, #r.other) do bits[i] = G:Delta(r.other[i]) end
      table.insert(r.detail, "Not ranked by your guide: " .. table.concat(bits, ", "))
    end
    if p and p.conflicts then table.insert(r.detail, "Sources disagree: " .. p.conflicts) end
    table.insert(res.rows, r)
  end
  res.primary = res.rows[1]
  return res
end

-- What GearSense can't value, per row. Item effects change the verdict;
-- everything here stops a confident recommendation.
function G:Cautions(r, res, item, p, slot, oldEffects)
  if not p then return end
  local newFx, lostFx = res.effects or {}, oldEffects or {}
  if newFx[1] and r.verdict ~= "no-data" then
    r.verdict = "uncertain"
    table.insert(r.cautions, "Has an effect Gear Lens can't value: " .. newFx[1])
  elseif lostFx[1] and (r.verdict == "upgrade" or r.verdict == "likely-upgrade") then
    -- the stats still decide; the effect you'd give up is said, not guessed at
    table.insert(r.cautions, "You'd lose your current item's effect: " .. lostFx[1])
  end
  if res.effectsChecked == false and (r.verdict == "upgrade" or r.verdict == "likely-upgrade") then
    table.insert(r.cautions, "Item effects couldn't be checked")
  end
  if res.breaksSet then table.insert(r.cautions, "Breaks your set (" .. res.breaksSet .. " pieces worn)") end
  if p.weapon and p.weapon.speed and (slot == 16 or slot == 18) then
    table.insert(r.cautions, "Weapon speed isn't checked; your guide prefers " .. (p.weapon.speed == "slow" and "a slow weapon" or "a fast weapon"))
  end
end

-- Equip, Use and Chance-on-hit lines that aren't plain stats, from the
-- item's tooltip data. -> list, checked (false when the API is missing).
G.statPhrases = { "chance to hit", "critical strike", "spell power", "damage and healing", "healing done", "healing by",
  "damage done by", "attack power", "mana per 5", "mana every 5", "mana regen", "defense", "dodge", "parry", "block",
  "expertise", "haste", "spell pier", "penetration", "weapon skill", "skill by", "armor by" }
function G:Effects(link)
  if not (link and C_TooltipInfo and C_TooltipInfo.GetHyperlink) then return {}, false end
  local data = U.Safe(C_TooltipInfo.GetHyperlink, link)
  if type(data) ~= "table" or type(data.lines) ~= "table" then return {}, false end
  local out = {}
  for _, line in ipairs(data.lines) do
    local t = type(line) == "table" and line.leftText
    if type(t) == "string" and (t:find("^Equip:") or t:find("^Use:") or t:find("^Chance on hit:")) then
      local low, known = t:lower(), false
      for _, ph in ipairs(G.statPhrases) do if low:find(ph, 1, true) then known = true break end end
      if not known then table.insert(out, t) end
    end
  end
  return out, true
end

-- Weapon notes from the profile's sourced weapon guidance.
function G:WeaponNote(p, item, r)
  local w = p.weapon
  if w.prefer == "2h" and item.equipLoc ~= "INVTYPE_2HWEAPON" then table.insert(r.notes, "Your guide prefers a two-handed weapon") end
  if w.prefer == "1h" and item.equipLoc == "INVTYPE_2HWEAPON" then table.insert(r.notes, "Your guide prefers one-hand plus off-hand") end
  if w.subtype and item.subtype and item.subtype ~= w.subtype then table.insert(r.notes, "Your guide wants " .. w.subtype:lower()) end
  if w.speed and item.speed then
    if w.speed == "slow" and item.speed < 2.6 then table.insert(r.notes, "Your guide prefers a slow main hand") end
    if w.speed == "fast" and item.speed > 2.0 then table.insert(r.notes, "Your guide prefers a fast weapon") end
  end
end

-- Breaking a set you wear is worth knowing.
function G:SetNote(res, link, eq)
  local getter = (C_Item and C_Item.GetItemInfo) or GetItemInfo
  if not (eq and getter) then return end
  local setOld = select(16, U.Safe(getter, eq))
  local setNew = select(16, U.Safe(getter, link))
  if U.ReadableNum(setOld) and setOld ~= setNew then
    local n = 0
    for s = 1, 19 do
      local l = GetInventoryItemLink("player", s)
      if l and select(16, U.Safe(getter, l)) == setOld then n = n + 1 end
    end
    if n >= 2 then res.breaksSet = n end
  end
end

-- Your own current stats where the client gives them (for caps).
function G:CurrentStats()
  local cur = {}
  local h = GetHitModifier and U.ReadableNum(U.Safe(GetHitModifier))
  if h then cur.ITEM_MOD_HIT_RATING_SHORT = h end
  local sh = GetSpellHitModifier and U.ReadableNum(U.Safe(GetSpellHitModifier))
  if sh then cur.ITEM_MOD_SPELL_HIT_RATING_SHORT = sh end
  return cur
end

---------------------------------------------------------------------------
-- Words
---------------------------------------------------------------------------
G.verdictText = {
  upgrade = "Likely better", ["likely-upgrade"] = "Possibly better", tradeoff = "Trade-off", uncertain = "Depends on its effect",
  same = "No change in ranked stats", ["likely-downgrade"] = "Possibly worse", downgrade = "Likely worse", ["no-data"] = "Not enough data",
}
-- The words players read: how big an upgrade it is, not "maybe".
G.gradeText = {
  up = { slight = "Slight upgrade", big = "Big upgrade", major = "Major upgrade" },
  down = { slight = "Slight downgrade", big = "Big downgrade", major = "Major downgrade" },
}
function G:VerdictText(r)
  if not r then return "" end
  local v = r.verdict
  if (v == "upgrade" or v == "likely-upgrade") and r.grade then
    -- Best in slot is only ever said from a researched BiS list naming the item.
    if r.itemID and G.BiSFor then
      for _, m in ipairs(G:BiSFor(r.itemID)) do
        if m.entry.claim == "confirmed" then return "Best in slot" end
        if m.entry.claim == "candidate" then return "Best in slot (candidate)" end
      end
    end
    return G.gradeText.up[r.grade] or G.verdictText[v]
  end
  if (v == "downgrade" or v == "likely-downgrade") and r.grade then return G.gradeText.down[r.grade] or G.verdictText[v] end
  if v == "tradeoff" then return "Side-grade: a trade-off" end
  return G.verdictText[v] or tostring(v)
end

-- How a verdict was reached, in words (shown second, never instead).
function G:Evidence(r)
  if r.level == "model" then return "Published weights" end
  if r.level == "none" or r.verdict == "no-data" then return "No sourced stat list" end
  if r.level == "dominance" then
    if r.gains[1] then return "Ranked stats improve" end
    if r.losses[1] then return "Ranked stats decrease" end
    return "Ranked stats unchanged"
  end
  local g, l = r.gains[1], r.losses[1]
  if g and l and g.tier < l.tier then return "Higher-ranked stats improve" end
  if g and l and l.tier < g.tier then return "Higher-ranked stats decrease" end
  return "Ranked stats move both ways"
end
-- The longer explanation (Shift).
G.evidenceLong = {
  dominance = "No ranked stat gets worse; at least one improves. Weapon speed, effects, talents and unranked stats aren't counted.",
  dominanceDown = "No ranked stat improves; at least one gets worse. Weapon speed, effects, talents and unranked stats aren't counted.",
  priority = "Some ranked stats go up and some down. Weighed by your guide's stat order, which says what matters most but not by how much.",
  model = "Scored with published stat weights.",
  none = "No published stat list for this spec and level.",
}

-- A confident recommendation: ranked stats improve and nothing unknown.
function G:Confident(r)
  return r and r.verdict == "upgrade" and not (r.cautions and r.cautions[1]) and true or false
end
G.roleText = { class = "for %s", current = "for %s", plan = "for your %s plan", other = "for %s (other talents)", pvp = "for %s PvP", tank = "for %s tanking" }

function G:Headline(r)
  local base = G:VerdictText(r)
  local who = string.format(G.roleText[r.role] or "for %s", r.spec or "?")
  if r.level == "model" and r.pct and (r.verdict == "upgrade" or r.verdict == "downgrade") then
    return string.format("%s %s (%+.1f%%)", base, who, r.pct)
  end
  return base .. " " .. who
end

function G:Delta(d)
  return G:Num(d.delta, true) .. " " .. (G:Label(d.stat) or d.stat)
end

-- One plain sentence on why.
function G:Why(r)
  if r.verdict == "no-data" then return "No sourced gear profile for this spec yet." end
  if r.verdict == "same" then return "No difference in the stats your spec uses." end
  local bits = {}
  if r.gains[1] then table.insert(bits, G:Delta(r.gains[1]) .. (r.gains[2] and (", " .. G:Delta(r.gains[2])) or "")) end
  if r.losses[1] then table.insert(bits, G:Delta(r.losses[1]) .. (r.losses[2] and (", " .. G:Delta(r.losses[2])) or "")) end
  local s = table.concat(bits, "; ")
  if r.cautions and r.cautions[1] then return s .. ". " .. r.cautions[1] .. "." end
  return s .. ". " .. G:Evidence(r) .. "."
end
