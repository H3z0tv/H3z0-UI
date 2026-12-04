--[[
    H3z0UI Options - Nameplates Tab  (0.22)
    Everything about nameplates in one place:
      * H3z0 UI's Plater profile  - one-click import when Plater is installed (+ copy box)
      * H3z0 UI's Platynator profile - copy box + button that opens Platynator's settings
      * H3z0 UI's BetterBlizzPlates profile - copy box + button that opens BetterBlizzPlates' settings
      * Friendly nameplate hiding (moved here from Skinning & Autohide)
]]

local ADDON_NAME, ns = ...
local H3z0UI = H3z0UI
local GUI = H3z0UI.GUI
local C = GUI.Colors
local Shared = ns.H3z0UI_Options

local PLATER_PROFILE_NAME = "H3z0 UI"

local function IsLoaded(addon)
    return (C_AddOns and C_AddOns.IsAddOnLoaded and C_AddOns.IsAddOnLoaded(addon)) and true or false
end

local function GetImportData(key)
    local imports = _G.H3z0UI and _G.H3z0UI.imports
    local entry = imports and imports[key]
    local data = entry and entry.data or ""
    return (data:gsub("^%s+", ""):gsub("%s+$", ""))
end

local function Say(msg)
    print("|cff34D399H3z0 UI:|r " .. msg)
end

---------------------------------------------------------------------------
-- Small scrollable copy box (same look as the Import tab)
---------------------------------------------------------------------------
local function CreateCopyBox(parent, height, text)
    local container = CreateFrame("Frame", nil, parent, "BackdropTemplate")
    container:SetHeight(height)
    container:SetBackdrop({
        bgFile = "Interface\\Buttons\\WHITE8x8",
        edgeFile = "Interface\\Buttons\\WHITE8x8",
        edgeSize = 1,
    })
    container:SetBackdropColor(0.1, 0.1, 0.1, 1)
    container:SetBackdropBorderColor(0.3, 0.3, 0.3, 1)

    local scrollFrame = CreateFrame("ScrollFrame", nil, container, "UIPanelScrollFrameTemplate")
    scrollFrame:SetPoint("TOPLEFT", 6, -6)
    scrollFrame:SetPoint("BOTTOMRIGHT", -26, 6)

    local scrollBar = scrollFrame.ScrollBar or _G[scrollFrame:GetName() .. "ScrollBar"]
    if scrollBar then
        scrollBar:ClearAllPoints()
        scrollBar:SetPoint("TOPRIGHT", container, "TOPRIGHT", -4, -18)
        scrollBar:SetPoint("BOTTOMRIGHT", container, "BOTTOMRIGHT", -4, 18)
    end

    local editBox = CreateFrame("EditBox", nil, scrollFrame)
    editBox:SetMultiLine(true)
    editBox:SetAutoFocus(false)
    editBox:SetFontObject(GameFontHighlightSmall)
    editBox:SetWidth(scrollFrame:GetWidth() or 400)
    editBox:SetText(text or "")
    editBox:SetCursorPosition(0)
    editBox:SetScript("OnEscapePressed", function(self) self:ClearFocus() end)
    container:SetScript("OnSizeChanged", function(self)
        editBox:SetWidth(math.max(50, self:GetWidth() - 36))
    end)
    scrollFrame:SetScrollChild(editBox)

    container.editBox = editBox
    return container
end

---------------------------------------------------------------------------
-- Plater: one-click import (Plater.ImportAndSwitchProfile creates/switches to its own profile,
-- so the player's existing Plater profiles are not overwritten)
---------------------------------------------------------------------------
ns.Popups["H3Z0UI_PLATER_IMPORT"] = {
    text = "Import the H3z0 UI profile into Plater?\n\nPlater switches to a profile named \"" .. PLATER_PROFILE_NAME ..
           "\" (your other Plater profiles stay as they are) and reloads the UI.",
    button1 = ACCEPT,
    button2 = CANCEL,
    timeout = 0,
    whileDead = true,
    hideOnEscape = true,
    preferredIndex = 3,
    OnAccept = function()
        local data = GetImportData("Plater")
        local plater = _G.Plater
        if data == "" then
            Say("No Plater string is bundled with this build.")
            return
        end
        if not (plater and plater.ImportAndSwitchProfile) then
            Say("Plater is not loaded - enable it on the character select screen and try again.")
            return
        end
        local ok, err = pcall(plater.ImportAndSwitchProfile, PLATER_PROFILE_NAME, data, false, false, false)
        if ok then
            Say("Plater profile imported. If the UI did not reload, type |cffFFFF00/reload|r.")
        else
            Say("Plater import failed: " .. tostring(err) .. "  -  use the copy box and Plater's own Import instead.")
        end
    end,
}

---------------------------------------------------------------------------
-- Platynator: find its slash command at runtime and run it (opens its settings)
---------------------------------------------------------------------------
local function OpenAddonSettings(addon, slashPattern)
    if not IsLoaded(addon) then
        Say(addon .. " is not loaded - install/enable it first.")
        return
    end
    local cmd
    for key, value in pairs(_G) do
        if type(key) == "string" and key:match("^SLASH_") and type(value) == "string"
           and value:lower():match(slashPattern) then
            cmd = value
            break
        end
    end
    if not cmd then
        Say("Could not find " .. addon .. "'s slash command - open its settings from Game Menu > Options > AddOns.")
        return
    end
    local box = ChatEdit_ChooseBoxForSend and ChatEdit_ChooseBoxForSend()
    if box and ChatEdit_SendText then
        box:SetText(cmd)
        ChatEdit_SendText(box)
    else
        Say("Type |cffFFFF00" .. cmd .. "|r to open Platynator.")
    end
end

local function OpenPlatynatorSettings() OpenAddonSettings("Platynator", "^/platy") end
local function OpenBetterBlizzPlatesSettings() OpenAddonSettings("BetterBlizzPlates", "^/bbp") end

local tabRef
local Build

local function Rebuild()
    if not tabRef or not Build then return end
    for _, child in ipairs({tabRef:GetChildren()}) do
        child:Hide()
        child:ClearAllPoints()
    end
    for _, region in ipairs({tabRef:GetRegions()}) do
        region:Hide()
    end
    Build(tabRef)
end

Build = function(tabContent, mode)
    local addonsOnly = mode == "addons"   -- 0.28.8: only the Plater / Platynator / BetterBlizzPlates part
    if not addonsOnly then tabRef = tabContent end
    local y = -10
    local FORM_ROW = 32
    local PAD = Shared.PADDING
    local db = Shared.GetDB()
    if not db then return end

    GUI:SetSearchContext({tabIndex = 2, tabName = "Nameplates", subTabIndex = 1, subTabName = "Nameplates"})

    local boxes = {}
    local function SelectOnly(target)
        for _, eb in ipairs(boxes) do
            if eb ~= target then
                eb:ClearFocus()
                eb:HighlightText(0, 0)
            end
        end
        target:SetFocus()
        target:HighlightText()
    end

    local function Section(title)
        GUI:SetSearchSection(title)
        local header = GUI:CreateSectionHeader(tabContent, title)
        header:SetPoint("TOPLEFT", PAD, y)
        y = y - header.gap
    end

    local function Info(text, h, color)
        local label = GUI:CreateLabel(tabContent, text, 10, color or C.textMuted)
        label:SetPoint("TOPLEFT", PAD, y)
        label:SetPoint("RIGHT", tabContent, "RIGHT", -PAD, 0)
        label:SetJustifyH("LEFT")
        y = y - (h or 20)
    end

    local function Status(addon)
        if IsLoaded(addon) then
            Info(addon .. ": installed and loaded", 18, {0.2, 0.9, 0.5, 1})
        else
            Info(addon .. ": not installed / not loaded", 18, {1, 0.4, 0.4, 1})
        end
    end

    local function CopyBox(key)
        local data = GetImportData(key)
        local box = CreateCopyBox(tabContent, 70, data)
        box:SetPoint("TOPLEFT", PAD, y)
        box:SetPoint("RIGHT", tabContent, "RIGHT", -PAD, 0)
        boxes[#boxes + 1] = box.editBox
        y = y - 78
        local btn = GUI:CreateButton(tabContent, "SELECT ALL", 120, 24, function() SelectOnly(box.editBox) end)
        btn:SetPoint("TOPLEFT", PAD, y)
        local tip = GUI:CreateLabel(tabContent, "then press Ctrl+C to copy", 11, C.textMuted)
        tip:SetPoint("LEFT", btn, "RIGHT", 10, 0)
        y = y - 36
        return data
    end

    ---------------------------------------------------------------------
    local NP = ns.H3zPlates
    local npdb = NP and NP.GetSettings and NP.GetSettings()
    if npdb and not addonsOnly then
        local jumpTo = {}        -- setting key -> the widget that edits it (the preview jumps there)
        local pendingKey
        local function Place(w, h)
            w:SetPoint("TOPLEFT", PAD, y)
            w:SetPoint("RIGHT", tabContent, "RIGHT", -PAD, 0)
            if pendingKey then jumpTo[pendingKey] = { w = w, y = y }; pendingKey = nil end
            y = y - (h or FORM_ROW)
            return w
        end
        local function PlaceK(key, w, h)
            pendingKey = key
            return Place(w, h)
        end
        local preview
        local function RefreshNP()
            if preview and preview.Refresh then pcall(preview.Refresh, preview) end
            if _G.H3z0UI_RefreshPlates then _G.H3z0UI_RefreshPlates() end
            if npdb.unitFrameColors and _G.H3z0UI_RefreshUnitFrames then pcall(_G.H3z0UI_RefreshUnitFrames) end
        end
        Section("H3z0 Nameplates")
        Info("H3z0 UI's own nameplates: rounded bar, level | name, health and percent, cast bar, target arrows and Mythic colours (boss, mini boss, caster, melee, trivial, minus). Made to keep working in Mythic+ keys. Not used while Plater, Platynator or BetterBlizzPlates is loaded. /h3z0ui plates", 44)
        if IsLoaded("H3z0Nameplates") then
            Info("The H3z0 Nameplates addon is loaded, so the nameplates built into H3z0 UI are switched off (plates and nameplate game settings). Your nameplates and their settings come from that addon now. Turn that addon off to use these again.", 44, {0.2, 0.9, 0.5, 1})
        end
        for _, a in ipairs({ "Plater", "Platynator", "BetterBlizzPlates" }) do
            if IsLoaded(a) then Info(a .. " is loaded - disable it to use H3z0 Nameplates.", 18, {1, 0.6, 0.2, 1}) end
        end
        -- live preview: stays at the top of the page while you scroll through the settings
        local pvOk, pvErr = true, nil
        if NP.CreatePreview then
            pvOk, preview = pcall(NP.CreatePreview, tabContent, { height = 215, interactive = true })
            if not pvOk then
                pvErr, preview = preview, nil
                Info("The live preview could not be built (the settings below still work). Please send me this text: " .. tostring(pvErr), 60, {1, 0.4, 0.4, 1})
            end
        end
        if preview then
            preview:SetFrameLevel(tabContent:GetFrameLevel() + 40)
            local homeY = y
            local lastTop
            local function Pin(self)
                local sf = tabContent:GetParent()
                local off = (sf and sf.GetVerticalScroll) and (sf:GetVerticalScroll() or 0) or 0
                local top = math.min(homeY, -off - 2)
                if top ~= lastTop then
                    lastTop = top
                    self:ClearAllPoints()
                    self:SetPoint("TOPLEFT", tabContent, "TOPLEFT", PAD, top)
                    self:SetPoint("RIGHT", tabContent, "RIGHT", -PAD, 0)
                end
            end
            preview.onTick = Pin
            Pin(preview)

            -- click a part of a plate: scroll to its setting and flash it
            local flash = CreateFrame("Frame", nil, tabContent)
            flash:SetFrameLevel(tabContent:GetFrameLevel() + 60)
            flash.tex = flash:CreateTexture(nil, "OVERLAY")
            flash.tex:SetAllPoints()
            flash.tex:SetColorTexture(0.2, 0.8, 1, 0.35)
            flash:Hide()
            flash:SetScript("OnUpdate", function(self, el)
                self.t = (self.t or 0) + el
                if self.t > 1.6 then self:Hide() return end
                self.tex:SetAlpha(0.45 * (1 - self.t / 1.6) * (0.6 + 0.4 * math.abs(math.sin(self.t * 9))))
            end)
            preview.onPick = function(key)
                local hit = jumpTo[key]
                if not hit then return end
                local sf = tabContent:GetParent()
                if sf and sf.SetVerticalScroll and sf.GetVerticalScrollRange then
                    local target = -hit.y - (preview:GetHeight() + 24)
                    sf:SetVerticalScroll(math.max(0, math.min(sf:GetVerticalScrollRange() or 0, target)))
                end
                flash:ClearAllPoints()
                flash:SetPoint("TOPLEFT", hit.w, "TOPLEFT", -4, 2)
                flash:SetPoint("BOTTOMRIGHT", hit.w, "BOTTOMRIGHT", 4, -2)
                flash.t = 0
                flash:Show()
            end
            y = y - preview:GetHeight() - 12
        end
        Place(GUI:CreateFormCheckbox(tabContent, "Use H3z0 Nameplates", "enabled", npdb, function()
            RefreshNP()
            if not npdb.enabled then if _G.H3z0UI_NeedReload then _G.H3z0UI_NeedReload("H3z0 nameplates switched off.") end end
        end))
        PlaceK("font", GUI:CreateFormDropdown(tabContent, "Font", NP.FONTS, "font", npdb, RefreshNP))
        PlaceK("width", GUI:CreateFormSlider(tabContent, "Width", 60, 500, 1, "width", npdb, RefreshNP))
        PlaceK("height", GUI:CreateFormSlider(tabContent, "Height", 6, 80, 1, "height", npdb, RefreshNP))
        PlaceK("nameSize", GUI:CreateFormSlider(tabContent, "Name Size", 6, 20, 1, "nameSize", npdb, RefreshNP))
        PlaceK("textSize", GUI:CreateFormSlider(tabContent, "Health Text Size", 6, 20, 1, "textSize", npdb, RefreshNP))
        PlaceK("targetScale", GUI:CreateFormSlider(tabContent, "Target Size", 1, 1.5, 0.05, "targetScale", npdb, RefreshNP))
        if npdb.limitDistance == nil then npdb.limitDistance = true end
        if npdb.maxDistance == nil then npdb.maxDistance = 60 end
        PlaceK("limitDistance", GUI:CreateFormCheckbox(tabContent, "Only Show Nameplates Close to You", "limitDistance", npdb, RefreshNP))
        PlaceK("maxDistance", GUI:CreateFormSlider(tabContent, "Nameplate Distance (yards)", 10, 100, 1, "maxDistance", npdb, RefreshNP))
        PlaceK("showLevel", GUI:CreateFormCheckbox(tabContent, "Show Level", "showLevel", npdb, RefreshNP))
        if ns.Client and ns.Client.isForever then
            if npdb.showLastName == nil then npdb.showLastName = true end
            PlaceK("showLastName", GUI:CreateFormCheckbox(tabContent, "Show Last Name (players)", "showLastName", npdb, RefreshNP))
        end
        PlaceK("questMark", GUI:CreateFormCheckbox(tabContent, "Show Quest Marker (gold ! on units you need for a quest)", "questMark", npdb, RefreshNP))
        for k in pairs({ questX = 0, questY = 0, questSize = 0 }) do if npdb[k] == nil then npdb[k] = 0 end end
        PlaceK("questX", GUI:CreateFormSlider(tabContent, "Quest Marker Position: Left / Right", -150, 150, 1, "questX", npdb, RefreshNP))
        PlaceK("questY", GUI:CreateFormSlider(tabContent, "Quest Marker Position: Down / Up", -60, 60, 1, "questY", npdb, RefreshNP))
        PlaceK("questSize", GUI:CreateFormSlider(tabContent, "Quest Marker Size", -6, 20, 1, "questSize", npdb, RefreshNP))
        PlaceK("showHealth", GUI:CreateFormCheckbox(tabContent, "Show Health Value", "showHealth", npdb, RefreshNP))
        PlaceK("showPercent", GUI:CreateFormCheckbox(tabContent, "Show Health Percent", "showPercent", npdb, RefreshNP))
        PlaceK("showAbsorbs", GUI:CreateFormCheckbox(tabContent, "Show Shields and Heal Absorbs", "showAbsorbs", npdb, RefreshNP))
        -- 0.24.4: stacking / overlap (the game's own spacing; also for Blizzard's plates)
        if NP.StackingAvailable and NP.StackingAvailable() then
            if NP.ReadStacking then NP.ReadStacking() end
            local function Stack()
                npdb.stackManaged = true
                if _G.H3z0UI_ApplyPlateStacking then _G.H3z0UI_ApplyPlateStacking() end
            end
            Section("Stacking & Overlap")
            Info("How nameplates sit next to each other. Stacked: they move apart so none cover another. Overlapping: they stay over their unit and can cover each other. The spacing sliders set how close they may get (lower = closer together, more overlap). Applies to every nameplate and is kept on every login; in combat it waits until combat ends.", 50)
            Place(GUI:CreateFormDropdown(tabContent, "Nameplate Placement", {
                { value = "stack", text = "Stacked (no overlap)" },
                { value = "overlap", text = "Overlapping" },
            }, "stackMode", npdb, Stack))
            PlaceK("overlapV", GUI:CreateFormSlider(tabContent, "Vertical Spacing", 0.3, 2.5, 0.05, "overlapV", npdb, Stack))
            PlaceK("overlapH", GUI:CreateFormSlider(tabContent, "Horizontal Spacing", 0.3, 2.5, 0.05, "overlapH", npdb, Stack))
            local resetStack = GUI:CreateButton(tabContent, "Game Default Spacing", 180, 24, function()
                npdb.stackMode, npdb.overlapV, npdb.overlapH = "stack", 1.1, 0.8
                Stack()
                Rebuild()
            end)
            resetStack:SetPoint("TOPLEFT", PAD, y)
            y = y - 36
            Section("Teammates")
        end
        Info("Teammates inside dungeons / raids: the game locks friendly nameplates there, so they can't get the H3z0 look. H3z0 UI can switch Blizzard's own settings while you are inside (and back when you leave):", 34)
        local function RefreshInst() if _G.H3z0UI_ApplyInstanceFriendly then _G.H3z0UI_ApplyInstanceFriendly() end end
        PlaceK("instClassColors", GUI:CreateFormCheckbox(tabContent, "Teammates in Class Colours (instances)", "instClassColors", npdb, RefreshInst))
        PlaceK("instNamesOnly", GUI:CreateFormCheckbox(tabContent, "Friendly Players as Names Only (all dungeons, raids, scenarios)", "instNamesOnly", npdb, RefreshInst))
        PlaceK("mythicNamesOnly", GUI:CreateFormCheckbox(tabContent, "Friendly Players as Names Only (Mythic dungeons and Mythic+)", "mythicNamesOnly", npdb, RefreshInst))
        Info("Only Show Names just in Mythic: on in Mythic dungeons and Mythic+ keys, back to your own setting everywhere else (normal and heroic dungeons, raids, the open world).", 32)
        Place(GUI:CreateFormCheckbox(tabContent, "Nameplate Colours on Unit Frames", "unitFrameColors", npdb, function()
            RefreshNP()
            if _G.H3z0UI_RefreshUnitFrames then pcall(_G.H3z0UI_RefreshUnitFrames) end
        end))
        PlaceK("rounded", GUI:CreateFormCheckbox(tabContent, "Rounded Corners", "rounded", npdb, RefreshNP))
        PlaceK("arrows", GUI:CreateFormCheckbox(tabContent, "Target Arrows", "arrows", npdb, RefreshNP))
        PlaceK("threat", GUI:CreateFormCheckbox(tabContent, "Threat Border", "threat", npdb, RefreshNP))
        PlaceK("friendly", GUI:CreateFormCheckbox(tabContent, "Friendly Nameplates", "friendly", npdb, RefreshNP))
        Place(GUI:CreateFormCheckbox(tabContent, "Friendly Nameplates: Text Only (name, class colour) in towns and everywhere", "friendlyNamesOnly", npdb, function()
            RefreshNP()
            if _G.H3z0UI_ApplyInstanceFriendly then _G.H3z0UI_ApplyInstanceFriendly() end
        end))
        Place(GUI:CreateFormCheckbox(tabContent, "Service Icons Above Friendly NPCs (flight master, innkeeper, banker, vendor ...)", "npcIcons", npdb, RefreshNP))
        if npdb.npcTitles == nil then npdb.npcTitles = true end
        if type(npdb.npcTitleSize) ~= "number" then npdb.npcTitleSize = 0 end
        Place(GUI:CreateFormCheckbox(tabContent, "NPC Titles Under Friendly Names (Wind Rider Master, Reagents and Herbs ...)", "npcTitles", npdb, RefreshNP))
        Place(GUI:CreateFormSlider(tabContent, "NPC Title Size", -4, 8, 1, "npcTitleSize", npdb, RefreshNP))
        PlaceK("castbar", GUI:CreateFormCheckbox(tabContent, "Cast Bar", "castbar", npdb, RefreshNP))
        PlaceK("castHeight", GUI:CreateFormSlider(tabContent, "Cast Bar Height", 6, 48, 1, "castHeight", npdb, RefreshNP))
        PlaceK("castWidth", GUI:CreateFormSlider(tabContent, "Cast Bar Width (0 = as wide as the nameplate)", 0, 600, 5, "castWidth", npdb, RefreshNP))
        PlaceK("castOffsetX", GUI:CreateFormSlider(tabContent, "Cast Bar Sideways Offset", -150, 150, 1, "castOffsetX", npdb, RefreshNP))
        PlaceK("castGap", GUI:CreateFormSlider(tabContent, "Cast Bar Gap Under Health Bar", -10, 30, 1, "castGap", npdb, RefreshNP))
        pendingKey = "castIconSide"
        Place(GUI:CreateFormDropdown(tabContent, "Cast Icon", {
            { value = "left", text = "Left" }, { value = "right", text = "Right" }, { value = "off", text = "Hidden" },
        }, "castIconSide", npdb, RefreshNP))
        PlaceK("castIconSize", GUI:CreateFormSlider(tabContent, "Cast Icon Size (0 = same as bar height)", 0, 64, 1, "castIconSize", npdb, RefreshNP))
        PlaceK("castTextSize", GUI:CreateFormSlider(tabContent, "Cast Text Size (0 = automatic)", 0, 24, 1, "castTextSize", npdb, RefreshNP))
        PlaceK("castNameShow", GUI:CreateFormCheckbox(tabContent, "Show Spell Name On Cast Bar", "castNameShow", npdb, RefreshNP))
        PlaceK("castTimeShow", GUI:CreateFormCheckbox(tabContent, "Show Cast Time On Cast Bar", "castTimeShow", npdb, RefreshNP))
        PlaceK("nameGap", GUI:CreateFormSlider(tabContent, "Name Gap Above Health Bar", -10, 30, 1, "nameGap", npdb, RefreshNP))
        PlaceK("interruptReady", GUI:CreateFormCheckbox(tabContent, "Grey Casts While Your Interrupt Is On Cooldown", "interruptReady", npdb, RefreshNP))
        for k, v in pairs({ castTarget = true, castShield = true, executeLine = false, executePct = 20, markerColors = true }) do
            if npdb[k] == nil then npdb[k] = v end
        end
        PlaceK("castTarget", GUI:CreateFormCheckbox(tabContent, "Show Who the Enemy Is Casting At (under the cast bar, red when it is you)", "castTarget", npdb, RefreshNP))
        PlaceK("castShield", GUI:CreateFormCheckbox(tabContent, "Shield on the Spell Icon When a Cast Can't Be Interrupted", "castShield", npdb, RefreshNP))
        PlaceK("executeLine", GUI:CreateFormCheckbox(tabContent, "Execute Line on Enemy Health Bars", "executeLine", npdb, RefreshNP))
        PlaceK("executePct", GUI:CreateFormSlider(tabContent, "Execute Line At (% health)", 5, 50, 1, "executePct", npdb, RefreshNP))
        PlaceK("markerColors", GUI:CreateFormCheckbox(tabContent, "Enemies Take Their Raid Marker's Colour (skull white, cross red ...)", "markerColors", npdb, RefreshNP))
        Place(GUI:CreateFormDropdown(tabContent, "Mythic Colours", {
            { value = "instance", text = (ns.Client and ns.Client.isLegacy) and "Off in dungeons too (same colours everywhere)" or "In dungeons, raids and delves" },
            { value = "always", text = "Always" },
            { value = "off", text = "Off (hostile / neutral / friendly)" },
        }, "mythicColors", npdb, RefreshNP))
        Info("Colours", 20, C.text)
        for _, c in ipairs({
            { "boss", "Boss" }, { "miniboss", "Mini Boss / Lieutenant" }, { "caster", "Caster" }, { "melee", "Melee" },
            { "trivial", "Trivial" }, { "minus", "Minus (small mobs)" }, { "rareElite", "Rare Elite" },
            { "hostile", "Hostile" }, { "neutral", "Neutral" }, { "friendly", "Friendly" }, { "tapped", "Tapped" },
            { "cast", "Cast" }, { "channel", "Channel" }, { "noInterrupt", "Can't Interrupt" }, { "interruptCD", "Interrupt On Cooldown" }, { "interrupted", "Interrupted" },
            { "aggro", "Threat: You Have Aggro" }, { "lostAggro", "Threat: Tank Lost Aggro" },
        }) do
            Place(GUI:CreateFormColorPicker(tabContent, c[2], c[1], npdb.colors, RefreshNP))
        end
        local resetBtn = GUI:CreateButton(tabContent, "Reset Colours", 140, 24, function()
            for k, v in pairs(NP.DEFAULT_COLORS) do npdb.colors[k] = { v[1], v[2], v[3], v[4] } end
            RefreshNP()
            Rebuild()
        end)
        resetBtn:SetPoint("TOPLEFT", PAD, y)
        y = y - 40

        -------------------------------------------------------------------
        -- 0.28.7: more tools, each with its own switch, sizes and colour
        -------------------------------------------------------------------
        for k, v in pairs({ kickMarker = true, kickWidth = 2, importantCasts = true, offTankAware = true,
            executeAuto = true, executeColor = false, classPips = true, pipWidth = 10, pipHeight = 5, pipY = 2, pipAnchor = "name",
            healPrediction = true, hoverHighlight = true, hoverAlpha = 0.18, pvpIcon = true, pvpIconSize = 16 }) do
            if npdb[k] == nil then npdb[k] = v end
        end
        local function ColorRow(key, label)
            if type(npdb.colors[key]) ~= "table" then
                local d = NP.DEFAULT_COLORS[key] or { 1, 1, 1, 1 }
                npdb.colors[key] = { d[1], d[2], d[3], d[4] }
            end
            Place(GUI:CreateFormColorPicker(tabContent, label, key, npdb.colors, RefreshNP))
        end

        Section("Kick Marker")
        Info("While your interrupt is on cooldown, a thin marker on an enemy's cast bar shows the moment it is ready again: left of the marker you can't kick, right of it you can. Only on casts (not channels), and only when the game tells your interrupt's cooldown.", 44)
        PlaceK("kickMarker", GUI:CreateFormCheckbox(tabContent, "Show the Kick Marker", "kickMarker", npdb, RefreshNP))
        PlaceK("kickWidth", GUI:CreateFormSlider(tabContent, "Marker Width", 1, 6, 1, "kickWidth", npdb, RefreshNP))
        ColorRow("kickMarker", "Marker Colour")

        if C_Spell and C_Spell.IsSpellImportant then
            Section("Important Casts")
            Info("Casts the game marks as important (dangerous spells you should stop) get their own colour on the cast bar. Casts you can't interrupt stay grey.", 32)
            PlaceK("importantCasts", GUI:CreateFormCheckbox(tabContent, "Colour Important Casts", "importantCasts", npdb, RefreshNP))
            ColorRow("important", "Important Cast Colour")
        end

        Section("Threat for Tanks")
        Info("When you are the tank and a mob is held by the other tank of your group, its border takes a calm colour instead of the orange Lost Aggro. Needs Threat Border on. On WoW: Forever the tank is the role picked in the group.", 44)
        PlaceK("offTankAware", GUI:CreateFormCheckbox(tabContent, "Know the Other Tank (off-tank colour)", "offTankAware", npdb, RefreshNP))
        ColorRow("offTank", "Other Tank Has It")

        Section("Execute")
        local auto = NP.ExecuteAutoPct and NP.ExecuteAutoPct()
        Info("Automatic uses the execute spell you know (Execute, Kill Shot, Hammer of Wrath, Shadow Word: Death, Soul Reaper ...); without one it uses your own percent (Execute Line At, above). " ..
            (auto and ("Your execute spell: " .. auto .. "%.") or "No execute spell found for this character."), 44)
        PlaceK("executeAuto", GUI:CreateFormCheckbox(tabContent, "Execute Percent From My Execute Spell", "executeAuto", npdb, RefreshNP))
        PlaceK("executeColor", GUI:CreateFormCheckbox(tabContent, "Colour the Whole Health Bar in Execute Range", "executeColor", npdb, RefreshNP))
        ColorRow("execute", "Execute Colour")

        Section("Class Resource on Your Target")
        Info("Combo points, holy power, chi, soul shards, arcane charges, essence or runes as small pips on your target's plate (above the name, under the bar, or beside it), so your eyes stay on the mob.", 32)
        PlaceK("classPips", GUI:CreateFormCheckbox(tabContent, "Show My Class Resource on the Target", "classPips", npdb, RefreshNP))
        PlaceK("pipWidth", GUI:CreateFormSlider(tabContent, "Pip Width", 3, 24, 1, "pipWidth", npdb, RefreshNP))
        PlaceK("pipHeight", GUI:CreateFormSlider(tabContent, "Pip Height", 2, 14, 1, "pipHeight", npdb, RefreshNP))
        PlaceK("pipAnchor", GUI:CreateFormDropdown(tabContent, "Pips: Where", {
            { value = "name", text = "Above the name" },
            { value = "below", text = "Under the health bar" },
            { value = "left", text = "Left of the health bar" },
            { value = "right", text = "Right of the health bar" },
        }, "pipAnchor", npdb, RefreshNP))
        PlaceK("pipX", GUI:CreateFormSlider(tabContent, "Pips: Left / Right", -100, 100, 1, "pipX", npdb, RefreshNP))
        PlaceK("pipY", GUI:CreateFormSlider(tabContent, "Pips: Down / Up", -20, 40, 1, "pipY", npdb, RefreshNP))
        ColorRow("pips", "Pip Colour")

        Section("Incoming Heals")
        Info("A light bar after the health shows healing on the way.", 22)
        PlaceK("healPrediction", GUI:CreateFormCheckbox(tabContent, "Show Incoming Heals", "healPrediction", npdb, RefreshNP))
        ColorRow("healPred", "Incoming Heals Colour")

        Section("Hover and PvP")
        PlaceK("hoverHighlight", GUI:CreateFormCheckbox(tabContent, "Light Up the Plate Under the Mouse", "hoverHighlight", npdb, RefreshNP))
        PlaceK("hoverAlpha", GUI:CreateFormSlider(tabContent, "Hover Light Strength", 0.05, 0.6, 0.01, "hoverAlpha", npdb, RefreshNP))
        PlaceK("pvpIcon", GUI:CreateFormCheckbox(tabContent, "PvP Icon on Players Flagged for PvP", "pvpIcon", npdb, RefreshNP))
        PlaceK("pvpIconSize", GUI:CreateFormSlider(tabContent, "PvP Icon Size", 8, 32, 1, "pvpIconSize", npdb, RefreshNP))
        local offBtn = GUI:CreateButton(tabContent, "Turn All of These Off", 180, 24, function()
            for _, k in ipairs({ "kickMarker", "importantCasts", "offTankAware", "executeAuto", "executeColor",
                "classPips", "healPrediction", "hoverHighlight", "pvpIcon" }) do npdb[k] = false end
            RefreshNP()
            Rebuild()
        end)
        offBtn:SetPoint("TOPLEFT", PAD, y)
        local defBtn = GUI:CreateButton(tabContent, "Back to Defaults", 160, 24, function()
            for k, v in pairs({ kickMarker = true, kickWidth = 2, importantCasts = true, offTankAware = true,
                executeAuto = true, executeColor = false, classPips = true, pipWidth = 10, pipHeight = 5, pipY = 2, pipAnchor = "name",
                healPrediction = true, hoverHighlight = true, hoverAlpha = 0.18, pvpIcon = true, pvpIconSize = 16 }) do
                npdb[k] = v
            end
            for _, key in ipairs({ "offTank", "important", "kickMarker", "execute", "healPred", "pips" }) do
                local d = NP.DEFAULT_COLORS[key]
                if d then npdb.colors[key] = { d[1], d[2], d[3], d[4] } end
            end
            RefreshNP()
            Rebuild()
        end)
        defBtn:SetPoint("LEFT", offBtn, "RIGHT", 10, 0)
        y = y - 40

        -------------------------------------------------------------------
        -- 0.27.5 extras: quick setup, auras, scaling, rules
        -------------------------------------------------------------------
        Section("Quick Setup")
        Info("A short guided setup with a live preview and ready-made templates (Minimalist, Mythic+ Tank, Mythic+ Healer, Raid Leader, PvP). Your settings are backed up first.", 32)
        local wizBtn = GUI:CreateButton(tabContent, "Open Quick Setup", 180, 28, function()
            local Q = ns.H3z0UI_NPQuickSetup
            if Q and Q.Open then Q.Open() end
        end)
        wizBtn:SetPoint("TOPLEFT", PAD, y)
        local perfBtn = GUI:CreateButton(tabContent, "Performance Report", 180, 28, function()
            if NP.PerfReport then NP.PerfReport() end
        end)
        perfBtn:SetPoint("LEFT", wizBtn, "RIGHT", 10, 0)
        y = y - 44

        local function RefreshExtras()
            if NP.RefreshExtras then NP.RefreshExtras() end
            RefreshNP()
        end

        Section("Auras on Nameplates")
        Info("Your debuffs above the plate with the time left, drawn by the game's own aura container, so they show in and out of combat and follow the position sliders (left edge of the bar). Pandemic Cue only works in the older icon row, used where the game has no aura container.", 44)
        Place(GUI:CreateFormDropdown(tabContent, "Auras", {
            { value = "off", text = "Off" },
            { value = "mine", text = "My debuffs" },
        }, "auras", npdb, RefreshExtras))
        PlaceK("auraDispel", GUI:CreateFormCheckbox(tabContent, "Also Show Dispellable Enemy Buffs", "auraDispel", npdb, RefreshExtras))
        PlaceK("auraPandemic", GUI:CreateFormCheckbox(tabContent, "Pandemic Cue", "auraPandemic", npdb, RefreshExtras))
        PlaceK("auraMax", GUI:CreateFormSlider(tabContent, "Icons Per Plate", 1, 10, 1, "auraMax", npdb, RefreshExtras))
        PlaceK("auraSize", GUI:CreateFormSlider(tabContent, "Icon Size", 10, 36, 1, "auraSize", npdb, RefreshExtras))
        PlaceK("auraX", GUI:CreateFormSlider(tabContent, "Icon Row Position: Left / Right", -150, 150, 1, "auraX", npdb, RefreshExtras))
        PlaceK("auraY", GUI:CreateFormSlider(tabContent, "Icon Row Position: Down / Up", -60, 120, 1, "auraY", npdb, RefreshExtras))

        Section("Focus and Scaling")
        PlaceK("focusScale", GUI:CreateFormSlider(tabContent, "Focus Size", 1, 1.5, 0.05, "focusScale", npdb, RefreshExtras))
        PlaceK("castScale", GUI:CreateFormSlider(tabContent, "Size While Casting (1 = off)", 1, 1.5, 0.05, "castScale", npdb, RefreshExtras))
        PlaceK("nonTargetAlpha", GUI:CreateFormSlider(tabContent, "Fade Other Plates When You Have a Target (1 = off)", 0.3, 1, 0.05, "nonTargetAlpha", npdb, RefreshExtras))
        PlaceK("classScale", GUI:CreateFormCheckbox(tabContent, "Bigger Plates for Bosses and Rares", "classScale", npdb, RefreshExtras))

        Section("Highlight Rules")
        Info("Make a unit stand out: type its exact name or its NPC number and press Add. It gets a gold bar and a bigger plate. Names are matched out of combat only when the game shows them.", 32)
        npdb.rules = npdb.rules or {}
        local ruleBox = CreateFrame("EditBox", nil, tabContent, "InputBoxTemplate")
        ruleBox:SetSize(220, 20)
        ruleBox:SetPoint("TOPLEFT", PAD + 6, y)
        ruleBox:SetAutoFocus(false)
        ruleBox:SetFontObject(ChatFontNormal)
        local addBtn = GUI:CreateButton(tabContent, "Add", 70, 24, function()
            local text = (ruleBox:GetText() or ""):gsub("^%s+", ""):gsub("%s+$", "")
            if text == "" then return end
            local rule = { enabled = true, color = { 1, 0.82, 0.1 }, scale = 1.2 }
            if tonumber(text) then rule.npc = tonumber(text) else rule.name = text end
            NP.AddRule(rule)
            Rebuild()
        end)
        addBtn:SetPoint("LEFT", ruleBox, "RIGHT", 12, 0)
        y = y - 34
        for i, rule in ipairs(npdb.rules) do
            local label = GUI:CreateLabel(tabContent, (rule.name or ("NPC " .. tostring(rule.npc))) .. "  -  gold, size x" .. tostring(rule.scale or 1), 11, C.text)
            label:SetPoint("TOPLEFT", PAD + 6, y)
            local rm = GUI:CreateButton(tabContent, "Remove", 70, 22, function()
                NP.RemoveRule(i)
                Rebuild()
            end)
            rm:SetPoint("TOPRIGHT", tabContent, "TOPRIGHT", -PAD, y + 4)
            y = y - 28
        end
    end

    ---------------------------------------------------------------------
    Section("Plater")
    Info("H3z0 UI's Plater nameplate profile. If Plater is installed you can import it with one click; otherwise copy the string and use Plater > Profiles > Import.", 32)
    Status("Plater")
    local importBtn = GUI:CreateButton(tabContent, "Import into Plater", 180, 28, function()
        if not IsLoaded("Plater") then
            Say("Plater is not installed or not loaded - install it first, or copy the string below.")
            return
        end
        ns.ShowPopup("H3Z0UI_PLATER_IMPORT")
    end)
    importBtn:SetPoint("TOPLEFT", PAD, y)
    local openBtn = GUI:CreateButton(tabContent, "Open Plater options", 180, 28, function()
        if not IsLoaded("Plater") then Say("Plater is not installed or not loaded."); return end
        local plater = _G.Plater
        if plater and plater.OpenOptionsPanel then pcall(plater.OpenOptionsPanel) end
    end)
    openBtn:SetPoint("LEFT", importBtn, "RIGHT", 10, 0)
    y = y - 40
    CopyBox("Plater")

    ---------------------------------------------------------------------
    Section("Platynator")
    Info("H3z0 UI's Platynator nameplate profile. Copy the string, then in Platynator open the profile settings and use Import.", 32)
    Status("Platynator")
    local platyBtn = GUI:CreateButton(tabContent, "Open Platynator settings", 200, 28, OpenPlatynatorSettings)
    platyBtn:SetPoint("TOPLEFT", PAD, y)
    y = y - 40
    CopyBox("Platynator")

    ---------------------------------------------------------------------
    Section("BetterBlizzPlates")
    Info("H3z0 UI's BetterBlizzPlates nameplate profile. Copy the string, then in BetterBlizzPlates open Profiles (/bbp) and use Import.", 32)
    Status("BetterBlizzPlates")
    local bbpBtn = GUI:CreateButton(tabContent, "Open BetterBlizzPlates settings", 220, 28, OpenBetterBlizzPlatesSettings)
    bbpBtn:SetPoint("TOPLEFT", PAD, y)
    y = y - 40
    CopyBox("BetterBlizzPlates")

    if addonsOnly then
        tabContent:SetHeight(math.abs(y) + 30)
        return
    end

    ---------------------------------------------------------------------
    Section("Friendly Nameplates")
    Info("Moved here from Skinning & Autohide. These switch Blizzard's friendly nameplate CVars, so they work with Plater, Platynator and BetterBlizzPlates too.", 32)
    db.uiHider = db.uiHider or {}
    local function RefreshUIHider()
        if _G.H3z0UI_RefreshUIHider then _G.H3z0UI_RefreshUIHider() end
    end
    local function ApplyFriendly()
        if _G.H3z0UI_ApplyFriendlyPlates then _G.H3z0UI_ApplyFriendlyPlates() end
    end
    if db.uiHider.friendlyNPCNameplates == nil then db.uiHider.friendlyNPCNameplates = "off" end
    local npcDrop = GUI:CreateFormDropdown(tabContent, "Friendly NPC Nameplates", {
        { value = "off", text = "Always Off" },
        { value = "on", text = "Always On" },
        { value = "game", text = "Game Setting" },
    }, "friendlyNPCNameplates", db.uiHider, ApplyFriendly)
    npcDrop:SetPoint("TOPLEFT", PAD, y)
    npcDrop:SetPoint("RIGHT", tabContent, "RIGHT", -PAD, 0)
    y = y - FORM_ROW
    Info("Always Off / Always On keep it that way, even if the game's own option is changed. Game Setting leaves it to the game.", 22)
    local playerCheck = GUI:CreateFormCheckbox(tabContent, "Hide Friendly Player Nameplates", "hideFriendlyPlayerNameplates", db.uiHider, function()
        RefreshUIHider()
        ApplyFriendly()
    end)
    playerCheck:SetPoint("TOPLEFT", PAD, y)
    playerCheck:SetPoint("RIGHT", tabContent, "RIGHT", -PAD, 0)
    y = y - FORM_ROW

    tabContent:SetHeight(math.abs(y) + 50)
end

-- Own sidebar page (between H3z0 Features and General & QoL)
local function CreateNameplatesPage(parent)
    local scroll, content = ns.H3z0UI_Options.CreateScrollableContent(parent)
    Build(content)
    return scroll
end

-- 0.28.8: the H3z0 Nameplates page in the same style as version 2 (tabs, preview editor);
-- the page above stays as the fallback where that can't be built
local function BuildPage(body)
    local P = ns.H3z0UI_H3zPlatesSettings
    if P and P.Available and P.Available() then
        local ok, err = pcall(P.BuildBody, body)
        if ok then return end
        local handler = geterrorhandler and geterrorhandler()
        if handler then handler(err) end
    end
    local scroll, content = ns.H3z0UI_Options.CreateScrollableContent(body)
    Build(content)
end

ns.H3z0UI_NameplatesOptions = {
    BuildAddonProfiles = function(content) Build(content, "addons") end,
    BuildPage = BuildPage,
    BuildNameplatesTab = Build,
    CreateNameplatesPage = CreateNameplatesPage,
}
