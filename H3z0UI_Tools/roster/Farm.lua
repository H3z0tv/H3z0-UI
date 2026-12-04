-- Farming tracker: gold, loot value and experience per hour, for this session and for a run you start.
--
-- What it counts (all from events a player's own client sends; no combat log, nothing secret is read):
--   gold    every change of your money (PLAYER_MONEY), sorted by what you were doing when it came: looting, selling to a vendor,
--           handing in a quest are "farmed"; repairs, purchases and other spending are "spent"; money that came by mail, trade or the
--           auction house is "other income" (kept apart from farming unless you choose to count it, because it is often money moving
--           between your own characters). Net = farmed - spent.
--   items   what you loot (CHAT_MSG_LOOT lines about you), counted by item. Their value is an ESTIMATE of what they would sell for:
--           the vendor's price, or the auction value after the auction house's cut when a scan or Auctionator has one. The figure
--           says which it used and how many items had no price (an unknown price is never counted as 0). Item value is NOT added to
--           gold (selling the items would count them twice).
--   xp      experience gained (PLAYER_XP_UPDATE) and the kills that gave experience (CHAT_MSG_COMBAT_XP_GAIN, counted, never read).
--
-- Two accumulators run side by side: the session (since you logged in; Reset only) and one run you control (Start, Pause, Resume, Stop and
-- save). A run survives /reload (it pauses at logout and carries on if you are back within five minutes); a run kept past that waits
-- paused for you. Saved runs are kept per character (the newest 30). Rates show after a minute of counted time.
--
-- /h3z0ui farm start [name] | pause | resume | stop | reset | show | hide | window | status | export | clear

local SC = H3z0UI_SB
local U = SC.U
local K = SC.Kit

local L = SC.Ledger
local Farm = {}
SC.Farm = Farm
if L then L.Farm = Farm end

Farm.MAX_HISTORY = 30        -- saved runs kept per character
Farm.MAX_ITEMS = 300         -- different items one accumulator tracks (later ones are valued when they drop and folded into `extra`)
Farm.MIN_RATE_SECONDS = 60   -- no per-hour figure before a minute of counted time
Farm.RELOAD_GRACE = 300      -- a run that was running at logout carries on if you are back within this many seconds
Farm.TOP_ITEMS = 10          -- items listed in a saved run

-- Settings (account-wide, in SC.settings; registered with the account defaults so Reset all puts them back).
Farm.DEFAULTS = {
  farmShow = false,      -- the tracker card on screen
  farmMode = "card",     -- "card" | "line"
  farmValue = "best",    -- "best" (auction value after the cut where known, else vendor) | "vendor"
  farmOther = false,     -- count mail, trade and auction money as farmed gold
  farmXP = true,         -- the experience row
  farmItems = true,      -- the items rows
  farmCompact = false,   -- 0.4.56: the panel shows the large figure and the time only (double-click its caption)
}
if SC.accountDefaults and SC.accountDefaults.settings then
  for k, v in pairs(Farm.DEFAULTS) do if SC.accountDefaults.settings[k] == nil then SC.accountDefaults.settings[k] = v end end
end

function Farm.Opt(key)
  local v = SC.settings and SC.settings[key]
  if v == nil then v = Farm.DEFAULTS[key] end
  return v
end

-- Kinds of money. farmed + other income + spent.
Farm.FARMED = { "loot", "vendor", "quest" }
Farm.OTHER = { "mail", "trade", "auction", "other" }
Farm.SPEND = { "repair", "purchase", "other" }
Farm.LABEL = {
  loot = "Looted", vendor = "Sold to vendors", quest = "Quest rewards",
  mail = "Mail", trade = "Trade", auction = "Auction house", other = "Other",
  repair = "Repairs", purchase = "Purchases",
}

function Farm.clock() return (GetTime and GetTime()) or 0 end
local function now() return Farm.clock() end
local function plainNumber(v) return U.Num(v) end

---------------------------------------------------------------------------
-- The accumulator (a run or the session): plain tables, so it saves as it is
---------------------------------------------------------------------------
function Farm.NewRun(name)
  return {
    v = 1, name = name, started = time and time() or 0,
    acc = 0, t0 = nil,           -- counted seconds so far; the moment it last started counting (nil: not counting)
    gold = {}, spend = {},       -- copper by kind
    loot = {}, lootN = 0,        -- item id -> units; how many different ids
    items = 0,                   -- units looted
    extra = { n = 0, auction = 0, vendor = 0, none = 0 },   -- valued when they dropped (past MAX_ITEMS different items)
    xp = 0, kills = 0, lastXP = nil, lastXPMax = nil,
  }
end

function Farm.Counting(run) return run ~= nil and run.t0 ~= nil end
function Farm.Elapsed(run, t)
  if not run then return 0 end
  t = t or now()
  local e = run.acc or 0
  if run.t0 then e = e + math.max(0, t - run.t0) end
  return e
end
function Farm.StartClock(run, t)
  if not run then return end
  if not run.t0 then run.t0 = t or now() end
  run.autoPaused = nil
end
function Farm.StopClock(run, t)
  if not run then return end
  if run.t0 then run.acc = (run.acc or 0) + math.max(0, (t or now()) - run.t0); run.t0 = nil end
end

-- A new accumulator remembers where your experience bar is now, so the first gain is counted.
local function seedXP(run)
  if run and UnitXP then
    run.lastXP, run.lastXPMax = plainNumber(UnitXP("player")), plainNumber(UnitXPMax and UnitXPMax("player"))
  end
  return run
end
Farm.SeedXP = seedXP

local function addTo(tbl, kind, copper) tbl[kind] = (tbl[kind] or 0) + copper end

-- copper > 0 income of `kind` (Farm.FARMED / Farm.OTHER), or spending when group == "spend". Ignored while the run is paused.
function Farm.AddMoney(run, group, kind, copper)
  if not (run and run.t0) then return false end
  copper = plainNumber(copper)
  if not copper or copper <= 0 then return false end
  addTo(group == "spend" and run.spend or run.gold, kind, math.floor(copper))
  return true
end

function Farm.AddXP(run, gain, kill)
  if not (run and run.t0) then return false end
  gain = plainNumber(gain)
  if gain and gain > 0 then run.xp = (run.xp or 0) + math.floor(gain) end
  if kill then run.kills = (run.kills or 0) + 1 end
  return true
end

-- Remember a looted stack. `valued` is the estimate made now (Farm.Value) so an item past MAX_ITEMS different ones is not lost.
function Farm.AddItem(run, id, count, valued)
  if not (run and run.t0) then return false end
  count = plainNumber(count) or 1
  if count < 1 then return false end
  id = tonumber(id)
  if not id then return false end
  run.items = (run.items or 0) + count
  if run.loot[id] then run.loot[id] = run.loot[id] + count
  elseif (run.lootN or 0) < Farm.MAX_ITEMS then run.loot[id] = count; run.lootN = (run.lootN or 0) + 1
  else
    local e = run.extra
    e.n = e.n + count
    if valued and valued.copper then e[valued.source == "auction" and "auction" or "vendor"] = e[valued.source == "auction" and "auction" or "vendor"] + valued.copper * count
    else e.none = e.none + count end
  end
  return true
end

---------------------------------------------------------------------------
-- What an item is worth (an estimate, labelled; never a made-up price)
---------------------------------------------------------------------------
local RANK = { high = 4, medium = 3, low = 2, stale = 1, unknown = 0 }
local valueCache, valueCacheT = {}, 0

function Farm.Value(id, mode)
  mode = mode or Farm.Opt("farmValue")
  local info = U.ItemInfo(id)
  local vendor = info and info.sellPrice or nil          -- nil: the game has not told us yet (not "worth nothing")
  local best
  if vendor and vendor > 0 then best = { copper = vendor, source = "vendor", conf = "high" } end
  if mode ~= "vendor" and SC.Price and SC.Price.Auction then
    local ok, r = pcall(SC.Price.Auction, SC.Price, id)
    if ok and r and tonumber(r.value) and r.value > 0 then
      local cut = (SC.Price.fees and SC.Price.fees.cut) or 0.05
      local net = math.floor(r.value * (1 - cut))
      if not best or net > best.copper then
        best = { copper = net, source = "auction", conf = r.conf or "unknown", from = r.source, ageDays = r.ageDays }
      end
    end
  end
  if best then return best end
  return nil, (info ~= nil) and "no price" or "not loaded"
end

local cachedValue
function Farm.CachedValue(id, mode, t) return cachedValue(id, mode or Farm.Opt("farmValue"), t or now()) end
cachedValue = function(id, mode, t)
  if t - valueCacheT > 20 then valueCache = {}; valueCacheT = t end
  -- 0.4.15 review fix: one table per mode, so a refresh over hundreds of items builds no key strings
  local byMode = valueCache[mode]
  if not byMode then byMode = {}; valueCache[mode] = byMode end
  local c = byMode[id]
  if c == nil then
    local v = Farm.Value(id, mode)
    c = v or false
    byMode[id] = c
  end
  return c or nil
end

-- { auction = copper, vendor = copper, total, unpriced = units without a price, conf = weakest auction confidence, items }
function Farm.Worth(run, mode, t)
  mode = mode or Farm.Opt("farmValue")
  t = t or now()
  local w = { auction = 0, vendor = 0, total = 0, unpriced = 0, items = run and run.items or 0 }
  if not run then return w end
  local conf
  for id, n in pairs(run.loot or {}) do
    local v = cachedValue(id, mode, t)
    if v then
      w[v.source] = w[v.source] + v.copper * n
      if v.source == "auction" then
        if not conf or (RANK[v.conf] or 0) < (RANK[conf] or 0) then conf = v.conf end
        w.from = w.from or v.from
      end
    else w.unpriced = w.unpriced + n end
  end
  local e = run.extra
  if e then w.auction = w.auction + e.auction; w.vendor = w.vendor + e.vendor; w.unpriced = w.unpriced + e.none end
  w.total = w.auction + w.vendor
  w.conf = conf
  return w
end

---------------------------------------------------------------------------
-- Totals and rates
---------------------------------------------------------------------------
local function sum(tbl, kinds) local s = 0; for _, k in ipairs(kinds) do s = s + (tbl[k] or 0) end return s end

function Farm.Rate(amount, seconds)
  if not (amount and seconds) or seconds < Farm.MIN_RATE_SECONDS then return nil end
  return math.floor(amount * 3600 / seconds + 0.5)
end

-- opts: other (count mail, trade, auction money as farmed), value ("best" | "vendor"), t (the clock)
function Farm.Totals(run, opts)
  opts = opts or {}
  local t = opts.t or now()
  local s = Farm.Elapsed(run, t)
  local gold, spend = (run and run.gold) or {}, (run and run.spend) or {}
  local farmed = sum(gold, Farm.FARMED)
  local other = sum(gold, Farm.OTHER)
  local spent = sum(spend, Farm.SPEND)
  local counted = farmed + ((opts.other and other) or 0)
  local w = Farm.Worth(run, opts.value, t)
  local out = {
    seconds = s, farmed = counted, other = other, otherCounted = opts.other and true or false, spent = spent, net = counted - spent,
    worth = w, items = run and run.items or 0, xp = run and run.xp or 0, kills = run and run.kills or 0,
    counting = Farm.Counting(run),
  }
  out.farmedH = Farm.Rate(counted, s)
  out.netH = Farm.Rate(counted - spent, s)
  out.worthH = Farm.Rate(w.total, s)
  out.itemsH = Farm.Rate(out.items, s)
  out.xpH = Farm.Rate(out.xp, s)
  out.killsH = Farm.Rate(out.kills, s)
  return out
end

function Farm.Opts()
  return { other = Farm.Opt("farmOther") == true, value = Farm.Opt("farmValue") }
end

---------------------------------------------------------------------------
-- Telling what a change of money was (by what you were doing)
---------------------------------------------------------------------------
Farm.ctx = { merchant = false, mail = false, trade = false, auction = false, looting = false, tLoot = nil, tQuest = nil, tDurability = nil }
local function within(t0, t1, secs) return t0 ~= nil and t1 ~= nil and (t1 - t0) <= secs and (t1 - t0) >= -0.05 end

-- returns group ("income" | "spend"), kind
function Farm.Classify(delta, c, t)
  c = c or Farm.ctx
  t = t or now()
  if delta > 0 then
    if c.merchant then return "income", "vendor" end
    if c.trade then return "income", "trade" end
    if c.mail then return "income", "mail" end
    if c.auction then return "income", "auction" end
    if within(c.tQuest, t, 3) then return "income", "quest" end
    if c.looting or within(c.tLoot, t, 1.5) then return "income", "loot" end
    return "income", "other"
  end
  if c.merchant then
    if within(c.tDurability, t, 2) then return "spend", "repair" end
    return "spend", "purchase"
  end
  return "spend", "other"
end

---------------------------------------------------------------------------
-- Saved state
---------------------------------------------------------------------------
local function store()
  local db = SC.db
  if type(db) ~= "table" then return nil end
  if type(db.farm) ~= "table" then db.farm = {} end
  local f = db.farm
  if type(f.active) ~= "table" then f.active = {} end
  if type(f.history) ~= "table" then f.history = {} end
  return f
end
function Farm.Store() return store() end

local function key() return SC.charKey end

function Farm.Run()
  local s, k = store(), key()
  return s and k and s.active[k] or nil
end
function Farm.History()
  local s, k = store(), key()
  if not (s and k) then return {} end
  if type(s.history[k]) ~= "table" then s.history[k] = {} end
  return s.history[k]
end

Farm.session = nil
function Farm.Session()
  if not Farm.session then
    Farm.session = seedXP(Farm.NewRun("Session"))
    Farm.StartClock(Farm.session)
  end
  return Farm.session
end

local function each(fn)
  fn(Farm.Session())
  local r = Farm.Run()
  if r then fn(r) end
end

local function changed() SC:Fire("SC_FARM_CHANGED") end

---------------------------------------------------------------------------
-- Controls
---------------------------------------------------------------------------
function Farm:Start(name)
  local s, k = store(), key()
  if not (s and k) then return false, "Not ready yet." end
  local r = s.active[k]
  if r then
    if not Farm.Counting(r) then Farm.StartClock(r); changed(); return true, "Run resumed." end
    return false, "A run is already going. Pause it or stop it first."
  end
  r = seedXP(Farm.NewRun((name and name ~= "") and name or nil))
  Farm.StartClock(r)
  s.active[k] = r
  Farm.lastMoney = Farm.lastMoney or plainNumber(GetMoney and GetMoney())
  changed()
  return true, "Run started."
end
function Farm:Pause()
  local r = Farm.Run()
  if not r then return false, "No run to pause." end
  if not Farm.Counting(r) then return false, "The run is already paused." end
  Farm.StopClock(r); changed(); return true, "Run paused."
end
function Farm:ResumeRun()
  local r = Farm.Run()
  if not r then return false, "No run to resume." end
  if Farm.Counting(r) then return false, "The run is already going." end
  Farm.StartClock(r); changed(); return true, "Run resumed."
end
-- Counters back to zero; a running run keeps running, a paused one stays paused.
function Farm:ResetRun()
  local s, k = store(), key()
  local r = s and k and s.active[k]
  if not r then return false, "No run to reset." end
  local counting = Farm.Counting(r)
  local fresh = seedXP(Farm.NewRun(r.name))
  if counting then Farm.StartClock(fresh) end
  s.active[k] = fresh
  changed()
  return true, "Run reset."
end
function Farm:ResetSession()
  local counting = true
  Farm.session = seedXP(Farm.NewRun("Session"))
  if counting then Farm.StartClock(Farm.session) end
  changed()
  return true, "Session reset."
end

local function itemName(id)
  local info = U.ItemInfo(id)
  return (info and info.name) or ("item " .. tostring(id))
end

-- The figures of a run, frozen (what a saved run keeps): totals under the settings now, the best items by value.
function Farm.Summary(run, opts)
  opts = opts or Farm.Opts()
  local tt = Farm.Totals(run, opts)
  local gold, spend = {}, {}
  for kd, v in pairs(run.gold or {}) do gold[kd] = v end
  for kd, v in pairs(run.spend or {}) do spend[kd] = v end
  local rows = {}
  for id, n in pairs(run.loot or {}) do
    local v = cachedValue(id, opts.value or "best", now())
    rows[#rows + 1] = { id = id, n = n, value = v and v.copper * n or 0, source = v and v.source or nil, name = itemName(id) }
  end
  table.sort(rows, function(a, b) if a.value ~= b.value then return a.value > b.value end return a.n > b.n end)
  local top = {}
  for i = 1, math.min(#rows, Farm.TOP_ITEMS) do top[i] = rows[i] end
  local w = tt.worth
  return {
    v = 1, name = run.name, started = run.started, ended = time and time() or 0, seconds = math.floor(tt.seconds),
    gold = gold, spend = spend, farmed = tt.farmed, other = tt.other, otherCounted = tt.otherCounted, spent = tt.spent, net = tt.net,
    items = tt.items, worthAuction = w.auction, worthVendor = w.vendor, worthTotal = w.total, unpriced = w.unpriced,
    conf = w.conf, priceFrom = w.from, valueMode = opts.value or "best",
    xp = tt.xp, kills = tt.kills, top = top,
    farmedH = tt.farmedH, netH = tt.netH, worthH = tt.worthH, xpH = tt.xpH,
  }
end

-- Stop the run; save = true keeps its summary in this character's history (the newest MAX_HISTORY).
function Farm:Stop(save)
  local s, k = store(), key()
  local r = s and k and s.active[k]
  if not r then return false, "No run to stop." end
  Farm.StopClock(r)
  local sum
  if save ~= false then
    sum = Farm.Summary(r)
    local h = Farm.History()
    table.insert(h, 1, sum)
    while #h > Farm.MAX_HISTORY do table.remove(h) end
  end
  s.active[k] = nil
  changed()
  return true, save ~= false and "Run saved to your history." or "Run discarded.", sum
end
function Farm:DeleteHistory(i)
  local h = Farm.History()
  if h[i] then table.remove(h, i); changed(); return true end
  return false
end
function Farm:ClearHistory()
  local s, k = store(), key()
  if s and k then s.history[k] = {} end
  changed()
end

---------------------------------------------------------------------------
-- Text
---------------------------------------------------------------------------
-- Money as figures (the Kit's coin colours); a whole number of silver reads "40s", a whole number of gold "15g" (no "0c" or "0s" tail).
function Farm.Money(copper, plain)
  copper = math.floor(tonumber(copper) or 0)
  local c = math.abs(copper)
  local t = K.Money(c, plain)
  if c >= 100 and c % 100 == 0 then
    t = (plain and t:gsub(" 0c$", "")) or t:gsub(" 0|c%x%x%x%x%x%x%x%xc|r$", "")
  end
  if c >= 10000 and math.floor(c / 100) % 100 == 0 then
    t = (plain and t:gsub(" 0s$", "")) or t:gsub(" 0|c%x%x%x%x%x%x%x%xs|r$", "")
  end
  return (copper < 0 and "-" or "") .. t
end
function Farm.Clock(seconds)
  seconds = math.floor(tonumber(seconds) or 0)
  local h, m, s = math.floor(seconds / 3600), math.floor(seconds / 60) % 60, seconds % 60
  if h > 0 then return string.format("%d:%02d:%02d", h, m, s) end
  return string.format("%d:%02d", m, s)
end
local function plainNum(n)
  local s = tostring(math.floor(tonumber(n) or 0)):reverse():gsub("(%d%d%d)", "%1,"):reverse():gsub("^,", "")
  return (s)
end
Farm.Num = plainNum

local CONF = { high = "high confidence", medium = "medium confidence", low = "low confidence", stale = "old prices", unknown = "unconfirmed prices" }
-- One sentence for what the item value is made of (a tooltip, the export).
function Farm.WorthNote(w, mode)
  local parts = {}
  if (w.auction or 0) > 0 then
    parts[#parts + 1] = "auction " .. Farm.Money(w.auction, true) .. " after the auction house's cut" ..
      ((w.from or w.conf) and (" (" .. (w.from or "auction data") .. ", " .. (CONF[w.conf] or "unconfirmed") .. ")") or "")
  end
  if (w.vendor or 0) > 0 then parts[#parts + 1] = "vendor " .. Farm.Money(w.vendor, true) end
  if #parts == 0 then parts[1] = "no priced items yet" end
  local s = table.concat(parts, ", ")
  if (w.unpriced or 0) > 0 then s = s .. "; " .. w.unpriced .. " item" .. (w.unpriced == 1 and "" or "s") .. " without a price (not counted)" end
  if mode == "vendor" then s = s .. "; vendor prices only (by your setting)" end
  return s
end

local function datestr(t)
  if t and t > 0 and date then return date("%Y-%m-%d %H:%M", t) end
  return "?"
end

-- A run's text (a summary table, or a live run: it is frozen first).
function Farm.Export(sum, charName)
  if sum.gold == nil and sum.acc ~= nil then sum = Farm.Summary(sum) end
  local lines = {}
  local function add(s) lines[#lines + 1] = s end
  add("H3z0 UI farming run" .. (sum.name and (": " .. sum.name) or "") .. (charName and (" (" .. charName .. ")") or ""))
  add("Started " .. datestr(sum.started) .. ", counted time " .. Farm.Clock(sum.seconds))
  local function rate(v) return v and (Farm.Money(v, true) .. "/h") or "after a minute" end
  local farmedKinds = {}
  for _, kd in ipairs(Farm.FARMED) do if (sum.gold[kd] or 0) > 0 then farmedKinds[#farmedKinds + 1] = Farm.LABEL[kd]:lower() .. " " .. Farm.Money(sum.gold[kd], true) end end
  add("Gold farmed: " .. Farm.Money(sum.farmed, true) .. (#farmedKinds > 0 and (" (" .. table.concat(farmedKinds, ", ") .. ")") or "") .. ", " .. rate(sum.farmedH))
  local otherKinds = {}
  for _, kd in ipairs(Farm.OTHER) do if (sum.gold[kd] or 0) > 0 then otherKinds[#otherKinds + 1] = Farm.LABEL[kd]:lower() .. " " .. Farm.Money(sum.gold[kd], true) end end
  if (sum.other or 0) > 0 then
    add("Other income: " .. Farm.Money(sum.other, true) .. " (" .. table.concat(otherKinds, ", ") .. ")" .. (sum.otherCounted and " counted in the figures above" or ", not counted as farmed"))
  end
  local spentKinds = {}
  for _, kd in ipairs(Farm.SPEND) do if (sum.spend[kd] or 0) > 0 then spentKinds[#spentKinds + 1] = (Farm.LABEL[kd] or "Other spending"):lower() .. " " .. Farm.Money(sum.spend[kd], true) end end
  add("Spent: " .. Farm.Money(sum.spent, true) .. (#spentKinds > 0 and (" (" .. table.concat(spentKinds, ", ") .. ")") or ""))
  add("Net: " .. Farm.Money(sum.net, true) .. ", " .. rate(sum.netH))
  add("Items looted: " .. plainNum(sum.items) .. "; estimated value " .. Farm.Money(sum.worthTotal or 0, true) .. " (" ..
    Farm.WorthNote({ auction = sum.worthAuction, vendor = sum.worthVendor, unpriced = sum.unpriced, conf = sum.conf, from = sum.priceFrom }, sum.valueMode) ..
    "), " .. rate(sum.worthH) .. ". Item value is an estimate and is not part of the gold figures.")
  if (sum.xp or 0) > 0 or (sum.kills or 0) > 0 then
    add("Experience: " .. plainNum(sum.xp) .. (sum.xpH and (", " .. plainNum(sum.xpH) .. "/h") or "") .. "; kills that gave experience: " .. plainNum(sum.kills))
  end
  if sum.top and #sum.top > 0 then
    local t = {}
    for _, it in ipairs(sum.top) do t[#t + 1] = it.name .. " x" .. it.n .. (it.value and it.value > 0 and (" (" .. Farm.Money(it.value, true) .. ")") or "") end
    add("Best items: " .. table.concat(t, ", "))
  end
  local out = table.concat(lines, "\n")
  -- colour codes never go into an export
  return (out:gsub("|c%x%x%x%x%x%x%x%x", ""):gsub("|r", ""))
end

---------------------------------------------------------------------------
-- Events
---------------------------------------------------------------------------
local ctx = Farm.ctx

SC:On("MERCHANT_SHOW", function() ctx.merchant = true end)
SC:On("MERCHANT_CLOSED", function() ctx.merchant = false end)
SC:On("MAIL_SHOW", function() ctx.mail = true end)
SC:On("MAIL_CLOSED", function() ctx.mail = false end)
SC:On("TRADE_SHOW", function() ctx.trade = true end)
SC:On("TRADE_CLOSED", function() ctx.trade = false end)
SC:On("AUCTION_HOUSE_SHOW", function() ctx.auction = true end)
SC:On("AUCTION_HOUSE_CLOSED", function() ctx.auction = false end)
SC:On("LOOT_OPENED", function() ctx.looting = true; ctx.tLoot = now() end)
SC:On("LOOT_CLOSED", function() ctx.looting = false; ctx.tLoot = now() end)
SC:On("CHAT_MSG_MONEY", function() ctx.tLoot = now() end)       -- (the event only; its text is never read)
SC:On("QUEST_TURNED_IN", function() ctx.tQuest = now() end)

-- A repair costs money and then reports the damage mended: the other order is handled when the durability event arrives.
SC:On("UPDATE_INVENTORY_DURABILITY", function()
  local t = now()
  ctx.tDurability = t
  local last = Farm.lastSpend
  if last and last.kind == "purchase" and ctx.merchant and (t - last.t) <= 2 then
    local amount = last.amount
    last.kind = "repair"
    each(function(run)
      if run.spend.purchase and run.spend.purchase >= amount and run.t0 then
        run.spend.purchase = run.spend.purchase - amount
        run.spend.repair = (run.spend.repair or 0) + amount
      end
    end)
  end
end)

function Farm.OnMoney(newMoney, t)
  newMoney = plainNumber(newMoney)
  if not newMoney then Farm.lastMoney = nil; return end        -- a secret answer: no baseline until it is plain again
  local old = Farm.lastMoney
  Farm.lastMoney = newMoney
  if old == nil then return end
  local delta = newMoney - old
  if delta == 0 then return end
  t = t or now()
  local group, kind = Farm.Classify(delta, ctx, t)
  local amount = math.abs(delta)
  each(function(run) Farm.AddMoney(run, group == "spend" and "spend" or "income", kind, amount) end)
  if group == "spend" then Farm.lastSpend = { kind = kind, amount = amount, t = t } end
  changed()
end
SC:On("PLAYER_MONEY", function() Farm.OnMoney(GetMoney and GetMoney()) end)

-- Loot lines about you ("You receive loot: [item]x2."): from the game's own patterns where it has them.
local function lootPatterns()
  local out = {}
  local function conv(fmt)
    if type(fmt) ~= "string" then return nil end
    local p = fmt:gsub("([%^%$%(%)%.%[%]%*%+%-%?])", "%%%1")
    p = p:gsub("%%s", "(.+)"):gsub("%%d", "(%%d+)")
    return "^" .. p .. "$"
  end
  for _, g in ipairs({ LOOT_ITEM_SELF_MULTIPLE, LOOT_ITEM_SELF }) do local p = conv(g); if p then out[#out + 1] = p end end
  return out
end
function Farm.ParseLoot(text)
  if type(text) ~= "string" then return nil end
  local mine
  Farm.pats = Farm.pats or lootPatterns()
  if #Farm.pats > 0 then
    for _, p in ipairs(Farm.pats) do if text:match(p) then mine = true; break end end
  else
    mine = text:match("^You receive loot") ~= nil
  end
  if not mine then return nil end
  local id = tonumber(text:match("|Hitem:(%d+)"))
  if not id then return nil end
  local n = tonumber(text:match("|rx(%d+)")) or tonumber(text:match("x(%d+)%.?$")) or 1
  return id, n
end

SC:On("CHAT_MSG_LOOT", function(_, text)
  if U.IsSecret(text) then Farm.unreadLoot = (Farm.unreadLoot or 0) + 1; return end
  local id, n = Farm.ParseLoot(text)
  if not id then return end
  local v = Farm.Value(id, Farm.Opt("farmValue"))
  each(function(run) Farm.AddItem(run, id, n, v) end)
  changed()
end)

-- Experience: the gain between two updates (a level-up adds what was left of the old level).
local levelUp = false
SC:On("PLAYER_LEVEL_UP", function() levelUp = true end)
function Farm.OnXP(cur, max, lvlUp)
  cur, max = plainNumber(cur), plainNumber(max)
  if not (cur and max) then return end
  local gain
  each(function(run)
    local lx, lm = run.lastXP, run.lastXPMax
    local g
    if lx ~= nil then
      if lvlUp and lm then g = math.max(0, lm - lx) + cur
      elseif cur >= lx then g = cur - lx end
    end
    run.lastXP, run.lastXPMax = cur, max
    if g and g > 0 then Farm.AddXP(run, g, false) end
  end)
  changed()
end
SC:On("PLAYER_XP_UPDATE", function(_, unit)
  if unit and not U.IsSecret(unit) and unit ~= "player" then return end
  local lv = levelUp; levelUp = false
  Farm.OnXP(UnitXP and UnitXP("player"), UnitXPMax and UnitXPMax("player"), lv)
end)
SC:On("CHAT_MSG_COMBAT_XP_GAIN", function() each(function(run) Farm.AddXP(run, 0, true) end); changed() end)

---------------------------------------------------------------------------
-- A run across /reload and logout
---------------------------------------------------------------------------
SC:On("PLAYER_LOGOUT", function()
  local r = Farm.Run()
  if r and Farm.Counting(r) then Farm.StopClock(r); r.autoPaused = time and time() or 0 end
end)

function Farm.Adopt()
  local r = Farm.Run()
  if not r then return end
  if r.t0 then
    -- running when the game stopped without a logout (a crash): the time since is unknown, so it stays paused for you
    r.t0 = nil
    r.autoPaused = nil
    r.note = "paused after the game closed unexpectedly"
  elseif r.autoPaused and time and (time() - r.autoPaused) <= Farm.RELOAD_GRACE then
    Farm.StartClock(r)       -- a /reload: carry on
  end
end

SC:OnReady(function()
  -- the settings the account may not have yet (additive; saved values stay)
  if SC.settings then for k, v in pairs(Farm.DEFAULTS) do if SC.settings[k] == nil then SC.settings[k] = v end end end
  store()
  Farm.Adopt()
  Farm.Session()
  Farm.lastMoney = plainNumber(GetMoney and GetMoney())
  if UnitXP then
    local cur, max = plainNumber(UnitXP("player")), plainNumber(UnitXPMax and UnitXPMax("player"))
    each(function(run) run.lastXP, run.lastXPMax = cur, max end)
  end
  if Farm.BuildCard then Farm.BuildCard() end
  changed()
end)

---------------------------------------------------------------------------
-- Slash command and probe line
---------------------------------------------------------------------------
local function say(ok, msg) SC:Print(msg) end

function Farm.StatusLines()
  local o = Farm.Opts()
  local lines = {}
  local function one(label, run)
    local t = Farm.Totals(run, o)
    lines[#lines + 1] = string.format("%s %s%s: farmed %s%s, net %s%s, loot value %s%s, %s item%s%s", label, Farm.Clock(t.seconds), t.counting and "" or " (paused)",
      Farm.Money(t.farmed, true), t.farmedH and (" (" .. Farm.Money(t.farmedH, true) .. "/h)") or "", Farm.Money(t.net, true),
      t.netH and (" (" .. Farm.Money(t.netH, true) .. "/h)") or "", Farm.Money(t.worth.total, true), t.worthH and (" (" .. Farm.Money(t.worthH, true) .. "/h)") or "",
      plainNum(t.items), t.items == 1 and "" or "s", (t.worth.unpriced or 0) > 0 and (", " .. t.worth.unpriced .. " without a price") or "")
  end
  local r = Farm.Run()
  if r then one("Run", r) else lines[#lines + 1] = "No run going. /h3z0ui farm start begins one." end
  one("Session", Farm.Session())
  return lines
end

SC:RegisterSlash("farm", "farming tracker: start [name], pause, resume, stop, reset, show, hide, window, status, export, clear", function(arg)
  arg = arg or ""
  local a, rest = arg:match("^%s*(%S*)%s*(.-)%s*$")
  a = (a or ""):lower()
  if a == "start" then
    local ok, msg = Farm:Start(rest)
    say(ok, msg)
    if ok and not Farm.Opt("farmShow") then SC.settings.farmShow = true; SC:Fire("SC_SETTINGS_CHANGED", "farmShow", true) end
  elseif a == "pause" then say(Farm:Pause())
  elseif a == "resume" then say(Farm:ResumeRun())
  elseif a == "stop" then
    local ok, msg, sum = Farm:Stop(rest:lower() ~= "discard")
    say(ok, msg)
    if sum then for line in Farm.Export(sum, SC.player and SC.player.name):gmatch("[^\n]+") do SC:Print(line) end end
  elseif a == "reset" then
    if rest:lower() == "session" then say(Farm:ResetSession()) else say(Farm:ResetRun()) end
  elseif a == "show" or a == "hide" then
    SC.settings.farmShow = (a == "show")
    SC:Fire("SC_SETTINGS_CHANGED", "farmShow", SC.settings.farmShow)
    SC:Print("Farming tracker " .. (a == "show" and "shown" or "hidden") .. ".")
  elseif a == "" then
    -- 0.4.56 (owner: the farming window "is WAAAAY to big ... similar to the xp per hour window"): /h3z0ui farm shows or hides the small
    -- gold tracker; the full window is /h3z0ui farm window (or Details on the tracker)
    SC.settings.farmShow = not (Farm.Opt("farmShow") == true)
    SC:Fire("SC_SETTINGS_CHANGED", "farmShow", SC.settings.farmShow)
  elseif a == "window" then
    if Farm.ToggleWindow then Farm.ToggleWindow() else SC:Print("The farming window is not available.") end
  elseif a == "status" then
    for _, line in ipairs(Farm.StatusLines()) do SC:Print(line) end
  elseif a == "export" then
    local h = Farm.History()
    local r = Farm.Run()
    local sum = r and Farm.Summary(r) or h[1]
    if not sum then SC:Print("Nothing to export yet: start a run first.") return end
    for line in Farm.Export(sum, SC.player and SC.player.name):gmatch("[^\n]+") do SC:Print(line) end
  elseif a == "clear" then
    if rest:lower() == "confirm" then Farm:ClearHistory(); SC:Print("Farming history cleared.")
    else SC:Print("This deletes this character's saved runs. /h3z0ui farm clear confirm to do it.") end
  else
    SC:Print("/h3z0ui farm start [name] | pause | resume | stop [discard] | reset [session] | show | hide | window | status | export | clear")
  end
end)

function Farm:ProbeLine()
  local r = Farm.Run()
  local h = Farm.History()
  local s = Farm.Session()
  local card = Farm.card
  return string.format("farm: tracker %s (%s) | run %s | session %s counting, %d items | history %d/%d | priced by %s, other income %s | %s | unread loot lines %d | %s",
    Farm.Opt("farmShow") and "shown" or "hidden", tostring(Farm.Opt("farmMode")),
    r and (Farm.Counting(r) and ("counting " .. Farm.Clock(Farm.Elapsed(r))) or ("paused " .. Farm.Clock(Farm.Elapsed(r)))) or "none",
    Farm.Clock(Farm.Elapsed(s)), s.items or 0, #h, Farm.MAX_HISTORY, tostring(Farm.Opt("farmValue")), Farm.Opt("farmOther") and "counted" or "kept apart",
    SC.Price and SC.Price.Auction and "auction prices: available" or "auction prices: none",
    Farm.unreadLoot or 0, (card and card:IsShown()) and "card on screen" or "card not shown")
end

-- Add the line to /h3z0ui probe without touching Diagnostics: it asks the Ledger for its line.
if L and L.ProbeLine then
  local base = L.ProbeLine
  function L:ProbeLine()
    local ok, r = pcall(base, self)
    local ok2, f = pcall(Farm.ProbeLine, Farm)
    return (ok and r or "ledger: line unavailable") .. "\n" .. (ok2 and f or ("farm: " .. tostring(f)))
  end
end

BINDING_HEADER_STORMCALLFARM = "H3z0 UI farming"
BINDING_NAME_STORMCALL_FARM = "Show or hide the farming tracker"
BINDING_NAME_STORMCALL_FARM_WINDOW = "Open or close the farming window"

-- Entries for the Ledger shortcut's right-click menu (Addons.lua A.list menu = ...).
function Farm:MenuEntries()
  local r = Farm.Run()
  local list = {}
  list[#list + 1] = { "Farming window", function() if Farm.ToggleWindow then Farm.ToggleWindow() end end }
  if not r then list[#list + 1] = { "Start a farming run", function() Farm:Start() end }
  elseif Farm.Counting(r) then list[#list + 1] = { "Pause the farming run", function() Farm:Pause() end }
  else list[#list + 1] = { "Resume the farming run", function() Farm:ResumeRun() end } end
  list[#list + 1] = { Farm.Opt("farmShow") and "Hide the farming tracker" or "Show the farming tracker", function()
    SC.settings.farmShow = not Farm.Opt("farmShow"); SC:Fire("SC_SETTINGS_CHANGED", "farmShow", SC.settings.farmShow)
  end }
  return list
end
