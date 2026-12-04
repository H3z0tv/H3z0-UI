-- Disenchanting: expected materials from an item, and its expected value.
-- The table matches the Classic one and hasn't been confirmed on the live
-- client, so results are labelled provisional. Auctionator's own disenchant
-- price is used instead when Auctionator is installed. Values use Price.lua
-- and are unknown when a material has no price.

local SC = H3z0UI_SB
local U = SC.U

local D = {}
SC.Disenchant = D
D.provisional = true

-- Material item IDs.
local DUST = { strange = 10940, soul = 11083, vision = 11137, dream = 11176, illusion = 16204 }
local ESS = { lmagic = 10938, gmagic = 10939, lastral = 10998, gastral = 11082, lmystic = 11134, gmystic = 11135,
  lnether = 11174, gnether = 11175, leternal = 16202, geternal = 16203 }
local SHARD = { sglim = 10978, lglim = 11084, sglow = 11138, lglow = 11139, srad = 11177, lrad = 11178, sbril = 14343, lbril = 14344 }

-- Table keyed by the item's REQUIRED level, from wow-professions.com's
-- Forever disenchanting guide (matches the Classic table; unconfirmed on the
-- live client). Rows: { maxReqLevel, skill, { item, chance, min, max }, ... }.
-- Chances are the guide's armor odds (~75% dust, ~20% essence, ~5% shard);
-- weapons swap dust and essence. No Enchanting skill gating was reported
-- for Forever, so skill is 1 throughout.
D.uncommon = {
  { 10, 1, { DUST.strange, 0.75, 1, 2 }, { ESS.lmagic, 0.2, 1, 2 } },
  { 15, 1, { DUST.strange, 0.75, 2, 3 }, { ESS.gmagic, 0.2, 1, 2 }, { SHARD.sglim, 0.05, 1, 1 } },
  { 20, 1, { DUST.strange, 0.75, 4, 6 }, { ESS.lastral, 0.2, 1, 2 }, { SHARD.sglim, 0.05, 1, 1 } },
  { 25, 1, { DUST.soul, 0.75, 1, 2 }, { ESS.gastral, 0.2, 1, 2 }, { SHARD.lglim, 0.05, 1, 1 } },
  { 30, 1, { DUST.soul, 0.75, 2, 5 }, { ESS.lmystic, 0.2, 1, 2 }, { SHARD.sglow, 0.05, 1, 1 } },
  { 35, 1, { DUST.vision, 0.75, 1, 2 }, { ESS.gmystic, 0.2, 1, 2 }, { SHARD.lglow, 0.05, 1, 1 } },
  { 40, 1, { DUST.vision, 0.75, 2, 5 }, { ESS.lnether, 0.2, 1, 2 }, { SHARD.srad, 0.05, 1, 1 } },
  { 45, 1, { DUST.dream, 0.75, 1, 2 }, { ESS.gnether, 0.2, 1, 2 }, { SHARD.lrad, 0.05, 1, 1 } },
  { 50, 1, { DUST.dream, 0.75, 2, 5 }, { ESS.leternal, 0.2, 1, 2 }, { SHARD.sbril, 0.05, 1, 1 } },
  { 55, 1, { DUST.illusion, 0.75, 1, 2 }, { ESS.geternal, 0.2, 1, 2 }, { SHARD.lbril, 0.05, 1, 1 } },
  { 999, 1, { DUST.illusion, 0.75, 2, 5 }, { ESS.geternal, 0.2, 1, 3 }, { SHARD.lbril, 0.05, 1, 1 } },
}
-- Rare items: one shard.
D.rare = {
  { 15, 1, { SHARD.sglim, 1, 1, 1 } }, { 20, 1, { SHARD.sglim, 1, 1, 1 } }, { 25, 1, { SHARD.lglim, 1, 1, 1 } },
  { 30, 1, { SHARD.sglow, 1, 1, 1 } }, { 35, 1, { SHARD.lglow, 1, 1, 1 } }, { 40, 1, { SHARD.srad, 1, 1, 1 } },
  { 45, 1, { SHARD.lrad, 1, 1, 1 } }, { 50, 1, { SHARD.sbril, 1, 1, 1 } }, { 999, 1, { SHARD.lbril, 1, 1, 1 } },
}

local function bracket(tbl, ilvl)
  for _, b in ipairs(tbl) do if ilvl <= b[1] then return b end end
  return nil
end

-- Can this item be disenchanted at all? Armor or weapon, green or blue.
function D:Eligible(item)
  if not item or not item.equipLoc or item.equipLoc == "" then return false end
  if item.equipLoc == "INVTYPE_BAG" or item.equipLoc == "INVTYPE_TABARD" or item.equipLoc == "INVTYPE_BODY" then return false end
  return (item.quality == 2 or item.quality == 3) and (item.classID == 2 or item.classID == 4)
end

-- Expected outputs: list of { item, expectedCount }, and the skill needed.
function D:Outputs(item)
  if not D:Eligible(item) then return nil end
  local b = bracket(item.quality == 3 and D.rare or D.uncommon, math.max(1, item.reqLevel or item.ilvl or 1))
  if not b then return nil end
  local weapon = item.classID == 2
  local out = {}
  for i = 3, #b do
    local m = b[i]
    local chance = m[2]
    -- Weapons yield mostly essence: swap the first two chances.
    if weapon and item.quality == 2 and i <= 4 and #b >= 4 then chance = (i == 3) and b[4][2] or b[3][2] end
    table.insert(out, { item = m[1], expected = chance * (m[3] + m[4]) / 2 })
  end
  return out, b[2]
end

-- Expected value in copper (risk-adjusted by price confidence), or nil if
-- any material with a meaningful share has no price.
function D:Value(item, link)
  local api = Auctionator and Auctionator.API and Auctionator.API.v1
  if api and api.GetDisenchantPriceByItemLink and link then
    local v = U.Num(U.Safe(api.GetDisenchantPriceByItemLink, "H3z0 UI", link))
    if v and v > 0 then return math.floor(v * (1 - SC.Price.fees.cut)), 1, "medium" end
  end
  local outs, skill = D:Outputs(item)
  if not outs then return nil end
  local total, worst = 0, "high"
  local order = { high = 1, medium = 2, low = 3, stale = 4, unknown = 5 }
  for _, o in ipairs(outs) do
    local r = SC.Price:Auction(o.item)
    if not r then
      if o.expected >= 0.3 then return nil, skill, "unknown" end
    else
      local net = SC.Price:NetAuction(o.item, 1, r)
      total = total + net * o.expected
      if order[r.conf] > order[worst] then worst = r.conf end
    end
  end
  return math.floor(total), skill, worst
end
