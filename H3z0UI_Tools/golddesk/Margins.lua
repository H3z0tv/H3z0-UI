-- Margins: what the materials in your bags are worth at the auction house against a vendor.
--
-- Read-only arithmetic on what the Sell list already knows: for each trade good in your bags with a price, the auction
-- house's net per item (after the cut and deposit, Sell.lua) minus what a vendor pays, as a gold margin and a return on
-- the vendor price. Where a merchant's buy price was seen (Price:VendorBuy), the margin of buying it there and selling it
-- here is shown too. Nothing is bought, listed or sold; a listing may never sell, and every figure says how old its price is.

local SC = H3z0UI_SB
local U = SC.U
local M = SC.Market

local G = {}
M.Margins = G

-- A trade good is classID 7. -> list of { entry, itemID, net, vendor, margin, roi, count, total, buy, flip, flipRoi }, best total margin first
function G:List()
  local out = {}
  for _, e in ipairs(M.Eligible:View("all")) do
    local it = U.ItemInfo(e.link or e.itemID)
    if it and it.classID == 7 and e.s then
      local s = e.s
      local margin = s.net - (s.vendor or 0)
      local row = { entry = e, itemID = e.itemID, name = e.name, net = s.net, vendor = s.vendor or 0, margin = margin,
        roi = (s.vendor or 0) > 0 and (margin / s.vendor) or nil, count = e.count, total = margin * e.count, conf = s.conf, age = s.age, tag = s.tag }
      local buy = SC.Price:VendorBuy(e.itemID)
      if buy and buy > 0 then
        row.buy = buy
        row.flip = s.net - buy
        row.flipRoi = row.flip / buy
      end
      table.insert(out, row)
    end
  end
  table.sort(out, function(a, b)
    if a.total ~= b.total then return a.total > b.total end
    return (a.name or "") < (b.name or "")
  end)
  return out
end

-- "+1g 20s" / "-35s": a signed amount of money.
function G.Signed(copper)
  copper = math.floor(copper or 0)
  if copper == 0 then return U.Money(0, true) end
  return (copper > 0 and "+" or "-") .. U.Money(math.abs(copper), true)
end

-- "+40%" / "-12%" / "n/a"
function G.Percent(r)
  if not r then return "n/a" end
  local x = r * 100
  local v = x >= 0 and math.floor(x + 0.5) or -math.floor(-x + 0.5)
  if v > 999 then return ">+999%" end
  if v < -999 then return "<-999%" end
  return (v > 0 and "+" or "") .. v .. "%"
end

-- The session line: from the gold counter the Market tab already keeps. -> text or nil
function G:SessionText()
  local s = M.Session and M:Session()
  if not s or s.hours <= 0 then return nil end
  local sign = s.money >= 0 and "+" or "-"
  local text = "This session: " .. sign .. U.Money(math.abs(s.money), true) .. " in " .. U.Duration(s.hours * 3600)
  if s.hours >= 0.25 then text = text .. " (" .. (s.goldPerHour >= 0 and "" or "-") .. U.Money(math.floor(math.abs(s.goldPerHour)), true) .. " an hour)" end
  return text
end
