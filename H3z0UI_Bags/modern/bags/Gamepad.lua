-- Bags with a gamepad (ConsolePort's interface cursor), the way the game's own bags work with it.
--  - Every bags window (bags, bank) and the item card is given to the cursor (ConsolePort:AddInterfaceCursorFrame) before it first
--    shows, so opening the bags brings the cursor in, as it does for the game's bags; the cursor starts on your first item.
--  - The tiles are the game's own container item buttons on frames holding the bag's number, so the cursor's clicks, its item menu
--    (use, equip, split, delete) and drag and drop are the game's.
--  - The window scrolls itself (it is not a scroll frame): when the cursor comes to a tile on the first or last row in view, the
--    window scrolls a row so the next row is there to move to.
--  - The small "more" button on a hovered tile is not shown while the cursor is on: it would sit in the cursor's way between tiles
--    (ConsolePort's own item menu does that job).
-- Nothing of ConsolePort is changed: only its published functions are called, each in pcall.

local SC = H3z0UI_SB
local B = SC and SC.Bags
if not B then return end

local G = {}
B.Gamepad = G

local function CP()
  local c = _G.ConsolePort
  if type(c) == "table" and type(c.AddInterfaceCursorFrame) == "function" then return c end
end

-- whether the gamepad cursor is up now
function G:Active()
  local c = CP()
  if not (c and c.IsCursorActive) then return false end
  local ok, on = pcall(c.IsCursorActive, c)
  return ok and on and true or false
end

local added = {}
function G:Register(frame)
  local c = CP()
  if not (c and frame) or added[frame] then return end
  local ok, r = pcall(c.AddInterfaceCursorFrame, c, frame)
  if ok and r ~= false then added[frame] = true end
end

function G:RegisterAll()
  if not CP() then return end
  for _, w in pairs(B.windows or {}) do G:Register(w) end
  for _, name in ipairs({ "H3z0UISBBagsInspector", "H3z0UISBGearCompare" }) do
    if _G[name] then G:Register(_G[name]) end
  end
end

-- the window and layout entry of a tile
local function locate(t)
  for _, w in pairs(B.windows or {}) do
    local L = w.lastLayout
    if L and L.tiles then
      for _, p in ipairs(L.tiles) do if p.t == t then return w, L, p end end
    end
  end
end

-- keep the cursor's tile in view with a row to spare above and below it
function G:Follow(t)
  if not G:Active() then return end
  local c = CP()
  if c.IsCursorNode then
    local ok, cur = pcall(c.IsCursorNode, c, t)
    if ok and not cur then return end      -- the mouse, not the cursor
  end
  local w, L, p = locate(t)
  if not (w and L and p and w.state) then return end
  local st = w.state
  local off = st.scroll or 0
  local margin = (L.rh or p.h or 40) + 2
  local want = off
  if p.y - off < margin and off > 0 then
    want = math.max(0, p.y - margin)
  elseif p.y + p.h - off > L.viewH - margin then
    want = math.min(math.max(0, L.contentH - L.viewH), p.y + p.h + margin - L.viewH)
  end
  if want ~= off and not InCombatLockdown() then
    st.scroll = want
    B:ScrollWindow(w)
    if c.SetCursorNodeIfActive then pcall(c.SetCursorNodeIfActive, c, t) end    -- the tile moved: the cursor goes with it
  end
end

-- the first item in a window, top left
local function firstTile(w)
  local L = w and w.lastLayout
  if not (L and L.tiles) then return nil end
  local best
  for _, p in ipairs(L.tiles) do
    local t = p.t
    if t and t:IsShown() and t.item and (not best or p.y < best.y or (p.y == best.y and p.x < best.x)) then best = p end
  end
  return best and best.t or nil
end

if hooksecurefunc then
  -- a window is given to the cursor when it is built, before it first shows
  hooksecurefunc(B, "Win", function() G:RegisterAll() end)
  hooksecurefunc(B, "ShowWindow", function(_, kind)
    G:RegisterAll()
    local w = B.windows and B.windows[kind or "bags"]
    local c = CP()
    if not (w and c and c.SetCursorNodeIfActive) then return end
    local function place()
      if not (w:IsShown() and G:Active()) then return end
      local cur = c.GetCursorNode and select(2, pcall(c.GetCursorNode, c))
      -- leave the cursor where it is when it is already in this window
      if cur and cur.IsObjectType and cur:IsObjectType("Frame") then
        local f = cur
        for _ = 1, 8 do
          if not f then break end
          if f == w then return end
          f = f.GetParent and f:GetParent()
        end
      end
      local t = firstTile(w)
      if t then pcall(c.SetCursorNodeIfActive, c, t) end
    end
    if C_Timer and C_Timer.After then C_Timer.After(0.05, place) else place() end
  end)
  hooksecurefunc(B, "TileEnter", function(_, t) G:Follow(t) end)
  -- the item card and the compare panel are made on first use
  if type(B.Inspect) == "function" then hooksecurefunc(B, "Inspect", function() G:RegisterAll() end) end
end

-- ConsolePort loading after us (or its cursor module on demand)
SC:On("ADDON_LOADED", function(_, name)
  if type(name) == "string" and name:find("^ConsolePort") then G:RegisterAll() end
end)
SC:OnReady(function() G:RegisterAll() end)
