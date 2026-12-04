--[[
    H3z0UI Options - drawn previews (0.30.0)

    Pages whose real frames can't safely be moved into the options window
    (chat, tooltips, bags, minimap, damage meter) get a drawn copy at the top
    of the page instead. It is drawn from your saved settings and your own
    character (name, class, items in your bags), and it follows every change
    a few times a second while the page is open. Click a part of it to jump
    to its settings.

    ns.H3z0UI_MockPreviews.Chat / Tooltip / Bags / Minimap  -> { height, build(pv) }
]]

local ADDON_NAME, ns = ...
local H3z0UI = H3z0UI
local GUI = H3z0UI and H3z0UI.GUI
if not GUI then return end

local M = {}
ns.H3z0UI_MockPreviews = M

local WHITE = "Interface\\Buttons\\WHITE8x8"
local TICK = 0.25

---------------------------------------------------------------------------
-- helpers
---------------------------------------------------------------------------
local function Profile()
    local core = ns.Addon or _G.H3z0UI
    local db = core and core.db
    return db and db.profile
end

local function Secret(v) return issecretvalue and issecretvalue(v) end

local function FontPath()
    local p = GUI.GetFontPath and GUI:GetFontPath()
    if ns.UIKit and ns.UIKit.ResolveFontPath then p = ns.UIKit.ResolveFontPath(p) or p end
    return p or STANDARD_TEXT_FONT
end

local function LSM()
    return ns.LSM or (LibStub and LibStub("LibSharedMedia-3.0", true))
end

local function Fetch(kind, name, fallback)
    local lib = LSM()
    if lib and type(name) == "string" and name ~= "" then
        local ok, v = pcall(lib.Fetch, lib, kind, name, true)
        if ok and v then return v end
    end
    return fallback
end

local function SetFont(fs, path, size, flags)
    local ok, res = pcall(fs.SetFont, fs, path or FontPath(), size or 12, flags or "")
    if not ok or res == false then fs:SetFont(STANDARD_TEXT_FONT, size or 12, flags or "") end
end

local function Text(parent, size, layer)
    local fs = parent:CreateFontString(nil, layer or "OVERLAY")
    SetFont(fs, FontPath(), size or 12, "")
    fs:SetJustifyH("LEFT")
    fs:SetWordWrap(false)
    return fs
end

local function Tex(parent, layer, r, g, b, a)
    local t = parent:CreateTexture(nil, layer or "ARTWORK")
    t:SetTexture(WHITE)
    t:SetVertexColor(r or 1, g or 1, b or 1, a or 1)
    return t
end

-- four 1px lines round a frame (any thickness)
local function Border(f, layer)
    local b = {}
    for i = 1, 4 do b[i] = Tex(f, layer or "BORDER") end
    function b.Set(size, r, g, b2, a)
        size = math.max(0, size or 1)
        local t, bo, l, ri = b[1], b[2], b[3], b[4]
        t:ClearAllPoints() t:SetPoint("TOPLEFT") t:SetPoint("TOPRIGHT") t:SetHeight(size)
        bo:ClearAllPoints() bo:SetPoint("BOTTOMLEFT") bo:SetPoint("BOTTOMRIGHT") bo:SetHeight(size)
        l:ClearAllPoints() l:SetPoint("TOPLEFT") l:SetPoint("BOTTOMLEFT") l:SetWidth(size)
        ri:ClearAllPoints() ri:SetPoint("TOPRIGHT") ri:SetPoint("BOTTOMRIGHT") ri:SetWidth(size)
        for i = 1, 4 do
            b[i]:SetVertexColor(r or 0, g or 0, b2 or 0, a or 1)
            b[i]:SetShown(size > 0 and (a or 1) > 0)
        end
    end
    return b
end

local function ClassRGB(classFile)
    local c = (CUSTOM_CLASS_COLORS and CUSTOM_CLASS_COLORS[classFile]) or (RAID_CLASS_COLORS and RAID_CLASS_COLORS[classFile])
    if c then return c.r, c.g, c.b end
    return 1, 1, 1
end

local function Hex(r, g, b)
    return string.format("ff%02x%02x%02x", math.floor((r or 1) * 255 + 0.5), math.floor((g or 1) * 255 + 0.5), math.floor((b or 1) * 255 + 0.5))
end

local function PlayerInfo()
    local name = UnitName("player")
    if Secret(name) or not name then name = "You" end
    local _, classFile = UnitClass("player")
    return name, classFile or "WARRIOR"
end

local function BorderColor(settings, prefix)
    local H = ns.Helpers
    if H and H.GetSkinBorderColor then
        local ok, r, g, b, a = pcall(H.GetSkinBorderColor, settings, prefix)
        if ok and r then return r, g, b, a end
    end
    local a = GUI.Colors and GUI.Colors.accent or { 0.2, 0.8, 0.6, 1 }
    return a[1], a[2], a[3], 1
end

local function FindTile(frame)
    local f = frame
    for _ = 1, 24 do
        if not f then return nil end
        if f._h3z0uiOptionsTile then return f._h3z0uiOptionsTile end
        f = f.GetParent and f:GetParent()
    end
end

local function ActivePageId(tile)
    local pages = tile and tile.config and tile.config.subPages
    local page = pages and pages[tile._activeSubPageIndex or 1]
    return page and page.id
end

---------------------------------------------------------------------------
-- the frame round every drawn preview
---------------------------------------------------------------------------
local function NewHost(pv, hint)
    local FS = ns.Settings and ns.Settings.FullSurface
    local built = FS and FS.BuildDropdownPreviewBlock and FS.BuildDropdownPreviewBlock(pv, {
        gui = GUI, showDropdown = false, headerHeight = 22, headerTopOffset = -4,
        previewFillAlpha = 0, clipPreviewChildren = true,
    })
    local host = (built and built.previewHost) or pv
    if built then pv._h3z0uiPreviewFixedViewport = true end
    local H = { host = host, pv = pv, hits = {} }

    H.note = host:CreateFontString(nil, "OVERLAY", "GameFontNormal")
    H.note:SetPoint("CENTER", host, "CENTER", 0, 0)
    H.note:SetWidth(440)
    H.note:SetTextColor(0.75, 0.75, 0.75, 1)

    H.hint = host:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
    H.hint:SetPoint("BOTTOM", host, "BOTTOM", 0, 5)
    H.hint:SetTextColor(0.55, 0.55, 0.55, 1)
    H.hint:SetText(hint or "Drawn from your settings, live. Click a part to open its settings.")

    -- a short message (seconds) wins over the page's own status line
    function H.Say(text, seconds)
        H.note:SetText(text or "")
        if seconds then
            local token = {}
            H._noteToken = token
            C_Timer.After(seconds, function()
                if H._noteToken == token then
                    H._noteToken = nil
                    H.note:SetText(H._status or "")
                end
            end)
        end
    end

    function H.Status(text)
        H._status = text or ""
        if not H._noteToken then H.note:SetText(H._status) end
    end

    -- scale a drawn frame to fit the preview
    function H.Fit(stage, w, h, maxScale)
        local hw, hh = host:GetWidth() or 0, host:GetHeight() or 0
        if hw <= 0 or hh <= 0 or not w or not h or w <= 0 or h <= 0 then return end
        local s = math.min(maxScale or 1.3, (hw * 0.92) / w, (hh - 26) / h)
        if s <= 0.05 then s = 0.05 end
        stage:SetScale(s)
        stage:ClearAllPoints()
        stage:SetPoint("CENTER", host, "CENTER", 0, 8 / s)
    end

    -- jump to a section (on another page of the same tile when needed)
    function H.Jump(section, pageId)
        local tile = FindTile(pv)
        local LP = ns.H3z0UI_UFLivePreview
        if not tile then return end
        local function Go()
            if not section then return end
            if not (LP and LP.JumpToSection and LP.JumpToSection(tile._pageFrame, section)) then
                H.Say("That setting is further down the page (" .. section .. ").", 3)
            end
        end
        local pages = tile.config and tile.config.subPages
        if pageId and pages then
            for i, sp in ipairs(pages) do
                if sp.id == pageId and (tile._activeSubPageIndex or 1) ~= i then
                    local frame = GUI.MainFrame
                    if frame and tile.index and GUI.SelectFeatureTile then
                        GUI:SelectFeatureTile(frame, tile.index, { subPageIndex = i })
                    end
                    C_Timer.After(0.25, Go)
                    return
                end
            end
        end
        Go()
    end

    -- a click area over a part of the drawing
    function H.Hit(region, label, section, pageId, owner)
        local h = CreateFrame("Button", nil, owner or host)
        h:SetAllPoints(region)
        h:SetFrameLevel((owner or host):GetFrameLevel() + 20)
        h.hl = h:CreateTexture(nil, "OVERLAY")
        h.hl:SetAllPoints()
        h.hl:SetColorTexture(0.2, 0.8, 1, 0.18)
        h.hl:Hide()
        h.region = region
        h:SetScript("OnEnter", function(self)
            self.hl:Show()
            GameTooltip:SetOwner(self, "ANCHOR_TOP")
            GameTooltip:SetText(label or "", 1, 1, 1)
            GameTooltip:AddLine("Click: open its settings", 0.8, 0.8, 0.8)
            GameTooltip:Show()
        end)
        h:SetScript("OnLeave", function(self) self.hl:Hide() GameTooltip:Hide() end)
        h:SetScript("OnClick", function() H.Jump(section, pageId) end)
        H.hits[#H.hits + 1] = h
        return h
    end

    function H.SyncHits()
        for _, h in ipairs(H.hits) do
            local r = h.region
            h:SetShown(r and r.IsShown and r:IsShown() and (not r.IsVisible or r:IsVisible()) or false)
        end
    end

    -- redraw while the page is open
    function H.Run(refresh)
        local wait = TICK
        host:HookScript("OnUpdate", function(_, el)
            wait = wait + el
            if wait < TICK then return end
            wait = 0
            if not host:IsVisible() then return end
            local ok, err = pcall(refresh)
            if not ok and not H._errShown then
                H._errShown = true
                local handler = geterrorhandler and geterrorhandler()
                if handler then handler(err) end
            end
            H.SyncHits()
        end)
        -- the first refresh comes a moment after the page shows, not in the same frame as the change of tab
        host:HookScript("OnShow", function() wait = TICK * 0.4 end)
    end

    return H
end

local function Guard(fn)
    return function(pv)
        local ok, err = pcall(fn, pv)
        if not ok then
            local handler = geterrorhandler and geterrorhandler()
            if handler then handler(err) end
        end
    end
end

---------------------------------------------------------------------------
-- CHAT (and the Damage Meter page of the same tile)
---------------------------------------------------------------------------
local CHAT_W, CHAT_H = 440, 176

local function ChatTypeRGB(kind, fr, fg, fb)
    local info = ChatTypeInfo and ChatTypeInfo[kind]
    if info and info.r then return info.r, info.g, info.b end
    return fr or 1, fg or 1, fb or 1
end

local function BuildChatStage(H)
    local host = H.host
    local stage = CreateFrame("Frame", nil, host)
    stage:SetSize(CHAT_W, CHAT_H)
    stage.bg = Tex(stage, "BACKGROUND", 0, 0, 0, 0.3)
    stage.bg:SetAllPoints()
    stage.border = Border(stage)

    -- tabs
    stage.tabs = {}
    local x = 8
    for i, name in ipairs({ "General", "Guild", "Whispers", "Loot" }) do
        local t = Text(stage, 11)
        t:SetPoint("TOPLEFT", stage, "TOPLEFT", x, -6)
        t:SetText(name)
        local u = Tex(stage, "ARTWORK")
        u:SetHeight(2)
        u:SetPoint("TOPLEFT", t, "BOTTOMLEFT", -2, -3)
        u:SetPoint("TOPRIGHT", t, "BOTTOMRIGHT", 2, -3)
        u:SetShown(i == 1)
        stage.tabs[i] = { text = t, line = u }
        x = x + (t:GetStringWidth() or 40) + 16
    end
    stage.tabArea = CreateFrame("Frame", nil, stage)
    stage.tabArea:SetPoint("TOPLEFT", 0, 0)
    stage.tabArea:SetPoint("TOPRIGHT", 0, 0)
    stage.tabArea:SetHeight(22)

    -- input box
    stage.edit = CreateFrame("Frame", nil, stage)
    stage.edit:SetPoint("BOTTOMLEFT", stage, "BOTTOMLEFT", 4, 4)
    stage.edit:SetPoint("BOTTOMRIGHT", stage, "BOTTOMRIGHT", -4, 4)
    stage.edit:SetHeight(20)
    stage.edit.bg = Tex(stage.edit, "BACKGROUND", 0, 0, 0, 0.5)
    stage.edit.bg:SetAllPoints()
    stage.edit.border = Border(stage.edit)
    stage.edit.text = Text(stage.edit, 11)
    stage.edit.text:SetPoint("LEFT", 6, 0)

    -- messages (from the bottom up)
    stage.lines = {}
    stage.msgArea = CreateFrame("Frame", nil, stage)
    stage.msgArea:SetPoint("TOPLEFT", stage, "TOPLEFT", 6, -26)
    stage.msgArea:SetPoint("BOTTOMRIGHT", stage.edit, "TOPRIGHT", -2, 4)
    for i = 1, 6 do
        local fs = stage.msgArea:CreateFontString(nil, "OVERLAY")
        SetFont(fs, FontPath(), 12, "")
        fs:SetJustifyH("LEFT")
        fs:SetWordWrap(false)
        fs:SetPoint("LEFT", stage.msgArea, "LEFT", 2, 0)
        fs:SetPoint("RIGHT", stage.msgArea, "RIGHT", -2, 0)
        stage.lines[i] = fs
    end
    return stage
end

local SAMPLE = {
    { kind = "SYSTEM", text = "Welcome back! The weekly reset is in 2 days." },
    { kind = "GUILD", tag = "[Guild] ", who = "Aldren", class = "MAGE", text = "anyone up for a dungeon?" },
    { kind = "PARTY", tag = "[Party] ", who = "Mirelle", class = "PRIEST", text = "ready when you are" },
    { kind = "WHISPER", who = "Kaelo", class = "HUNTER", text = " whispers: thanks for the help!", whisper = true },
    { kind = "SAY", who = "@player", text = " says: on my way", say = true },
    { kind = "CHANNEL", tag = "[2. Trade] ", who = "Torvik", class = "WARRIOR", text = "selling herbs, whisper me" },
}

local function RefreshChat(H, stage)
    local p = Profile()
    local chat = p and p.chat or {}
    -- font
    local path, size, flags = FontPath(), 13, ""
    if ChatFontNormal and ChatFontNormal.GetFont then
        local f, s, fl = ChatFontNormal:GetFont()
        path, size, flags = f or path, s or size, fl or flags
    end
    local font = chat.font
    if type(font) == "table" and font.useCustom then
        path = Fetch("font", font.family, path)
        size = tonumber(font.size) or size
        flags = font.outline or ""
    end
    -- timestamps
    local ts = chat.timestamps
    local stamp = ""
    if type(ts) == "table" and ts.enabled then
        local c = ts.color or { 0.6, 0.6, 0.6 }
        local t = (ts.format == "12h") and date("%I:%M %p") or date("%H:%M")
        stamp = "|c" .. Hex(c[1], c[2], c[3]) .. "[" .. t .. "]|r "
    end
    local me, myClass = PlayerInfo()
    local n = #stage.lines
    for i, line in ipairs(stage.lines) do
        local m = SAMPLE[i]
        SetFont(line, path, size, flags)
        local r, g, b = ChatTypeRGB(m.kind, 1, 1, 0)
        local who, whoClass = m.who, m.class
        if who == "@player" then who, whoClass = me, myClass end
        local nameText = ""
        if who then
            local cr, cg, cb = ClassRGB(whoClass)
            nameText = "[|c" .. Hex(cr, cg, cb) .. who .. "|r]"
        end
        local body
        if m.whisper or m.say then
            body = nameText .. m.text
        elseif who then
            body = (m.tag or "") .. nameText .. ": " .. m.text
        else
            body = m.text
        end
        line:SetText(stamp .. body)
        line:SetTextColor(r, g, b, 1)
        line:ClearAllPoints()
        line:SetPoint("BOTTOMLEFT", stage.msgArea, "BOTTOMLEFT", 2, (n - i) * (size + 3))
        line:SetPoint("BOTTOMRIGHT", stage.msgArea, "BOTTOMRIGHT", -2, (n - i) * (size + 3))
        line:SetShown((n - i + 1) * (size + 3) <= (stage.msgArea:GetHeight() or 999) + 2)
    end
    -- background
    local glass = chat.glass
    if type(glass) == "table" and glass.enabled then
        local c = glass.bgColor or { 0, 0, 0 }
        stage.bg:SetVertexColor(c[1] or 0, c[2] or 0, c[3] or 0, tonumber(glass.bgAlpha) or 0.4)
    else
        stage.bg:SetVertexColor(0, 0, 0, 0.12)
    end
    -- border
    local br, bg, bb, ba = BorderColor(chat, "chat")
    stage.border.Set(1, br, bg, bb, ba)
    -- tabs in the theme colour
    local a = GUI.Colors.accent
    for i, t in ipairs(stage.tabs) do
        SetFont(t.text, FontPath(), 11, "")
        if i == 1 then t.text:SetTextColor(1, 1, 1, 1) else t.text:SetTextColor(0.6, 0.6, 0.6, 1) end
        t.line:SetVertexColor(a[1], a[2], a[3], 1)
    end
    -- input box
    local eb = type(chat.editBox) == "table" and chat.editBox or {}
    local ec = eb.bgColor or { 0, 0, 0 }
    stage.edit.bg:SetVertexColor(ec[1] or 0, ec[2] or 0, ec[3] or 0, tonumber(eb.bgAlpha) or 0.5)
    stage.edit.border.Set(1, br, bg, bb, (ba or 1) * 0.6)
    SetFont(stage.edit.text, path, math.max(9, size - 1), flags)
    stage.edit.text:SetText("|cff999999Say:|r |cffffffff_|r")
    H.Fit(stage, CHAT_W, CHAT_H, 1.25)
end

local METER_W = 270
local METER_PLAYERS = {
    { "@player", nil, 1.00 }, { "Aldren", "MAGE", 0.91 }, { "Selwyn", "ROGUE", 0.84 },
    { "Torvik", "WARRIOR", 0.72 }, { "Kaelo", "HUNTER", 0.66 }, { "Mirelle", "PRIEST", 0.31 },
}

local function BuildMeterStage(H)
    local stage = CreateFrame("Frame", nil, H.host)
    stage:SetSize(METER_W, 140)
    stage.bg = Tex(stage, "BACKGROUND", 0, 0, 0, 0.5)
    stage.bg:SetAllPoints()
    stage.border = Border(stage)
    stage.title = Text(stage, 12)
    stage.title:SetPoint("TOPLEFT", 6, -5)
    stage.title:SetText("Damage Done")
    stage.mode = Text(stage, 11)
    stage.mode:SetPoint("TOPRIGHT", -6, -6)
    stage.mode:SetJustifyH("RIGHT")
    stage.mode:SetText("Current fight")
    stage.head = CreateFrame("Frame", nil, stage)
    stage.head:SetPoint("TOPLEFT") stage.head:SetPoint("TOPRIGHT") stage.head:SetHeight(22)
    stage.rows = {}
    for i = 1, #METER_PLAYERS do
        local row = CreateFrame("Frame", nil, stage)
        row.bg = Tex(row, "BACKGROUND", 1, 1, 1, 0.04)
        row.bg:SetAllPoints()
        row.fill = row:CreateTexture(nil, "ARTWORK")
        row.fill:SetPoint("TOPLEFT") row.fill:SetPoint("BOTTOMLEFT")
        row.name = Text(row, 11)
        row.name:SetPoint("LEFT", 4, 0)
        row.value = Text(row, 11)
        row.value:SetPoint("RIGHT", -4, 0)
        row.value:SetJustifyH("RIGHT")
        stage.rows[i] = row
    end
    stage.barsArea = CreateFrame("Frame", nil, stage)
    return stage
end

local function RefreshMeter(H, stage)
    local p = Profile()
    local dm = p and p.damageMeter
    local native = dm and dm.native or {}
    if native.enabled == false then
        stage:Hide()
        H.Status("Blizzard's damage meter is in use: H3z0 UI's own meter is switched off below.")
        return
    end
    stage:Show()
    H.Status("")
    local a = (native.appearance and native.appearance.global) or {}
    local h = tonumber(a.barHeight) or 18
    local gap = tonumber(a.barSpacing) or 1
    local tex = Fetch("statusbar", a.bar, WHITE)
    local fillA = tonumber(a.barFillAlpha) or 0.85
    local accent = GUI.Colors.accent
    local me, myClass = PlayerInfo()
    local y = -24
    for i, row in ipairs(stage.rows) do
        local pl = METER_PLAYERS[i]
        local who, cls = pl[1], pl[2]
        if who == "@player" then who, cls = me, myClass end
        row:ClearAllPoints()
        row:SetPoint("TOPLEFT", stage, "TOPLEFT", 3, y)
        row:SetPoint("TOPRIGHT", stage, "TOPRIGHT", -3, y)
        row:SetHeight(h)
        row.bg:SetShown(a.showRowBackground ~= false)
        row.fill:SetTexture(tex)
        row.fill:SetWidth(math.max(1, (METER_W - 6) * pl[3]))
        local r, g, b = ClassRGB(cls)
        if a.useClassColor == false then
            if a.barColorAccent then r, g, b = accent[1], accent[2], accent[3]
            elseif type(a.barColor) == "table" then r, g, b = a.barColor[1] or r, a.barColor[2] or g, a.barColor[3] or b end
        end
        row.fill:SetVertexColor(r, g, b, fillA)
        local fsize = math.max(8, math.min(h - 4, 12))
        SetFont(row.name, FontPath(), fsize, "OUTLINE")
        SetFont(row.value, FontPath(), fsize, "OUTLINE")
        row.name:SetText(i .. ". " .. who)
        if a.useClassColorNames then
            local cr, cg, cb = ClassRGB(cls)
            row.name:SetTextColor(cr, cg, cb, 1)
        else
            row.name:SetTextColor(1, 1, 1, 1)
        end
        local dps = math.floor(184000 * pl[3])
        row.value:SetText(string.format("%.1fK", dps / 1000))
        row.value:SetTextColor(1, 1, 1, 1)
        y = y - h - gap
    end
    local total = 24 + #stage.rows * (h + gap) + 4
    stage:SetHeight(total)
    stage.bg:SetVertexColor(0, 0, 0, tonumber(a.windowBgAlpha) or 0.5)
    stage.barsArea:ClearAllPoints()
    stage.barsArea:SetPoint("TOPLEFT", stage, "TOPLEFT", 0, -22)
    stage.barsArea:SetPoint("BOTTOMRIGHT", stage, "BOTTOMRIGHT", 0, 0)
    local br, bg, bb, ba = BorderColor(native, nil)
    stage.border.Set(1, br, bg, bb, ba)
    SetFont(stage.title, FontPath(), 12, "")
    SetFont(stage.mode, FontPath(), 10, "")
    stage.title:SetTextColor(1, 1, 1, 1)
    stage.mode:SetTextColor(0.6, 0.6, 0.6, 1)
    H.Fit(stage, METER_W, total, 1.3)
end

M.Chat = {
    height = 196,
    build = Guard(function(pv)
        local H = NewHost(pv)
        local chat = BuildChatStage(H)
        local meter = BuildMeterStage(H)
        H.Hit(chat.msgArea, "Chat text", "Chat Font", "chat", chat)
        H.Hit(chat.tabArea, "Chat tabs", nil, "filters", chat)
        H.Hit(chat.edit, "Input box", "Input Box Background", "chat", chat)
        H.Hit(meter.head, "Meter window", "Editing Window", "meter", meter)
        H.Hit(meter.barsArea, "Meter bars", "Appearance: Bars", "meter", meter)
        -- the background itself (under the other click areas)
        local bgHit = H.Hit(chat, "Chat background", "Chat Background", "chat", chat)
        bgHit:SetFrameLevel(chat:GetFrameLevel() + 1)
        H.Run(function()
            local tile = FindTile(pv)
            if ActivePageId(tile) == "meter" then
                chat:Hide()
                RefreshMeter(H, meter)
            else
                meter:Hide()
                chat:Show()
                H.Status("")
                RefreshChat(H, chat)
            end
        end)
    end),
}

---------------------------------------------------------------------------
-- TOOLTIPS
---------------------------------------------------------------------------
M.Tooltip = {
    height = 180,
    build = Guard(function(pv)
        local H = NewHost(pv)
        local stage = CreateFrame("Frame", nil, H.host)
        stage:SetSize(240, 120)
        stage.bg = Tex(stage, "BACKGROUND", 0.05, 0.05, 0.05, 0.9)
        stage.bg:SetAllPoints()
        stage.border = Border(stage)
        stage.lines = {}
        for i = 1, 7 do
            local fs = Text(stage, 12)
            stage.lines[i] = fs
        end
        stage.bar = CreateFrame("Frame", nil, stage)
        stage.bar:SetHeight(6)
        stage.bar.bg = Tex(stage.bar, "BACKGROUND", 0, 0, 0, 0.6)
        stage.bar.bg:SetAllPoints()
        stage.bar.fill = stage.bar:CreateTexture(nil, "ARTWORK")
        stage.bar.fill:SetAllPoints()
        stage.textArea = CreateFrame("Frame", nil, stage)
        stage.ilvlArea = CreateFrame("Frame", nil, stage)

        local ilvlHit = H.Hit(stage.ilvlArea, "Item level line", "Player Item Level", nil, stage)
        ilvlHit:SetFrameLevel(stage:GetFrameLevel() + 24)
        H.Hit(stage.textArea, "Tooltip text", "Font & Content", nil, stage)
        local bgHit = H.Hit(stage, "Tooltip background and border", "Tooltip Skinning", nil, stage)
        bgHit:SetFrameLevel(stage:GetFrameLevel() + 1)

        local ilvlCache, ilvlAt = nil, 0
        H.Run(function()
            local p = Profile()
            local t = p and p.tooltip or {}
            local size = tonumber(t.fontSize) or 12
            local path = FontPath()
            local me, myClass = PlayerInfo()
            local rows = {}
            -- name
            local nr, ng, nb = 1, 1, 1
            if t.classColorName then nr, ng, nb = ClassRGB(myClass) end
            rows[#rows + 1] = { me, nr, ng, nb, size + 2 }
            -- guild
            local guild, rank
            if GetGuildInfo then guild, rank = GetGuildInfo("player") end
            if guild and not Secret(guild) and not t.hideGuildName then
                local g = "<" .. guild .. ">"
                if t.showGuildRank and rank and not Secret(rank) then g = g .. " " .. rank end
                rows[#rows + 1] = { g, 0.25, 1, 0.25 }
            end
            -- level, race, class
            local level = UnitLevel("player")
            local race = UnitRace and UnitRace("player")
            local className = UnitClass("player")
            if Secret(level) then level = "" end
            rows[#rows + 1] = { string.format("Level %s %s %s (Player)", tostring(level or ""), race or "", className or ""), 1, 1, 1 }
            -- item level
            local ilvlRow
            if t.showPlayerItemLevel ~= false then
                if GetTime() - ilvlAt > 2 then
                    ilvlAt = GetTime()
                    local f = ns.H3z0ItemLevel
                    local ok, v = pcall(f or function() return nil end, "player")
                    ilvlCache = ok and tonumber(v) or ilvlCache
                end
                if ilvlCache then
                    rows[#rows + 1] = { string.format("Item Level: %.1f", ilvlCache), 1, 0.82, 0 }
                    ilvlRow = #rows
                end
            end
            -- target
            if t.showTooltipTarget ~= false then
                local target = UnitExists("target") and UnitName("target") or nil
                if Secret(target) then target = nil end
                rows[#rows + 1] = { "Target: " .. (target or "None"), 0.8, 0.8, 0.8 }
            end
            -- draw
            local y, width = -8, 160
            for i, fs in ipairs(stage.lines) do
                local row = rows[i]
                if row then
                    SetFont(fs, path, row[5] or size, "")
                    fs:SetText(row[1])
                    fs:SetTextColor(row[2], row[3], row[4], 1)
                    fs:ClearAllPoints()
                    fs:SetPoint("TOPLEFT", stage, "TOPLEFT", 9, y)
                    fs:Show()
                    width = math.max(width, (fs:GetStringWidth() or 0) + 18)
                    y = y - (row[5] or size) - 4
                else
                    fs:Hide()
                end
            end
            stage.textArea:ClearAllPoints()
            stage.textArea:SetPoint("TOPLEFT", stage, "TOPLEFT", 4, -4)
            stage.textArea:SetPoint("BOTTOMRIGHT", stage, "TOPRIGHT", -4, y)
            if ilvlRow then
                local fs = stage.lines[ilvlRow]
                stage.ilvlArea:ClearAllPoints()
                stage.ilvlArea:SetPoint("TOPLEFT", fs, "TOPLEFT", -4, 2)
                stage.ilvlArea:SetPoint("BOTTOMLEFT", fs, "BOTTOMLEFT", -4, -2)
                stage.ilvlArea:SetWidth((fs:GetStringWidth() or 60) + 8)
                stage.ilvlArea:Show()
            else
                stage.ilvlArea:Hide()
            end
            local height = -y + 4
            if not t.hideHealthBar then
                stage.bar:ClearAllPoints()
                stage.bar:SetPoint("TOPLEFT", stage, "TOPLEFT", 8, y - 2)
                stage.bar:SetPoint("TOPRIGHT", stage, "TOPRIGHT", -8, y - 2)
                stage.bar.fill:SetTexture(Fetch("statusbar", p and p.general and p.general.texture, WHITE))
                stage.bar.fill:SetVertexColor(0.1, 0.85, 0.2, 1)
                stage.bar:Show()
                height = height + 10
            else
                stage.bar:Hide()
            end
            stage:SetSize(width, height)
            -- skin
            if t.skinTooltips ~= false then
                local c = t.bgColor or { 0.05, 0.05, 0.05 }
                stage.bg:SetVertexColor(c[1] or 0.05, c[2] or 0.05, c[3] or 0.05, tonumber(t.bgOpacity) or 0.9)
                if t.showBorder ~= false then
                    local r, g, b, a = BorderColor(t, nil)
                    stage.border.Set(tonumber(t.borderThickness) or 1, r, g, b, a)
                else
                    stage.border.Set(0)
                end
            else
                stage.bg:SetVertexColor(0.03, 0.03, 0.1, 0.92)
                stage.border.Set(1, 0.6, 0.6, 0.6, 1)
            end
            local scale = tonumber(t.scale) or 1
            H.Fit(stage, width / scale, height / scale, 1.35 * scale)
            if t.enabled == false then H.Status("Tooltips are switched off.") else H.Status("") end
        end)
    end),
}

---------------------------------------------------------------------------
-- BAGS (your own items)
---------------------------------------------------------------------------
local function NumSlots(bag)
    if C_Container and C_Container.GetContainerNumSlots then return C_Container.GetContainerNumSlots(bag) or 0 end
    if GetContainerNumSlots then return GetContainerNumSlots(bag) or 0 end
    return 0
end

local function SlotItem(bag, slot)
    if C_Container and C_Container.GetContainerItemInfo then
        local info = C_Container.GetContainerItemInfo(bag, slot)
        if info then return info.iconFileID, info.stackCount, info.quality, info.hyperlink end
        return nil
    end
    if GetContainerItemInfo then
        local icon, count, _, quality, _, _, link = GetContainerItemInfo(bag, slot)
        return icon, count, quality, link
    end
end

local function ItemLevelOf(link)
    if not link then return nil end
    local classID
    if C_Item and C_Item.GetItemInfoInstant then
        classID = select(6, C_Item.GetItemInfoInstant(link))
    elseif GetItemInfoInstant then
        classID = select(6, GetItemInfoInstant(link))
    end
    if classID ~= 2 and classID ~= 4 then return nil end
    local fn = (C_Item and C_Item.GetDetailedItemLevelInfo) or GetDetailedItemLevelInfo
    local ok, lvl = pcall(fn or function() end, link)
    if ok and tonumber(lvl) and lvl > 1 then return lvl end
end

local CORNER_POINT = {
    tl1 = "TOPLEFT", tl2 = "TOPLEFT", tr1 = "TOPRIGHT", tr2 = "TOPRIGHT",
    bl1 = "BOTTOMLEFT", bl2 = "BOTTOMLEFT", br1 = "BOTTOMRIGHT", br2 = "BOTTOMRIGHT",
}

M.Bags = {
    height = 186,
    build = Guard(function(pv)
        local H = NewHost(pv)
        local stage = CreateFrame("Frame", nil, H.host)
        stage.bg = Tex(stage, "BACKGROUND", 0.04, 0.05, 0.06, 0.92)
        stage.bg:SetAllPoints()
        stage.border = Border(stage)
        stage.title = Text(stage, 12)
        stage.title:SetPoint("TOPLEFT", 8, -7)
        stage.search = CreateFrame("Frame", nil, stage)
        stage.search:SetSize(150, 18)
        stage.search:SetPoint("TOPRIGHT", -8, -5)
        stage.search.bg = Tex(stage.search, "BACKGROUND", 1, 1, 1, 0.06)
        stage.search.bg:SetAllPoints()
        stage.search.text = Text(stage.search, 10)
        stage.search.text:SetPoint("LEFT", 6, 0)
        stage.search.text:SetText("Search")
        stage.search.text:SetTextColor(0.5, 0.5, 0.5, 1)
        stage.grid = CreateFrame("Frame", nil, stage)
        stage.slots = {}

        local function Slot(i)
            local s = stage.slots[i]
            if s then return s end
            s = CreateFrame("Frame", nil, stage.grid)
            s.bg = Tex(s, "BACKGROUND", 0, 0, 0, 0.5)
            s.bg:SetAllPoints()
            s.icon = s:CreateTexture(nil, "ARTWORK")
            s.icon:SetPoint("TOPLEFT", 1, -1)
            s.icon:SetPoint("BOTTOMRIGHT", -1, 1)
            s.icon:SetTexCoord(0.08, 0.92, 0.08, 0.92)
            s.border = Border(s, "OVERLAY")
            s.corner = {}
            for key in pairs(CORNER_POINT) do s.corner[key] = Text(s, 11, "OVERLAY") end
            stage.slots[i] = s
            return s
        end

        H.Hit(stage.grid, "Bag slots", "Appearance", "bags_general", stage)
        H.Hit(stage.search, "Search box", "Appearance", "bags_general", stage)

        local items, scannedAt = {}, -10
        local function Scan()
            wipe(items)
            local lastBag = (NUM_BAG_SLOTS or 4)
            for bag = 0, lastBag do
                for slot = 1, NumSlots(bag) do
                    local icon, count, quality, link = SlotItem(bag, slot)
                    if icon then items[#items + 1] = { icon = icon, count = count, quality = quality, link = link } end
                end
            end
        end

        H.Run(function()
            local p = Profile()
            local bags = p and p.bags or {}
            local ap = bags.appearance or {}
            if GetTime() - scannedAt > 1.5 then scannedAt = GetTime() Scan() end
            local size = tonumber(ap.iconSize) or 36
            local gap = tonumber(ap.spacing) or 4
            if ap.reduceSpacing then gap = math.max(0, gap - 2) end
            local cols = math.max(4, math.min(tonumber(ap.columns) or 12, 16))
            local rowsN = 2
            local count = cols * rowsN
            local corners = ap.corners or {}
            local cornerSize = tonumber(ap.cornerFontSize) or 11
            local gw = cols * size + (cols - 1) * gap
            local gh = rowsN * size + (rowsN - 1) * gap
            local top = (ap.showSearchBox ~= false) and 28 or 24
            local w, h = gw + 16, gh + top + 8
            stage:SetSize(w, h)
            stage.grid:ClearAllPoints()
            stage.grid:SetPoint("TOPLEFT", stage, "TOPLEFT", 8, -top)
            stage.grid:SetSize(gw, gh)
            stage.search:SetShown(ap.showSearchBox ~= false)
            SetFont(stage.title, FontPath(), 12, "")
            stage.title:SetText("Backpack")
            stage.title:SetTextColor(1, 1, 1, 1)
            local br, bg, bb, ba = BorderColor(bags, nil)
            stage.border.Set(1, br, bg, bb, ba)
            for i = 1, math.max(count, #stage.slots) do
                local s = Slot(i)
                if i > count then
                    s:Hide()
                else
                    s:Show()
                    s:SetSize(size, size)
                    s:ClearAllPoints()
                    local c = (i - 1) % cols
                    local r = math.floor((i - 1) / cols)
                    s:SetPoint("TOPLEFT", stage.grid, "TOPLEFT", c * (size + gap), -r * (size + gap))
                    local it = items[i]
                    for key, fs in pairs(s.corner) do fs:Hide() end
                    if it then
                        s.icon:SetTexture(it.icon)
                        s.icon:Show()
                        local q = it.quality
                        local qc = q and ITEM_QUALITY_COLORS and ITEM_QUALITY_COLORS[q]
                        if ap.greyJunk and q == 0 then s.icon:SetDesaturated(true) else s.icon:SetDesaturated(false) end
                        if qc and q and q >= 2 then s.border.Set(1, qc.r, qc.g, qc.b, 1)
                        else s.border.Set(1, 0.25, 0.25, 0.25, 1) end
                        for key, what in pairs(corners) do
                            local fs = s.corner[key]
                            if fs and CORNER_POINT[key] then
                                local text, r2, g2, b2
                                if what == "item_level" then
                                    local lvl = ItemLevelOf(it.link)
                                    if lvl then
                                        text = tostring(math.floor(lvl))
                                        if ap.qualityColorText ~= false and qc then r2, g2, b2 = qc.r, qc.g, qc.b end
                                    end
                                elseif what == "quantity" and it.count and it.count > 1 then
                                    text = tostring(it.count)
                                end
                                if text then
                                    SetFont(fs, FontPath(), cornerSize, "OUTLINE")
                                    fs:SetText(text)
                                    fs:SetTextColor(r2 or 1, g2 or 1, b2 or 1, 1)
                                    local pt = CORNER_POINT[key]
                                    local sx = pt:find("LEFT") and 2 or -1
                                    local sy = pt:find("TOP") and -2 or 2
                                    if key:sub(3, 3) == "2" then sy = sy + (pt:find("TOP") and -cornerSize or cornerSize) end
                                    fs:ClearAllPoints()
                                    fs:SetPoint(pt, s, pt, sx, sy)
                                    fs:Show()
                                end
                            end
                        end
                    else
                        s.icon:Hide()
                        s.border.Set(1, 0.2, 0.2, 0.2, 1)
                    end
                end
            end
            H.Fit(stage, w, h, 1.2)
            if bags.enabled == false then H.Status("H3z0 UI bags are switched off.") else H.Status("") end
        end)
    end),
}

---------------------------------------------------------------------------
-- MINIMAP
---------------------------------------------------------------------------
local CIRCLE = "Interface\\CHARACTERFRAME\\TempPortraitAlphaMask"

local function TextCfg(fs, cfg, size)
    cfg = type(cfg) == "table" and cfg or {}
    local flags = cfg.outline
    if flags == nil then flags = "OUTLINE" end
    if cfg.monochrome then flags = (flags ~= "" and (flags .. ",") or "") .. "MONOCHROME" end
    SetFont(fs, Fetch("font", cfg.font, FontPath()), tonumber(cfg.fontSize) or size or 12, flags)
    local r, g, b = 1, 1, 1
    if cfg.useClassColor then
        local _, cls = PlayerInfo()
        r, g, b = ClassRGB(cls)
    elseif type(cfg.color) == "table" then
        r, g, b = cfg.color[1] or 1, cfg.color[2] or 1, cfg.color[3] or 1
    end
    fs:SetTextColor(r, g, b, 1)
    return cfg
end

M.Minimap = {
    height = 200,
    build = Guard(function(pv)
        local H = NewHost(pv)
        local stage = CreateFrame("Frame", nil, H.host)
        stage:SetSize(200, 200)
        -- border behind, map on top
        stage.edge = Tex(stage, "BACKGROUND", 0, 0, 0, 1)
        stage.map = stage:CreateTexture(nil, "BORDER")
        stage.map:SetTexture(WHITE)
        if stage.map.SetGradient and CreateColor then
            stage.map:SetGradient("VERTICAL", CreateColor(0.07, 0.11, 0.09, 1), CreateColor(0.16, 0.22, 0.17, 1))
        else
            stage.map:SetVertexColor(0.12, 0.17, 0.13, 1)
        end
        stage.mask = stage.CreateMaskTexture and stage:CreateMaskTexture() or nil
        stage.edgeMask = stage.CreateMaskTexture and stage:CreateMaskTexture() or nil
        if stage.mask then
            stage.mask:SetTexture(CIRCLE, "CLAMPTOBLACKADDITIVE", "CLAMPTOBLACKADDITIVE")
            stage.edgeMask:SetTexture(CIRCLE, "CLAMPTOBLACKADDITIVE", "CLAMPTOBLACKADDITIVE")
        end
        stage.arrow = stage:CreateTexture(nil, "ARTWORK")
        stage.arrow:SetTexture("Interface\\Minimap\\MinimapArrow")
        stage.arrow:SetSize(28, 28)
        stage.arrow:SetPoint("CENTER")
        stage.zone = Text(stage, 12)
        stage.zone:SetJustifyH("CENTER")
        stage.clock = Text(stage, 12)
        stage.coords = Text(stage, 12)
        stage.coords:SetJustifyH("CENTER")
        local masked = false

        H.Hit(stage.zone, "Zone text", "Zone Label", "minimap", stage)
        H.Hit(stage.clock, "Clock", "General", "minimap", stage)
        H.Hit(stage.coords, "Coordinates", "General", "minimap", stage)
        local bgHit = H.Hit(stage, "Map shape, size and border", "Frame Styling", "minimap", stage)
        bgHit:SetFrameLevel(stage:GetFrameLevel() + 1)

        H.Run(function()
            local p = Profile()
            local m = p and p.minimap or {}
            local size = tonumber(m.size) or 200
            local border = tonumber(m.borderSize) or 1
            local round = m.shape ~= "SQUARE"
            stage:SetSize(size, size)
            stage.edge:ClearAllPoints()
            stage.edge:SetPoint("TOPLEFT", -border, border)
            stage.edge:SetPoint("BOTTOMRIGHT", border, -border)
            local r, g, b, a = BorderColor(m, nil)
            stage.edge:SetVertexColor(r, g, b, a)
            stage.edge:SetShown(border > 0)
            stage.map:SetAllPoints()
            if stage.mask then
                if round and not masked then
                    stage.mask:SetAllPoints(stage.map)
                    stage.edgeMask:SetAllPoints(stage.edge)
                    stage.map:AddMaskTexture(stage.mask)
                    stage.edge:AddMaskTexture(stage.edgeMask)
                    masked = true
                elseif not round and masked then
                    stage.map:RemoveMaskTexture(stage.mask)
                    stage.edge:RemoveMaskTexture(stage.edgeMask)
                    masked = false
                end
            end
            -- zone
            local zcfg = TextCfg(stage.zone, m.zoneTextConfig, 12)
            local zone = GetMinimapZoneText and GetMinimapZoneText() or ""
            if Secret(zone) then zone = "" end
            if zcfg.allCaps and zone then zone = zone:upper() end
            stage.zone:SetText(zone)
            stage.zone:ClearAllPoints()
            stage.zone:SetPoint("TOP", stage, "TOP", zcfg.offsetX or 0, (zcfg.offsetY or 0) - 4)
            stage.zone:SetShown(m.showZoneText ~= false)
            -- clock
            local ccfg = TextCfg(stage.clock, m.clockConfig, 12)
            stage.clock:SetText(date("%H:%M"))
            stage.clock:ClearAllPoints()
            stage.clock:SetPoint("TOPLEFT", stage, "TOPLEFT", (ccfg.offsetX or 0) + 4, (ccfg.offsetY or 0) - 4)
            stage.clock:SetShown(m.showClock == true)
            -- coordinates
            local kcfg = TextCfg(stage.coords, m.coordsConfig, 12)
            local text = ""
            if C_Map and C_Map.GetBestMapForUnit and C_Map.GetPlayerMapPosition then
                local okMap, mapID = pcall(C_Map.GetBestMapForUnit, "player")
                if okMap and mapID and not Secret(mapID) then
                    local okPos, pos = pcall(C_Map.GetPlayerMapPosition, mapID, "player")
                    if okPos and pos and pos.GetXY then
                        local x, y = pos:GetXY()
                        if x and y and not Secret(x) and not Secret(y) then
                            local okF, s = pcall(string.format, m.coordPrecision or "%d,%d", x * 100, y * 100)
                            text = okF and s or string.format("%d,%d", x * 100, y * 100)
                        end
                    end
                end
            end
            stage.coords:SetText(text ~= "" and text or "--,--")
            stage.coords:ClearAllPoints()
            stage.coords:SetPoint("BOTTOM", stage, "BOTTOM", kcfg.offsetX or 0, (kcfg.offsetY or 0) + 6)
            stage.coords:SetShown(m.showCoords ~= false)
            H.Fit(stage, size + border * 2, size + border * 2, 1)
            if m.enabled == false then H.Status("The H3z0 UI minimap is switched off.") else H.Status("") end
        end)
    end),
}
