-- Crafting profit for the recipes Ledger has seen in your profession
-- windows: what the reagents cost, what the result would net at the
-- auction house, and the difference. Read-only; it buys, sells and crafts
-- nothing.
--
--   cost   each reagent at its cheaper source: the auction value
--          (SC.Price) or the vendor price seen at a merchant
--   net    the result's auction value after the auction house's cut
--          (SC.Price.fees.cut: an estimate until read from the game)
--   profit net - cost, with the weaker of the two prices' confidence
--
-- A recipe is only priced when every reagent and the result have a price;
-- otherwise it says what's missing. The result is assumed to be one item
-- unless the recipe record says otherwise (Ledger stores the item link, not
-- the yield). The idea of "profit after the cut with vendor-or-auction
-- reagents" is the common one (ForeverProfit, MIT, documents it); this is
-- an independent implementation over Stormcall's own price records.
--
-- /h3z0ui profit [count] [partial]   best recipes right now (partial: also those with unpriced reagents, labelled "at most")

local SC = H3z0UI_SB
local U = SC.U
local L = SC.Ledger

local P = {}
L.Profit = P

local RANK = { high = 4, medium = 3, low = 2, stale = 1, unknown = 0 }
local function weaker(a, b) return (RANK[a] or 0) <= (RANK[b] or 0) and a or b end

local function idOf(link)
  return type(link) == "string" and tonumber(link:match("item:(%d+)")) or nil
end

-- One reagent's unit cost: { copper, source, conf } or nil, "no price".
local function reagentCost(id)
  local auction = SC.Price:Auction(id)
  local vendor = SC.Price:VendorBuy(id)
  local best
  if auction and auction.value and auction.value > 0 then best = { auction.value, "auction", auction.conf } end
  if vendor and vendor > 0 and (not best or vendor < best[1]) then best = { vendor, "vendor", "high" } end
  return best
end

-- d: a Ledger recipe record { n, it, rg = { {id, c, n} }, oq? }.
-- Returns { cost, net, profit, conf, missing = {names}, note } .
function P.Recipe(d)
  local out = { missing = {} }
  local rg = d and d.rg
  if not rg or #rg == 0 then out.note = "no reagents recorded"; return out end
  local outID = idOf(d.it)
  if not outID then out.note = "no result item"; return out end
  local conf, cost = "high", 0
  for _, r in ipairs(rg) do
    local c = r.id and reagentCost(r.id)
    if c then
      cost = cost + c[1] * (r.c or 1)
      conf = weaker(conf, c[3])
    else
      table.insert(out.missing, r.n or ("item " .. tostring(r.id)))
    end
  end
  local sale = SC.Price:Auction(outID)
  if not (sale and sale.value and sale.value > 0) then table.insert(out.missing, d.n or "result") end
  if #out.missing > 0 then out.note = "missing prices"; return out end
  local qty = tonumber(d.oq) or 1
  out.cost = math.floor(cost)
  out.net = math.floor(sale.value * qty * (1 - SC.Price.fees.cut))
  out.profit = out.net - out.cost
  out.conf = weaker(conf, sale.conf)
  out.yieldAssumed = d.oq == nil
  return out
end

-- The same, with partial data kept honest (a recipe whose reagents are not all priced is not dropped, and an unknown price is never 0):
--   cost       what the PRICED reagents cost (a lower bound when unpriced > 0)
--   unpriced   how many reagents have no price (their names in `missing`)
--   net        the result's auction value after the cut, nil when the result has no price
--   profit     net - cost, only when nothing is missing
--   profitAtMost  net - the priced part of the cost: the profit can only be this or LOWER (unpriced reagents cost more, never less)
function P.Detail(d)
  local out = { missing = {}, unpriced = 0, cost = 0 }
  local rg = d and d.rg
  if not rg or #rg == 0 then out.note = "no reagents recorded"; return out end
  local outID = idOf(d.it)
  if not outID then out.note = "no result item"; return out end
  local conf = "high"
  for _, r in ipairs(rg) do
    local c = r.id and reagentCost(r.id)
    if c then out.cost = out.cost + c[1] * (r.c or 1); conf = weaker(conf, c[3])
    else out.unpriced = out.unpriced + 1; table.insert(out.missing, r.n or ("item " .. tostring(r.id))) end
  end
  out.cost = math.floor(out.cost)
  local sale = SC.Price:Auction(outID)
  if sale and sale.value and sale.value > 0 then
    local qty = tonumber(d.oq) or 1
    out.net = math.floor(sale.value * qty * (1 - SC.Price.fees.cut))
    out.conf = weaker(conf, sale.conf)
    out.yieldAssumed = d.oq == nil
    if out.unpriced == 0 then out.profit = out.net - out.cost else out.profitAtMost = out.net - out.cost end
  else
    out.resultUnpriced = true
    out.note = "the result has no auction price"
  end
  return out
end

-- The sale side of one recipe for the Professions planner: spell id -> { net, conf, assumedOne } or nil (no recipe record, no result
-- item, or no auction price for it). c = the character record whose recipes to read (default: this character).
function P.SaleFor(spell, c)
  c = c or L:Me()
  for _, rec in pairs((c and c.recipes) or {}) do
    for _, d in ipairs(type(rec) == "table" and rec.list or {}) do
      local id = type(d.l) == "string" and tonumber(d.l:match("enchant:(%d+)") or d.l:match("spell:(%d+)")) or nil
      if id == spell and not d.u then
        local outID = idOf(d.it)
        local sale = outID and SC.Price:Auction(outID)
        if sale and sale.value and sale.value > 0 then
          return { net = math.floor(sale.value * (tonumber(d.oq) or 1) * (1 - SC.Price.fees.cut)), conf = sale.conf, assumedOne = d.oq == nil, name = d.n }
        end
        return nil
      end
    end
  end
  return nil
end

-- Every priced recipe across the characters in the ledger, best first. opts.partial: also the recipes with unpriced reagents (listed
-- after the fully priced ones, by their upper bound; their profit is "at most").
function P.Best(limit, opts)
  local rows, part, seen = {}, {}, {}
  for key, c in pairs(SC.db.characters or {}) do
    for prof, rec in pairs(c.recipes or {}) do
      for _, d in ipairs(rec.list or {}) do
        local id = d.it and idOf(d.it)
        local tag = prof .. ":" .. tostring(id or d.n)
        if d.n and not d.u and not seen[tag] then
          seen[tag] = true
          local r = P.Recipe(d)
          if r.profit then r.name, r.profession, r.who = d.n, prof, c.name or key; table.insert(rows, r)
          elseif opts and opts.partial then
            local q = P.Detail(d)
            if q.profitAtMost then q.name, q.profession, q.who = d.n, prof, c.name or key; table.insert(part, q) end
          end
        end
      end
    end
  end
  table.sort(rows, function(a, b) return a.profit > b.profit end)
  table.sort(part, function(a, b) return a.profitAtMost > b.profitAtMost end)
  local lim = limit or 10
  while #rows > lim do table.remove(rows) end
  for _, q in ipairs(part) do if #rows < lim then table.insert(rows, q) end end
  return rows
end

function P.Line(r)
  local conf = (SC.Price.confidence[r.conf] or SC.Price.confidence.unknown)[1]:lower()
  -- Every figure is an estimate: prices are recorded or third-party values (their age is not always known), and the auction cut is
  -- an estimate until read from the game (SC.Price.fees.estimated).
  if not r.profit then
    return string.format("%s (%s): PARTIAL - %d reagent%s unpriced (%s); priced reagents cost %s, est. net %s, so profit is at most %s [%s confidence]", r.name, r.profession,
      r.unpriced, r.unpriced == 1 and "" or "s", table.concat(r.missing, ", "), U.Money(r.cost, true), U.Money(r.net, true), U.Money(r.profitAtMost, true), conf)
  end
  return string.format("%s (%s): est. cost %s, est. net %s, est. profit %s [%s confidence%s]", r.name, r.profession, U.Money(r.cost, true), U.Money(r.net, true),
    U.Money(r.profit, true), conf, r.yieldAssumed and ", one item assumed" or "")
end

SC:RegisterSlash("profit", "best crafting profit from the recipes you've opened (add \"partial\" to include recipes with unpriced reagents)", function(arg)
  local n = tonumber((arg or ""):match("%d+")) or 8
  local rows = P.Best(math.min(n, 25), { partial = (arg or ""):lower():find("partial", 1, true) ~= nil })
  if #rows == 0 then SC:Print("No recipe could be priced yet: open your profession windows, and scan the auction house."); return end
  for _, r in ipairs(rows) do SC:Print(P.Line(r)) end
  SC:Print("All figures are estimates (recorded prices, the auction cut assumed at " .. math.floor(SC.Price.fees.cut * 100 + 0.5) .. "%).")
end)
