-- Stormcall Bags: the item inspector and the item menu.
--
-- Inspector: Alt-click any item (or "Inspect" in its menu). A flyout docks
-- beside the bags with the item, Stormcall's verdict in one sentence, how
-- each of your specs sees it, Market's advice and value, and actions.
-- Esc or the close button hides it. Nothing in it is needed for ordinary
-- use: clicking, using, moving and selling stay Blizzard's own.
-- Item menu: the small "more" button that appears on a tile when you hover
-- it (so the actions are discoverable without a shortcut).

local SC = H3z0UI_SB
local U = SC.U
local B = SC.Bags
local K = SC.Kit

local insp
local W = 282

local function build()
  insp = CreateFrame("Frame", "H3z0UISBBagsInspector", UIParent)
  insp:SetFrameStrata("HIGH")
  insp:SetClampedToScreen(true)
  insp:EnableMouse(true)
  insp:SetWidth(W)
  -- V11: the inspector is a flyout on the ink field (ink2 at the head to ink1 at the foot, a slate rim, the medium chamfer, a soft shadow),
  -- drawn as textures on the frame so everything on it stays above. The item sits in the SL.Slot material (the same slot as the bag
  -- tiles); the verdict reads on the field beside a 3-unit bar in its signal colour.
  local SL = SC.Stormlight
  insp.plate = B.PlateOn(insp, "M", { shadow = true })
  if SC.Blackout and SC.Blackout.Ink then SC.Blackout:Ink(insp, "window", { area = "bags" }) end   -- 0.4.15 blackout
  insp.plate:SetFill(K.p.pageLo, K.p.pageHi); insp.plate:SetEdge(K.p.steel, 0.30)
  insp.close = K.IconButton(insp, "close", 24, function() B:CloseInspector() end)
  insp.close:SetPoint("TOPRIGHT", -8, -8)
  -- Item
  insp.slot = CreateFrame("Frame", nil, insp); SL.Slot(insp.slot, 48); insp.slot:SetPoint("TOPLEFT", 16, -16)
  insp.iconBg, insp.icon, insp.iconEdge = insp.slot, insp.slot.icon, insp.slot.rim
  insp.name = K.Text(insp, "title", 20, "tx"); insp.name:SetPoint("TOPLEFT", insp.iconBg, "TOPRIGHT", 12, -1); insp.name:SetWidth(W - 16 - 48 - 12 - 34)
  if insp.name.SetWordWrap then insp.name:SetWordWrap(true) end
  if insp.name.SetMaxLines then insp.name:SetMaxLines(2) end
  insp.kind = K.Text(insp, "text", 12, "tx3"); insp.kind:SetPoint("TOPLEFT", insp.name, "BOTTOMLEFT", 0, -3)
  -- Verdict block
  insp.vb = CreateFrame("Frame", nil, insp)
  insp.vb.bar = K.Tex(insp.vb, nil, "ARTWORK", K.c.brass); insp.vb.bar:SetWidth(3)   -- the verdict's colour, down the left edge
  insp.vb.bar:SetPoint("TOPLEFT", 0, -7); insp.vb.bar:SetPoint("BOTTOMLEFT", 0, 7)
  insp.vb.head = K.Text(insp.vb, "semi", 15.8, "tx"); insp.vb.head:SetPoint("TOPLEFT", 14, -10); insp.vb.head:SetWidth(W - 32 - 28)
  if insp.vb.head.SetWordWrap then insp.vb.head:SetWordWrap(true) end
  insp.vb.why = K.Text(insp.vb, "text", 12.5, "tx2"); insp.vb.why:SetPoint("TOPLEFT", insp.vb.head, "BOTTOMLEFT", 0, -4); insp.vb.why:SetWidth(W - 32 - 28)
  if insp.vb.why.SetWordWrap then insp.vb.why:SetWordWrap(true) end
  insp.vb.ev = K.Text(insp.vb, "text", 12, "tx3"); insp.vb.ev:SetPoint("TOPLEFT", insp.vb.why, "BOTTOMLEFT", 0, -6); insp.vb.ev:SetWidth(W - 32 - 28)
  if insp.vb.ev.SetWordWrap then insp.vb.ev:SetWordWrap(true) end
  -- Key/value lists
  -- Section captions: the V11 label (tracked caps, 11.5), with a slate hairline running to the right edge.
  local function caption(text)
    local fs = SL.Label(insp, text)
    fs.rule = SL.Hairline(insp, 0.14, "ARTWORK")
    fs.rule:SetPoint("LEFT", fs, "RIGHT", 8, 0); fs.rule:SetPoint("RIGHT", insp, "RIGHT", -16, 0)
    return fs
  end
  insp.lab1 = caption("Your specs")
  insp.lab2 = caption("Market")
  insp.kv = {}
  for i = 1, 8 do insp.kv[i] = { k = K.Text(insp, "text", 13, "tx3"), v = K.Text(insp, "semi", 13, "tx2", "RIGHT") } end
  -- Actions
  -- Actions are secondary buttons (the Kit glass button: raised ink, slate rim, frost on hover).
  insp.acts = {
    K.Secondary(insp, "Compare", function() B:InspectorAction("compare") end, 28),
    K.Secondary(insp, "Pin to a section", function() B:InspectorAction("pin") end, 28),
    K.Secondary(insp, "Add to wishlist", function() B:InspectorAction("wish") end, 28),
  }
  insp:Hide()
  if UISpecialFrames then table.insert(UISpecialFrames, "H3z0UISBBagsInspector") end
  B.inspector = insp
end

local function height(fs, fallback) return tonumber(fs.GetStringHeight and fs:GetStringHeight()) or fallback end

-- What GearSense and Market say about an item, in a few lines.
function B:Verdict(it)
  local G, M = SC.GearSense, SC.Market
  local out = { head = "", color = K.c.tx, why = "", ev = "", specs = {} }
  local rec = it.rec
  local res = G and it.link and it.equipLoc and it.equipLoc ~= "" and G:Evaluate(it.link) or nil
  if res and res.rows and res.rows[1] then
    local seen = {}
    for _, r in ipairs(res.rows) do
      -- each spec once (your class's other specs come after yours)
      local key = (r.spec or "?") .. ":" .. (r.role == "class" and "" or (r.role or ""))
      if not (r.role == "class" and seen[(r.spec or "?") .. ":any"]) and not seen[key] then
        seen[key] = true; seen[(r.spec or "?") .. ":any"] = true
        local vc = G.style.verdict[r.verdict] or K.c.tx3
        local who = (r.spec or "?") .. (({ current = " (current)", plan = " (plan)", other = " (other talents)", tank = " (tank)", pvp = " (PvP)" })[r.role or ""] or "")
        table.insert(out.specs, { who, G.VerdictText and G:VerdictText(r) or (G.verdictText[r.verdict] or r.verdict), vc })
      end
    end
  end
  local function clean(t) return (t or ""):match("^[^.]+"):gsub(" %(other talents%)", ""):gsub(" %(plan%)", "") end
  if rec and rec.action == "spec" then
    out.head, out.color = clean(rec.reason or "Kept"), K.p.gold
  elseif rec and rec.action == "equip" then
    out.head, out.color = (rec.reason or "Upgrade"):match("^[^.]+"), K.c.pos
  elseif rec and (rec.action == "vendor" or rec.action == "auction") then
    out.head, out.color = it.quality == 0 and "Junk" or "Not wanted by your specs", it.quality == 0 and K.c.tx3 or K.c.cau
  elseif rec then
    out.head, out.color = (M and M.ActionLabel and M:ActionLabel(rec) or ""):lower():gsub("^%l", string.upper), K.c.tx
  end
  -- The sentence of reasons: GearSense's for gear (the spec the headline is
  -- about), Market's otherwise.
  local r = res and res.primary
  if res and rec and rec.action == "spec" then
    for _, row in ipairs(res.rows) do
      if row.verdict == "upgrade" or row.verdict == "likely-upgrade" or row.verdict == "tradeoff" or row.verdict == "uncertain" then r = row break end
    end
  end
  if r and r.verdict ~= "no-data" and not (rec and rec.tool) then   -- a profession tool: the reason is the tool, not its weapon stats
    out.why = G:Why(r)
    out.ev = G:Evidence(r)
  elseif rec and rec.reason then
    out.why = rec.reason
  end
  return out
end

-- Market's action in sentence case, with spec names kept capitalised.
function B:AdviceLabel(rec)
  local t = (SC.Market:ActionLabel(rec) or ""):lower():gsub("^%l", string.upper)
  local pack = SC.classPack
  for _, spec in ipairs(pack and pack.specs or {}) do t = t:gsub(spec:lower(), spec) end
  return t
end

-- Dock beside the bags window: left if there's room, else right.
local function dock(anchor)
  insp:ClearAllPoints()
  local left = tonumber(anchor.GetLeft and anchor:GetLeft())
  if not left or left - W - 12 >= 0 then insp:SetPoint("TOPRIGHT", anchor, "TOPLEFT", -12, 0); insp.side = "left"
  else insp:SetPoint("TOPLEFT", anchor, "TOPRIGHT", 12, 0); insp.side = "right" end
end

function B:Inspect(it, tile)
  if not it then return end
  if not insp then build() end
  B.inspected = it
  local win = B.windows.bags
  dock((win and win:IsShown()) and win or UIParent)
  insp.slot:SetQuality(it.quality or 1); insp.slot:SetIcon(it.icon)
  local qc = K.qText[it.quality or 1] or K.c.tx
  insp.name:SetText(it.name); insp.name:SetTextColor(qc[1], qc[2], qc[3])
  local kind = B:KindLabel(it)
  insp.kind:SetText(kind .. ((it.ilvl and (it.classID == 2 or it.classID == 4)) and ((kind ~= "" and " · " or "") .. "item level " .. it.ilvl) or ""))
  local v = B:Verdict(it)
  local y = -16 - math.max(48, height(insp.name, 20) + 3 + 16) - 14
  insp.vb:ClearAllPoints(); insp.vb:SetPoint("TOPLEFT", 16, y); insp.vb:SetWidth(W - 32)
  insp.vb.head:SetText(v.head ~= "" and v.head or it.name); insp.vb.head:SetTextColor(v.color[1], v.color[2], v.color[3])
  insp.vb.bar:SetVertexColor(v.color[1], v.color[2], v.color[3], 0.9)
  insp.vb.why:SetText(v.why); insp.vb.ev:SetText(v.ev)
  local vbH = 10 + height(insp.vb.head, 18) + 4 + (v.why ~= "" and height(insp.vb.why, 34) or 0) + (v.ev ~= "" and (6 + height(insp.vb.ev, 16)) or 0) + 11
  insp.vb:SetHeight(vbH)
  y = y - vbH - 14
  local n = 0
  local function put(label, value, color)
    n = n + 1
    local kv = insp.kv[n]
    if not kv then return end
    local extra = 0
    -- Label and value share the row by their measured widths (1.07x): the label keeps what it measures, the value gets the rest and, when it
    -- needs more, wraps onto a second line under it (Advice: "Keep for Enhancement . protected" ran over its label).
    kv.k:SetText(label); kv.k:ClearAllPoints(); kv.k:SetPoint("TOPLEFT", 16, y)
    kv.v:SetText(value); kv.v:ClearAllPoints(); kv.v:SetPoint("TOPRIGHT", -16, y)
    local row = W - 32 - 12
    local kn = math.ceil((tonumber(kv.k:GetStringWidth()) or 60) * 1.07)
    local vn = math.ceil((tonumber(kv.v:GetStringWidth()) or 0) * 1.07)
    local kw, vw = kn, 0                       -- 0: the value takes what it measures
    if kn + vn > row then
      -- not both on one line: the value keeps what it measures up to half the row, the label the rest; either wraps onto a second line
      vw = math.min(vn, math.max(math.floor(row * 0.5), row - kn)); kw = row - vw
    end
    kv.k:SetWidth(kw); kv.v:SetWidth(vw)
    local wrapK, wrapV = kn > kw, vw > 0 and vn > vw
    if kv.k.SetWordWrap then kv.k:SetWordWrap(wrapK) end
    if kv.v.SetWordWrap then kv.v:SetWordWrap(wrapV) end
    extra = math.max(wrapK and math.max(0, (height(kv.k, 15) or 15) - 15) or 0, wrapV and math.max(0, (height(kv.v, 15) or 15) - 15) or 0)
    local c = color or K.c.tx2
    kv.v:SetTextColor(c[1], c[2], c[3])
    kv.k:Show(); kv.v:Show()
    y = y - 20 - extra
  end
  if #v.specs > 0 then
    insp.lab1:ClearAllPoints(); insp.lab1:SetPoint("TOPLEFT", 16, y); insp.lab1:Show(); y = y - 20
    for i = 1, math.min(4, #v.specs) do local s = v.specs[i]; put(s[1], s[2], s[3]) end
    y = y - 8
  else
    insp.lab1:Hide()
  end
  insp.lab2:ClearAllPoints(); insp.lab2:SetPoint("TOPLEFT", 16, y); insp.lab2:Show(); y = y - 20
  local rec = it.rec
  local M = SC.Market
  put("Advice", rec and M and M.ActionLabel and (B:AdviceLabel(rec) .. (rec.protected and " · protected" or "")) or "—")
  local ii = U.ItemInfo(it.link or it.itemID)
  local value = (ii and ii.sellPrice or 0) * (it.count or 1)
  put("Vendor value", value > 0 and K.Money(value) or "none")
  local others = {}
  for _, c in ipairs(B:Counts(it.itemID) or {}) do if c.char ~= B.charKey() then table.insert(others, SC:CharName(c.char) .. " " .. c.count) end end
  put("Your other characters", others[1] and table.concat(others, ", ") or "none")
  for i = n + 1, #insp.kv do insp.kv[i].k:Hide(); insp.kv[i].v:Hide() end
  -- Actions: Compare only for gear; the wishlist button says what it'll do.
  y = y - 10
  local isGear = it.equipLoc and it.equipLoc ~= ""
  local wished = SC.GearSense and SC.GearSense.Wished and SC.GearSense:Wished(it.itemID)
  insp.acts[3]:SetLabel(wished and "Remove from wishlist" or "Add to wishlist")
  local x, rowY = 16, y
  for i, b in ipairs(insp.acts) do
    local show = (i ~= 1 or isGear) and (i ~= 3 or SC.GearSense ~= nil)
    b:SetShown(show and true or false)
    if show then
      if x + b:GetWidth() > W - 16 then x = 16; rowY = rowY - 34 end
      b:ClearAllPoints(); b:SetPoint("TOPLEFT", x, rowY)
      x = x + b:GetWidth() + 6
    end
  end
  insp:SetHeight(-(rowY - 28) + 16)
  insp:Show()
  if win and win:IsShown() then B:RefreshWindow(win) end
  return insp
end

function B:CloseInspector()
  if insp then insp:Hide() end
  if SC.GearSense and SC.GearSense.HideCompare then pcall(SC.GearSense.HideCompare, SC.GearSense, true) end
  B.inspected = nil
  if B.windows.bags and B.windows.bags:IsShown() then B:RefreshWindow(B.windows.bags) end
end

function B:InspectorAction(what, it)
  it = it or B.inspected
  if not it then return end
  if what == "compare" then
    local G = SC.GearSense
    local shown
    -- beside the item card when it is open, else beside the bags window
    local bagsWin = B.windows and B.windows.bags
    local anchor = (insp and insp:IsShown() and insp) or (bagsWin and bagsWin:IsShown() and bagsWin) or UIParent
    if G and G.ShowCompare and it.link then
      local ok, panel = pcall(G.ShowCompare, G, it.link, anchor, nil, true)
      shown = ok and panel
      if not ok then SC:Print("Compare failed: " .. tostring(panel)) end
    end
    -- without Gear Lens, or for an item it can't place: the game's own comparison
    if not shown and it.link and GameTooltip then
      GameTooltip:SetOwner(anchor, "ANCHOR_NONE")
      GameTooltip:ClearAllPoints()
      if anchor ~= UIParent then GameTooltip:SetPoint("TOPRIGHT", anchor, "TOPLEFT", -8, 0) else GameTooltip:SetPoint("CENTER") end
      GameTooltip:SetHyperlink(it.link)
      GameTooltip:Show()
      if GameTooltip_ShowCompareItem then pcall(GameTooltip_ShowCompareItem, GameTooltip) end
    end
  elseif what == "wish" and SC.GearSense then
    if SC.GearSense:Wished(it.itemID) then SC.GearSense:Unwish(it.itemID) else SC.GearSense:Wish(it.link or it.itemID) end
    if insp and insp:IsShown() then B:Inspect(it) end
  elseif what == "keep" then
    SC.cdb.keepItems[it.itemID] = not SC.cdb.keepItems[it.itemID] or nil
    SC:Fire("SC_BAGS_CHANGED", "keep")
  elseif what == "pin" then
    B:PinMenu(it, insp or UIParent)
  end
end

-- Pin to one of your sections, a new one, or unpin.
function B:PinMenu(it, owner)
  local names, seen = {}, {}
  for _, n in pairs(B:Custom()) do if not seen[n] then seen[n] = true; table.insert(names, n) end end
  table.sort(names)
  local entries = {}
  for _, n in ipairs(names) do table.insert(entries, { "Pin to " .. n, function() B:Pin(it.itemID, n) end }) end
  table.insert(entries, { "New section…", function() B:AskSectionName(it) end, not StaticPopup_Show })
  if B:Custom()[it.itemID] then table.insert(entries, { "Unpin", function() B:Pin(it.itemID, nil) end }) end
  return K.Menu(owner, entries, "Pin " .. it.name)
end

function B:AskSectionName(it)
  if not (StaticPopupDialogs and StaticPopup_Show) then return end
  -- V11 (F7): the game's popup (not reskinned); a verb on the action, the box focused, Enter pins and Escape closes, a name of 32 letters at most.
  local function accept(self, data) local box = self.editBox or self.EditBox; local n = box and box:GetText(); if n and n ~= "" then B:Pin(data, n) end end
  StaticPopupDialogs.H3Z0UI_SB_BAGS_PIN = StaticPopupDialogs.H3Z0UI_SB_BAGS_PIN or {
    text = "Name the new section", button1 = "Pin", button2 = CANCEL or "Cancel", hasEditBox = true, maxLetters = 32,
    OnAccept = accept,
    OnShow = function(self) local box = self.editBox or self.EditBox; if box then box:SetText(""); box:SetFocus() end end,
    EditBoxOnEnterPressed = function(box, data) local p = box:GetParent(); accept(p, data); p:Hide() end,
    EditBoxOnEscapePressed = function(box) box:GetParent():Hide() end,
    timeout = 0, whileDead = true, hideOnEscape = true, preferredIndex = 3,
  }
  StaticPopup_Show("H3Z0UI_SB_BAGS_PIN", nil, nil, it.itemID)
end

-- The item menu (the "more" button on a hovered tile).
function B:ItemMenu(tile)
  local it = tile and tile.item
  if not it then return end
  local G = SC.GearSense
  local isGear = it.equipLoc and it.equipLoc ~= ""
  local entries = {
    { "Inspect", function() B:Inspect(it, tile) end },
    { "Compare with what you wear", function() B:InspectorAction("compare", it) end, not isGear },
    { (G and G.Wished and G:Wished(it.itemID)) and "Remove from wishlist" or "Add to wishlist", function() B:InspectorAction("wish", it) end, not G },
    { SC.cdb.keepItems[it.itemID] and "Stop keeping" or "Always keep", function() B:InspectorAction("keep", it) end },
    { "Pin to a section…", function() B:PinMenu(it, tile) end },
  }
  return K.Menu(tile, entries, it.name)
end
