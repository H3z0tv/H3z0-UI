-- Scan.lua: two additions to the auction price sources, both read-only.
--
-- 1. Stalled-list fallback. Another Forever addon's author reports that the
--    game's "replicate list ready" event doesn't always arrive on Forever
--    even though the list is there (ForeverProfit AuctionScan.lua, MIT; a
--    report, not something verified on this client). Scanner.lua waits for
--    that event; if it hasn't come a few seconds after a scan was asked
--    for, this asks the game how many rows it holds and, when there are
--    some, reads them itself (same slices, same storage). If the event does
--    arrive, nothing here runs. Stormcall still never sends searches.
-- 2. TradeSkillMaster prices, when TSM's own API is present (an addon's
--    published price API, like Auctionator's): used after Auctionator and
--    before Stormcall's own scans. Nothing is read when TSM isn't installed.

local SC = H3z0UI_SB
local U = SC.U
local M = SC.Market
local S = M.Scanner

local FALLBACK_AT = { 3, 8 }   -- seconds after the request

local function rowsAvailable()
  local C = C_AuctionHouse
  if not (C and C.GetNumReplicateItems and C.GetReplicateItemInfo) then return 0 end
  return U.Num(U.Safe(C.GetNumReplicateItems)) or 0
end

-- 0.4.53 (owner: a scan's tooltip prices were wrong until the item was searched; the live probe showed this read path was used): the
-- list was read the moment any rows were there, 3 seconds in, while the game could still be sending it. Now it is read only once the
-- number of rows has stopped growing between two checks a second apart, through the scanner's own reader (so rows whose item is still
-- loading get their second read too, and rows that arrive while it reads are read as well).
S.STALL_POLLS = 25
local function readSelf(job)
  if not job or S.job ~= job or job.n then return false end
  local n = rowsAvailable()
  if n <= 0 then job.lastCount = nil; return false end
  if job.lastCount ~= n then job.lastCount = n; return false end   -- still arriving (or first look): check again
  job.fallback = true
  return S.Begin(n)
end
S.ReadStalled = readSelf

local function arm(job)
  local polls = 0
  local function poll()
    if S.job ~= job or job.n or job.kind ~= "replicate" then return end
    polls = polls + 1
    if readSelf(job) then return end
    if polls < S.STALL_POLLS then C_Timer.After(1, poll) end
  end
  C_Timer.After(FALLBACK_AT[1], poll)
end

local startOrig = S.Start
function S:Start(auto, statsOnly)
  local ok = startOrig(self, auto, statsOnly)
  if ok and S.job and S.job.kind == "replicate" then arm(S.job) end
  return ok
end

---------------------------------------------------------------------------
-- TradeSkillMaster price source
---------------------------------------------------------------------------
-- TSM_API.GetCustomPriceValue(priceString, "i:<itemID>") -> copper or nil.
-- The default source is the realm market value, then regional figures,
-- then the cheapest buyout; SC.settings.tsmSource may override it.
local TSM_DEFAULT = "first(dbmarket, dbregionmarketavg, dbhistorical, dbminbuyout)"

local function tsm()
  local api = rawget(_G, "TSM_API")
  if type(api) == "table" and type(api.GetCustomPriceValue) == "function" then return api end
end

M.TSMAdapter = {
  name = "TradeSkillMaster",
  available = function() return tsm() ~= nil end,
  get = function(itemID)
    local api = tsm()
    if not api then return nil end
    local src = (SC.settings and SC.settings.tsmSource) or TSM_DEFAULT
    local ok, value = pcall(api.GetCustomPriceValue, src, "i:" .. tostring(itemID))
    value = ok and U.Num(value) or nil
    if not value or value <= 0 then return nil end
    -- TSM doesn't say how old its data is or how deep the market: never "high".
    return { value = math.floor(value), source = "TradeSkillMaster", conf = "medium", ageDays = nil, ageUnknown = true }
  end,
}

local function insertAdapter()
  local list = SC.Price.adapters
  for _, a in ipairs(list) do if a == M.TSMAdapter then return end end
  table.insert(list, 2, M.TSMAdapter)   -- after Auctionator, before Stormcall scans
end
insertAdapter()
