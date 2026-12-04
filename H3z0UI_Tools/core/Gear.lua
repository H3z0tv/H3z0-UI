-- One owner for "is this item better for me?". Market, the combat advisor
-- and quest-reward suggestions all ask here, so they can never disagree.
-- Without GearSense the score comes from the class pack's stat weights
-- (ScoreItem). Stormcall GearSense sets itself as the judge (SetJudge) and
-- every caller gets its sourced, build-aware verdicts at once.
--
-- result = { upgrade, new, old, slot, spec, confidence, basis, outdated,
--            verdict, reason, pct }
--   confidence: "estimate" (the pack's weights) | "none" (can't score), or
--               the judge's evidence level ("dominance", "priority", "model")
--   outdated: the data pack is marked out of date for this patch; no
--             percentages are shown until it's revised.
--   pct: only from a model built on published weights.

local SC = H3z0UI_SB
local U = SC.U
local G = {}
SC.Gear = G

G.slotFor = {
  INVTYPE_HEAD = 1, INVTYPE_NECK = 2, INVTYPE_SHOULDER = 3, INVTYPE_CHEST = 5, INVTYPE_ROBE = 5, INVTYPE_WAIST = 6,
  INVTYPE_LEGS = 7, INVTYPE_FEET = 8, INVTYPE_WRIST = 9, INVTYPE_HAND = 10, INVTYPE_FINGER = 11, INVTYPE_TRINKET = 13,
  INVTYPE_CLOAK = 15, INVTYPE_WEAPON = 16, INVTYPE_2HWEAPON = 16, INVTYPE_WEAPONMAINHAND = 16, INVTYPE_SHIELD = 17,
  INVTYPE_HOLDABLE = 17, INVTYPE_WEAPONOFFHAND = 17, INVTYPE_RANGED = 18, INVTYPE_RELIC = 18,
}

-- An upgrade has to beat what you wear by 8% and a point, so rounding
-- and near-equal items don't trigger advice.
G.MARGIN, G.FLOOR = 1.08, 1

G.evaluators = {}
-- fn(link, spec) -> score or nil; rank: lower wins.
function G:Register(name, fn, rank)
  table.insert(G.evaluators, { name = name, fn = fn, rank = rank or 50 })
  table.sort(G.evaluators, function(a, b) return a.rank < b.rank end)
end

-- Built-in: the class pack's weights.
G:Register("weights", function(link, spec)
  local pack = SC.classPack
  if not (pack and pack.ScoreItem and link) then return nil end
  return pack:ScoreItem(link, spec)
end, 90)

-- GearSense (or anything better) judges instead of the weights.
function G:SetJudge(j) G.judge = j end

function G:Score(link, spec)
  for _, e in ipairs(G.evaluators) do
    local ok, s = pcall(e.fn, link, spec)
    if ok and type(s) == "number" then return s, e.name end
  end
  return nil
end

function G:Outdated()
  local meta = SC:DataMeta("weights:" .. tostring(SC.player and SC.player.class))
  return meta and meta.outdated and true or false
end

function G:IsUpgrade(new, old)
  return (new or 0) > (old or 0) * G.MARGIN + G.FLOOR
end

-- Can this character equip it? Armor type, shields, weapon types and relics,
-- from the Forever client's proficiency data (Data/Proficiency.lua) and
-- the proficiencies you actually know (Mail and Plate come at 40, weapon
-- types from a weapon master). Live bug: a Priest was told a Mail vest was
-- "likely better" because it had more armor.
-- -> true, or false, a reason, and whether it's never (not just not yet)
function G:Usable(item)
  if type(item) ~= "table" then item = item and U.ItemInfo(item) end
  if not item or not item.classID then return true end
  if item.equipLoc == "INVTYPE_CLOAK" then return true end        -- cloaks are cloth for everyone
  local data = SC:Data("proficiency")
  if not data then return true end
  local class = SC.player and SC.player.class
  local className = (SC.player and SC.player.className) or "Your class"
  if item.classID == 4 and data.relics[item.subclassID] then
    local r = data.relics[item.subclassID]
    if r[2] ~= class then return false, className .. "s can't use " .. r[1] .. "s", true end
    return true
  end
  local spell
  for id, s in pairs(data.spells) do if s[2] == item.classID and s[3] == item.subclassID then spell = id break end end
  if not spell then return true end                                 -- rings, necks, trinkets, held items, misc
  local name = data.spells[spell][1]
  local canHave = data.class[class] and data.class[class][spell]
  if not canHave then return false, className .. "s can't use " .. name, true end
  -- Known? Only trusted when the client reports proficiencies at all
  -- (everyone knows Cloth); otherwise the class rule alone decides.
  if U.IsSpellKnown and U.IsSpellKnown(9078) and not U.IsSpellKnown(spell) then
    if item.classID == 4 then return false, "You can't wear " .. name .. " yet" .. ((spell == 8737 or spell == 750) and " (it comes at level 40)" or "") end
    return false, "You haven't learned " .. name .. " yet: a weapon master trains it"
  end
  return true
end

-- Compare an item with what you wear in its slot.
function G:Compare(link, spec, item)
  if G.judge and link then
    local ok, jr = pcall(G.judge.Compare, G.judge, link, spec, item)
    if ok and jr then return jr end
  end
  item = item or (link and U.ItemInfo(link))
  local r = { upgrade = false, spec = spec, confidence = "none", outdated = G:Outdated() }
  local slot = item and G.slotFor[item.equipLoc]
  if not (slot and link) then return r end
  r.slot = slot
  if (item.reqLevel or 0) > UnitLevel("player") then r.basis = "level"; return r end
  if C_PlayerInfo and C_PlayerInfo.CanUseItem and U.Safe(C_PlayerInfo.CanUseItem, link) == false then r.basis = "unusable"; return r end
  local usable, why = G:Usable(item)
  if not usable then r.basis = "unusable"; r.why = why; return r end
  local new, how = G:Score(link, spec)
  if not new then return r end
  local cur = GetInventoryItemLink("player", slot)
  local old = cur and G:Score(cur, spec) or 0
  r.new, r.old, r.basis, r.confidence = new, old, how, "estimate"
  r.upgrade = G:IsUpgrade(new, old)
  return r
end

-- A percentage only when the model behind it is sourced and current. The
-- class packs' own weights are Stormcall's estimates, not published
-- numbers, so they never produce one unless the pack says otherwise.
function G:Percent(r)
  if not r or r.outdated then return nil end
  if r.pct then return r.pct end
  local pack = SC.classPack
  if r.confidence ~= "estimate" or not (pack and pack.weightsSourced) or not (r.old and r.old > 0) then return nil end
  return math.floor((r.new / r.old - 1) * 100)
end

-- Should this be kept from selling, auctions and disenchanting because a
-- spec you care about wants it? -> keep, why
function G:Keep(item, link)
  if G.judge and G.judge.Keep then
    local ok, keep, why = pcall(G.judge.Keep, G.judge, item, link)
    if ok and keep ~= nil then return keep, why end
  end
  return nil
end

-- Best of several items (quest reward choices) -> index, why; or nil.
function G:Pick(links)
  if G.judge and G.judge.Pick then
    local ok, i, why = pcall(G.judge.Pick, G.judge, links)
    if ok and i ~= false then return i, why end
  end
  local best, bestScore
  for i, link in pairs(links) do
    local s = link and G:Score(link)
    if s and (not bestScore or s > bestScore) then best, bestScore = i, s end
  end
  return best, best and "best for your spec by H3z0 UI's stat weights (an estimate)" or nil
end
