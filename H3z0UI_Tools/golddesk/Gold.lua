-- Gold goals and gold opportunities.
--
-- Opportunities are only listed when Stormcall can show where the number
-- comes from: your bags, your price data and your professions. Nothing here
-- is a "best gold per hour" claim; time is shown only when it was measured
-- in your own session.

local SC = H3z0UI_SB
local U = SC.U
local M = SC.Market

---------------------------------------------------------------------------
-- Goals
---------------------------------------------------------------------------
function M:Goals()
  local g = SC.db.goals
  g.list = g.list or {}
  if g.gold and #g.list == 0 then
    -- 0.1/0.2 kept a single goal in gold.
    table.insert(g.list, { name = "Savings", gold = g.gold })
    g.gold = nil
  end
  return g.list
end

function M:AddGoal(name, gold, reserve)
  if not gold or gold <= 0 then return end
  table.insert(M:Goals(), { name = name or "Goal", gold = gold, reserve = reserve and true or nil })
end

function M:RemoveGoal(i)
  local list = M:Goals()
  if type(i) ~= "number" or not list[i] then return end
  table.remove(list, i)
end

function M:AccountGold()
  local have = 0
  for _, c in pairs(SC.db.characters) do
    if c.realm == SC.player.realm and c.faction == SC.player.faction then have = have + (c.money or 0) end
  end
  return have
end

-- Goals are funded in order from your realm's total gold.
function M:GoalProgress()
  local pool = M:AccountGold()
  local out = {}
  for i, g in ipairs(M:Goals()) do
    local target = g.gold * 10000
    local funded = math.min(pool, target)
    pool = pool - funded
    table.insert(out, { index = i, goal = g, target = target, funded = funded, frac = target > 0 and funded / target or 0 })
  end
  return out
end

-- Gold you can spend on this character without dipping into reserved goals.
function M:Spendable()
  local money = U.Num(GetMoney()) or 0
  local reserved = 0
  for _, p in ipairs(M:GoalProgress()) do
    if p.goal.reserve then reserved = reserved + p.funded end
  end
  -- Other characters' gold counts towards goals first.
  local others = 0
  for key, c in pairs(SC.db.characters) do
    if key ~= SC.charKey and c.realm == SC.player.realm and c.faction == SC.player.faction then others = others + (c.money or 0) end
  end
  local fromMe = math.max(0, reserved - math.max(0, others))
  return math.max(0, money - fromMe), fromMe
end

---------------------------------------------------------------------------
-- Opportunities
---------------------------------------------------------------------------
-- Each: { title, gold (expected net), conf, how (where the number comes from), action }
function M:Opportunities()
  local list = {}
  local triage = M:Triage()
  local sums = {}
  for _, it in ipairs(triage) do
    local a = it.action
    if a == "auction" or a == "bank" or a == "enchanter" or a == "vendor" then
      sums[a] = sums[a] or { gold = 0, n = 0, conf = "high" }
      sums[a].gold = sums[a].gold + (it.value or 0)
      sums[a].n = sums[a].n + 1
      local order = { high = 1, medium = 2, low = 3, stale = 4, unknown = 5 }
      if order[it.conf or "unknown"] > order[sums[a].conf] then sums[a].conf = it.conf or "unknown" end
    end
  end
  if sums.auction and sums.auction.gold > 0 then
    table.insert(list, { title = "Auction " .. sums.auction.n .. " items in your bags", gold = sums.auction.gold, conf = sums.auction.conf,
      how = "Your price data minus the 5% cut and a deposit estimate. Listings may not sell." })
  end
  if sums.bank and sums.bank.gold > 0 then
    local bank = M:BankAlt()
    table.insert(list, { title = "Send " .. sums.bank.n .. " items to " .. (bank and bank.name or "your bank alt") .. " to auction", gold = sums.bank.gold, conf = sums.bank.conf,
      how = "Same estimate as auctioning; they sell from your bank alt." })
  end
  if sums.enchanter and sums.enchanter.gold > 0 then
    table.insert(list, { title = "Disenchant " .. sums.enchanter.n .. " greens on your enchanter", gold = sums.enchanter.gold, conf = sums.enchanter.conf,
      how = "Expected materials (provisional Classic table) at your material prices." })
  end
  if sums.vendor and sums.vendor.gold > 0 then
    table.insert(list, { title = "Vendor " .. sums.vendor.n .. " items", gold = sums.vendor.gold, conf = "high",
      how = "Vendor prices are certain. Junk sells automatically." })
  end
  -- Gathering skill you already have: materials in the current skill band.
  if SC.Professions and SC.Professions.GatherOpportunity then
    local g = SC.Professions:GatherOpportunity()
    if g then table.insert(list, g) end
  end
  local session = M:Session()
  if session.hours > 0.25 and session.goldPerHour > 0 then
    table.insert(list, { title = "Your measured rate this session", gold = math.floor(session.goldPerHour), conf = "high",
      how = "Gold gained per hour since you logged in, from your own play.", perHour = true })
  end
  local factor = { high = 1, medium = 0.85, low = 0.6, stale = 0.5, unknown = 0.3 }
  table.sort(list, function(a, b) return (a.gold or 0) * (factor[a.conf] or 0.3) > (b.gold or 0) * (factor[b.conf] or 0.3) end)
  return list
end

-- Launch notes: general, not price predictions.
M.launchNotes = {
  "New realms start with empty auction houses: early prices swing a lot. Treat the first scans as low confidence.",
  "Bags, low-level cloth, ore, herbs and leather are usually in demand while everyone levels.",
  "Enchanting materials from disenchanted greens often sell well early on.",
  "Beta prices are not launch prices; H3z0 UI keeps markets separate per realm, faction and client version.",
}
