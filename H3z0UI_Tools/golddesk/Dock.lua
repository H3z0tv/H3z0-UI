-- The H3z0 UI strip on the auction house window: our logo and name, then
-- the tool buttons (scan, sell list) in one place instead of loose
-- buttons floating over the game's window. Built once; the scanner and the
-- sell list add their buttons to it.

local SC = H3z0UI_SB
local K = SC.Kit
local M = SC.Market

local dock
local function layout()
  if not dock then return end
  local x = dock.lead
  for _, b in ipairs(dock.buttons) do
    if b.wanted then
      b:ClearAllPoints(); b:SetPoint("LEFT", dock, "LEFT", x, 0)
      b:SetAlpha(1); b.rawShow(b)
      x = x + (tonumber(b:GetWidth()) or 90) + 6
    else
      b.rawHide(b)
    end
  end
  dock:SetWidth(math.max(dock.lead + 4, x + 2))
  dock:SetShown(x > dock.lead)
end

function M.Dock(host)
  if dock then return dock end
  host = host or _G.AuctionHouseFrame or _G.AuctionFrame
  if not host then return nil end
  dock = CreateFrame("Frame", "H3z0UISBAuctionDock", host)
  dock:SetHeight(30)
  dock:SetPoint("BOTTOMRIGHT", host, "TOPRIGHT", -12, 2)
  dock:SetFrameStrata("DIALOG")
  dock:SetFrameLevel((host.GetFrameLevel and host:GetFrameLevel() or 1) + 30)
  -- the H3z0 UI strip: our window background, our logo and name
  local SL = SC.Stormlight
  if SC.Surface and SC.Surface.Strip then
    local x = SC.Surface.Strip(dock)
    dock.bg = x.body
  else
    SL.Plate(dock, "S"); dock.sl:SetFillAlpha(0.94)
    dock.bg, dock.edge = dock.sl.fill, dock.sl.rim
  end
  dock.mark = K.Logo(dock, 12); dock.mark:SetPoint("LEFT", 10, 0)
  local markW = tonumber(dock.mark:GetWidth()) or 24
  dock.name = K.Text(dock, "title", 15, "tx"); dock.name:SetPoint("LEFT", dock.mark, "RIGHT", 7, -1); dock.name:SetText("H3z0 UI")
  dock.rule = SL.Hairline(dock, 0.24, "ARTWORK"); dock.rule:SetSize(1, 16)
  dock.lead = 10 + markW + 7 + (tonumber(dock.name:GetStringWidth()) or 70) + 12
  dock.rule:SetPoint("LEFT", dock, "LEFT", dock.lead - 6, 0)
  dock.lead = dock.lead + 2
  dock.buttons = {}
  return dock
end

-- Adds a button; the returned button shows and hides through the usual
-- SetShown / Show / Hide, and the strip follows.
function M.DockButton(host, label, tip, onClick)
  local d = M.Dock(host)
  if not d then return nil end
  local b = K.BrandButton(d, label, onClick, false)
  b.tooltip = tip
  b:SetScript("OnEnter", function(self)
    if self.paintHover then self.paintHover(true) end
    if self.tooltip then SC.Tip.Label(self, self.tooltip, "bottom") end
  end)
  b:SetScript("OnLeave", function(self) if self.paintHover then self.paintHover(false) end SC.Tip.Hide(self) end)
  b.rawShow, b.rawHide = b.Show, b.Hide
  b.wanted = true
  b.SetShown = function(self, on) self.wanted = on and true or false; layout() end
  b.Show = function(self) self.wanted = true; layout() end
  b.Hide = function(self) self.wanted = false; layout() end
  table.insert(d.buttons, b)
  layout()
  return b
end
