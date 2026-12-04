--[[
    H3z0UI Options - H3z0 Nameplates (version 1) settings page

    The same way of working as the version 2 page: a live preview that stays at the
    top over every tab (click a part to open its settings, drag it to move it,
    right-click to put it back), and the settings in tabs with cards of two
    settings per row. The settings themselves are the ones of version 1
    (profile.h3zPlates) and the plates keep their own look.
]]

local ADDON_NAME, ns = ...
local H3z0UI = H3z0UI
local GUI = H3z0UI and H3z0UI.GUI

local Page = {}
ns.H3z0UI_H3zPlatesSettings = Page

local PREVIEW_HEIGHT = 300

local function NP() return ns.H3zPlates end
local function DB()
    local np = NP()
    return np and np.GetSettings and np.GetSettings()
end
local function Opts() return ns.H3z0UI_Options end
local function Layouts() return ns.H3z0UI_SettingsLayoutShared end
local function Surface() return ns.Settings and ns.Settings.FullSurface end

local function IsLoaded(addon)
    return (C_AddOns and C_AddOns.IsAddOnLoaded and C_AddOns.IsAddOnLoaded(addon)) and true or false
end

-- can this client build the page? (otherwise the older single page is used)
function Page.Available()
    local o, fs, lay = Opts(), Surface(), Layouts()
    return NP() ~= nil and GUI ~= nil and o ~= nil and o.CreateSettingsCardGroup ~= nil and o.BuildSettingRow ~= nil
        and fs ~= nil and fs.BuildScrollTabBody ~= nil and fs.CreateTabModel ~= nil
        and fs.BuildDropdownPreviewBlock ~= nil and lay ~= nil and lay.MakeLayout ~= nil
end

---------------------------------------------------------------------------
-- Refresh: the preview at once, the plates in the world a moment later
-- (a slider fires many times while it is dragged)
---------------------------------------------------------------------------
local State = { activeTab = "general" }
local liveQueued = false

local function RefreshPreview()
    local pv = State.preview
    if pv and pv.Refresh and pv:IsVisible() then pcall(pv.Refresh, pv) end
end

local function RefreshLive()
    if liveQueued then return end
    liveQueued = true
    C_Timer.After(0.15, function()
        liveQueued = false
        if _G.H3z0UI_RefreshPlates then pcall(_G.H3z0UI_RefreshPlates) end
        local s = DB()
        if s and s.unitFrameColors and _G.H3z0UI_RefreshUnitFrames then pcall(_G.H3z0UI_RefreshUnitFrames) end
    end)
end

local function Refresh()
    RefreshPreview()
    RefreshLive()
end

local function RefreshExtras()
    local np = NP()
    if np and np.RefreshExtras then pcall(np.RefreshExtras) end
    Refresh()
end

local function RefreshStacking()
    local s = DB()
    if s then s.stackManaged = true end
    if _G.H3z0UI_ApplyPlateStacking then pcall(_G.H3z0UI_ApplyPlateStacking) end
end

local function RefreshInstance()
    if _G.H3z0UI_ApplyInstanceFriendly then pcall(_G.H3z0UI_ApplyInstanceFriendly) end
    Refresh()
end

---------------------------------------------------------------------------
-- Jumping from the preview to a setting: every row remembers the keys it edits
---------------------------------------------------------------------------
local jumpTo = {}       -- setting key -> { row, tab, scroll, content }

local flash
local function Flash(row)
    if not row then return end
    if not flash then
        flash = CreateFrame("Frame", nil, UIParent)
        flash.tex = flash:CreateTexture(nil, "OVERLAY")
        flash.tex:SetAllPoints()
        flash.tex:SetColorTexture(0.2, 0.8, 1, 0.35)
        flash:SetScript("OnUpdate", function(self, el)
            self.t = (self.t or 0) + el
            if self.t > 1.6 or not (self.row and self.row:IsVisible()) then self:Hide() return end
            self.tex:SetAlpha(0.45 * (1 - self.t / 1.6) * (0.6 + 0.4 * math.abs(math.sin(self.t * 9))))
        end)
    end
    flash:SetParent(row)
    flash:SetFrameLevel(row:GetFrameLevel() + 20)
    flash:ClearAllPoints()
    flash:SetPoint("TOPLEFT", row, "TOPLEFT", 0, 0)
    flash:SetPoint("BOTTOMRIGHT", row, "BOTTOMRIGHT", 0, 0)
    flash.row, flash.t = row, 0
    flash:Show()
end

local function ScrollToRow(hit)
    local row, scroll, content = hit.row, hit.scroll, hit.content
    if not (row and scroll and content and row.GetTop and content.GetTop) then return Flash(row) end
    local rt, ct = row:GetTop(), content:GetTop()
    if rt and ct and scroll.SetVerticalScroll then
        local range = (scroll.GetVerticalScrollRange and scroll:GetVerticalScrollRange()) or 0
        local target = math.max(0, math.min(range, (ct - rt) - 20))
        pcall(scroll.SetVerticalScroll, scroll, target)
    end
    Flash(row)
end

local function SelectTab(tabKey)
    if not tabKey then return end
    local fs = Surface()
    if fs and fs.SelectTab and State.tabModel then
        pcall(fs.SelectTab, State, State.tabModel, tabKey)
    end
end

local function OpenSetting(key, tabKey)
    SelectTab(tabKey)
    -- the tab may have just been built: look for the row on the next frames
    local tries = 0
    local function Try()
        tries = tries + 1
        local hit = jumpTo[key]
        if hit and hit.row and hit.row:IsVisible() then
            ScrollToRow(hit)
        elseif tries < 5 then
            C_Timer.After(0.05, Try)
        end
    end
    C_Timer.After(0, Try)
end

local function RepaintOpenTab()
    -- sliders of the open tab show the new values (other tabs are built again when opened)
    if State.invalidateTabBodies then pcall(State.invalidateTabBodies) end
    if State.repaintTabs then pcall(State.repaintTabs) end
end

---------------------------------------------------------------------------
-- Card builder: header, short description, a card with two settings per row
---------------------------------------------------------------------------
local function NewPage(host, tabKey, cached)
    local o = Opts()
    local L = Layouts().MakeLayout(host, nil, -6, {
        padding = 10,
        headerGap = 22,
        sectionGap = 12,
        bottomPadding = 14,
        textColor = { 1, 1, 1, 0.6 },
        wrapParagraph = true,
        paragraphGap = 8,
    })
    local P = { s = DB() }
    local card, pending, pendingKeys
    local scroll = cached and cached.scrollFrame

    local function Remember(row, keys)
        for _, k in ipairs(keys or {}) do
            jumpTo[k] = { row = row, tab = tabKey, scroll = scroll, content = host }
        end
    end

    local function Flush()
        if pending and card then
            local row = card.AddRow(pending)
            Remember(row, pendingKeys)
        end
        pending, pendingKeys = nil, nil
    end

    local function Cell(label, widget, keys)
        local cell = o.BuildSettingRow(card.frame, label, widget)
        if pending then
            local row = card.AddRow(pending, cell)
            Remember(row, pendingKeys)
            Remember(row, keys)
            pending, pendingKeys = nil, nil
        else
            pending, pendingKeys = cell, keys
        end
        return cell
    end

    function P.Close()
        if card then
            Flush()
            L.closeSection(card)
            card = nil
        end
    end

    function P.Section(title, desc)
        P.Close()
        L.headerAt(title)
        if desc then L.paragraph(desc) end
        card = L.sectionAt()
    end

    -- a heading and text with no card under it (for buttons or own rows)
    function P.Header(title, desc)
        P.Close()
        L.headerAt(title)
        if desc then L.paragraph(desc) end
    end

    function P.Note(text, color)
        P.Close()
        local fs = L.paragraph(text)
        if fs and color then fs:SetTextColor(color[1], color[2], color[3], color[4] or 1) end
    end

    function P.Check(key, label, desc, onChange, tbl)
        tbl = tbl or P.s
        local w = GUI:CreateFormCheckbox(card.frame, nil, key, tbl, onChange or Refresh, desc and { description = desc } or nil)
        return Cell(label, w, { key })
    end

    function P.Slider(key, label, min, max, step, desc, onChange, tbl)
        tbl = tbl or P.s
        if tbl[key] == nil then tbl[key] = 0 end
        local w = GUI:CreateFormSlider(card.frame, nil, min, max, step, key, tbl, onChange or Refresh, nil,
            desc and { description = desc } or nil)
        return Cell(label, w, { key })
    end

    function P.Drop(key, label, options, desc, onChange, tbl)
        tbl = tbl or P.s
        local w = GUI:CreateFormDropdown(card.frame, nil, options, key, tbl, onChange or Refresh,
            desc and { description = desc } or nil)
        return Cell(label, w, { key })
    end

    function P.Color(key, label)
        local s = P.s
        local np = NP()
        if type(s.colors[key]) ~= "table" then
            local d = np and np.DEFAULT_COLORS and np.DEFAULT_COLORS[key] or { 1, 1, 1, 1 }
            s.colors[key] = { d[1], d[2], d[3], d[4] }
        end
        local w = GUI:CreateFormColorPicker(card.frame, nil, key, s.colors, Refresh)
        return Cell(label, w, { "color_" .. key })
    end

    -- a row of buttons under the current card
    function P.Buttons(list)
        P.Close()
        local holder = CreateFrame("Frame", nil, host)
        local x = 0
        for _, b in ipairs(list) do
            local btn = GUI:CreateButton(holder, b[1], b[3] or 170, 26, b[2])
            btn:SetPoint("TOPLEFT", holder, "TOPLEFT", x, 0)
            x = x + (b[3] or 170) + 10
        end
        L.placeCustom(holder, 28, 14)
        return holder
    end

    function P.Custom(frame, height)
        P.Close()
        L.placeCustom(frame, height, 14)
    end

    function P.Finish()
        P.Close()
        return L.finish()
    end

    return P
end

---------------------------------------------------------------------------
-- Tabs
---------------------------------------------------------------------------
local MOVE = "Drag it in the preview, or use the two sliders."

local function TabGeneral(P)
    local s, np = P.s, NP()
    if IsLoaded("H3z0Nameplates") then
        P.Note("The H3z0 Nameplates addon is loaded, so the nameplates built into H3z0 UI stay off. Turn that addon off to use these again.", { 0.2, 0.9, 0.5, 1 })
    end
    for _, a in ipairs({ "Plater", "Platynator", "BetterBlizzPlates" }) do
        if IsLoaded(a) then P.Note(a .. " is loaded - turn it off to use H3z0 Nameplates.", { 1, 0.6, 0.2, 1 }) end
    end

    P.Section("H3z0 Nameplates", "H3z0 UI's own nameplates: rounded bar, level and name, health and percent, cast bar, target arrows and Mythic colours. Made to keep working in Mythic+ keys.")
    P.Check("enabled", "Use H3z0 Nameplates", "Turns H3z0 UI's nameplates on or off.", function()
        Refresh()
        if not s.enabled and _G.H3z0UI_NeedReload then _G.H3z0UI_NeedReload("H3z0 nameplates switched off.") end
    end)
    P.Drop("font", "Font", np.FONTS, "Font of every text on the plates.")

    P.Section("Size", "The size of the health bar. Click the bar in the preview to come here.")
    P.Slider("width", "Width", 60, 500, 1)
    P.Slider("height", "Height", 6, 80, 1)
    P.Slider("targetScale", "Target Size", 1, 1.5, 0.05, "How much bigger your target's plate is.")
    P.Check("rounded", "Rounded Corners")

    P.Section("Distance")
    if s.limitDistance == nil then s.limitDistance = true end
    if s.maxDistance == nil then s.maxDistance = 60 end
    P.Check("limitDistance", "Only Show Nameplates Close to You")
    P.Slider("maxDistance", "Nameplate Distance (yards)", 10, 100, 1)

    if np.StackingAvailable and np.StackingAvailable() then
        if np.ReadStacking then pcall(np.ReadStacking) end
        P.Section("Stacking & Overlap", "Stacked: plates move apart so none covers another. Overlapping: they stay over their unit and can cover each other. Lower spacing = closer together. In combat it waits until combat ends.")
        P.Drop("stackMode", "Nameplate Placement", {
            { value = "stack", text = "Stacked (no overlap)" },
            { value = "overlap", text = "Overlapping" },
        }, nil, RefreshStacking)
        P.Slider("overlapV", "Vertical Spacing", 0.3, 2.5, 0.05, nil, RefreshStacking)
        P.Slider("overlapH", "Horizontal Spacing", 0.3, 2.5, 0.05, nil, RefreshStacking)
        P.Buttons({ { "Game Default Spacing", function()
            s.stackMode, s.overlapV, s.overlapH = "stack", 1.1, 0.8
            RefreshStacking()
            RepaintOpenTab()
        end, 190 } })
    end

    P.Header("Tools", "A short guided setup with ready-made templates (your settings are backed up first), and a report of how much time the plates take.")
    P.Buttons({
        { "Open Quick Setup", function()
            local Q = ns.H3z0UI_NPQuickSetup
            if Q and Q.Open then Q.Open() end
        end, 180 },
        { "Performance Report", function() if np.PerfReport then np.PerfReport() end end, 180 },
    })
end

local function TabText(P)
    local s = P.s
    P.Section("Name", "Level and name above the bar. " .. MOVE)
    P.Slider("nameSize", "Name Size", 6, 20, 1)
    P.Check("showLevel", "Show Level")
    P.Slider("nameX", "Name: Left / Right", -150, 150, 1)
    P.Slider("nameGap", "Name: Down / Up", -10, 40, 1, "Gap above the health bar. The debuff icons move with it.")
    if ns.Client and ns.Client.isForever then
        if s.showLastName == nil then s.showLastName = true end
        P.Check("showLastName", "Show Last Name (players)")
    end

    P.Section("Health Text", "Current health on the left, percent on the right. " .. MOVE)
    P.Check("showHealth", "Show Health Value")
    P.Check("showPercent", "Show Health Percent")
    P.Slider("textSize", "Health Text Size", 6, 20, 1)
    P.Slider("hpTextX", "Health Value: Left / Right", -150, 150, 1)
    P.Slider("hpTextY", "Health Value: Down / Up", -40, 40, 1)
    P.Slider("pctTextX", "Health Percent: Left / Right", -150, 150, 1)
    P.Slider("pctTextY", "Health Percent: Down / Up", -40, 40, 1)

    P.Section("Friendly Players", "Their guild in <brackets> under the name of friendly players on names-only plates.")
    if s.guildNames == nil then s.guildNames = true end
    P.Check("guildNames", "Guild Name Under Friendly Players")

    P.Section("Friendly NPCs", "Titles (Wind Rider Master, Reagents and Herbs ...) under friendly names and service icons above them. The icons are off while ConsolePort is loaded, it shows its own.")
    if s.npcTitles == nil then s.npcTitles = true end
    if type(s.npcTitleSize) ~= "number" then s.npcTitleSize = 0 end
    P.Check("npcTitles", "NPC Titles Under Friendly Names")
    P.Slider("npcTitleSize", "NPC Title Size", -4, 8, 1)
    P.Check("npcIcons", "Service Icons Above Friendly NPCs")
end

local function TabCast(P)
    local s = P.s
    for k, v in pairs({ castTarget = true, castShield = true, kickMarker = true, kickWidth = 2, importantCasts = true }) do
        if s[k] == nil then s[k] = v end
    end
    P.Section("Cast Bar", "Under the health bar. Drag it in the preview to move it.")
    P.Check("castbar", "Cast Bar")
    P.Slider("castHeight", "Cast Bar Height", 6, 48, 1)
    P.Slider("castWidth", "Cast Bar Width (0 = plate width)", 0, 600, 5)
    P.Slider("castOffsetX", "Cast Bar: Left / Right", -150, 150, 1)
    P.Slider("castGap", "Cast Bar: Gap Under Health Bar", -10, 60, 1)

    P.Section("Icon and Text", "The spell icon can be dragged in the preview too.")
    P.Drop("castIconSide", "Cast Icon", {
        { value = "left", text = "Left" }, { value = "right", text = "Right" }, { value = "off", text = "Hidden" },
    })
    P.Slider("castIconSize", "Cast Icon Size (0 = bar height)", 0, 64, 1)
    P.Slider("castIconX", "Cast Icon: Left / Right", -100, 100, 1)
    P.Slider("castIconY", "Cast Icon: Down / Up", -60, 60, 1)
    P.Slider("castTextSize", "Cast Text Size (0 = automatic)", 0, 24, 1)
    P.Check("castNameShow", "Show Spell Name")
    P.Check("castTimeShow", "Show Cast Time")

    P.Section("Interrupts", "Grey casts while your interrupt is on cooldown, who the enemy is casting at, and a shield on casts you can't interrupt.")
    P.Check("interruptReady", "Grey Casts While Your Interrupt Is On Cooldown")
    P.Check("castTarget", "Show Who the Enemy Is Casting At")
    P.Check("castShield", "Shield When a Cast Can't Be Interrupted")

    P.Section("Kick Marker", "While your interrupt is on cooldown, a thin marker on the cast bar shows when it is ready again: left of it you can't kick, right of it you can.")
    P.Check("kickMarker", "Show the Kick Marker")
    P.Slider("kickWidth", "Marker Width", 1, 6, 1)
    P.Color("kickMarker", "Marker Colour")

    if C_Spell and C_Spell.IsSpellImportant then
        P.Section("Important Casts", "Casts the game marks as important get their own colour. Casts you can't interrupt stay grey.")
        P.Check("importantCasts", "Colour Important Casts")
        P.Color("important", "Important Cast Colour")
    end
end

local function TabAuras(P)
    P.Section("Auras on Nameplates", "Your debuffs above the plate with the time left. Drag the icons in the preview to move the row.")
    P.Drop("auras", "Auras", {
        { value = "off", text = "Off" },
        { value = "mine", text = "My debuffs" },
    }, nil, RefreshExtras)
    P.Check("auraDispel", "Also Show Dispellable Enemy Buffs", nil, RefreshExtras)
    P.Check("auraPandemic", "Pandemic Cue", "Only in the older icon row, used where the game has no aura container.", RefreshExtras)
    P.Slider("auraMax", "Icons Per Plate", 1, 10, 1, nil, RefreshExtras)
    P.Slider("auraSize", "Icon Size", 10, 36, 1, nil, RefreshExtras)
    P.Slider("auraX", "Icon Row: Left / Right", -150, 150, 1, nil, RefreshExtras)
    P.Slider("auraY", "Icon Row: Down / Up", -60, 120, 1, nil, RefreshExtras)
end

local INDICATOR_DEFAULTS = { kickMarker = true, kickWidth = 2, importantCasts = true, offTankAware = true,
    executeAuto = true, executeColor = false, classPips = true, pipWidth = 10, pipHeight = 5, pipY = 2, pipX = 0, pipAnchor = "name",
    healPrediction = true, hoverHighlight = true, hoverAlpha = 0.18, pvpIcon = true, pvpIconSize = 16, pvpX = 0, pvpY = 0,
    executeLine = false, executePct = 20 }

local function TabIndicators(P)
    local s, np = P.s, NP()
    for k, v in pairs(INDICATOR_DEFAULTS) do if s[k] == nil then s[k] = v end end

    P.Section("Target and Threat")
    P.Check("arrows", "Target Arrows")
    P.Check("threat", "Threat Border")
    P.Check("offTankAware", "Know the Other Tank", "When you tank and the other tank holds the mob, its border takes a calm colour instead of Lost Aggro.")
    P.Color("offTank", "Other Tank Has It")

    P.Section("Quest Marker", "A gold ! on units you need for a quest. " .. MOVE)
    for _, k in ipairs({ "questX", "questY", "questSize" }) do if s[k] == nil then s[k] = 0 end end
    P.Check("questMark", "Show Quest Marker")
    P.Slider("questSize", "Quest Marker Size", -6, 20, 1)
    P.Slider("questX", "Quest Marker: Left / Right", -150, 150, 1)
    P.Slider("questY", "Quest Marker: Down / Up", -60, 60, 1)

    P.Section("Health Bar Extras")
    P.Check("showAbsorbs", "Show Shields and Heal Absorbs")
    P.Check("healPrediction", "Show Incoming Heals")
    P.Color("healPred", "Incoming Heals Colour")
    P.Check("executeLine", "Execute Line on Enemy Health Bars")
    P.Slider("executePct", "Execute Line At (% health)", 5, 50, 1)
    local auto = np.ExecuteAutoPct and np.ExecuteAutoPct()
    P.Check("executeAuto", "Execute Percent From My Execute Spell",
        auto and ("Your execute spell: " .. auto .. "%.") or "No execute spell found for this character; your own percent is used.")
    P.Check("executeColor", "Colour the Whole Bar in Execute Range")
    P.Color("execute", "Execute Colour")

    P.Section("Class Resource on Your Target", "Combo points, holy power, chi, soul shards, arcane charges, essence or runes as small pips on your target's plate.")
    P.Check("classPips", "Show My Class Resource on the Target")
    P.Drop("pipAnchor", "Pips: Where", {
        { value = "name", text = "Above the name" },
        { value = "below", text = "Under the health bar" },
        { value = "left", text = "Left of the health bar" },
        { value = "right", text = "Right of the health bar" },
    }, "Where the pips sit on your target's plate. The two sliders below move them from there.")
    P.Color("pips", "Pip Colour")
    P.Slider("pipWidth", "Pip Width", 3, 24, 1)
    P.Slider("pipHeight", "Pip Height", 2, 14, 1)
    P.Slider("pipX", "Pips: Left / Right", -100, 100, 1)
    P.Slider("pipY", "Pips: Down / Up", -20, 40, 1)

    P.Section("Hover and PvP")
    P.Check("hoverHighlight", "Light Up the Plate Under the Mouse")
    P.Slider("hoverAlpha", "Hover Light Strength", 0.05, 0.6, 0.01)
    P.Check("pvpIcon", "PvP Icon on Players Flagged for PvP")
    P.Slider("pvpIconSize", "PvP Icon Size", 8, 32, 1)
    P.Slider("pvpX", "PvP Icon: Left / Right", -100, 100, 1)
    P.Slider("pvpY", "PvP Icon: Down / Up", -40, 40, 1)

    P.Section("Focus and Scaling")
    P.Slider("focusScale", "Focus Size", 1, 1.5, 0.05, nil, RefreshExtras)
    P.Slider("castScale", "Size While Casting (1 = off)", 1, 1.5, 0.05, nil, RefreshExtras)
    P.Slider("nonTargetAlpha", "Fade Other Plates When You Have a Target", 0.3, 1, 0.05, "1 = off", RefreshExtras)
    P.Check("classScale", "Bigger Plates for Bosses and Rares", nil, RefreshExtras)

    P.Buttons({
        { "Turn All of These Off", function()
            for _, k in ipairs({ "kickMarker", "importantCasts", "offTankAware", "executeAuto", "executeColor",
                "classPips", "healPrediction", "hoverHighlight", "pvpIcon" }) do s[k] = false end
            Refresh()
            RepaintOpenTab()
        end, 190 },
        { "Back to Defaults", function()
            for k, v in pairs(INDICATOR_DEFAULTS) do s[k] = v end
            for _, key in ipairs({ "offTank", "important", "kickMarker", "execute", "healPred", "pips" }) do
                local d = np.DEFAULT_COLORS[key]
                if d then s.colors[key] = { d[1], d[2], d[3], d[4] } end
            end
            Refresh()
            RepaintOpenTab()
        end, 170 },
    })
end

local function TabColors(P)
    local s, np = P.s, NP()
    if s.markerColors == nil then s.markerColors = true end
    P.Section("Colour Rules")
    P.Drop("mythicColors", "Mythic Colours", {
        { value = "instance", text = (ns.Client and ns.Client.isLegacy) and "Same colours everywhere" or "In dungeons, raids and delves" },
        { value = "always", text = "Always" },
        { value = "off", text = "Off (hostile / neutral / friendly)" },
    })
    P.Check("markerColors", "Enemies Take Their Raid Marker's Colour")
    P.Check("unitFrameColors", "Nameplate Colours on Unit Frames", nil, function()
        Refresh()
        if _G.H3z0UI_RefreshUnitFrames then pcall(_G.H3z0UI_RefreshUnitFrames) end
    end)

    local groups = {
        { "Mythic Mobs", { { "boss", "Boss" }, { "miniboss", "Mini Boss / Lieutenant" }, { "caster", "Caster" }, { "melee", "Melee" },
            { "trivial", "Trivial" }, { "minus", "Minus (small mobs)" }, { "rareElite", "Rare Elite" } } },
        { "Reaction", { { "hostile", "Hostile" }, { "neutral", "Neutral" }, { "friendly", "Friendly" }, { "tapped", "Tapped" } } },
        { "Cast Bar", { { "cast", "Cast" }, { "channel", "Channel" }, { "noInterrupt", "Can't Interrupt" },
            { "interruptCD", "Interrupt On Cooldown" }, { "interrupted", "Interrupted" } } },
        { "Threat", { { "aggro", "You Have Aggro" }, { "lostAggro", "Tank Lost Aggro" } } },
    }
    for _, g in ipairs(groups) do
        P.Section(g[1])
        for _, c in ipairs(g[2]) do P.Color(c[1], c[2]) end
    end
    P.Buttons({ { "Reset Colours", function()
        for k, v in pairs(np.DEFAULT_COLORS) do s.colors[k] = { v[1], v[2], v[3], v[4] } end
        Refresh()
        RepaintOpenTab()
    end, 160 } })
end

local function TabFriendly(P)
    local s = P.s
    P.Section("Friendly Nameplates")
    P.Check("friendly", "Friendly Nameplates")
    P.Check("friendlyNamesOnly", "Text Only (name, class colour)", "In towns and everywhere else.", RefreshInstance)

    P.Section("Click Zoom", "The nameplate you click zooms in and stays bigger (and on top of the others) while it is your target, so you see at once who you picked. Only for a mouse click, not for Tab targeting.")
    P.Check("clickZoom", "Zoom Friendly Nameplates on Click")
    P.Check("clickZoomStay", "Stay Zoomed While Targeted", "Off: a short pop, then the plate goes back to its usual size.")
    P.Slider("clickZoomScale", "Zoom Size", 1.1, 2, 0.05, "How much bigger the plate gets.")
    P.Check("clickZoomEnemies", "Zoom Enemy Nameplates on Click Too")

    P.Section("Teammates in Dungeons and Raids", "The game locks friendly nameplates there, so they can't get the H3z0 look. H3z0 UI switches the game's own settings while you are inside, and back when you leave.")
    P.Check("instClassColors", "Teammates in Class Colours", nil, RefreshInstance)
    P.Check("instNamesOnly", "Friendly Players as Names Only (all instances)", nil, RefreshInstance)
    P.Check("mythicNamesOnly", "Friendly Players as Names Only (Mythic and Mythic+)", nil, RefreshInstance)

    local core = ns.Addon
    local profile = core and core.db and core.db.profile
    if profile then
        profile.uiHider = profile.uiHider or {}
        local hider = profile.uiHider
        if hider.friendlyNPCNameplates == nil then hider.friendlyNPCNameplates = "off" end
        local function ApplyFriendly()
            if _G.H3z0UI_ApplyFriendlyPlates then pcall(_G.H3z0UI_ApplyFriendlyPlates) end
        end
        P.Section("Game Setting", "These switch the game's own friendly nameplate settings, so they also work with other nameplate addons. Always Off / Always On keep it that way even if the game's option is changed.")
        P.Drop("friendlyNPCNameplates", "Friendly NPC Nameplates", {
            { value = "off", text = "Always Off" },
            { value = "on", text = "Always On" },
            { value = "game", text = "Game Setting" },
        }, nil, ApplyFriendly, hider)
        P.Check("hideFriendlyPlayerNameplates", "Hide Friendly Player Nameplates", nil, function()
            if _G.H3z0UI_RefreshUIHider then pcall(_G.H3z0UI_RefreshUIHider) end
            ApplyFriendly()
        end, hider)
    end
end

local function TabRules(P, host)
    local s, np = P.s, NP()
    s.rules = s.rules or {}
    P.Header("Highlight Rules", "Make a unit stand out: type its exact name or its NPC number and press Add. It gets a gold bar and a bigger plate. Names are matched out of combat only when the game shows them.")
    local addRow = CreateFrame("Frame", nil, host)
    local box = CreateFrame("EditBox", nil, addRow, "InputBoxTemplate")
    box:SetSize(240, 20)
    box:SetPoint("LEFT", addRow, "LEFT", 6, 0)
    box:SetAutoFocus(false)
    box:SetFontObject(ChatFontNormal)
    local add = GUI:CreateButton(addRow, "Add", 80, 24, function()
        local text = (box:GetText() or ""):gsub("^%s+", ""):gsub("%s+$", "")
        if text == "" then return end
        local rule = { enabled = true, color = { 1, 0.82, 0.1 }, scale = 1.2 }
        if tonumber(text) then rule.npc = tonumber(text) else rule.name = text end
        np.AddRule(rule)
        RepaintOpenTab()
    end)
    add:SetPoint("LEFT", box, "RIGHT", 12, 0)
    P.Custom(addRow, 28)
    for i, rule in ipairs(s.rules) do
        local row = CreateFrame("Frame", nil, host)
        local label = GUI:CreateLabel(row, (rule.name or ("NPC " .. tostring(rule.npc))) .. "  -  gold, size x" .. tostring(rule.scale or 1), 11, GUI.Colors.text)
        label:SetPoint("LEFT", row, "LEFT", 6, 0)
        local rm = GUI:CreateButton(row, "Remove", 80, 22, function()
            np.RemoveRule(i)
            RepaintOpenTab()
        end)
        rm:SetPoint("RIGHT", row, "RIGHT", 0, 0)
        P.Custom(row, 24)
    end
end

-- Plater / Platynator / BetterBlizzPlates profiles: the older page draws that part
local function RenderOtherAddons(host)
    local N = ns.H3z0UI_NameplatesOptions
    if N and N.BuildAddonProfiles then
        local ok, err = pcall(N.BuildAddonProfiles, host)
        if not ok then
            local handler = geterrorhandler and geterrorhandler()
            if handler then handler(err) end
        end
    end
end

local TABS = {
    { key = "general",    label = "General",      build = TabGeneral },
    { key = "text",       label = "Text",         build = TabText },
    { key = "castbar",    label = "Cast Bar",     build = TabCast },
    { key = "auras",      label = "Auras",        build = TabAuras },
    { key = "indicators", label = "Indicators",   build = TabIndicators },
    { key = "colors",     label = "Colors",       build = TabColors },
    { key = "friendly",   label = "Friendly",     build = TabFriendly },
    { key = "rules",      label = "Rules",        build = TabRules },
    { key = "addons",     label = "Other Addons", raw = RenderOtherAddons },
}

local function TabDefinitions()
    local defs = {}
    for _, t in ipairs(TABS) do
        defs[#defs + 1] = {
            key = t.key,
            label = t.label,
            render = function(host, _, _, cached)
                if t.raw then return t.raw(host) end
                if not DB() then return end
                local P = NewPage(host, t.key, cached)
                local ok, err = pcall(t.build, P, host)
                if not ok then
                    local handler = geterrorhandler and geterrorhandler()
                    if handler then handler(err) end
                end
                P.Finish()
            end,
        }
    end
    return defs
end

---------------------------------------------------------------------------
-- The page body: tabs (in the sidebar, like version 2) and their settings
---------------------------------------------------------------------------
function Page.BuildBody(body)
    local fs = Surface()
    State.tabModel = fs.CreateTabModel(State, {
        stateKey = "activeTab",
        defaultKey = "general",
        tabs = TabDefinitions(),
    })
    local model = State.tabModel
    fs.BuildScrollTabBody(body, {
        cacheTabBodies = true,
        state = State,
        clearFrame = fs.ClearFrame,
        createTabStrip = function(parent) return fs.CreateTabStrip(parent) end,
        initialize = function() State.activeTab = State.activeTab or "general" end,
        getTabs = function() return model:GetTabs() end,
        getActiveTab = function() return model:GetActiveKey() end,
        setActiveTab = function(key) model:SetActiveKey(key) end,
        render = function(host, activeTab, cached)
            return model:RenderKey(host, activeTab, cached)
        end,
    })
end

---------------------------------------------------------------------------
-- The live preview at the top of the page (stays there over every tab)
---------------------------------------------------------------------------
function Page.BuildPreview(pv)
    local fs, np = Surface(), NP()
    local built = fs.BuildDropdownPreviewBlock(pv, {
        gui = GUI,
        showDropdown = false,
        headerHeight = 22,
        headerTopOffset = -4,
        previewFillAlpha = 0,
        clipPreviewChildren = true,
    })
    if not built then return end
    pv._h3z0uiPreviewFixedViewport = true
    local host = built.previewHost
    local ok, preview = pcall(np.CreatePreview, host, {
        height = PREVIEW_HEIGHT - 40, interactive = true, movable = true, embedded = true, maxScale = 2,
    })
    if not ok or not preview then
        local err = GUI:CreateLabel(host, "The live preview could not be built (the settings still work): " .. tostring(preview), 10, { 1, 0.4, 0.4, 1 })
        err:SetPoint("TOPLEFT", host, "TOPLEFT", 6, -6)
        err:SetPoint("RIGHT", host, "RIGHT", -6, 0)
        return
    end
    preview:SetAllPoints(host)
    preview:SetFrameLevel(host:GetFrameLevel() + 2)
    State.preview = preview
    preview.onPick = function(key, tabKey) OpenSetting(key, tabKey) end
    preview.onMoved = function(key, tabKey)
        RefreshLive()
        -- the open tab shows the new numbers; jump there if it is another tab
        local active = State.tabModel and State.tabModel:GetActiveKey()
        if State.invalidateTabBodies then pcall(State.invalidateTabBodies, tabKey) end
        if active == tabKey then
            if State.repaintTabs then pcall(State.repaintTabs) end
        end
    end
    host:HookScript("OnShow", function() RefreshPreview() end)
end

Page.PREVIEW_HEIGHT = PREVIEW_HEIGHT
