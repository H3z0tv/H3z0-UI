local ADDON_NAME, ns = ...

---------------------------------------------------------------------------
-- H3z0 UI pages in the options window
--   H3z0 Features, Unit Frames, Party Frames, Nameplates, Chat
-- Each page is built by the H3z0 module's own option builders.
---------------------------------------------------------------------------

local Tiles = {}
ns.H3z0UI_H3z0Tiles = Tiles

local function Builder(fn)
    return function(body)
        if type(fn) ~= "function" then return end
        local ok, err = pcall(fn, body)
        if not ok then
            local handler = geterrorhandler and geterrorhandler()
            if handler then handler(err) end
        end
    end
end

local function Call(modName, fnName)
    return function(body)
        local mod = ns[modName]
        local fn = mod and mod[fnName]
        if type(fn) == "function" then fn(body) end
    end
end

local function Pages(list)
    local pages = {}
    for i, entry in ipairs(list) do
        -- a page can be for some clients only (forever = true: WoW: Forever)
        local wanted = not entry.forever or (ns.Client and ns.Client.isForever)
        if wanted then
            pages[#pages + 1] = {
                id = entry.id or ("page" .. i),
                name = entry.name,
                buildFunc = Builder(entry.build),
            }
        end
    end
    return pages
end

local function Add(frame, GUI, config)
    if #config.subPages == 0 then return end
    local ok, err = pcall(GUI.AddFeatureTile, GUI, frame, config)
    if not ok then
        local handler = geterrorhandler and geterrorhandler()
        if handler then handler(err) end
    end
end

function Tiles.RegisterFeatures(frame)
    local GUI = H3z0UI and H3z0UI.GUI
    if not (GUI and GUI.AddFeatureTile) then return end
    local F = ns.H3z0UI_FeaturesOptions
    if not F then return end
    Add(frame, GUI, {
        id = "h3z_features",
        name = "H3z0 Features",
        subtitle = "UI Look · Steam Deck · Combat Mode · Hover Name · Hit Numbers · Motion",
        subPages = Pages({
            { id = "look", name = "UI Look", build = F.BuildLook },
            { id = "combatMode", name = "Crosshair Z", build = Call("H3z0UI_CombatModeOptions", "BuildCombatModeTab") },
            { id = "handheld", name = "Steam Deck + PC Controller", build = Call("H3z0UI_HandheldOptions", "BuildHandheldTab") },
            { id = "layout", name = "Layout & Bars", build = F.BuildLayout },
            { id = "streamer", name = "Streamer Mode", build = F.BuildStreamer },
            { id = "quickAccess", name = "Quick Access (Dungeons)", build = Call("H3z0UI_QuickAccessOptions", "BuildQuickAccessTab") },
            { id = "hoverName", name = "Hover Name", build = Call("H3z0UI_HoverNameOptions", "BuildHoverNameTab") },
            { id = "hitNumbers", name = "Hit Numbers", build = Call("H3z0UI_HitNumbersOptions", "BuildHitNumbersTab") },
            { id = "motion", name = "Motion", build = function(body) Tiles.BuildMotionPage(body) end },
            { id = "extras", name = "Extras", build = F.BuildExtras },
            { id = "setup", name = "Setup Wizard", build = Call("H3z0UI_SetupOptions", "BuildSetupTab") },
        }),
    })
end

-- 0.30.0: Motion - the small animations in the game, each with its own switch
function Tiles.BuildMotionPage(content)
    local GUI = H3z0UI and H3z0UI.GUI
    local O, LS = ns.H3z0UI_Options, ns.H3z0UI_SettingsLayoutShared
    local M = ns.H3z0Motion
    if not (GUI and O and LS and LS.MakeLayout and M) then return end
    local m = M.Settings()
    local L = LS.MakeLayout(content, nil, -6, { padding = 10, headerGap = 22, sectionGap = 12, bottomPadding = 14,
        textColor = { 1, 1, 1, 0.6 }, wrapParagraph = true, paragraphGap = 8 })
    L.headerAt("In the Game")
    L.paragraph("Small animations on your frames and windows. Each one can be switched off on its own.")
    local card = L.sectionAt()
    local function Check(key, desc)
        return GUI:CreateFormCheckbox(card.frame, nil, key, m, nil, { description = desc })
    end
    card.AddRow(O.BuildSettingRow(card.frame, "Smooth Health Bars", Check("smoothBars",
        "Health bars slide to the new value instead of jumping: unit frames, party, raid and H3z0 nameplates.")),
        O.BuildSettingRow(card.frame, "Target Frame Fade-In", Check("targetFade",
        "The target and focus frames fade in when you pick a new one. Frames set to fade out of combat keep their own fading.")))
    card.AddRow(O.BuildSettingRow(card.frame, "Windows Fade In", Check("windowFade",
        "H3z0 UI's own windows (character, bags, alts, what's new) fade in when they open. Never during a fight: there they open at once.")))
    L.closeSection(card)
    L.headerAt("Elsewhere")
    L.paragraph("Nameplate click zoom: Nameplates > Friendly > Click Zoom.")
    L.paragraph("The animations of this options window: Quality of Life > Animate Options.")
    L.finish()
end

function Tiles.RegisterUnitFrames(frame)
    local GUI = H3z0UI and H3z0UI.GUI
    if not (GUI and GUI.AddFeatureTile) then return end
    local UFO = ns.H3z0UI_UnitFramesOptions
    if not (UFO and UFO.GetSubTabs) then return end
    local ok, tabs = pcall(UFO.GetSubTabs)
    if not ok or type(tabs) ~= "table" then return end
    local list = {}
    for i, t in ipairs(tabs) do
        list[#list + 1] = { id = "uf" .. i, name = t.name, build = t.builder }
    end
    -- 0.30.0: live preview on top of the pages (the real frame of the page you are on)
    local LP = ns.H3z0UI_UFLivePreview
    Add(frame, GUI, {
        id = "h3z_unitframes",
        name = "Unit Frames",
        subtitle = "Player · Target · Focus · Pet · Boss · Cast Bars",
        preview = LP and { height = LP.PREVIEW_HEIGHT or 190, build = function(pv)
            local ok, err = pcall(LP.Build, pv)
            if not ok then
                local handler = geterrorhandler and geterrorhandler()
                if handler then handler(err) end
            end
        end } or nil,
        subPages = Pages(list),
    })
end

function Tiles.RegisterPartyFrames(frame)
    local GUI = H3z0UI and H3z0UI.GUI
    if not (GUI and GUI.AddFeatureTile) then return end
    local P = ns.H3z0UI_PartyFramesOptions
    if not P then return end
    -- 0.30.0: live preview (the real party or raid frames, in their sample mode)
    local preview
    local LB = ns.H3z0UI_LiveBorrow
    if LB then
        local turnedOn = {}
        local function GroupDB(key) return ns.Helpers and ns.Helpers.GetModuleDB and ns.Helpers.GetModuleDB(key == "raid" and "raidFrames" or "partyFrames") end
        local P = LB.New({
            height = 300, maxScale = 1.2, fill = 0.7,
            getKey = function(tile)
                local pages = tile and tile.config and tile.config.subPages
                local page = pages and pages[tile._activeSubPageIndex or 1]
                return (page and page.id == "raid") and "raid" or "party"
            end,
            getFrame = function(key)
                local db = GroupDB(key)
                if not (db and db.enabled) then return nil end
                return key == "raid" and _G.H3z0UI_RaidFrames or _G.H3z0UI_PartyFrames
            end,
            missing = "These frames are switched off (turn them on below to see them here).",
            onBorrow = function(_, key)
                local isTest = key == "raid" and _G.H3z0UI_RaidFramesIsTest or _G.H3z0UI_PartyFramesIsTest
                local setTest = key == "raid" and _G.H3z0UI_RaidFramesSetTest or _G.H3z0UI_PartyFramesSetTest
                if setTest and not (isTest and isTest()) then
                    turnedOn[key] = true
                    setTest(true)
                end
            end,
            onRestore = function(_, key)
                local setTest = key == "raid" and _G.H3z0UI_RaidFramesSetTest or _G.H3z0UI_PartyFramesSetTest
                if turnedOn[key] and setTest then
                    turnedOn[key] = nil
                    setTest(false)
                end
            end,
            refreshGlobals = { "H3z0UI_RefreshPartyFrames", "H3z0UI_PartyFramesSetTest", "H3z0UI_RefreshRaidFrames", "H3z0UI_RaidFramesSetTest" },
            hint = "Your real frames in sample mode, live. Position shows on the frames in their own place.",
        })
        preview = { height = P.PREVIEW_HEIGHT, build = function(pv)
            local ok, err = pcall(P.Build, pv)
            if not ok then
                local handler = geterrorhandler and geterrorhandler()
                if handler then handler(err) end
            end
        end }
    end
    Add(frame, GUI, {
        id = "h3z_partyframes",
        name = "Party Frames",
        subtitle = "Party · Raid",
        preview = preview,
        subPages = Pages({
            { id = "party", name = "Party Frames", build = P.BuildPartyFramesTab },
            { id = "raid", name = "Raid Frames", build = P.BuildRaidFramesTab },
        }),
    })
end

---------------------------------------------------------------------------
-- 0.28.8: Nameplates - two versions side by side
--   v1  H3z0 Plates (H3z0UI_Nameplates, profile.h3zPlates)  - unchanged
--   v2  Modern      (H3z0UI_NameplatesV2, profile.nameplates)
-- profile.nameplateVersion picks which one runs. The Version page shows both
-- with a live preview; the settings page next to it is the one of the version
-- in use (switching reloads the UI, so the menu is rebuilt for it).
---------------------------------------------------------------------------
local function Profile()
    local core = ns.Addon or _G.H3z0UI
    return core and core.db and core.db.profile
end

local function CurrentPlateVersion()
    local p = Profile()
    return (p and p.nameplateVersion == "v2") and "v2" or "v1"
end

local function V2PlatesAvailable()
    local Opts = ns.H3z0UI_Options
    return ns.H3z0UI_Nameplates ~= nil and ns.H3z0UI_NameplatesSettingsSurface ~= nil
        and Opts and Opts.HasFeature and Opts.HasFeature("nameplatesPage") and true or false
end

local function PickPlateVersion(version)
    local p = Profile()
    if not p or (version ~= "v1" and version ~= "v2") then return end
    if CurrentPlateVersion() == version then return end
    p.nameplateVersion = version
    -- the picked version is switched on (the other one stands down by itself)
    if version == "v2" then
        p.nameplates = type(p.nameplates) == "table" and p.nameplates or {}
        p.nameplates.enabled = true
        -- first time: friendly NPC plates follow the H3z0 UI setting (off by default)
        if not p.nameplates._h3zSeeded then
            p.nameplates._h3zSeeded = true
            local FP = ns.H3z0FriendlyPlates
            local mode = FP and FP.NPCMode and FP.NPCMode() or "off"
            if mode ~= "game" then
                p.nameplates.friendly = type(p.nameplates.friendly) == "table" and p.nameplates.friendly or {}
                p.nameplates.friendly.showNPCs = (mode == "on")
            end
        end
    else
        p.h3zPlates = type(p.h3zPlates) == "table" and p.h3zPlates or {}
        p.h3zPlates.enabled = true
    end
    local Q = _G.H3z0UI
    if Q and Q.GUI and Q.GUI.ShowConfirmation then
        Q.GUI:ShowConfirmation({
            reload = true,
            title = "Reload UI?",
            message = "Nameplates " .. (version == "v2" and "v2 (Modern)" or "v1 (H3z0 Plates)")
                .. " will be used after a reload. The Nameplates menu then shows its settings.",
            acceptText = "Reload", cancelText = "Later",
            onAccept = function() if Q.SafeReload then Q:SafeReload() else ReloadUI() end end,
        })
    end
end
_G.H3z0UI_SetNameplateVersion = PickPlateVersion

local CARD_H = 250

local function MakeCard(parent, version, title, text)
    local GUI = H3z0UI.GUI
    local C = GUI.Colors or {}
    local accent = C.accent or { 0.204, 0.827, 0.6, 1 }
    local card = CreateFrame("Frame", nil, parent, "BackdropTemplate")
    card:SetHeight(CARD_H)
    card:SetBackdrop({ bgFile = "Interface\\Buttons\\WHITE8x8", edgeFile = "Interface\\Buttons\\WHITE8x8", edgeSize = 1 })
    local inUse = CurrentPlateVersion() == version
    card:SetBackdropColor(0.075, 0.095, 0.12, 0.98)
    if inUse then
        card:SetBackdropBorderColor(accent[1], accent[2], accent[3], 1)
    else
        card:SetBackdropBorderColor(0.25, 0.29, 0.33, 1)
    end

    local head = GUI:CreateLabel(card, title, 13, inUse and accent or C.text)
    head:SetPoint("TOPLEFT", card, "TOPLEFT", 12, -10)
    local badge = GUI:CreateLabel(card, inUse and "In use" or "", 11, accent)
    badge:SetPoint("TOPRIGHT", card, "TOPRIGHT", -12, -11)
    local info = GUI:CreateLabel(card, text, 11, C.textMuted)
    info:SetPoint("TOPLEFT", head, "BOTTOMLEFT", 0, -4)
    info:SetPoint("RIGHT", card, "RIGHT", -12, 0)
    info:SetJustifyH("LEFT")
    info:SetWordWrap(true)

    -- preview area
    local view = CreateFrame("Frame", nil, card)
    view:SetPoint("TOPLEFT", card, "TOPLEFT", 8, -62)
    view:SetPoint("BOTTOMRIGHT", card, "BOTTOMRIGHT", -8, 44)
    card.view = view

    -- click the preview to pick this version
    local pick = CreateFrame("Button", nil, card)
    pick:SetAllPoints(view)
    pick:SetFrameLevel(card:GetFrameLevel() + 80)
    local glow = pick:CreateTexture(nil, "OVERLAY")
    glow:SetAllPoints()
    glow:SetColorTexture(accent[1], accent[2], accent[3], 0.08)
    glow:Hide()
    pick:SetScript("OnEnter", function(self)
        glow:Show()
        if GameTooltip then
            GameTooltip:SetOwner(self, "ANCHOR_TOP")
            GameTooltip:SetText(title, 1, 1, 1)
            GameTooltip:AddLine(inUse and "In use. Its settings are on the next page." or "Click to use this version (reloads the UI).", 0.8, 0.8, 0.8, true)
            GameTooltip:Show()
        end
    end)
    pick:SetScript("OnLeave", function() glow:Hide(); if GameTooltip then GameTooltip:Hide() end end)
    pick:SetScript("OnClick", function() PickPlateVersion(version) end)

    local btn = GUI:CreateButton(card, inUse and "In use" or ("Use " .. (version == "v2" and "Version 2" or "Version 1")),
        160, 26, function() PickPlateVersion(version) end, inUse and "ghost" or "primary")
    btn:SetPoint("BOTTOM", card, "BOTTOM", 0, 10)
    if inUse and btn.SetEnabled then btn:SetEnabled(false) end
    return card
end

local function BuildV1Preview(card)
    local NP = ns.H3zPlates
    if not (NP and NP.CreatePreview) then
        local l = H3z0UI.GUI:CreateLabel(card.view, "The H3z0 UI Nameplates module is switched off.", 11)
        l:SetPoint("CENTER")
        return
    end
    local ok, pv = pcall(NP.CreatePreview, card.view, { height = 140 })
    if not ok or not pv then return end
    pv:SetPoint("TOPLEFT", card.view, "TOPLEFT", 0, 0)
    pv:SetPoint("BOTTOMRIGHT", card.view, "BOTTOMRIGHT", 0, 0)
    if pv.title then pv.title:SetText(""); pv.title:Hide() end
    if pv.bg and pv.bg.Hide then pv.bg:Hide() end
    -- keep the title hidden when the preview refreshes
    if pv.Refresh then
        local refresh = pv.Refresh
        pv.Refresh = function(self, ...)
            local r = refresh(self, ...)
            if self.title then self.title:SetText("") end
            return r
        end
        pcall(pv.Refresh, pv)
    end
end

local function BuildV2Preview(card)
    if not ns.H3z0UI_BuildNameplatePreview then
        local l = H3z0UI.GUI:CreateLabel(card.view, "Nameplates v2 is not loaded (H3z0UI_NameplatesV2 switched off?).", 11)
        l:SetPoint("CENTER")
        return
    end
    local host = CreateFrame("Frame", nil, card.view)
    host:SetAllPoints(card.view)
    host:SetClipsChildren(true)
    host._npPreviewFit = true
    -- the preview is shared with the v2 settings page: bind it here each time the card shows
    local function Bind()
        if host:IsVisible() and host:GetWidth() > 10 then
            pcall(ns.H3z0UI_BuildNameplatePreview, host)
        end
    end
    host:SetScript("OnShow", function() C_Timer.After(0, Bind) end)
    host:SetScript("OnSizeChanged", function() C_Timer.After(0, Bind) end)
    C_Timer.After(0, Bind)
end

local function BuildVersionPage(body)
    local GUI = H3z0UI.GUI
    local C = GUI.Colors or {}
    local PAD = (ns.H3z0UI_Options and ns.H3z0UI_Options.PADDING) or 15
    local y = -10

    local header = GUI:CreateSectionHeader(body, "Nameplate Version")
    header:SetPoint("TOPLEFT", PAD, y)
    y = y - (header.gap or 34)

    local info = GUI:CreateLabel(body, "H3z0 UI has two nameplate versions. Click the preview you like (or its Use button): the other one switches off. "
        .. "The settings page next to this one belongs to the version in use: there you click a part of the preview plate to open its settings and drag texts to move them. Switching reloads the UI.", 11, C.textMuted)
    info:SetPoint("TOPLEFT", PAD, y)
    info:SetPoint("RIGHT", body, "RIGHT", -PAD, 0)
    info:SetJustifyH("LEFT")
    info:SetWordWrap(true)
    y = y - 50

    local row = CreateFrame("Frame", nil, body)
    row:SetPoint("TOPLEFT", body, "TOPLEFT", PAD, y)
    row:SetPoint("RIGHT", body, "RIGHT", -PAD, 0)
    row:SetHeight(CARD_H)

    local c1 = MakeCard(row, "v1", "Version 1  -  H3z0 Plates",
        "Rounded bar, level | name, health and percent, cast bar, target arrows and Mythic colours.")
    local c2 = MakeCard(row, "v2", "Version 2  -  Modern",
        "Per type looks (enemy, boss, minor, pet, friendly), health / name / name only modes, auras, power, cast bar.")
    c1:SetPoint("TOPLEFT", row, "TOPLEFT", 0, 0)
    c1:SetPoint("RIGHT", row, "CENTER", -6, 0)
    c2:SetPoint("TOPLEFT", row, "TOP", 6, 0)
    c2:SetPoint("RIGHT", row, "RIGHT", 0, 0)
    pcall(BuildV1Preview, c1)
    pcall(BuildV2Preview, c2)
    y = y - CARD_H - 14

    if ns.H3zPlates and ns.H3zPlates.Standby and ns.H3zPlates.Standby() then
        local note = GUI:CreateLabel(body, "The separate H3z0 Nameplates addon is loaded, so both built-in versions stay off.", 11, { 1, 0.6, 0.2, 1 })
        note:SetPoint("TOPLEFT", PAD, y)
        y = y - 20
    end

    body:SetHeight(math.abs(y) + 20)
end

function Tiles.RegisterNameplates(frame)
    local GUI = H3z0UI and H3z0UI.GUI
    if not (GUI and GUI.AddFeatureTile) then return end
    local N = ns.H3z0UI_NameplatesOptions
    local v2 = V2PlatesAvailable()
    if not N and not v2 then return end

    local pages = {}
    if v2 then
        pages[#pages + 1] = { id = "version", name = "Version", buildFunc = Builder(BuildVersionPage) }
    end
    if v2 and CurrentPlateVersion() == "v2" then
        local Opts = ns.H3z0UI_Options
        -- the live preview stays at the top of the page, over every settings tab (like version 1)
        local reg = ns.Settings and ns.Settings.Registry
        local feature = reg and reg.GetFeature and reg:GetFeature("nameplatesPage")
        local preview = feature and feature.preview
        pages[#pages + 1] = {
            id = "nameplatesV2",
            name = "Nameplates v2",
            featureId = "nameplatesPage",
            preview = (preview and preview.build) and { height = preview.height or 360, build = preview.build } or nil,
            noScroll = true,
            buildFunc = function(body)
                Opts.BuildFeaturePage(body, {
                    id = "nameplatesV2", name = "Nameplates v2", featureId = "nameplatesPage",
                    renderOptions = { surface = "full" },
                }, true)
            end,
        }
    elseif N then
        -- 0.28.8: version 1 uses the same kind of page as version 2 (preview editor on top, tabs)
        local V1 = ns.H3z0UI_H3zPlatesSettings
        if N.BuildPage and V1 and V1.Available and V1.Available() then
            pages[#pages + 1] = {
                id = "nameplates",
                name = "Nameplates",
                preview = { height = V1.PREVIEW_HEIGHT or 300, build = function(pv)
                    local ok, err = pcall(V1.BuildPreview, pv)
                    if not ok then
                        local handler = geterrorhandler and geterrorhandler()
                        if handler then handler(err) end
                    end
                end },
                noScroll = true,
                buildFunc = Builder(N.BuildPage),
            }
        else
            pages[#pages + 1] = { id = "nameplates", name = "Nameplates", buildFunc = Builder(N.BuildNameplatesTab) }
        end
    end
    if #pages == 0 then return end

    Add(frame, GUI, {
        id = "h3z_nameplates",
        name = "Nameplates",
        subtitle = v2 and "Version 1 · Version 2 (Modern)" or "H3z0 UI nameplates",
        subPages = pages,
    })
end

-- 0.28.8: the new H3z0 UI chat (own transparent chat window): its settings pages
-- come from the chat's settings features; the Damage Meter page stays as before
local function RegisterChatV2(frame, GUI)
    local Opts = ns.H3z0UI_Options
    if not (Opts and Opts.BuildFeaturePage and Opts.HasFeature and Opts.HasFeature("chatFrame1")) then
        return false
    end
    local function FeaturePage(id, name, featureId)
        return {
            id = id,
            name = name,
            featureId = featureId,
            sectionNav = true,
            buildFunc = function(body)
                Opts.BuildFeaturePage(body, { id = id, name = name, featureId = featureId })
            end,
        }
    end
    local pages = {
        FeaturePage("chat", "Chat", "chatFrame1"),
        FeaturePage("filters", "Tabs & Filters", "chatFrame1Filters"),
        FeaturePage("buttonBar", "Button Bar", "chatFrame1ButtonBar"),
        FeaturePage("alerts", "Alerts", "chatFrame1Alerts"),
        FeaturePage("history", "History", "chatFrame1History"),
        { id = "meter", name = "Damage Meter", buildFunc = Builder(function(body) Tiles.BuildMeterPage(body) end) },
    }
    local ok, err = pcall(GUI.AddFeatureTile, GUI, frame, {
        id = "h3z_chat",
        name = "Chat",
        subtitle = "Chat · Tabs · Button Bar · Alerts · History · Damage Meter",
        moduleFeatureId = "moduleAddon_H3z0UI_Chat",
        preview = ns.H3z0UI_MockPreviews and ns.H3z0UI_MockPreviews.Chat,
        subPages = pages,
    })
    if not ok then
        local handler = geterrorhandler and geterrorhandler()
        if handler then handler(err) end
    end
    return true
end

-- 0.28.8: Damage Meter page - H3z0 UI's own (transparent) damage meter, or
-- Blizzard's meter with the H3z0 window look when that is switched off
function Tiles.BuildMeterPage(body)
    local GUI = H3z0UI.GUI
    local C = GUI.Colors or {}
    local DMO = ns.H3z0UI_NativeDamageMeterOptions
    local p = Profile()
    local W = ns.H3z0UI_WindowsOptions
    if not (DMO and DMO.BuildNativeDamageMeterTab and p) then
        if W and W.Build then
            local ok, h = pcall(W.Build, body, "meter")
            if ok and h then body:SetHeight(h) end
        end
        return
    end
    p.damageMeter = type(p.damageMeter) == "table" and p.damageMeter or {}
    p.damageMeter.native = type(p.damageMeter.native) == "table" and p.damageMeter.native or {}
    local native = p.damageMeter.native
    local PAD = (ns.H3z0UI_Options and ns.H3z0UI_Options.PADDING) or 15

    local top = CreateFrame("Frame", nil, body)
    top:SetPoint("TOPLEFT", body, "TOPLEFT", 0, 0)
    top:SetPoint("TOPRIGHT", body, "TOPRIGHT", 0, 0)
    top:SetHeight(70)
    local check = GUI:CreateFormCheckbox(top, "H3z0 UI Damage Meter (transparent windows)", "enabled", native, function()
        local Q = _G.H3z0UI
        if Q and Q.GUI and Q.GUI.ShowConfirmation then
            Q.GUI:ShowConfirmation({
                reload = true, title = "Reload UI?",
                message = native.enabled ~= false and "H3z0 UI's damage meter is used after a reload."
                    or "Blizzard's damage meter is used after a reload.",
                acceptText = "Reload", cancelText = "Later",
                onAccept = function() if Q.SafeReload then Q:SafeReload() else ReloadUI() end end,
            })
        end
    end)
    check:SetPoint("TOPLEFT", top, "TOPLEFT", PAD, -10)
    check:SetPoint("RIGHT", top, "RIGHT", -(PAD + 190), 0)
    -- Preview: made-up players in the meter windows, to watch and click them out of a fight
    if native.enabled ~= false and _G.H3z0UI_ToggleDamageMeterPreview then
        local DM = ns.H3z0UI_DamageMeter
        local function Label() return (DM and DM.previewMode) and "Stop Preview" or "Preview (test data)" end
        local pv
        pv = GUI:CreateButton(top, Label(), 180, 24, function()
            _G.H3z0UI_ToggleDamageMeterPreview()
            if pv and pv.SetText then pv:SetText(Label()) elseif pv and pv.text then pv.text:SetText(Label()) end
        end, "primary")
        pv:SetPoint("TOPRIGHT", top, "TOPRIGHT", -PAD, -10)
        _G.H3z0UI_OnDamageMeterPreview = function()
            if pv and pv.SetText then pv:SetText(Label()) elseif pv and pv.text then pv.text:SetText(Label()) end
        end
    end
    local info = GUI:CreateLabel(top, "On: H3z0 UI's own damage meter windows (move and size them in Layout Mode, Preview shows made-up players to watch and click out of a fight, /h3z0dmpreview). Off: Blizzard's damage meter with the H3z0 window look.", 11, C.textMuted)
    info:SetPoint("TOPLEFT", top, "TOPLEFT", PAD, -44)
    info:SetPoint("RIGHT", top, "RIGHT", -PAD, 0)
    info:SetJustifyH("LEFT")
    info:SetWordWrap(true)

    local inner = CreateFrame("Frame", nil, body)
    inner:SetPoint("TOPLEFT", top, "BOTTOMLEFT", 0, -4)
    inner:SetPoint("TOPRIGHT", top, "BOTTOMRIGHT", 0, -4)
    inner:SetHeight(10)
    local h
    if native.enabled ~= false then
        local ok, r = pcall(DMO.BuildNativeDamageMeterTab, inner)
        if not ok then
            local handler = geterrorhandler and geterrorhandler()
            if handler then handler(r) end
        end
        h = (ok and type(r) == "number" and r) or inner:GetHeight()
    elseif W and W.Build then
        local ok, r = pcall(W.Build, inner, "meter")
        h = ok and r or inner:GetHeight()
    end
    if h then inner:SetHeight(h) end
    local function Fit() body:SetHeight(74 + (inner:GetHeight() or 0) + 20) end
    inner:HookScript("OnSizeChanged", Fit)
    Fit()
end

function Tiles.RegisterChat(frame)
    local GUI = H3z0UI and H3z0UI.GUI
    if not (GUI and GUI.AddFeatureTile) then return end
    if ns.H3z0UI_ChatV2 and RegisterChatV2(frame, GUI) then return end
    local CO = ns.H3z0UI_ChatOptions
    if not CO then return end
    -- one window: the chat settings and Look & Hide on the same page
    local function BuildChatPage(body)
        local top = CreateFrame("Frame", nil, body)
        top:SetPoint("TOPLEFT", body, "TOPLEFT", 0, 0)
        top:SetPoint("TOPRIGHT", body, "TOPRIGHT", 0, 0)
        top:SetHeight(10)
        if type(CO.BuildChatTab) == "function" then CO.BuildChatTab(top) end
        local bottom = CreateFrame("Frame", nil, body)
        bottom:SetPoint("TOPLEFT", top, "BOTTOMLEFT", 0, 0)
        bottom:SetPoint("TOPRIGHT", top, "BOTTOMRIGHT", 0, 0)
        bottom:SetHeight(10)
        if type(CO.BuildChatLookTab) == "function" then CO.BuildChatLookTab(bottom) end
        -- chat + damage meter window skin and background opacity
        local windows = CreateFrame("Frame", nil, body)
        windows:SetPoint("TOPLEFT", bottom, "BOTTOMLEFT", 0, 0)
        windows:SetPoint("TOPRIGHT", bottom, "BOTTOMRIGHT", 0, 0)
        windows:SetHeight(10)
        local W = ns.H3z0UI_WindowsOptions
        if W and W.Build then
            local ok, h = pcall(W.Build, windows, nil)
            if ok and h then windows:SetHeight(h) end
        end
        body:SetHeight((top:GetHeight() or 0) + (bottom:GetHeight() or 0) + (windows:GetHeight() or 0) + 20)
    end
    Add(frame, GUI, {
        id = "h3z_chat",
        name = "Chat",
        subtitle = "Chat · Look & Hide · Damage Meter",
        moduleFeatureId = "moduleAddon_H3z0UI_Chat",
        preview = ns.H3z0UI_MockPreviews and ns.H3z0UI_MockPreviews.Chat,
        subPages = Pages({
            { id = "chat", name = "Chat", build = BuildChatPage },
            -- its own page, so the damage meter look is easy to find
            { id = "meter", name = "Damage Meter", build = function(body)
                local W = ns.H3z0UI_WindowsOptions
                if W and W.Build then
                    local ok, h = pcall(W.Build, body, "meter")
                    if ok and h then body:SetHeight(h) end
                end
            end },
        }),
    })
end

-- On / off switch in the sidebar (like the Bottom Bar): the feature's own
-- "enabled" setting, so the switch and the Enable checkbox on the page are the same
local function ProfileTable(key)
    local core = ns.Addon or _G.H3z0UI
    local p = core and core.db and core.db.profile
    return p and p[key]
end

local function ReloadPrompt(message)
    local Q = _G.H3z0UI
    if Q and Q.GUI and Q.GUI.ShowConfirmation then
        Q.GUI:ShowConfirmation({
            reload = true,
            title = "Reload UI?",
            message = message,
            acceptText = "Reload", cancelText = "Later",
            onAccept = function() if Q.SafeReload then Q:SafeReload() end end,
        })
    end
end

local function RegisterSwitch(featureId, dbKey, label, refreshName, reloadMessage)
    local Settings = ns.Settings
    local Registry = Settings and Settings.Registry
    local Schema = Settings and Settings.Schema
    if not (Registry and Schema and Registry.RegisterFeature and Schema.Feature) then return nil end
    if Registry.GetFeature and Registry:GetFeature(featureId) then return featureId end
    local entry = {
        group = "Interface",
        label = label,
        caption = "",
        combatLocked = false,
        isEnabled = function()
            local t = ProfileTable(dbKey)
            return t and t.enabled and true or false
        end,
        setEnabled = function(val, options)
            local t = ProfileTable(dbKey)
            if not t then return end
            t.enabled = val and true or false
            local fn = refreshName and _G[refreshName]
            if fn then pcall(fn) end
            if reloadMessage and not (options and options.suppressReloadPrompt) then ReloadPrompt(reloadMessage) end
        end,
    }
    local ok = pcall(Registry.RegisterFeature, Registry, Schema.Feature({
        id = featureId,
        category = "global",
        moduleEntry = entry,
    }))
    return ok and featureId or nil
end
_G.H3z0UI_NotifySwitch = function(featureId)
    if ns.H3z0UI_Modules and ns.H3z0UI_Modules.NotifyChanged then pcall(ns.H3z0UI_Modules.NotifyChanged, ns.H3z0UI_Modules, featureId) end
end

-- Interface: Herald (cinematic banners) and Arcanum (loot toasts and helpers)
function Tiles.RegisterHerald(frame)
    local GUI = H3z0UI and H3z0UI.GUI
    if not (GUI and GUI.AddFeatureTile) then return end
    Add(frame, GUI, {
        id = "h3z_herald",
        name = "Herald",
        moduleFeatureId = RegisterSwitch("moduleFlag_h3zHerald", "herald", "Herald", "H3z0UI_RefreshHerald", nil),
        subtitle = "Zone, level up, achievement, quest and boss banners",
        subPages = Pages({
            { id = "herald", name = "Herald", build = Call("H3z0UI_HeraldOptions", "BuildHeraldTab") },
        }),
    })
end

function Tiles.RegisterArcanum(frame)
    local GUI = H3z0UI and H3z0UI.GUI
    if not (GUI and GUI.AddFeatureTile) then return end
    Add(frame, GUI, {
        id = "h3z_arcanum",
        name = "Arcanum",
        moduleFeatureId = RegisterSwitch("moduleFlag_h3zArcanum", "arcanum", "Arcanum", "H3z0UI_RefreshArcanum", nil),
        subtitle = "Loot toasts, alerts, auto vendor, self highlight",
        subPages = Pages({
            { id = "arcanum", name = "Arcanum", build = Call("H3z0UI_ArcanumOptions", "BuildArcanumTab") },
        }),
    })
end

function Tiles.RegisterLorekeeper(frame)
    local GUI = H3z0UI and H3z0UI.GUI
    if not (GUI and GUI.AddFeatureTile) then return end
    Add(frame, GUI, {
        id = "h3z_lorekeeper",
        name = "Lorekeeper",
        moduleFeatureId = RegisterSwitch("moduleFlag_h3zLorekeeper", "lorekeeper", "Lorekeeper", "H3z0UI_RefreshLorekeeper", nil),
        subtitle = "NPC talk and quests on a parchment scroll",
        subPages = Pages({
            { id = "lorekeeper", name = "Lorekeeper", build = Call("H3z0UI_LorekeeperOptions", "BuildLorekeeperTab") },
        }),
    })
end

function Tiles.RegisterOracle(frame)
    local GUI = H3z0UI and H3z0UI.GUI
    if not (GUI and GUI.AddFeatureTile) then return end
    if ns.Client and (ns.Client.isClassic or ns.Client.isForever) then return end
    Add(frame, GUI, {
        id = "h3z_oracle",
        name = "Oracle",
        moduleFeatureId = RegisterSwitch("moduleFlag_h3zOracle", "h3zOracle", "Oracle", "H3z0UI_RefreshOracle", nil),
        subtitle = "Spoken boss warnings: soak, spread, interrupt...",
        subPages = Pages({
            { id = "oracle", name = "Oracle", build = Call("H3z0UI_OracleOptions", "BuildOracleTab") },
        }),
    })
end

function Tiles.RegisterInterrupts(frame)
    local GUI = H3z0UI and H3z0UI.GUI
    if not (GUI and GUI.AddFeatureTile) then return end
    if ns.Client and (ns.Client.isClassic or ns.Client.isForever) then return end
    Add(frame, GUI, {
        id = "h3z_interrupts",
        name = "Interrupts",
        moduleFeatureId = RegisterSwitch("moduleFlag_h3zInterrupts", "h3zInterrupts", "Interrupts", "H3z0UI_RefreshInterrupts", nil),
        subtitle = "Interrupt cooldowns of your group and your own",
        subPages = Pages({
            { id = "interrupts", name = "Interrupts", build = Call("H3z0UI_InterruptOptions", "BuildInterruptsTab") },
        }),
    })
end

-- 0.28.8: Changelog page - the version and build in use and every version's notes
local function BuildChangelogPage(body)
    local GUI = H3z0UI.GUI
    local C = GUI.Colors or {}
    local accent = C.accent or { 0.204, 0.827, 0.6, 1 }
    local PAD = (ns.H3z0UI_Options and ns.H3z0UI_Options.PADDING) or 15
    local y = -12
    local ui = _G.H3z0UI
    local label = (ui and (ui.versionLabel or ui.versionString)) or "?"

    local head = GUI:CreateLabel(body, "H3z0 UI " .. label, 16, accent)
    head:SetPoint("TOPLEFT", PAD, y)
    local btn = GUI:CreateButton(body, "Open What's New", 160, 24, function()
        if _G.H3z0UI_ShowWhatsNew then _G.H3z0UI_ShowWhatsNew() end
    end, "primary")
    btn:SetPoint("TOPRIGHT", body, "TOPRIGHT", -PAD, y + 2)
    y = y - 28
    local sub = GUI:CreateLabel(body, "You are using version " .. label .. ". Below are the notes of every version, newest first. /h3z0ui whatsnew opens the What's New window.", 11, C.textMuted)
    sub:SetPoint("TOPLEFT", PAD, y)
    sub:SetPoint("RIGHT", body, "RIGHT", -PAD, 0)
    sub:SetJustifyH("LEFT")
    sub:SetWordWrap(true)
    y = y - 34

    local width = math.max(300, (body:GetWidth() or 700) - PAD * 2)
    local function Line(text, size, color, indent, gapAfter)
        local fs = GUI:CreateLabel(body, text, size, color)
        fs:SetPoint("TOPLEFT", PAD + (indent or 0), y)
        fs:SetWidth(width - (indent or 0))
        fs:SetJustifyH("LEFT")
        fs:SetWordWrap(true)
        local h = math.max(size + 2, math.ceil(fs:GetStringHeight() or size))
        y = y - h - (gapAfter or 4)
    end

    local history = ns.WhatsNewHistory
    if type(history) ~= "table" or #history == 0 then
        Line("No changelog found (the H3z0 Features module is switched off).", 12, C.text)
    else
        local current = ns.WhatsNew
        for _, entry in ipairs(history) do
            local title = "H3z0 UI " .. tostring(entry.version)
            if current and current.version == entry.version and current.build then
                title = title .. string.format(" build %02d  (in use)", tonumber(current.build) or 0)
            end
            Line(title, 14, accent, 0, 6)
            for _, sec in ipairs(entry.sections or {}) do
                if sec.title and sec.title ~= "" then Line(sec.title, 12, C.sectionHeader or C.text, 0, 3) end
                for _, item in ipairs(sec.items or {}) do
                    Line("- " .. tostring(item), 11, C.text, 8, 3)
                end
            end
            y = y - 12
        end
    end
    body:SetHeight(math.abs(y) + 20)
end

function Tiles.RegisterChangelog(frame)
    local GUI = H3z0UI and H3z0UI.GUI
    if not (GUI and GUI.AddFeatureTile) then return end
    local ui = _G.H3z0UI
    Add(frame, GUI, {
        id = "h3z_changelog",
        name = "Changelog",
        subtitle = "H3z0 UI " .. tostring(ui and (ui.versionLabel or ui.versionString) or ""),
        subPages = Pages({
            { id = "changelog", name = "Changelog", build = BuildChangelogPage },
        }),
    })
end

---------------------------------------------------------------------------
-- 0.30.0: Quests - everything about quests in one place (the Quests group of the icon bar,
-- with Lorekeeper): the quest log, the quest arrow and quest automation
---------------------------------------------------------------------------
local function BuildQuestAutomation(content)
    local GUI = H3z0UI and H3z0UI.GUI
    local O, LS = ns.H3z0UI_Options, ns.H3z0UI_SettingsLayoutShared
    local core = H3z0UI and H3z0UI.H3z0UICore
    local g = core and core.db and core.db.profile and core.db.profile.general
    if not (GUI and O and LS and LS.MakeLayout and g) then return end
    local L = LS.MakeLayout(content, nil, -6, { padding = 10, headerGap = 22, sectionGap = 12, bottomPadding = 14,
        textColor = { 1, 1, 1, 0.6 }, wrapParagraph = true, paragraphGap = 8 })
    L.headerAt("Quest Automation")
    L.paragraph("Take and hand in quests without clicking. Hold Shift while talking to an NPC to do it yourself that time.")
    local card = L.sectionAt()
    local function Check(key, desc)
        return GUI:CreateFormCheckbox(card.frame, nil, key, g, nil, { description = desc })
    end
    local accept = Check("autoAcceptQuest", "Accept quests from NPCs without a click.")
    local turnIn = Check("autoTurnInQuest", "Hand in finished quests, and pick the reward when there is only one.")
    local gossip = Check("autoSelectGossip", "When an NPC has only one thing to say, pick it so you skip the window.")
    local pause = Check("questHoldShift", "Hold Shift while talking to an NPC to pause the automation for that talk.")
    card.AddRow(O.BuildSettingRow(card.frame, "Auto Accept Quests", accept), O.BuildSettingRow(card.frame, "Auto Turn-In Quests", turnIn))
    card.AddRow(O.BuildSettingRow(card.frame, "Auto Pick a Single Gossip Option", gossip), O.BuildSettingRow(card.frame, "Hold Shift to Pause", pause))
    L.closeSection(card)
    -- Lorekeeper shows every quest and NPC talk itself: these wait while it is on
    if _G.H3z0UI_LorekeeperActive and _G.H3z0UI_LorekeeperActive() then
        local reason = "Off while Lorekeeper is on: every quest and NPC talk goes through Lorekeeper."
        for _, w in ipairs({ accept, turnIn, gossip, pause }) do
            if w and w.SetEnabled then pcall(w.SetEnabled, w, false, reason) end
        end
        local fs = L.paragraph(reason)
        if fs and fs.SetTextColor then fs:SetTextColor(1, 0.7, 0.3, 1) end
    end
    L.finish()
end

function Tiles.RegisterQuests(frame)
    local GUI = H3z0UI and H3z0UI.GUI
    if not (GUI and GUI.AddFeatureTile) then return end
    local F = ns.H3z0UI_FeaturesOptions or {}
    local AP = ns.Helpers and ns.Helpers.AssetPath
    Add(frame, GUI, {
        id = "h3z_quests",
        name = "Quests",
        iconTexture = AP and (AP .. "sidebar\\h3z_lorekeeper") or nil,
        subtitle = "Quest log · Quest arrow · Quest automation",
        subPages = Pages({
            { id = "questTracker", name = "Quest Log", build = F.BuildTrackerExtras },
            { id = "questArrow", name = "Quest Arrow", build = F.BuildArrow },
            { id = "questAuto", name = "Quest Automation", build = BuildQuestAutomation },
        }),
    })
end

function Tiles.RegisterAll(frame)
    Tiles.RegisterFeatures(frame)
    Tiles.RegisterQuests(frame)
    Tiles.RegisterChangelog(frame)
    Tiles.RegisterUnitFrames(frame)
    Tiles.RegisterPartyFrames(frame)
    Tiles.RegisterNameplates(frame)
    Tiles.RegisterChat(frame)
    Tiles.RegisterHerald(frame)
    Tiles.RegisterArcanum(frame)
    Tiles.RegisterLorekeeper(frame)
    Tiles.RegisterOracle(frame)
    Tiles.RegisterInterrupts(frame)
end
