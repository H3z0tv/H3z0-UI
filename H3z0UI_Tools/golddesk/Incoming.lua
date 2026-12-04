-- The auction house's Auctions tab: one quiet line beside Cancel Auction that adds up the "Incoming Amount" of every sold auction
-- (owner request 2026-11-15: "having to manually add up all of those buyout price incoming amounts is quite frustrating").
-- Read-only: C_AuctionHouse.GetNumOwnedAuctions / GetOwnedAuctionInfo, the same rows the game lists. Nothing is cancelled or posted.
local SC = H3z0UI_SB
local U = SC.U
local K = SC.Kit
local M = SC.Market

local I = {}
M.Incoming = I

local SOLD = (rawget(_G, "Enum") and Enum.AuctionStatus and Enum.AuctionStatus.Sold) or 1

-- -> incoming total (copper), sold rows, active rows; nil when the client can't say
function I:Totals()
  local C = rawget(_G, "C_AuctionHouse")
  if not (C and C.GetNumOwnedAuctions and C.GetOwnedAuctionInfo) then return nil end
  local n = U.Num(U.Safe(C.GetNumOwnedAuctions)) or 0
  local total, sold, active = 0, 0, 0
  for i = 1, n do
    local a = U.Safe(C.GetOwnedAuctionInfo, i)
    if type(a) == "table" then
      if a.status == SOLD then
        -- the amount the game shows on the row: the buyout, or the winning bid
        local amt = U.Num(a.buyoutAmount) or U.Num(a.bidAmount) or 0
        if amt <= 0 then amt = U.Num(a.bidAmount) or 0 end
        total, sold = total + amt, sold + 1
      else
        active = active + 1
      end
    end
  end
  return total, sold, active
end

local line
local function auctionsFrame()
  local host = rawget(_G, "AuctionHouseFrame")
  local f = host and host.AuctionsFrame
  return type(f) == "table" and f or nil
end

function I:Text()
  local total, sold, active = I:Totals()
  if not total then return "" end
  if sold == 0 then
    if active == 0 then return "" end
    return K.col(K.c.tx3, active .. (active == 1 and " listing up" or " listings up") .. " · nothing sold yet")
  end
  return K.col(K.c.tx2, "Incoming ") .. U.MoneyIcons(total, true) .. K.col(K.c.tx3, "  from " .. sold .. " sold" .. (active > 0 and (" · " .. active .. " still listed") or ""))
end

function I:Paint()
  if not line then return end
  line.text:SetText(I:Text())
  line:SetWidth(math.max(40, (line.text.GetStringWidth and line.text:GetStringWidth() or 200) + 4))
end

local function build()
  if line then return true end
  local af = auctionsFrame()
  if not af then return false end
  line = CreateFrame("Frame", "H3z0UISBAuctionsIncoming", af)
  line:SetSize(260, 20)
  local cancel = af.CancelAuctionButton
  if type(cancel) == "table" and cancel.GetObjectType then
    line:SetPoint("RIGHT", cancel, "LEFT", -14, 0)
  else
    line:SetPoint("BOTTOMRIGHT", af, "BOTTOMRIGHT", -200, 8)
  end
  line.text = K.Text(line, "semi", 12, "tx2", "RIGHT")
  line.text:SetPoint("RIGHT", line, "RIGHT", 0, 0)
  line.text:SetWordWrap(false)
  line:EnableMouse(true)
  line:SetScript("OnEnter", function(self)
    local total, sold = I:Totals()
    SC.Tip.Show(self, { title = "Incoming", lines = { { "The Incoming Amount of your " .. tostring(sold or 0) .. " sold auctions, added up: the same figures the game lists here. They arrive by mail.", nil, 0.75, 0.78, 0.82 } }, sides = { "left", "right" } })
  end)
  line:SetScript("OnLeave", function(self) SC.Tip.Hide(self) end)
  if af.HookScript then af:HookScript("OnShow", function() I:Paint() end) end
  return true
end

local function refresh()
  if SC.settings.auctionIncoming == false then if line then line:Hide() end return end
  if build() then line:Show(); I:Paint() end
end

SC:On("AUCTION_HOUSE_SHOW", function() C_Timer.After(0.5, refresh) end)
for _, ev in ipairs({ "OWNED_AUCTIONS_UPDATED", "AUCTION_HOUSE_AUCTION_CREATED", "AUCTION_CANCELED", "AUCTION_HOUSE_AUCTIONS_EXPIRED" }) do
  SC:On(ev, function() if line then I:Paint() else refresh() end end)
end
