-- Bags tab: switches, look, and which sections show.

local SC = H3z0UI_SB
local UI = SC.UI
local B = SC.Bags

local cycles = {
  sortBy = { "quality", "ilvl", "name", "type" },
}
-- The old "Icon size" and "Width: N icons" settings stay in your saved
-- variables untouched, but have no control: tiles are a fixed size in the
-- approved design, and the width is now counted in section columns.
local cycleLabel = {
  sortBy = { quality = "Quality, then item level", ilvl = "Item level", name = "Name", type = "Item type" },
}

function B:Cycle(k)
  local list = cycles[k]
  local cur = B:Get(k)
  local i = 1
  for n, v in ipairs(list) do if v == cur then i = n end end
  B:Set(k, list[(i % #list) + 1])
  return B:Get(k)
end

-- Window width in section columns (what the corner grip changes): the bags
-- window's current count, and the next one that fits on the screen.
function B:WidthColumns(kind)
  local key = kind == "bank" and "bankwindow" or "bags"
  local lay = SC.Layout and SC.Layout.Get and SC.Layout:Get(key) or {}
  local inner = (lay.width or B:DefaultWidth()) - 2 * B.style.pad
  local S = B.style
  return math.max(1, math.floor((inner + S.colGap) / (S.perSection * (B:TileSize() + S.gap) - S.gap + S.colGap)))
end
function B:CycleWidth()
  local sw = tonumber(UIParent and UIParent.GetWidth and UIParent:GetWidth()) or 1920
  local n = B:WidthColumns("bags") + 1
  if n > 4 or B:DefaultWidth(n) > sw * 0.9 then n = 1 end
  if B:DefaultWidth(n) < B.style.minW then n = n + 1 end
  for _, kind in ipairs({ "bags", "bank" }) do
    local w = B.windows[kind]
    if SC.Layout and SC.Layout.Set then SC.Layout:Set(kind == "bank" and "bankwindow" or "bags", "width", B:DefaultWidth(n)) end
    if w then w:SetWidth(B:DefaultWidth(n)); B:RefreshWindow(w) end
  end
  return n
end

-- (The original's own settings page is not used: the Modern bag settings are on H3z0 UI's Bags page.)
