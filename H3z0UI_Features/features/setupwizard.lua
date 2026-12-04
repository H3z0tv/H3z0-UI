---------------------------------------------------------------------------
-- H3z0 UI Setup Wizard  (0.22.6)
--
-- A small step-by-step window that sets H3z0 UI up for the way the player plays:
--   0. Start from   - keep my settings / fresh H3z0 UI defaults / import a profile string
--   1. Look         - Legacy / Modern / Modern v2 / Modern v3 / Modern v4 (preview cards: frame style, rounded corners, window skins)
--   1b. Font        - the H3z0 UI font for everything (preview cards)
--   2. Device       - PC (mouse + keyboard) or Steam Deck / Handheld (controller, compact HUD)
--   3. Nameplates   - none / Plater / Platynator / BetterBlizzPlates (strings live in importstrings/)
--   4. Features     - Bottom Bar, minimap, chat, unit frames, action bars, tooltips, ...
--   2b. UI scale    - keep / recommended pixel-perfect scale for the screen
--   5. Extras       - map coordinates, party frames, combat timer, M+ timer, consumables, ...
--   5b. Frame layout- keep the Edit Mode layout / use the H3z0 UI Edit Mode layout
--   6. Done         - summary + reload button + Layout Mode
--
-- * Shown automatically ONCE on a brand-new install (db.global.setupShown), from handheld.lua's login check.
--   Existing users are never interrupted (firstRunProfile == "skipped").
-- * Always available again: /h3z0ui setup   or   the "Setup Wizard" page in the options sidebar (below Import).
-- * Closing the window with Esc / X does nothing permanent (it comes back next login on a new install);
--   "Skip (use defaults)" keeps the addon's default behaviour and never asks again.
-- * Choices are remembered in profile.setup = { completed, device, nameplates, version }.
---------------------------------------------------------------------------
local ADDON_NAME, ns = ...
local Helpers = ns.Helpers

local Setup = {}
_G.H3z0UI_Setup = Setup

local FONT = "Interface\\AddOns\\H3z0UI\\assets\\Expressway.TTF"
local WHITE = "Interface\\Buttons\\WHITE8x8"
local PANEL_ID = "bottombar"
local WIZARD_VERSION = 1

---------------------------------------------------------------------------
-- Helpers
---------------------------------------------------------------------------
local function Core()
    return (_G.H3z0UI and _G.H3z0UI.H3z0UICore) or ns.Addon
end

local function Profile()
    return Helpers.GetProfile()
end

local function Global()
    local c = Core()
    return c and c.db and c.db.global
end

local function IsLoaded(addon)
    return (C_AddOns and C_AddOns.IsAddOnLoaded and C_AddOns.IsAddOnLoaded(addon)) and true or false
end

local function HH()
    return _G.H3z0UI_Handheld
end

local function Say(msg)
    print("|cff34D399H3z0 UI:|r " .. msg)
end

local function GetAccent()
    local p = Profile()
    local g = p and p.general
    if g and g.skinUseClassColor then
        local _, class = UnitClass("player")
        local cc = class and RAID_CLASS_COLORS and RAID_CLASS_COLORS[class]
        if cc then return cc.r, cc.g, cc.b end
    end
    local a = g and g.addonAccentColor
    if a and a[1] then return a[1], a[2], a[3] end
    return 0.204, 0.827, 0.6
end

local function SetupTable()
    local p = Profile()
    if not p then return nil end
    p.setup = p.setup or {}
    return p.setup
end

---------------------------------------------------------------------------
-- Option lists
---------------------------------------------------------------------------
local NAMEPLATES = {
    { value = "none",      label = "No nameplate addon", desc = "Keep Blizzard's own nameplates.", addon = nil },
    { value = "h3z0",      label = "H3z0 Nameplates",    desc = "Built in - rounded bars, cast bars and Mythic colours. Nothing to install.", addon = nil },
    { value = "plater",    label = "Plater",             desc = "H3z0 UI's Plater profile - one-click import.", addon = "Plater" },
    { value = "platynator", label = "Platynator",        desc = "H3z0 UI's Platynator profile - copy the string and import it.", addon = "Platynator" },
    { value = "bbp",       label = "BetterBlizzPlates",  desc = "H3z0 UI's BetterBlizzPlates profile - copy the string and import it.", addon = "BetterBlizzPlates" },
}

local SCALES = {
    { value = "compact", label = "Compact (0.85)" },
    { value = "perfect", label = "Pixel-perfect" },
    { value = "comfy",   label = "Comfortable (1.15)" },
}

local function ScaleFor(choice)
    local hh = HH()
    if choice == "perfect" then return hh and hh.AutoScale and hh.AutoScale() or 0.96 end
    if choice == "comfy" then return 1.15 end
    return 0.85
end

-- Bottom bar is a datapanel with id "bottombar"
local function BarPanels(create)
    local p = Profile()
    if not p then return nil end
    if not p.h3z0uiDatatexts then
        if not create then return nil end
        p.h3z0uiDatatexts = { panels = {} }
    end
    if not p.h3z0uiDatatexts.panels then
        if not create then return nil end
        p.h3z0uiDatatexts.panels = {}
    end
    return p.h3z0uiDatatexts.panels
end

local function FindBar()
    local panels = BarPanels(false)
    if not panels then return nil end
    for i, panel in ipairs(panels) do
        if panel.id == PANEL_ID then return panel, i end
    end
end

local FEATURES = {
    {
        id = "bottombar", label = "Bottom Bar",
        desc = "Full-width bar at the bottom: menu icons, clock, gold, bags, location.",
        get = function()
            local p = Profile()
            return p and p.infobar and p.infobar.enabled ~= false or false
        end,
        set = function(on)
            local p = Profile()
            if not (p and p.infobar) then return end
            p.infobar.enabled = on and true or false
            if on and not p.infobar.zonesSeeded and ns.H3z0BottomBar then ns.H3z0BottomBar.ApplyPreset(p.infobar) end
            if _G.H3z0UI_RefreshBottomBar then pcall(_G.H3z0UI_RefreshBottomBar) end
        end,
    },
    { id = "minimap",     label = "Minimap",          desc = "Skinned minimap with clock and zone text.",       tbl = "minimap",         refresh = "H3z0UI_RefreshMinimap" },
    { id = "chat",        label = "Chat",             desc = "Skinned chat window with a copy button.",         tbl = "chat",            refresh = "H3z0UI_RefreshChat" },
    { id = "unitframes",  label = "Unit frames",      desc = "H3z0 player, target, focus and pet frames.",      tbl = "h3z0uiUnitFrames", refresh = "H3z0UI_RefreshUnitFrames" },
    { id = "actionbars",  label = "Action bars",      desc = "Skinned action bars (fade, sizes, keybinds).",    tbl = "actionBars",      refresh = "H3z0UI_RefreshActionBars" },
    { id = "tooltip",     label = "Tooltips",         desc = "H3z0 tooltip look and extras.",                   tbl = "tooltip",         refresh = "H3z0UI_RefreshTooltips" },
    { id = "character",   label = "Character pane",   desc = "Skinned character and inspect windows.",          tbl = "character" },
    { id = "quickaccess", label = "Quick Access",     desc = "Group Finder quick access panel.",                tbl = "quickAccess",     refresh = "H3z0UI_RefreshQuickAccess" },
    { id = "raidbuffs",   label = "Missing raid buffs", desc = "Shows the raid buffs your group is missing.",   tbl = "raidBuffs",       refresh = "H3z0UI_RefreshRaidBuffs" },
    { id = "hovername",   label = "Hover name",       desc = "Name text that follows the mouse cursor.",        tbl = "hoverName",       refresh = "H3z0UI_RefreshHoverName" },
}

for _, f in ipairs(FEATURES) do
    if f.tbl then
        f.get = function()
            local p = Profile()
            local t = p and p[f.tbl]
            return type(t) == "table" and t.enabled ~= false
        end
        f.set = function(on)
            local p = Profile()
            local t = p and p[f.tbl]
            if type(t) ~= "table" then return end
            t.enabled = on and true or false
            local fn = f.refresh and _G[f.refresh]
            if fn then pcall(fn) end
        end
    end
end

-- Step 4: extras and helpers (path = profile table + key, so each is one switch)
local IS_FOREVER = ns.Client and ns.Client.isLegacy
local EXTRAS = {
    { id = "party",      label = "H3z0 party frames", desc = "Round-portrait party frames with ready check, auras and the Raid Control tab.",
      path = { "partyFrames", "enabled" }, refresh = "H3z0UI_RefreshPartyFrames" },
    { id = "combattimer",label = "Combat timer",      desc = "Small timer that counts how long you have been in combat.",
      path = { "combatTimer", "enabled" }, refresh = "H3z0UI_RefreshCombatTimer" },
    { id = "mplus",      label = "M+ timer",          desc = "Mythic+ timer with forces, deaths and boss splits.",
      path = { "mplusTimer", "enabled" }, hide = IS_FOREVER },
    { id = "consumables",label = "Consumable check",  desc = "Reminds you about missing food, flask, rune and weapon buffs.",
      path = { "general", "consumableCheckEnabled" }, refresh = "H3z0UI_RefreshConsumables" },
    { id = "crosshair",  label = "Crosshair",         desc = "Small crosshair in the middle of the screen.",
      path = { "crosshair", "enabled" }, refresh = "H3z0UI_RefreshCrosshair" },
    { id = "totems",     label = "Totem bar",         desc = "Shaman totems as a bar of icons with timers.",
      path = { "totemBar", "enabled" }, refresh = "H3z0UI_RefreshTotemBar" },
    { id = "skyriding",  label = "Skyriding bar",     desc = "Vigor / speed display while skyriding.",
      path = { "skyriding", "enabled" }, refresh = "H3z0UI_RefreshSkyriding", hide = IS_FOREVER },
}
do
    local list = {}
    for _, e in ipairs(EXTRAS) do if not e.hide then list[#list + 1] = e end end
    EXTRAS = list
end
for _, e in ipairs(EXTRAS) do
    e.get = function()
        local p = Profile()
        local t = p and p[e.path[1]]
        return type(t) == "table" and t[e.path[2]] == true
    end
    e.set = function(on)
        local p = Profile()
        if not p then return end
        p[e.path[1]] = type(p[e.path[1]]) == "table" and p[e.path[1]] or {}
        p[e.path[1]][e.path[2]] = on and true or false
        local fn = e.refresh and _G[e.refresh]
        if fn then pcall(fn) end
    end
end

---------------------------------------------------------------------------
-- Step 1: the look
---------------------------------------------------------------------------
local LOOKS = {
    { value = "classic", label = "Legacy", short = "Square portraits, flat bars, plain windows.",
      desc = "Square portraits beside flat, square bars. Plain chat and damage meter." },
    { value = "modern", label = "Modern", short = "Round portraits, soft shadows, rounded corners.",
      desc = "Round portraits, soft shadows, rounded corners, dark rounded chat and damage meter." },
    { value = "v2", label = "Modern v2", short = "Big round portrait, bars with round ends.",
      desc = "Bars start under a big round portrait and end round. Party frames match. Plus all of Modern." },
    { value = "v3", label = "Modern v3", short = "Box look: coloured bars, big health number.",
      desc = "Box look: bars in the unit's colour with the name above in capitals, a big health number, class icon and level, and party frames to match. Plus all of Modern." },
    { value = "v4", label = "Modern v4", short = "Slab look: cut-corner bar, portrait shows your form.",
      desc = "Slab look: one cut-corner slab with the health bar and a thin power strip, the name over the bar and the level at its end, a portrait in the same shape that can show your shapeshift form. Plus all of Modern." },
}
local LOOK_SETTINGS = {
    classic = { fs = false, modern = false, rounded = false, skins = false, party = "classic" },
    modern  = { fs = true, style = "round", modern = true, rounded = true, skins = true, party = "classic" },
    v2      = { fs = true, style = "roundv2", modern = true, rounded = true, skins = true, party = "v2" },
    v3      = { fs = true, style = "roundv3", modern = true, rounded = true, skins = true, party = "box" },
    v4      = { fs = true, style = "roundv4", modern = true, rounded = true, skins = true, party = "box" },
}

local function CurrentLook()
    local FS = ns.FrameStyle
    local fs = FS and FS.GetSettings and FS.GetSettings()
    if fs and fs.enabled then
        if fs.style == "roundv2" then return "v2" end
        if fs.style == "roundv3" then return "v3" end
        if fs.style == "roundv4" then return "v4" end
        return "modern"
    end
    local ML = ns.ModernLook
    local ml = ML and ML.GetSettings and ML.GetSettings()
    if ml and ml.enabled and ml.rounded then return "modern" end
    return "classic"
end

local function ApplyLook(value, result)
    local L = LOOK_SETTINGS[value]
    if not L then return end
    local FS = ns.FrameStyle
    local fs = FS and FS.GetSettings and FS.GetSettings()
    if fs and L.style then fs.style = L.style end
    local ML = ns.ModernLook
    local ml = ML and ML.GetSettings and ML.GetSettings()
    if ml then
        ml.enabled = L.modern
        ml.rounded = L.rounded
        ml.buttons = L.modern
        ml.castbars = L.modern
    end
    local WS = ns.WindowSkins
    local ws = WS and WS.GetSettings and WS.GetSettings()
    if ws then
        ws.enabled = L.skins
        -- Modern v3 (Box) comes with the Box chat and damage meter; the other versions with the slate ones
        ws.chatStyle = (value == "v3") and "box" or "slate"
        ws.meterStyle = (value == "v3") and "box" or "slate"
    end
    local pf = Helpers.GetModuleDB and Helpers.GetModuleDB("partyFrames")
    if type(pf) == "table" then pf.style = L.party end
    -- the action buttons that go with the look (Action Bars > Button Look can change them after)
    local prof = Profile()
    local abg = prof and type(prof.actionBars) == "table" and prof.actionBars.global
    if type(abg) == "table" then
        abg.buttonLook = ({ classic = "classic", modern = "modern", v2 = "modern", v3 = "box", v4 = "box" })[value] or abg.buttonLook
    end

    if FS and FS.SetEnabled then pcall(FS.SetEnabled, L.fs) end
    if _G.H3z0UI_RefreshModernLook then pcall(_G.H3z0UI_RefreshModernLook) end
    if _G.H3z0UI_RefreshWindowSkins then pcall(_G.H3z0UI_RefreshWindowSkins) end
    if _G.H3z0UI_RefreshMinimapShape then pcall(_G.H3z0UI_RefreshMinimapShape) end
    if _G.H3z0UI_RefreshPartyFrames then pcall(_G.H3z0UI_RefreshPartyFrames) end
    if _G.H3z0UI_ApplyModernButtons then pcall(_G.H3z0UI_ApplyModernButtons) end

    for _, o in ipairs(LOOKS) do
        if o.value == value then result.lines[#result.lines + 1] = "Look: " .. o.label end
    end
    result.needReload = true

    -- the options menu shows only this version's options: rebuild it if it was already made
    if not result.fromMenu then
        C_Timer.After(0, function()
            local ui = _G.H3z0UI
            local G = ui and ui.GUI
            if G and G.MainFrame and G.RebuildOptions then pcall(G.RebuildOptions, G) end
        end)
    end
end

-- used by H3z0 Features > UI Look
Setup.CurrentLook = function() return CurrentLook() end
Setup.ApplyLookNow = function(value)
    local result = { lines = {}, needReload = false, fromMenu = true }
    ApplyLook(value, result)
    local s = SetupTable()
    if s then s.look = value end
    return result
end
Setup.LOOKS = LOOKS

---------------------------------------------------------------------------
-- Step 2: the action buttons (Action Bars > Button Look)
---------------------------------------------------------------------------
local BUTTON_LOOKS = {
    { value = "classic", label = "Classic",
      desc = "The H3z0 button skin: icon in a dark frame with a light gloss." },
    { value = "modern", label = "Modern",
      desc = "Rounded tiles on a dark slot with a soft shadow. Goes with Modern and Modern v2." },
    { value = "box", label = "Box",
      desc = "Square tiles with a thin black frame and a line in your class colour. Goes with Modern v3 and v4." },
}
-- the buttons that go with each look, when no button card was clicked
local LOOK_BUTTONS = { classic = "classic", modern = "modern", v2 = "modern", v3 = "box", v4 = "box" }

local function ActionBarGlobal()
    local p = Profile()
    local ab = p and p.actionBars
    if type(ab) ~= "table" then return nil end
    ab.global = type(ab.global) == "table" and ab.global or {}
    return ab.global
end

local function CurrentButtons()
    local look = _G.H3z0UI_ActionButtonLook and _G.H3z0UI_ActionButtonLook()
    return look or "classic"
end

local function ApplyButtons(value, result)
    local g = ActionBarGlobal()
    if not g then return end
    g.buttonLook = value
    if value ~= "classic" then g.skinEnabled = true end
    if _G.H3z0UI_ApplyModernButtons then pcall(_G.H3z0UI_ApplyModernButtons) end
    if _G.H3z0UI_ApplyStreamerMode then pcall(_G.H3z0UI_ApplyStreamerMode) end
    for _, o in ipairs(BUTTON_LOOKS) do
        if o.value == value then result.lines[#result.lines + 1] = "Action buttons: " .. o.label end
    end
end

---------------------------------------------------------------------------
-- Step 2: the font (used by everything: frames, bars, chat, tooltips, nameplates, options)
---------------------------------------------------------------------------
local FONT_CHOICES = {
    { name = "Poppins SemiBold", label = "Poppins SemiBold", desc = "Clean and round - the H3z0 UI default." },
    { name = "Poppins Bold", label = "Poppins Bold", desc = "Heavier, easy to read on busy screens." },
    { name = "Poppins Medium", label = "Poppins Medium", desc = "A lighter Poppins." },
    { name = "Expressway", label = "Expressway", desc = "Narrow and sharp, fits more text." },
    { name = "H3z0UI", label = "H3z0 Classic", desc = "The font H3z0 UI used before." },
    { name = "Friz Quadrata TT", label = "Game Font", desc = "World of Warcraft's own font." },
}

local function FontFile(name)
    local LSM = LibStub and LibStub("LibSharedMedia-3.0", true)
    return (LSM and LSM:Fetch("font", name, true)) or FONT
end

local function CurrentFont()
    local p = Profile()
    return (p and p.general and p.general.font) or "Poppins SemiBold"
end

local function ApplyFont(name, result)
    local core = Core()
    if core and core.SetAllFonts then pcall(core.SetAllFonts, core, name) end
    if core and core.ApplyGlobalFont then pcall(core.ApplyGlobalFont, core) end
    if _G.H3z0UI_RefreshPlates then pcall(_G.H3z0UI_RefreshPlates) end
    for _, o in ipairs(FONT_CHOICES) do
        if o.name == name then result.lines[#result.lines + 1] = "Font: " .. o.label end
    end
    result.needReload = true
end

---------------------------------------------------------------------------
-- State (what the wizard currently shows) and Apply
---------------------------------------------------------------------------
local state = {}

local function LoadState()
    local s = SetupTable() or {}
    local hh = HH()
    local p = Profile()
    local hc = p and p.handheld or {}

    local device = s.device
    if not device then
        if hc.enabled then device = "handheld"
        elseif hc.pcController then device = "pccontroller"
        elseif hh and hh.IsSmallScreen and hh.IsSmallScreen() then device = "handheld"
        else device = "pc" end
    end
    state.device = device
    state.look = CurrentLook()
    state.lookPicked = false
    state.buttons = CurrentButtons()
    state.buttonsPicked = false
    state.font = CurrentFont()
    state.fontPicked = false
    state.scale = s.scale or "compact"
    state.nameplates = s.nameplates or "none"
    local npdb = ns.H3zPlates and ns.H3zPlates.GetSettings and ns.H3zPlates.GetSettings()
    if npdb and npdb.enabled then state.nameplates = "h3z0" end
    state.features = {}
    for _, f in ipairs(FEATURES) do
        state.features[f.id] = f.get() and true or false
    end
    state.extras = {}
    for _, e in ipairs(EXTRAS) do
        state.extras[e.id] = e.get() and true or false
    end
    state.profile = "keep"
    state.profileString = ""
    state.uiScale = "keep"
    state.editLayout = "keep"
end

---------------------------------------------------------------------------
-- Start from (profile), UI scale and frame layout: done before / after the
-- other choices when the wizard is applied
---------------------------------------------------------------------------
local FRESH_PROFILE = "H3z0 UI"

local function CurrentScale()
    return (UIParent and UIParent.GetScale and UIParent:GetScale()) or 1
end

local function RecommendedScale()
    local c = Core()
    if c and c.GetSmartDefaultScale then
        local ok, v = pcall(c.GetSmartDefaultScale, c)
        if ok and type(v) == "number" then return v end
    end
    return 1
end

local function ApplyStartFrom(result)
    local c = Core()
    local db = c and c.db
    if not db then return end
    if state.profile == "fresh" then
        local ok, err = pcall(function()
            if db:GetCurrentProfile() == FRESH_PROFILE then
                db:ResetProfile()
            else
                local exists = false
                for _, name in ipairs(db:GetProfiles() or {}) do
                    if name == FRESH_PROFILE then exists = true end
                end
                db:SetProfile(FRESH_PROFILE)
                if exists then db:ResetProfile() end
            end
        end)
        result.lines[#result.lines + 1] = ok and ("Profile: fresh H3z0 UI defaults (\"" .. FRESH_PROFILE .. "\")")
            or ("Profile: could not switch to fresh defaults" .. (err and (" - " .. tostring(err)) or ""))
        result.needReload = true
    elseif state.profile == "import" then
        local str = (state.profileString or ""):gsub("^%s+", ""):gsub("%s+$", "")
        if str == "" then
            result.lines[#result.lines + 1] = "Profile: nothing pasted, current settings kept"
            return
        end
        local ok, imported, msg = pcall(c.ImportProfileFromString, c, str, "Imported")
        if ok and imported then
            result.lines[#result.lines + 1] = "Profile: imported from the pasted string"
            result.needReload = true
        else
            result.lines[#result.lines + 1] = "Profile: import failed" .. ((ok and msg) and (" - " .. tostring(msg)) or "")
        end
    end
end

-- screen size presets: the UI scale that reads well on each
local SCREEN_PRESETS = {
    p1080 = { scale = 0.71, label = "1080p (Full HD)" },
    p1440 = { scale = 0.64, label = "1440p (2K / QHD)" },
    p1440plus = { scale = 0.57, label = "1440p+ (Ultrawide / 4K)" },
}

local function ScaleForChoice(choice)
    if choice == "recommended" then return RecommendedScale() end
    local preset = SCREEN_PRESETS[choice]
    return preset and preset.scale or nil
end

local function ApplyUIScale(result)
    local v = ScaleForChoice(state.uiScale)
    if not v then return end
    local c = Core()
    local p = Profile()
    if not (c and p) then return end
    p.general = p.general or {}
    p.general.uiScale = v
    if c.ApplyUIScale then pcall(c.ApplyUIScale, c) end
    local preset = SCREEN_PRESETS[state.uiScale]
    result.lines[#result.lines + 1] = string.format("UI scale: %.2f (%s)", v,
        preset and preset.label or "matches your screen")
end

local function ApplyEditLayout(result)
    if state.editLayout ~= "h3z0" then return end
    local ui = _G.H3z0UI
    if ui and ui.EnsureOptionsLoaded then pcall(ui.EnsureOptionsLoaded, ui) end
    local W = ns.H3z0UI_SetupWizard
    local fn = W and W._ApplyEditModeBaseLayout
    if type(fn) ~= "function" then
        result.lines[#result.lines + 1] = "Frame layout: could not load the H3z0 UI Edit Mode layout"
        return
    end
    local ok, done, err = pcall(fn)
    if ok and done then
        result.lines[#result.lines + 1] = "Frame layout: H3z0 UI Edit Mode layout applied"
    else
        result.lines[#result.lines + 1] = "Frame layout: not applied" .. (err and (" - " .. tostring(err)) or "")
    end
end

--- Apply the chosen options. Returns { lines = {...}, needReload = bool }.
local ApplyChoices
function Setup.Apply()
    local pre = { lines = {}, needReload = false }
    pcall(ApplyStartFrom, pre)
    if state.profile == "fresh" then
        -- the full H3z0 UI setup as it is, with its Edit Mode layout; nothing else changed
        state.editLayout = "h3z0"
        pcall(ApplyEditLayout, pre)
        local s = SetupTable()
        if s then s.completed = true; s.skipped = nil end
        local c = Core()
        local g = c and c.db and c.db.global
        if g then
            g.setupWizard = g.setupWizard or {}
            g.setupWizard.completedAt = g.setupWizard.completedAt or time()
        end
        pre.needReload = true
        return pre
    end
    local result = ApplyChoices()
    for i = #pre.lines, 1, -1 do table.insert(result.lines, 1, pre.lines[i]) end
    if pre.needReload then result.needReload = true end
    pcall(ApplyUIScale, result)
    pcall(ApplyEditLayout, result)
    return result
end

ApplyChoices = function()
    local p = Profile()
    local result = { lines = {}, needReload = false }
    if not p then return result end
    local hh = HH()

    -- 0. Look (only when a card was clicked, so running the wizard again keeps your tweaks)
    if state.lookPicked then ApplyLook(state.look, result) end
    if state.buttonsPicked then
        ApplyButtons(state.buttons, result)
    elseif state.lookPicked and LOOK_BUTTONS[state.look] then
        ApplyButtons(LOOK_BUTTONS[state.look], result)
    end
    if state.fontPicked then ApplyFont(state.font, result) end

    -- 1. Device
    p.handheld = p.handheld or {}
    local hc = p.handheld
    hc.autoApplied = true
    hc.setupPrompted = true
    if state.device == "handheld" then
        hc.keepBarsVisible = true
        hc.fitOptionsWindow = true
        hc.uiScale = ScaleFor(state.scale)
        if hh and hh.SetEnabled then hh.SetEnabled(true, true) end
        result.needReload = true
        result.lines[#result.lines + 1] = string.format("Steam Deck / Handheld layout ON (UI scale %.2f)", hc.uiScale)
    else
        hc.autoDetect = false
        -- PC or PC + Controller: set the addon choice first, Handheld Mode off uses it
        hc.pcController = (state.device == "pccontroller")
        if hh and hh.SetEnabled then hh.SetEnabled(false, true) end
        if hh and hh.SetPCController then hh.SetPCController(hc.pcController, true) end
        result.needReload = true
        result.lines[#result.lines + 1] = hc.pcController
            and "PC layout with a controller (ConsolePort on, Crosshair Z off)"
            or "PC layout (Handheld Mode OFF)"
    end

    -- the H3z0 UI layout: every H3z0 UI frame goes to its place in the H3z0 UI default setup, whatever
    -- else was chosen (a pasted profile keeps its own positions, and so does the Handheld layout)
    local forever = ns.Client and ns.Client.isForever
    if (state.editLayout == "h3z0" or forever) and state.device ~= "handheld" and state.profile ~= "import" then
        local LSets = ns.LayoutSets
        if LSets and LSets.ApplyDefaults and LSets.ApplyDefaults() then
            if LSets.Save then LSets.Save("pc") end
            result.needReload = true
            result.lines[#result.lines + 1] = "Frame positions: H3z0 UI default places"
        end
    end

    -- 3. Features (done before the unit-frame layout re-run so the preset sees the final state)
    local changed = {}
    for _, f in ipairs(FEATURES) do
        local want = state.features[f.id] and true or false
        local have = f.get() and true or false
        if want ~= have then
            f.set(want)
            changed[#changed + 1] = (want and "+ " or "- ") .. f.label
            result.needReload = true
        end
    end
    if #changed > 0 then
        result.lines[#result.lines + 1] = "Features changed: " .. table.concat(changed, ", ")
    else
        result.lines[#result.lines + 1] = "Features: no change"
    end

    -- 4. Extras
    local extrasChanged = {}
    for _, e in ipairs(EXTRAS) do
        local want = state.extras and state.extras[e.id] and true or false
        local have = e.get() and true or false
        if want ~= have then
            e.set(want)
            extrasChanged[#extrasChanged + 1] = (want and "+ " or "- ") .. e.label
            result.needReload = true
        end
    end
    if #extrasChanged > 0 then
        result.lines[#result.lines + 1] = "Extras changed: " .. table.concat(extrasChanged, ", ")
    end

    -- 2. Nameplates (the strings themselves are imported from the Done page / Nameplates tab)
    local np
    for _, o in ipairs(NAMEPLATES) do if o.value == state.nameplates then np = o end end
    local npdb = ns.H3zPlates and ns.H3zPlates.GetSettings and ns.H3zPlates.GetSettings()
    if npdb then
        local want = (state.nameplates == "h3z0")
        if npdb.enabled ~= want then
            npdb.enabled = want
            if _G.H3z0UI_RefreshPlates then pcall(_G.H3z0UI_RefreshPlates) end
        end
    end
    if np and np.value == "h3z0" then
        result.lines[#result.lines + 1] = "Nameplates: H3z0 Nameplates (built in)"
    elseif np and np.value ~= "none" then
        result.lines[#result.lines + 1] = "Nameplates: " .. np.label .. (IsLoaded(np.addon) and "" or "  (addon not installed yet)")
    else
        result.lines[#result.lines + 1] = "Nameplates: Blizzard default"
    end

    -- Remember
    local s = SetupTable()
    s.completed = true
    s.device = state.device
    s.scale = state.scale
    s.nameplates = state.nameplates
    s.look = state.look
    s.font = state.font
    s.version = WIZARD_VERSION
    local g = Global()
    if g then
        g.setupShown = true
        -- the first-run wizard of the new base counts as done too
        g.setupWizard = g.setupWizard or {}
        g.setupWizard.completedAt = time()
    end

    return result
end

---------------------------------------------------------------------------
-- Skip: keep the addon's pre-wizard behaviour (switch Handheld Mode on once on a small screen)
---------------------------------------------------------------------------
function Setup.Skip()
    local p = Profile()
    local hh = HH()
    if p then
        p.handheld = p.handheld or {}
        local hc = p.handheld
        local wasApplied = hc.autoApplied
        hc.autoApplied = true
        hc.setupPrompted = true
        if not wasApplied and hc.autoDetect ~= false and hh and hh.IsSmallScreen and hh.IsSmallScreen() and not hc.enabled then
            hh.SetEnabled(true)
        end
        local s = SetupTable()
        s.completed = true
        s.skipped = true
        s.version = WIZARD_VERSION
    end
    -- first install: the H3z0 UI Edit Mode layout goes with the H3z0 UI settings
    if ns._freshInstall and ns.Client and ns.Client.isForever then
        local LSets = ns.LayoutSets
        if LSets and LSets.ApplyDefaults and LSets.ApplyDefaults() and LSets.Save then LSets.Save("pc") end
    elseif ns._freshInstall and ns.HasH3z0DefaultProfile and ns.HasH3z0DefaultProfile() then
        state.editLayout = "h3z0"
        pcall(ApplyEditLayout, { lines = {} })
        local LSets = ns.LayoutSets
        if LSets and LSets.ApplyDefaults and LSets.ApplyDefaults() and LSets.Save then LSets.Save("pc") end
    end
    local g = Global()
    if g then
        g.setupShown = true
        g.setupWizard = g.setupWizard or {}
        g.setupWizard.completedAt = g.setupWizard.completedAt or time()
    end
end

---------------------------------------------------------------------------
-- Auto show (called from handheld.lua's login check)
---------------------------------------------------------------------------
function Setup.ShouldAutoShow()
    local g = Global()
    if not g then return false end
    if g.setupShown == true then return false end
    if g.firstRunProfile == "skipped" then return false end   -- existing install: never interrupt
    return true
end

---------------------------------------------------------------------------
-- UI building blocks
---------------------------------------------------------------------------
local function MakeButton(parent, text, w, h, primary, ar, ag, ab, onClick)
    local b = CreateFrame("Button", nil, parent, "BackdropTemplate")
    b:SetSize(w, h or 30)
    b:SetBackdrop({ bgFile = WHITE, edgeFile = WHITE, edgeSize = 1 })
    local label = b:CreateFontString(nil, "OVERLAY")
    label:SetFont(FONT, 12, "")
    label:SetPoint("CENTER", 0, 0)
    label:SetText(text)
    b.label = label
    local function Idle()
        if b.disabled then
            b:SetBackdropColor(0.06, 0.08, 0.12, 1)
            b:SetBackdropBorderColor(0.15, 0.18, 0.22, 1)
            label:SetTextColor(0.35, 0.38, 0.42, 1)
        elseif primary then
            b:SetBackdropColor(ar, ag, ab, 0.9)
            b:SetBackdropBorderColor(ar, ag, ab, 1)
            label:SetTextColor(0.04, 0.06, 0.1, 1)
        else
            b:SetBackdropColor(0.08, 0.11, 0.17, 1)
            b:SetBackdropBorderColor(0.25, 0.3, 0.35, 1)
            label:SetTextColor(0.8, 0.84, 0.88, 1)
        end
    end
    b.Idle = Idle
    Idle()
    b:SetScript("OnEnter", function()
        if b.disabled then return end
        if primary then
            b:SetBackdropColor(math.min(1, ar + 0.15), math.min(1, ag + 0.15), math.min(1, ab + 0.15), 1)
        else
            b:SetBackdropBorderColor(ar, ag, ab, 1)
            label:SetTextColor(1, 1, 1, 1)
        end
    end)
    b:SetScript("OnLeave", Idle)
    b:SetScript("OnClick", function(self)
        if self.disabled then return end
        onClick(self)
    end)
    function b:SetDisabledLook(disabled)
        self.disabled = disabled and true or false
        Idle()
    end
    return b
end

local function MakeText(parent, size, r, g, b, outline)
    local fs = parent:CreateFontString(nil, "OVERLAY")
    fs:SetFont(FONT, size, outline or "")
    fs:SetTextColor(r, g, b, 1)
    fs:SetJustifyH("LEFT")
    return fs
end

--- A selectable card (radio style). Returns the button; call btn:SetSelected(bool).
local function MakeCard(parent, w, h, title, desc, ar, ag, ab, onClick, descRight)
    local b = CreateFrame("Button", nil, parent, "BackdropTemplate")
    b:SetSize(w, h)
    b:SetBackdrop({ bgFile = WHITE, edgeFile = WHITE, edgeSize = 1 })

    local dot = CreateFrame("Frame", nil, b, "BackdropTemplate")
    dot:SetSize(14, 14)
    dot:SetPoint("LEFT", 12, 0)
    dot:SetBackdrop({ bgFile = WHITE, edgeFile = WHITE, edgeSize = 1 })
    local dotFill = dot:CreateTexture(nil, "OVERLAY")
    dotFill:SetPoint("TOPLEFT", 3, -3)
    dotFill:SetPoint("BOTTOMRIGHT", -3, 3)
    dotFill:SetColorTexture(ar, ag, ab, 1)

    b.title = MakeText(b, 13, 0.92, 0.94, 0.97, "")
    b.title:SetPoint("TOPLEFT", 36, -10)
    b.title:SetText(title)
    b.desc = MakeText(b, 10, 0.6, 0.65, 0.7)
    b.desc:SetPoint("TOPLEFT", b.title, "BOTTOMLEFT", 0, -4)
    b.desc:SetPoint("RIGHT", b, "RIGHT", -(descRight or 110), 0)
    b.desc:SetText(desc or "")
    b.status = MakeText(b, 10, 0.6, 0.65, 0.7)
    b.status:SetPoint("RIGHT", -12, 0)
    b.status:SetJustifyH("RIGHT")

    function b:SetSelected(sel)
        self.selected = sel and true or false
        if sel then
            self:SetBackdropColor(ar * 0.16 + 0.05, ag * 0.16 + 0.07, ab * 0.16 + 0.1, 1)
            self:SetBackdropBorderColor(ar, ag, ab, 1)
            dot:SetBackdropColor(0.03, 0.045, 0.08, 1)
            dot:SetBackdropBorderColor(ar, ag, ab, 1)
            dotFill:Show()
        else
            self:SetBackdropColor(0.08, 0.11, 0.17, 1)
            self:SetBackdropBorderColor(0.2, 0.25, 0.3, 1)
            dot:SetBackdropColor(0.03, 0.045, 0.08, 1)
            dot:SetBackdropBorderColor(0.35, 0.4, 0.45, 1)
            dotFill:Hide()
        end
    end
    b:SetScript("OnEnter", function(self)
        if not self.selected then self:SetBackdropBorderColor(ar, ag, ab, 0.6) end
    end)
    b:SetScript("OnLeave", function(self) self:SetSelected(self.selected) end)
    b:SetScript("OnClick", onClick)
    b:SetSelected(false)
    return b
end

--- A checkbox row (square toggle + label + description).
local function MakeToggle(parent, w, label, desc, ar, ag, ab, onChange)
    local row = CreateFrame("Button", nil, parent)
    row:SetSize(w, 30)

    local box = CreateFrame("Frame", nil, row, "BackdropTemplate")
    box:SetSize(16, 16)
    box:SetPoint("LEFT", 2, 0)
    box:SetBackdrop({ bgFile = WHITE, edgeFile = WHITE, edgeSize = 1 })
    local fill = box:CreateTexture(nil, "OVERLAY")
    fill:SetPoint("TOPLEFT", 3, -3)
    fill:SetPoint("BOTTOMRIGHT", -3, 3)
    fill:SetColorTexture(ar, ag, ab, 1)

    local title = MakeText(row, 12, 0.92, 0.94, 0.97)
    title:SetPoint("LEFT", box, "RIGHT", 10, 0)
    title:SetWidth(150)
    title:SetText(label)
    local d = MakeText(row, 10, 0.6, 0.65, 0.7)
    d:SetPoint("LEFT", title, "RIGHT", 8, 0)
    d:SetPoint("RIGHT", row, "RIGHT", 0, 0)
    d:SetText(desc or "")

    function row:SetChecked(on)
        self.checked = on and true or false
        box:SetBackdropColor(0.03, 0.045, 0.08, 1)
        if on then
            box:SetBackdropBorderColor(ar, ag, ab, 1)
            fill:Show()
        else
            box:SetBackdropBorderColor(0.35, 0.4, 0.45, 1)
            fill:Hide()
        end
    end
    row:SetScript("OnClick", function(self)
        self:SetChecked(not self.checked)
        onChange(self.checked)
    end)
    row:SetChecked(false)
    return row
end

--- A tall card with a drawn preview of a look (unit frame + skinned window).
local CIRCLE_MASK = "Interface\\CHARACTERFRAME\\TempPortraitAlphaMask"
local ROUND_END_R = "Interface\\AddOns\\H3z0UI\\assets\\h3z_roundend_r"
local BAR_TEX = "Interface\\AddOns\\H3z0UI\\assets\\H3z0UI_v2"

local function PlayerColor()
    local _, class = UnitClass("player")
    local c = class and RAID_CLASS_COLORS and RAID_CLASS_COLORS[class]
    if c then return c.r, c.g, c.b end
    return 0.2, 0.8, 0.4
end

-- Modern v4: the cut-corner slab with the portrait in the same shape
local DrawSlabMock
local HUB = "Interface\\AddOns\\H3z0UI\\assets\\hub\\"
local function CutMasks(owner, around, c)
    local out = {}
    if not owner.CreateMaskTexture then return out end
    for _, k in ipairs({ "TL", "BR" }) do
        local m = owner:CreateMaskTexture()
        m:SetTexture(HUB .. "PlateCut" .. k, "CLAMPTOWHITE", "CLAMPTOWHITE")
        m:SetSize(c, c)
        m:SetPoint(k == "TL" and "TOPLEFT" or "BOTTOMRIGHT", around, k == "TL" and "TOPLEFT" or "BOTTOMRIGHT", 0, 0)
        out[#out + 1] = m
    end
    return out
end
local function Masked(tex, masks)
    for _, m in ipairs(masks) do pcall(tex.AddMaskTexture, tex, m) end
end

DrawSlabMock = function(uf, W, cr, cg, cb)
    local P, H = 34, 30
    local pf = CreateFrame("Frame", nil, uf)
    pf:SetSize(P, P)
    pf:SetPoint("BOTTOMLEFT", uf, "BOTTOMLEFT", 0, 10)
    local edge = pf:CreateTexture(nil, "BACKGROUND")
    edge:SetAllPoints()
    edge:SetColorTexture(cr, cg, cb, 1)
    Masked(edge, CutMasks(pf, pf, 7))
    local pic = pf:CreateTexture(nil, "ARTWORK")
    pic:SetPoint("TOPLEFT", 1, -1)
    pic:SetPoint("BOTTOMRIGHT", -1, 1)
    pcall(SetPortraitTexture, pic, "player", true)
    pic:SetTexCoord(0.12, 0.88, 0.12, 0.88)
    Masked(pic, CutMasks(pf, pic, 6))

    local slab = CreateFrame("Frame", nil, uf)
    slab:SetPoint("BOTTOMLEFT", pf, "BOTTOMRIGHT", 4, (P - H) / 2)
    slab:SetPoint("RIGHT", uf, "RIGHT", -2, 0)
    slab:SetHeight(H)
    local sw = W - 20 - P - 6
    local border = slab:CreateTexture(nil, "BACKGROUND", nil, -8)
    border:SetPoint("TOPLEFT", -1, 1)
    border:SetPoint("BOTTOMRIGHT", 1, -1)
    border:SetColorTexture(0, 0, 0, 1)
    local trough = slab:CreateTexture(nil, "BACKGROUND", nil, -6)
    trough:SetAllPoints()
    trough:SetColorTexture(0.063, 0.071, 0.087, 1)
    local hp = slab:CreateTexture(nil, "ARTWORK")
    hp:SetPoint("TOPLEFT")
    hp:SetSize(sw * 0.72, 20)
    hp:SetColorTexture(cr, cg, cb, 1)
    local pw = slab:CreateTexture(nil, "ARTWORK")
    pw:SetPoint("TOPLEFT", 0, -21)
    pw:SetSize(sw * 0.55, H - 21)
    pw:SetColorTexture(0.1, 0.35, 0.9, 1)
    Masked(border, CutMasks(slab, border, 8))
    local cuts = CutMasks(slab, slab, 7)
    for _, t in ipairs({ trough, hp, pw }) do Masked(t, cuts) end
    local name = slab:CreateFontString(nil, "OVERLAY")
    name:SetFont(HUB .. "Barlow-SemiBold.ttf", 11, "OUTLINE")
    name:SetPoint("BOTTOMLEFT", slab, "TOPLEFT", 2, 2)
    name:SetText(UnitName("player") or "Player")
    local lvl = slab:CreateFontString(nil, "OVERLAY")
    lvl:SetFont(HUB .. "Barlow-SemiBold.ttf", 10, "OUTLINE")
    lvl:SetPoint("BOTTOMRIGHT", slab, "TOPRIGHT", -2, 2)
    lvl:SetTextColor(0.59, 0.64, 0.72)
    lvl:SetText(UnitLevel("player") or "")
    local num = slab:CreateFontString(nil, "OVERLAY")
    num:SetFont(HUB .. "Barlow-SemiBold.ttf", 10, "OUTLINE")
    num:SetPoint("RIGHT", slab, "TOPRIGHT", -7, -10)
    num:SetText("72%")
end

local function DrawLookPreview(pv, look, ar, ag, ab)
    local Round = ns.Round
    local cr, cg, cb = PlayerColor()
    local modern = look ~= "classic"
    local W = pv:GetWidth()

    -- unit frame mock
    local uf = CreateFrame("Frame", nil, pv)
    uf:SetSize(W - 20, 64)
    uf:SetPoint("TOP", 0, -14)
    if look == "v4" then
        DrawSlabMock(uf, W, cr, cg, cb)
    else
    local barH = (look == "v3") and 14 or 22
    local pSize = (look == "v2" and 44) or (look == "v3" and 46) or 34
    local barLeft = (look == "v2") and (pSize / 2) or (look == "v3" and (pSize + 3)) or (pSize + 4)
    local bar = CreateFrame("Frame", nil, uf)
    bar:SetPoint("LEFT", uf, "LEFT", barLeft, 0)
    bar:SetPoint("RIGHT", uf, "RIGHT", 0, 0)
    bar:SetHeight(barH)
    local bg = bar:CreateTexture(nil, "BACKGROUND")
    bg:SetAllPoints()
    bg:SetColorTexture(0, 0, 0, 1)
    local fill = bar:CreateTexture(nil, "ARTWORK")
    fill:SetPoint("TOPLEFT", 1, -1)
    fill:SetPoint("BOTTOMLEFT", 1, 1)
    fill:SetWidth((W - 20 - barLeft) * 0.72)
    fill:SetTexture(modern and BAR_TEX or WHITE)
    fill:SetVertexColor(cr, cg, cb, 1)
    local miss = bar:CreateTexture(nil, "BORDER")
    miss:SetPoint("TOPLEFT", fill, "TOPRIGHT", 0, 0)
    miss:SetPoint("BOTTOMRIGHT", -1, 1)
    miss:SetColorTexture(0.12, 0.13, 0.15, 1)
    local name = bar:CreateFontString(nil, "OVERLAY")
    name:SetFont(FONT, 9, "OUTLINE")
    name:SetPoint("BOTTOMLEFT", bar, "TOPLEFT", (look == "v2") and (pSize / 2 + 2) or 2, 2)
    name:SetText(UnitName("player") or "Player")
    if modern then
        local sh = bar:CreateTexture(nil, "BACKGROUND", nil, -8)
        sh:SetPoint("TOPLEFT", -2, 1)
        sh:SetPoint("BOTTOMRIGHT", 2, -3)
        sh:SetColorTexture(0, 0, 0, 0.35)
        if look == "v2" then
            -- round outer end (the portrait covers the other end)
            local om = bar:CreateMaskTexture()
            om:SetTexture(ROUND_END_R, "CLAMP", "CLAMP")
            om:SetPoint("TOPRIGHT"); om:SetPoint("BOTTOMRIGHT"); om:SetWidth(barH / 2)
            local im = bar:CreateMaskTexture()
            im:SetTexture(ROUND_END_R, "CLAMP", "CLAMP")
            im:SetPoint("TOPRIGHT", -1, -1); im:SetPoint("BOTTOMRIGHT", -1, 1); im:SetWidth((barH - 2) / 2)
            for _, t in ipairs({ bg, sh }) do t:AddMaskTexture(om) end
            for _, t in ipairs({ fill, miss }) do t:AddMaskTexture(im) end
        elseif Round then
            local outer = Round.CornerMasks(bar, bar, 6, 0, "pvOuter")
            local inner = Round.CornerMasks(bar, bar, 6, 1, "pvInner")
            for _, t in ipairs({ bg, sh }) do Round.Mask(t, outer, true) end
            for _, t in ipairs({ fill, miss }) do Round.Mask(t, inner, true) end
        end
    else
        local pw = bar:CreateTexture(nil, "OVERLAY")
        pw:SetPoint("BOTTOMLEFT", 1, 1); pw:SetPoint("BOTTOMRIGHT", -1, 1); pw:SetHeight(4)
        pw:SetColorTexture(0.1, 0.35, 0.9, 1)
    end

    if look == "v3" then
        -- the execute line on the bar
        local ex = bar:CreateTexture(nil, "OVERLAY")
        ex:SetSize(2, barH)
        ex:SetColorTexture(1, 1, 1, 0.9)
        ex:SetPoint("LEFT", bar, "LEFT", (W - 20 - barLeft) * 0.2, 0)
    end

    -- portrait
    local pf = CreateFrame("Frame", nil, uf)
    pf:SetSize(pSize, pSize)
    pf:SetPoint("LEFT", uf, "LEFT", 0, 0)
    pf:SetFrameLevel(bar:GetFrameLevel() + 3)
    local ring = pf:CreateTexture(nil, "BACKGROUND")
    ring:SetAllPoints()
    local pic = pf:CreateTexture(nil, "ARTWORK")
    pic:SetPoint("TOPLEFT", 2, -2)
    pic:SetPoint("BOTTOMRIGHT", -2, 2)
    pcall(SetPortraitTexture, pic, "player")
    if modern then
        ring:SetTexture(WHITE)
        ring:SetVertexColor(cr, cg, cb, 1)
        local rm = pf:CreateMaskTexture()
        rm:SetTexture(CIRCLE_MASK, "CLAMPTOBLACKADDITIVE", "CLAMPTOBLACKADDITIVE")
        rm:SetAllPoints(ring)
        ring:AddMaskTexture(rm)
        local pm = pf:CreateMaskTexture()
        pm:SetTexture(CIRCLE_MASK, "CLAMPTOBLACKADDITIVE", "CLAMPTOBLACKADDITIVE")
        pm:SetAllPoints(pic)
        pic:AddMaskTexture(pm)
        local glow = pf:CreateTexture(nil, "BACKGROUND", nil, -8)
        glow:SetPoint("TOPLEFT", -5, 5); glow:SetPoint("BOTTOMRIGHT", 5, -5)
        glow:SetTexture(WHITE)
        glow:SetVertexColor(cr, cg, cb, 0.18)
        local gm = pf:CreateMaskTexture()
        gm:SetTexture(CIRCLE_MASK, "CLAMPTOBLACKADDITIVE", "CLAMPTOBLACKADDITIVE")
        gm:SetAllPoints(glow)
        glow:AddMaskTexture(gm)
    else
        ring:SetColorTexture(0, 0, 0, 1)
        pic:SetTexCoord(0.12, 0.88, 0.12, 0.88)
    end
    if look == "v3" then
        -- the elite badge on the portrait corner
        local bd = pf:CreateTexture(nil, "OVERLAY", nil, 7)
        bd:SetSize(14, 14)
        bd:SetPoint("TOPRIGHT", pf, "TOPRIGHT", 4, 4)
        if not (bd.SetAtlas and pcall(bd.SetAtlas, bd, "nameplates-icon-elite-gold")) then
            bd:SetColorTexture(1, 0.82, 0, 1)
        end
    end

    end

    -- window mock (damage meter)
    local wy = -92
    local win
    if modern and Round then
        win = Round.Panel(pv, 8)
        win:SetFillColor(0.035, 0.04, 0.055, 0.92)
        win:SetBorderColor(1, 1, 1, 0.08)
    else
        win = CreateFrame("Frame", nil, pv)
        local wb = win:CreateTexture(nil, "BACKGROUND")
        wb:SetAllPoints()
        wb:SetColorTexture(0.1, 0.1, 0.1, 0.85)
    end
    win:SetPoint("TOPLEFT", pv, "TOPLEFT", 10, wy)
    win:SetPoint("TOPRIGHT", pv, "TOPRIGHT", -10, wy)
    win:SetHeight(84)
    local title = win:CreateFontString(nil, "OVERLAY")
    title:SetFont(FONT, 9, modern and "" or "OUTLINE")
    title:SetPoint("TOPLEFT", 7, -6)
    title:SetText("Damage Done")
    title:SetTextColor(modern and 0.92 or 1, modern and 0.94 or 0.82, modern and 0.97 or 0, 1)
    if modern then
        local hd = win:CreateTexture(nil, "BACKGROUND", nil, 3)
        hd:SetPoint("TOPLEFT"); hd:SetPoint("TOPRIGHT"); hd:SetHeight(20)
        hd:SetColorTexture(1, 1, 1, 0.05)
        if Round then Round.Mask(hd, Round.CornerMasks(win, win, 8, 0, "pvHead"), true) end
        local ln = win:CreateTexture(nil, "BORDER", nil, 3)
        ln:SetPoint("TOPLEFT", 1, -20); ln:SetPoint("TOPRIGHT", -1, -20); ln:SetHeight(1)
        ln:SetColorTexture(ar, ag, ab, 0.9)
    end
    local rows = {
        { 1, cr, cg, cb }, { 0.78, 0.96, 0.55, 0.73 }, { 0.6, 0.25, 0.78, 0.92 }, { 0.42, 1, 0.49, 0.04 },
    }
    for i, r in ipairs(rows) do
        local t = win:CreateTexture(nil, "ARTWORK")
        t:SetPoint("TOPLEFT", win, "TOPLEFT", 5, -22 - (i - 1) * 15)
        t:SetSize((W - 30) * r[1], modern and 12 or 13)
        t:SetTexture(modern and BAR_TEX or "Interface\\TargetingFrame\\UI-StatusBar")
        t:SetVertexColor(r[2], r[3], r[4], modern and 0.9 or 1)
    end
end

local function MakeFontCard(parent, w, h, o, ar, ag, ab, onClick)
    local b = CreateFrame("Button", nil, parent, "BackdropTemplate")
    b:SetSize(w, h)
    b:SetBackdrop({ bgFile = WHITE, edgeFile = WHITE, edgeSize = 1 })
    local file = FontFile(o.name)
    local title = b:CreateFontString(nil, "OVERLAY")
    title:SetFont(file, 15, "")
    title:SetTextColor(0.95, 0.96, 0.98, 1)
    title:SetPoint("TOPLEFT", 12, -10)
    title:SetText(o.label)
    local sample = b:CreateFontString(nil, "OVERLAY")
    sample:SetFont(file, 12, "OUTLINE")
    sample:SetPoint("TOPLEFT", title, "BOTTOMLEFT", 0, -6)
    local name = UnitName("player") or "Player"
    sample:SetText("|cffffd10090|r | " .. name .. "    872K   100%")
    local d = MakeText(b, 10, 0.6, 0.65, 0.7)
    d:SetPoint("TOPLEFT", sample, "BOTTOMLEFT", 0, -6)
    d:SetPoint("RIGHT", b, "RIGHT", -10, 0)
    d:SetText(o.desc)
    local tick = MakeText(b, 10, ar, ag, ab)
    tick:SetPoint("TOPRIGHT", -10, -12)
    function b:SetSelected(sel)
        self.selected = sel and true or false
        if sel then
            self:SetBackdropColor(ar * 0.16 + 0.05, ag * 0.16 + 0.07, ab * 0.16 + 0.1, 1)
            self:SetBackdropBorderColor(ar, ag, ab, 1)
            tick:SetText("SELECTED")
        else
            self:SetBackdropColor(0.08, 0.11, 0.17, 1)
            self:SetBackdropBorderColor(0.2, 0.25, 0.3, 1)
            tick:SetText("")
        end
    end
    b:SetScript("OnEnter", function(self)
        if not self.selected then self:SetBackdropBorderColor(ar, ag, ab, 0.6) end
    end)
    b:SetScript("OnLeave", function(self) self:SetSelected(self.selected) end)
    b:SetScript("OnClick", onClick)
    b:SetSelected(false)
    return b
end

-- A card with a row of drawn action buttons in one Button Look
local SAMPLE_ICONS = {
    "Interface\\Icons\\INV_Sword_04", "Interface\\Icons\\Spell_Nature_Lightning",
    "Interface\\Icons\\Spell_Holy_FlashHeal", "Interface\\Icons\\Ability_Warrior_Charge",
}
local function DrawButtonsPreview(pv, look)
    local cr, cg, cb = PlayerColor()
    local S, GAP = 32, 4
    local total = #SAMPLE_ICONS * S + (#SAMPLE_ICONS - 1) * GAP
    local x0 = (pv:GetWidth() - total) / 2
    for i, path in ipairs(SAMPLE_ICONS) do
        local b = CreateFrame("Frame", nil, pv)
        b:SetSize(S, S)
        b:SetPoint("TOPLEFT", pv, "TOPLEFT", x0 + (i - 1) * (S + GAP), -24)
        local icon = b:CreateTexture(nil, "ARTWORK")
        icon:SetTexture(path)
        icon:SetTexCoord(0.08, 0.92, 0.08, 0.92)
        if look == "classic" then
            local bg = b:CreateTexture(nil, "BACKGROUND")
            bg:SetAllPoints(); bg:SetColorTexture(0, 0, 0, 1)
            icon:SetAllPoints(b)
            local n = b:CreateTexture(nil, "OVERLAY", nil, 1)
            n:SetAllPoints(b)
            n:SetTexture("Interface\\AddOns\\H3z0UI\\assets\\iconskin\\Normal")
            n:SetVertexColor(0, 0, 0, 1)
            local gl = b:CreateTexture(nil, "OVERLAY", nil, 2)
            gl:SetAllPoints(b)
            gl:SetTexture("Interface\\AddOns\\H3z0UI\\assets\\iconskin\\Gloss")
            gl:SetBlendMode("ADD")
            gl:SetVertexColor(1, 1, 1, 0.3)
        else
            local Round = ns.Round
            local box = look == "box"
            for k, a in ipairs({ 0.32, 0.14, 0.05 }) do
                local t = b:CreateTexture(nil, "BACKGROUND", nil, -8)
                t:SetColorTexture(0, 0, 0, a)
                t:SetPoint("TOPLEFT", -k, k - 1); t:SetPoint("BOTTOMRIGHT", k, -k - 1)
                if not box and Round and Round.Mask and Round.SquareMask then
                    pcall(function() Round.Mask(t, Round.SquareMask(b, t, 0, "h3zWzSh" .. k), true) end)
                end
            end
            local edge = b:CreateTexture(nil, "BORDER")
            edge:SetAllPoints()
            local sb = (Round and Round.SLATE_BORDER) or { 0.2, 0.22, 0.26 }
            if box then edge:SetColorTexture(0, 0, 0, 1) else edge:SetColorTexture(sb[1], sb[2], sb[3], 1) end
            icon:SetPoint("TOPLEFT", 1, -1); icon:SetPoint("BOTTOMRIGHT", -1, 1)
            if not box and Round and Round.Mask and Round.SquareMask then
                pcall(function()
                    Round.Mask(edge, Round.SquareMask(b, b, 0, "h3zWzO"), true)
                    Round.Mask(icon, Round.SquareMask(b, b, 1, "h3zWzI"), true)
                end)
            end
            if box then
                local a = b:CreateTexture(nil, "OVERLAY")
                a:SetTexture(WHITE)
                a:SetPoint("BOTTOMLEFT", icon, "BOTTOMLEFT"); a:SetPoint("BOTTOMRIGHT", icon, "BOTTOMRIGHT")
                a:SetHeight(2)
                local ok = CreateColor and pcall(a.SetGradient, a, "HORIZONTAL", CreateColor(cr, cg, cb, 0.95), CreateColor(cr, cg, cb, 0.25))
                if not ok then a:SetVertexColor(cr, cg, cb, 0.85) end
            end
        end
        local key = b:CreateFontString(nil, "OVERLAY")
        key:SetFont(FONT, 9, "OUTLINE")
        key:SetPoint("TOPRIGHT", -2, -2)
        key:SetText(tostring(i))
    end
end

local function MakeButtonsCard(parent, w, h, o, ar, ag, ab, onClick)
    local b = CreateFrame("Button", nil, parent, "BackdropTemplate")
    b:SetSize(w, h)
    b:SetBackdrop({ bgFile = WHITE, edgeFile = WHITE, edgeSize = 1 })
    local pv = CreateFrame("Frame", nil, b)
    pv:SetPoint("TOPLEFT", 1, -1)
    pv:SetSize(w - 2, 80)
    local pbg = pv:CreateTexture(nil, "BACKGROUND", nil, -8)
    pbg:SetAllPoints()
    pbg:SetColorTexture(0.025, 0.03, 0.045, 1)
    pcall(DrawButtonsPreview, pv, o.value)
    b.title = MakeText(b, 14, 0.92, 0.94, 0.97, "")
    b.title:SetPoint("TOPLEFT", pv, "BOTTOMLEFT", 10, -10)
    b.title:SetText(o.label)
    b.desc = MakeText(b, 10, 0.6, 0.65, 0.7)
    b.desc:SetPoint("TOPLEFT", b.title, "BOTTOMLEFT", 0, -5)
    b.desc:SetPoint("RIGHT", b, "RIGHT", -10, 0)
    b.desc:SetText(o.desc)
    b.desc:SetWordWrap(true)
    local tick = MakeText(b, 10, ar, ag, ab)
    tick:SetPoint("BOTTOMRIGHT", -10, 8)
    tick:SetJustifyH("RIGHT")
    function b:SetSelected(sel)
        self.selected = sel and true or false
        if sel then
            self:SetBackdropColor(ar * 0.16 + 0.05, ag * 0.16 + 0.07, ab * 0.16 + 0.1, 1)
            self:SetBackdropBorderColor(ar, ag, ab, 1)
            tick:SetText("SELECTED")
        else
            self:SetBackdropColor(0.08, 0.11, 0.17, 1)
            self:SetBackdropBorderColor(0.2, 0.25, 0.3, 1)
            tick:SetText("")
        end
    end
    b:SetScript("OnEnter", function(self)
        if not self.selected then self:SetBackdropBorderColor(ar, ag, ab, 0.6) end
    end)
    b:SetScript("OnLeave", function(self) self:SetSelected(self.selected) end)
    b:SetScript("OnClick", onClick)
    b:SetSelected(false)
    return b
end

local function MakeLookCard(parent, w, h, o, ar, ag, ab, onClick)
    local b = CreateFrame("Button", nil, parent, "BackdropTemplate")
    b:SetSize(w, h)
    b:SetBackdrop({ bgFile = WHITE, edgeFile = WHITE, edgeSize = 1 })
    local pv = CreateFrame("Frame", nil, b)
    pv:SetPoint("TOPLEFT", 1, -1)
    local pbg = pv:CreateTexture(nil, "BACKGROUND", nil, -8)
    pbg:SetAllPoints()
    pbg:SetColorTexture(0.025, 0.03, 0.045, 1)
    pv:SetSize(w - 2, 188)
    pcall(DrawLookPreview, pv, o.value, ar, ag, ab)

    b.title = MakeText(b, 14, 0.92, 0.94, 0.97, "")
    b.title:SetPoint("TOPLEFT", pv, "BOTTOMLEFT", 10, -10)
    b.title:SetText(o.label)
    b.desc = MakeText(b, 10, 0.6, 0.65, 0.7)
    b.desc:SetPoint("TOPLEFT", b.title, "BOTTOMLEFT", 0, -5)
    b.desc:SetPoint("RIGHT", b, "RIGHT", -10, 0)
    -- narrow cards (five looks) take the short text
    b.desc:SetText((w < 120 and o.short) or o.desc)
    b.desc:SetWordWrap(true)
    local tick = MakeText(b, 10, ar, ag, ab)
    tick:SetPoint("BOTTOMRIGHT", -10, 8)
    tick:SetJustifyH("RIGHT")

    function b:SetSelected(sel)
        self.selected = sel and true or false
        if sel then
            self:SetBackdropColor(ar * 0.16 + 0.05, ag * 0.16 + 0.07, ab * 0.16 + 0.1, 1)
            self:SetBackdropBorderColor(ar, ag, ab, 1)
            tick:SetText("SELECTED")
        else
            self:SetBackdropColor(0.08, 0.11, 0.17, 1)
            self:SetBackdropBorderColor(0.2, 0.25, 0.3, 1)
            tick:SetText("")
        end
    end
    b:SetScript("OnEnter", function(self)
        if not self.selected then self:SetBackdropBorderColor(ar, ag, ab, 0.6) end
    end)
    b:SetScript("OnLeave", function(self) self:SetSelected(self.selected) end)
    b:SetScript("OnClick", onClick)
    b:SetSelected(false)
    return b
end

---------------------------------------------------------------------------
-- The window
---------------------------------------------------------------------------
local wizard
local TOTAL_STEPS = 10
local STEP_TITLES = {
    "Where do you start from?",
    "Pick your look",
    "Pick your action buttons",
    "Pick your font",
    "How do you play?",
    "UI scale",
    "Which nameplates do you want?",
    "Which features do you want?",
    "Extras and helpers",
    "Frame layout",
    "All set",
}

local function RefreshProfilePage(f)
    for value, card in pairs(f.profileCards) do card:SetSelected(state.profile == value) end
    f.profileBox:SetShown(state.profile == "import")
    local c = Core()
    local cur = c and c.db and c.db.GetCurrentProfile and c.db:GetCurrentProfile()
    f.profileCards.keep.status:SetText(cur and ("|cff33ee88" .. cur .. "|r") or "")
    -- the full H3z0 UI setup is applied as it is: no further steps
    if f.step == 1 and f.next and f.next.label then
        f.next.label:SetText(state.profile == "fresh" and "Apply & finish" or "Next")
    end
end

local function RefreshScalePage(f)
    for value, card in pairs(f.scaleCards) do card:SetSelected(state.uiScale == value) end
    f.scaleCards.keep.status:SetText(string.format("%.2f", CurrentScale()))
    f.scaleCards.recommended.status:SetText(string.format("|cff33ee88%.2f|r", RecommendedScale()))
    for key, preset in pairs(SCREEN_PRESETS) do
        if f.scaleCards[key] then f.scaleCards[key].status:SetText(string.format("%.2f", preset.scale)) end
    end
    f.scaleNote:SetText(state.device == "handheld"
        and "Steam Deck / Handheld uses its own scale (step 5) - this one is for PC play."
        or "Fine-tune it later in General > UI Scale.")
end

local function RefreshLayoutPage(f)
    for value, card in pairs(f.layoutCards) do card:SetSelected(state.editLayout == value) end
end

local function RefreshLookPage(f)
    for value, card in pairs(f.lookCards) do card:SetSelected(state.look == value) end
end

local function RefreshButtonsPage(f)
    -- until a card is clicked, the buttons that go with the picked look are shown as the pick
    if not state.buttonsPicked and state.lookPicked and LOOK_BUTTONS[state.look] then
        state.buttons = LOOK_BUTTONS[state.look]
    end
    for value, card in pairs(f.buttonCards) do card:SetSelected(state.buttons == value) end
end

local function RefreshFontPage(f)
    for name, card in pairs(f.fontCards) do card:SetSelected(state.font == name) end
end

local function RefreshDevicePage(f)
    f.deviceCards.pc:SetSelected(state.device == "pc")
    if f.deviceCards.pccontroller then f.deviceCards.pccontroller:SetSelected(state.device == "pccontroller") end
    f.deviceCards.handheld:SetSelected(state.device == "handheld")
    f.scaleRow:SetShown(state.device == "handheld")
    for value, btn in pairs(f.scaleButtons) do
        btn.picked = (value == state.scale)
        if btn.picked then
            btn:SetBackdropBorderColor(f.ar, f.ag, f.ab, 1)
            btn:SetBackdropColor(f.ar * 0.2 + 0.05, f.ag * 0.2 + 0.07, f.ab * 0.2 + 0.1, 1)
            btn.label:SetTextColor(1, 1, 1, 1)
        else
            btn:SetBackdropBorderColor(0.25, 0.3, 0.35, 1)
            btn:SetBackdropColor(0.08, 0.11, 0.17, 1)
            btn.label:SetTextColor(0.8, 0.84, 0.88, 1)
        end
    end
    local hh = HH()
    if hh and hh.GetResolution then
        local w, h = hh.GetResolution()
        local extra = ""
        if hh.IsSteamDeckResolution and hh.IsSteamDeckResolution() then
            extra = "  -  this looks like a Steam Deck"
        elseif hh.IsSmallScreen and hh.IsSmallScreen() then
            extra = "  -  small screen, probably a handheld"
        end
        f.screenInfo:SetText(string.format("Detected screen: %dx%d%s", w, h, extra))
    end
end

local function RefreshNameplatePage(f)
    for _, o in ipairs(NAMEPLATES) do
        local card = f.npCards[o.value]
        card:SetSelected(state.nameplates == o.value)
        if o.addon then
            if IsLoaded(o.addon) then
                card.status:SetText("|cff33ee88installed|r")
            else
                card.status:SetText("|cffff6666not installed|r")
            end
        else
            card.status:SetText("")
        end
    end
end

local function RefreshFeaturePage(f)
    for _, feat in ipairs(FEATURES) do
        f.featureRows[feat.id]:SetChecked(state.features[feat.id])
    end
end

local function RefreshExtrasPage(f)
    for _, e in ipairs(EXTRAS) do
        if f.extraRows[e.id] then f.extraRows[e.id]:SetChecked(state.extras[e.id]) end
    end
end

local function BuildDoneText(f, result)
    local lines = {}
    for _, l in ipairs(result.lines) do lines[#lines + 1] = "|cff" .. string.format("%02x%02x%02x", math.floor(f.ar * 255), math.floor(f.ag * 255), math.floor(f.ab * 255)) .. "-|r  " .. l end
    f.doneBody:SetText(table.concat(lines, "\n"))

    local np = state.nameplates
    local hint = ""
    if np == "plater" then
        hint = IsLoaded("Plater") and "Press \"Import into Plater\" to load H3z0 UI's Plater profile (Plater switches to its own \"H3z0 UI\" profile and reloads)."
            or "Install Plater, then run this wizard again (or use Options > Nameplates) to import the profile."
    elseif np == "platynator" or np == "bbp" then
        hint = "Open Options > Nameplates, copy the string and use the addon's own Import."
    end
    f.doneHint:SetText(hint)
    f.importPlater:SetShown(np == "plater" and IsLoaded("Plater"))
    f.openOptions:SetShown(np == "platynator" or np == "bbp")
    f.reloadBtn:SetShown(result.needReload)
end

-- 0.30.0: motion for the wizard (pages slide in, the progress bar glides, the window fades in)
local function Motion(owner, key, duration, onUpdate, onFinish)
    local UK = ns.UIKit
    local gui = H3z0UI and H3z0UI.GUI
    local on = not (gui and gui.IsOptionsMotionEnabled) or gui:IsOptionsMotionEnabled()
    if on and UK and UK.AnimateValue then
        UK.AnimateValue(owner, key, { fromValue = 0, toValue = 1, duration = duration,
            onUpdate = function(o, _, p) onUpdate(o, 1 - (1 - p) ^ 3) end, onFinish = onFinish })
    else
        onUpdate(owner, 1)
        if onFinish then onFinish(owner) end
    end
end

local function Greeting()
    local h = tonumber(date("%H")) or 12
    local part = (h < 5 and "Good night") or (h < 12 and "Good morning") or (h < 18 and "Good afternoon") or "Good evening"
    local name = UnitName("player") or ""
    local _, class = UnitClass("player")
    local c = class and RAID_CLASS_COLORS and RAID_CLASS_COLORS[class]
    if c then name = string.format("|cff%02x%02x%02x%s|r", c.r * 255, c.g * 255, c.b * 255, name) end
    return part .. ", " .. name
end

local function ShowStep(f, step)
    local from = f.step
    f.step = step
    for i, page in ipairs(f.pages) do page:SetShown(i == step) end
    -- the new page slides in from the side you are going to
    local page = f.pages[step]
    if page and from and from ~= step then
        if not page._h3zHome then
            local p1, rel, p2, x, y = page:GetPoint(1)
            page._h3zHome = { p1, rel, p2, x or 0, y or 0 }
        end
        local h = page._h3zHome
        local dir = (step > from) and 1 or -1
        Motion(page, "wizpage", 0.22, function(pg, e)
            pg:SetAlpha(e)
            pg:SetPoint(h[1], h[2], h[3], h[4] + dir * 24 * (1 - e), h[5])
        end, function(pg) pg:SetAlpha(1) pg:SetPoint(h[1], h[2], h[3], h[4], h[5]) end)
    end
    -- progress bar
    if f.progressFill and f.progressTrack then
        local total = TOTAL_STEPS + 1
        local target = math.min(1, step / total)
        local start = f.progressAt or 0
        Motion(f.progressFill, "wizprog", 0.35, function(fill, e)
            local w = (f.progressTrack:GetWidth() or 0) * (start + (target - start) * e)
            fill:SetWidth(math.max(1, w))
        end)
        f.progressAt = target
    end
    -- 0.30.0: the first step greets you by name, in your class colour
    if step == 1 then
        f.stepTitle:SetText(Greeting() .. "  -  " .. (STEP_TITLES[1] or ""))
    else
        f.stepTitle:SetText(STEP_TITLES[step])
    end
    if step <= TOTAL_STEPS then
        f.stepCount:SetText(string.format("STEP %d OF %d", step, TOTAL_STEPS))
    else
        f.stepCount:SetText("DONE")
    end
    for i, dotTex in ipairs(f.dots) do
        if i == step then dotTex:SetVertexColor(f.ar, f.ag, f.ab, 1)
        elseif i < step then dotTex:SetVertexColor(f.ar, f.ag, f.ab, 0.4)   -- done
        else dotTex:SetVertexColor(0.25, 0.3, 0.35, 1) end
    end

    local onDone = step > TOTAL_STEPS
    f.back:SetShown(not onDone)
    f.next:SetShown(not onDone)
    f.skip:SetShown(not onDone)
    f.close:SetShown(onDone)
    f.back:SetDisabledLook(step == 1)
    f.next.label:SetText(step == TOTAL_STEPS and "Apply & finish" or "Next")

    local refresh = ({ RefreshProfilePage, RefreshLookPage, RefreshButtonsPage, RefreshFontPage, RefreshDevicePage, RefreshScalePage,
        RefreshNameplatePage, RefreshFeaturePage, RefreshExtrasPage, RefreshLayoutPage })[step]
    if refresh then refresh(f) end
end

---------------------------------------------------------------------------
-- 0.25.5 look: every boxed piece of the wizard (window, cards, buttons,
-- boxes, radio dots, check boxes) gets rounded corners. The pieces keep
-- their own colour calls (SetBackdropColor / SetBackdropBorderColor), which
-- now paint the rounded shape instead of the square backdrop.
---------------------------------------------------------------------------
local function Roundify(fr, radius)
    if fr._h3zRound or not (fr.GetBackdrop and fr:GetBackdrop()) then return end
    local R = ns.Round
    if not (R and R.Panel) then return end
    fr._h3zRound = true
    local cr, cg, cb, ca = fr:GetBackdropColor()
    local br, bg, bb, ba = fr:GetBackdropBorderColor()
    local origC, origB = fr.SetBackdropColor, fr.SetBackdropBorderColor
    origC(fr, 0, 0, 0, 0)
    origB(fr, 0, 0, 0, 0)
    local p = R.Panel(fr, radius)
    p:SetAllPoints(fr)
    -- draw the rounded pieces on the frame itself (under its own text / children)
    for _, t in pairs(p.fill) do t:SetParent(fr) end
    for _, t in pairs(p.edge) do t:SetParent(fr) end
    fr._h3zPanel = p
    fr.SetBackdropColor = function(_, r, g, b, a) p:SetFillColor(r or 0, g or 0, b or 0, a or 1) end
    fr.SetBackdropBorderColor = function(_, r, g, b, a) p:SetBorderColor(r or 0, g or 0, b or 0, a or 1) end
    p:SetFillColor(cr or 0, cg or 0, cb or 0, ca or 1)
    p:SetBorderColor(br or 0, bg or 0, bb or 0, ba or 1)
end

local function RoundifyAll(root)
    local function walk(fr)
        for _, c in ipairs({ fr:GetChildren() }) do
            if c.GetBackdrop and c:GetBackdrop() then
                local w, h = c:GetWidth() or 0, c:GetHeight() or 0
                local m = math.min(w > 0 and w or 999, h > 0 and h or 999)
                local radius
                if m <= 14 then radius = math.floor(m / 2)          -- radio dots: circles
                elseif m <= 18 then radius = 4                      -- check boxes
                elseif m <= 36 then radius = 8                      -- buttons
                else radius = 10 end                                -- cards, boxes
                pcall(Roundify, c, radius)
            end
            walk(c)
        end
    end
    walk(root)
end

local function CreateWizard()
    FONT = FontFile(CurrentFont())       -- the wizard is written in the H3z0 UI font too
    local ar, ag, ab = GetAccent()
    local lr, lg, lb = ar + (1 - ar) * 0.3, ag + (1 - ag) * 0.3, ab + (1 - ab) * 0.3

    local f = CreateFrame("Frame", "H3z0UI_SetupWizard", UIParent, "BackdropTemplate")
    f.ar, f.ag, f.ab = ar, ag, ab
    f:SetSize(580, 520)
    f:SetPoint("CENTER", 0, 20)
    f:SetFrameStrata("FULLSCREEN_DIALOG")
    f:SetFrameLevel(710)
    f:SetMovable(true)
    f:SetClampedToScreen(true)
    f:EnableMouse(true)
    f:RegisterForDrag("LeftButton")
    f:SetScript("OnDragStart", f.StartMoving)
    f:SetScript("OnDragStop", f.StopMovingOrSizing)
    f:SetBackdrop({ bgFile = WHITE, edgeFile = WHITE, edgeSize = 1 })
    f:SetBackdropColor(0.07, 0.085, 0.11, 0.98)
    f:SetBackdropBorderColor(ar, ag, ab, 0.45)
    -- one big faint H3z0 logo behind the pages
    local mark = f:CreateTexture(nil, "BACKGROUND", nil, 1)
    mark:SetTexture("Interface\\AddOns\\H3z0UI\\assets\\h3z0ui_logo_bg.png")
    mark:SetSize(500, 250)
    mark:SetPoint("CENTER", f, "CENTER", 0, -30)
    mark:SetAlpha(0.05)
    tinsert(UISpecialFrames, "H3z0UI_SetupWizard")   -- Esc closes (nothing is saved, it comes back next login on a new install)

    -- Header: accent glow + line, logo badge, title
    local glow = f:CreateTexture(nil, "BACKGROUND", nil, 2)
    glow:SetPoint("TOPLEFT", 8, -6)
    glow:SetPoint("TOPRIGHT", -8, -6)
    glow:SetHeight(72)
    glow:SetColorTexture(1, 1, 1, 1)
    glow:SetGradient("HORIZONTAL", CreateColor(ar, ag, ab, 0.22), CreateColor(ar, ag, ab, 0.02))
    local line = f:CreateTexture(nil, "ARTWORK")
    line:SetPoint("TOPLEFT", f, "TOPLEFT", 18, -78)
    line:SetPoint("TOPRIGHT", f, "TOPRIGHT", -18, -78)
    line:SetHeight(1)
    line:SetColorTexture(1, 1, 1, 1)
    line:SetGradient("HORIZONTAL", CreateColor(ar, ag, ab, 1), CreateColor(ar, ag, ab, 0.08))

    local badge = CreateFrame("Frame", nil, f, "BackdropTemplate")
    badge:SetSize(52, 52)
    badge:SetPoint("TOPLEFT", 18, -13)
    badge:SetBackdrop({ bgFile = WHITE, edgeFile = WHITE, edgeSize = 1 })
    badge:SetBackdropColor(0.03, 0.045, 0.08, 1)
    badge:SetBackdropBorderColor(ar, ag, ab, 1)
    local icon = badge:CreateTexture(nil, "ARTWORK")
    icon:SetTexture("Interface\\AddOns\\H3z0UI\\assets\\h3z0ui_logo_bg.png")
    icon:SetSize(44, 22)
    icon:SetPoint("CENTER")

    f.stepCount = MakeText(f, 18, lr, lg, lb, "OUTLINE")
    f.stepCount:SetPoint("TOPLEFT", badge, "TOPRIGHT", 13, -5)
    f.stepTitle = MakeText(f, 12, 0.7, 0.74, 0.8)
    f.stepTitle:SetPoint("TOPLEFT", f.stepCount, "BOTTOMLEFT", 0, -5)

    -- Step dots (top right)
    f.dots = {}
    for i = 1, TOTAL_STEPS + 1 do
        local d = f:CreateTexture(nil, "OVERLAY")
        d:SetSize(22, 5)
        d:SetTexture((ns.Round and ns.Round.ROUND_SQUARE) or WHITE)
        d:SetPoint("TOPRIGHT", f, "TOPRIGHT", -18 - (TOTAL_STEPS + 1 - i) * 26, -30)
        f.dots[i] = d
    end

    -- 0.30.0: a two-colour progress bar under the header that glides to the step you are on
    do
        local track = f:CreateTexture(nil, "ARTWORK")
        track:SetPoint("TOPLEFT", f, "TOPLEFT", 18, -84)
        track:SetPoint("TOPRIGHT", f, "TOPRIGHT", -18, -84)
        track:SetHeight(3)
        track:SetColorTexture(1, 1, 1, 0.07)
        local fill = f:CreateTexture(nil, "OVERLAY")
        fill:SetPoint("TOPLEFT", track, "TOPLEFT", 0, 0)
        fill:SetHeight(3)
        fill:SetWidth(1)
        fill:SetColorTexture(1, 1, 1, 1)
        fill:SetGradient("HORIZONTAL", CreateColor(ar, ag, ab, 1), CreateColor(lr, lg, lb, 1))
        f.progressTrack, f.progressFill, f.progressAt = track, fill, 0
    end

    -- Pages
    local PAGE_W = 540
    local function NewPage()
        local page = CreateFrame("Frame", nil, f)
        page:SetPoint("TOPLEFT", 20, -96)
        page:SetPoint("BOTTOMRIGHT", -20, 62)
        page:Hide()
        return page
    end
    local P = {
        profile = NewPage(), look = NewPage(), buttons = NewPage(), font = NewPage(), device = NewPage(), scale = NewPage(),
        np = NewPage(), features = NewPage(), extras = NewPage(), layout = NewPage(), done = NewPage(),
    }
    f.pages = { P.profile, P.look, P.buttons, P.font, P.device, P.scale, P.np, P.features, P.extras, P.layout, P.done }

    -- Page: start from (profile)
    do
        local page = P.profile
        local intro = MakeText(page, 11, 0.85, 0.88, 0.92)
        intro:SetPoint("TOPLEFT", 0, 0)
        intro:SetWidth(PAGE_W)
        intro:SetText("Start from your current settings, from fresh H3z0 UI defaults, or from a profile string someone shared with you.")
        f.profileCards = {}
        local function Pick(v) state.profile = v; RefreshProfilePage(f) end
        f.profileCards.keep = MakeCard(page, PAGE_W, 52, "Keep my current settings",
            "Nothing is reset - the next steps change only what you pick.", ar, ag, ab, function() Pick("keep") end)
        f.profileCards.keep:SetPoint("TOPLEFT", 0, -36)
        f.profileCards.fresh = MakeCard(page, PAGE_W, 66, "The full H3z0 UI setup",
            "Everything exactly like H3z0's own screen (all settings, positions and the Edit Mode layout) in a \"" .. FRESH_PROFILE .. "\" profile. Finishes right away; your current profile stays saved.", ar, ag, ab, function() Pick("fresh") end)
        f.profileCards.fresh:SetPoint("TOPLEFT", f.profileCards.keep, "BOTTOMLEFT", 0, -8)
        f.profileCards.import = MakeCard(page, PAGE_W, 58, "Import a profile string",
            "Paste an H3z0 UI profile string below. It is loaded as a new profile named \"Imported\".", ar, ag, ab, function() Pick("import") end)
        f.profileCards.import:SetPoint("TOPLEFT", f.profileCards.fresh, "BOTTOMLEFT", 0, -8)

        local box = CreateFrame("Frame", nil, page, "BackdropTemplate")
        box:SetPoint("TOPLEFT", f.profileCards.import, "BOTTOMLEFT", 0, -8)
        box:SetSize(PAGE_W, 110)
        box:SetBackdrop({ bgFile = WHITE, edgeFile = WHITE, edgeSize = 1 })
        box:SetBackdropColor(0.03, 0.045, 0.08, 1)
        box:SetBackdropBorderColor(0.25, 0.3, 0.35, 1)
        local sf = CreateFrame("ScrollFrame", nil, box, "UIPanelScrollFrameTemplate")
        sf:SetPoint("TOPLEFT", 6, -6)
        sf:SetPoint("BOTTOMRIGHT", -26, 6)
        local eb = CreateFrame("EditBox", nil, sf)
        eb:SetMultiLine(true)
        eb:SetAutoFocus(false)
        eb:SetFont(FONT, 10, "")
        eb:SetWidth(PAGE_W - 40)
        eb:SetHeight(96)
        eb:SetTextColor(0.9, 0.92, 0.95, 1)
        eb:SetScript("OnEscapePressed", eb.ClearFocus)
        eb:SetScript("OnTextChanged", function(self) state.profileString = self:GetText() or "" end)
        sf:SetScrollChild(eb)
        box:SetScript("OnMouseDown", function() eb:SetFocus() end)
        f.profileBox = box
        f.profileEdit = eb
    end

    -- Page: UI scale
    do
        local page = P.scale
        local intro = MakeText(page, 11, 0.85, 0.88, 0.92)
        intro:SetPoint("TOPLEFT", 0, 0)
        intro:SetWidth(PAGE_W)
        intro:SetText("Which screen do you play on? H3z0 UI sets a UI size that reads well on it.")
        f.scaleCards = {}
        local function Pick(v) state.uiScale = v; RefreshScalePage(f) end
        local CARD_H, CARD_GAP = 40, 6
        local cards = {
            { key = "keep", title = "Keep my current size", desc = "The UI stays the size it is now." },
            { key = "p1080", title = "1080p (Full HD)", desc = "1920 x 1080 screens." },
            { key = "p1440", title = "1440p (2K / QHD)", desc = "2560 x 1440 screens." },
            { key = "p1440plus", title = "1440p+ (Ultrawide / 4K)", desc = "3440 x 1440 ultrawide and 3840 x 2160 (4K) screens." },
            { key = "recommended", title = "Match my screen", desc = "Worked out from your current resolution." },
        }
        local prev
        for _, c in ipairs(cards) do
            local key = c.key
            local card = MakeCard(page, PAGE_W, CARD_H, c.title, c.desc, ar, ag, ab, function() Pick(key) end)
            if prev then
                card:SetPoint("TOPLEFT", prev, "BOTTOMLEFT", 0, -CARD_GAP)
            else
                card:SetPoint("TOPLEFT", 0, -30)
            end
            f.scaleCards[key] = card
            prev = card
        end
        f.scaleNote = MakeText(page, 10, 0.6, 0.65, 0.7)
        f.scaleNote:SetPoint("BOTTOMLEFT", 0, 0)
        f.scaleNote:SetWidth(PAGE_W)
    end

    -- Page: frame layout (Blizzard Edit Mode)
    do
        local page = P.layout
        local intro = MakeText(page, 11, 0.85, 0.88, 0.92)
        intro:SetPoint("TOPLEFT", 0, 0)
        intro:SetWidth(PAGE_W)
        intro:SetText("Blizzard's own frames (objective tracker, buffs, cooldown viewers, ...) follow an Edit Mode layout. H3z0 UI ships one as a starting point; all H3z0 UI frames are moved in H3z0 UI Edit Mode.")
        f.layoutCards = {}
        local function Pick(v) state.editLayout = v; RefreshLayoutPage(f) end
        f.layoutCards.keep = MakeCard(page, PAGE_W, 52, "Keep my Edit Mode layout",
            "Blizzard's frames stay where they are.", ar, ag, ab, function() Pick("keep") end)
        f.layoutCards.keep:SetPoint("TOPLEFT", 0, -50)
        f.layoutCards.h3z0 = MakeCard(page, PAGE_W, 52, "Use the H3z0 UI Edit Mode layout",
            "Adds (or updates) the \"H3z0UI\" layout in Blizzard's Edit Mode and switches to it, and puts every H3z0 UI frame in its default place.", ar, ag, ab, function() Pick("h3z0") end)
        f.layoutCards.h3z0:SetPoint("TOPLEFT", f.layoutCards.keep, "BOTTOMLEFT", 0, -8)
        local note = MakeText(page, 10, 0.6, 0.65, 0.7)
        note:SetPoint("BOTTOMLEFT", 0, 0)
        note:SetWidth(PAGE_W)
        note:SetText("After the wizard, \"Open Layout Mode\" lets you drag every H3z0 UI frame - remember to Save.")
    end

    -- Page 1: look (preview cards)
    do
        local page = P.look
        local intro = MakeText(page, 11, 0.85, 0.88, 0.92)
        intro:SetPoint("TOPLEFT", 0, 0)
        intro:SetWidth(PAGE_W)
        intro:SetText("How should H3z0 UI look? Each style changes the unit frames, corners and window skins together - every part can be changed later.")
        f.lookCards = {}
        local GAP, CH = 10, 318
        local CW = math.min(126, math.floor((PAGE_W - GAP * (#LOOKS - 1)) / #LOOKS))
        for i, o in ipairs(LOOKS) do
            local card = MakeLookCard(page, CW, CH, o, ar, ag, ab, function()
                state.look = o.value
                state.lookPicked = true
                RefreshLookPage(f)
            end)
            card:SetPoint("TOPLEFT", (i - 1) * (CW + GAP), -40)
            f.lookCards[o.value] = card
        end
        local note = MakeText(page, 10, 0.6, 0.65, 0.7)
        note:SetPoint("BOTTOMLEFT", 0, 0)
        note:SetWidth(PAGE_W)
        note:SetText("Not sure? Pick one and press Next - nothing changes until the last step.")
    end

    -- Page: action buttons (preview cards)
    do
        local page = P.buttons
        local intro = MakeText(page, 11, 0.85, 0.88, 0.92)
        intro:SetPoint("TOPLEFT", 0, 0)
        intro:SetWidth(PAGE_W)
        intro:SetText("How should your action buttons look? Change it any time in Action Bars > General > Button Look, where the Live Preview shows it. Streamer Mode works on all of them.")
        f.buttonCards = {}
        local CW, CH, GAP = 173, 200, 10
        for i, o in ipairs(BUTTON_LOOKS) do
            local card = MakeButtonsCard(page, CW, CH, o, ar, ag, ab, function()
                state.buttons = o.value
                state.buttonsPicked = true
                RefreshButtonsPage(f)
            end)
            card:SetPoint("TOPLEFT", (i - 1) * (CW + GAP), -40)
            f.buttonCards[o.value] = card
        end
        local note = MakeText(page, 10, 0.6, 0.65, 0.7)
        note:SetPoint("BOTTOMLEFT", 0, 0)
        note:SetWidth(PAGE_W)
        note:SetText("The buttons that go with your look are picked for you - click another card to change it.")
    end

    -- Page 2: font (preview cards, each written in its own font)
    do
        local page = P.font
        local intro = MakeText(page, 11, 0.85, 0.88, 0.92)
        intro:SetPoint("TOPLEFT", 0, 0)
        intro:SetWidth(PAGE_W)
        intro:SetText("One font for all of H3z0 UI - unit frames, bars, chat, tooltips, nameplates and this window. Change it any time in General & QoL > Default Font Settings.")
        f.fontCards = {}
        local CW, CH, GAP = 265, 92, 10
        for i, o in ipairs(FONT_CHOICES) do
            local card = MakeFontCard(page, CW, CH, o, ar, ag, ab, function()
                state.font = o.name
                state.fontPicked = true
                RefreshFontPage(f)
            end)
            local col, row = (i - 1) % 2, math.floor((i - 1) / 2)
            card:SetPoint("TOPLEFT", col * (CW + GAP), -36 - row * (CH + 8))
            f.fontCards[o.name] = card
        end
    end

    -- Page 3: device
    do
        local page = P.device
        local intro = MakeText(page, 11, 0.85, 0.88, 0.92)
        intro:SetPoint("TOPLEFT", 0, 0)
        intro:SetWidth(PAGE_W)
        intro:SetText("H3z0 UI looks different on a handheld. Pick what you play on - you can change it any time.")

        f.deviceCards = {}
        local function Pick(value)
            state.device = value
            RefreshDevicePage(f)
        end
        f.deviceCards.pc = MakeCard(page, PAGE_W, 56, "PC / Desktop",
            "Mouse and keyboard. The standard H3z0 UI layout with Crosshair Z.", ar, ag, ab,
            function() Pick("pc") end, 14)
        f.deviceCards.pc:SetPoint("TOPLEFT", 0, -36)
        f.deviceCards.pccontroller = MakeCard(page, PAGE_W, 56, "PC + Controller",
            "Same PC layout, played with a controller: ConsolePort on, Crosshair Z off.", ar, ag, ab,
            function() Pick("pccontroller") end, 14)
        f.deviceCards.pccontroller:SetPoint("TOPLEFT", f.deviceCards.pc, "BOTTOMLEFT", 0, -8)
        f.deviceCards.handheld = MakeCard(page, PAGE_W, 80, "Steam Deck / Handheld",
            "Controller play. Compact HUD (target bar top centre, player top left, power bar bottom centre), action bars always visible, settings window fitted to the screen.", ar, ag, ab,
            function() Pick("handheld") end, 14)
        f.deviceCards.handheld:SetPoint("TOPLEFT", f.deviceCards.pccontroller, "BOTTOMLEFT", 0, -8)

        f.scaleRow = CreateFrame("Frame", nil, page)
        f.scaleRow:SetSize(PAGE_W, 56)
        f.scaleRow:SetPoint("TOPLEFT", f.deviceCards.handheld, "BOTTOMLEFT", 0, -14)
        local sl = MakeText(f.scaleRow, 11, 0.85, 0.88, 0.92)
        sl:SetPoint("TOPLEFT", 0, 0)
        sl:SetText("Handheld UI scale")
        f.scaleButtons = {}
        local prev
        for _, sc in ipairs(SCALES) do
            local btn = MakeButton(f.scaleRow, sc.label, 172, 28, false, ar, ag, ab, function()
                state.scale = sc.value
                RefreshDevicePage(f)
            end)
            if prev then btn:SetPoint("LEFT", prev, "RIGHT", 6, 0) else btn:SetPoint("TOPLEFT", 0, -20) end
            btn.label:SetFont(FONT, 10, "")
            btn.Idle = function() end    -- selection look is driven by RefreshDevicePage
            btn:SetScript("OnLeave", nil)
            btn:SetScript("OnEnter", nil)
            f.scaleButtons[sc.value] = btn
            prev = btn
        end

        f.screenInfo = MakeText(page, 10, 0.6, 0.65, 0.7)
        f.screenInfo:SetPoint("BOTTOMLEFT", 0, 0)
    end

    -- Page 4: nameplates
    do
        local page = P.np
        local intro = MakeText(page, 11, 0.85, 0.88, 0.92)
        intro:SetPoint("TOPLEFT", 0, 0)
        intro:SetWidth(PAGE_W)
        intro:SetText("H3z0 UI ships a ready-made profile for these nameplate addons. Pick the one you use (or want to use).")
        f.npCards = {}
        local prev
        for _, o in ipairs(NAMEPLATES) do
            local card = MakeCard(page, PAGE_W, 48, o.label, o.desc, ar, ag, ab, function()
                state.nameplates = o.value
                RefreshNameplatePage(f)
            end)
            if prev then card:SetPoint("TOPLEFT", prev, "BOTTOMLEFT", 0, -6) else card:SetPoint("TOPLEFT", 0, -36) end
            f.npCards[o.value] = card
            prev = card
        end
        local note = MakeText(page, 10, 0.6, 0.65, 0.7)
        note:SetPoint("BOTTOMLEFT", 0, 0)
        note:SetWidth(PAGE_W)
        note:SetText("The profile is applied on the last screen. It never overwrites your other nameplate profiles.")
    end

    -- Page 5: features
    do
        local page = P.features
        local intro = MakeText(page, 11, 0.85, 0.88, 0.92)
        intro:SetPoint("TOPLEFT", 0, 0)
        intro:SetWidth(PAGE_W)
        intro:SetText("Turn on what you want H3z0 UI to handle. Everything can be changed later in the options.")
        f.featureRows = {}
        local prev
        for _, feat in ipairs(FEATURES) do
            local row = MakeToggle(page, PAGE_W, feat.label, feat.desc, ar, ag, ab, function(on)
                state.features[feat.id] = on
            end)
            if prev then row:SetPoint("TOPLEFT", prev, "BOTTOMLEFT", 0, -2) else row:SetPoint("TOPLEFT", 0, -34) end
            f.featureRows[feat.id] = row
            prev = row
        end
    end

    -- Page 6: extras
    do
        local page = P.extras
        local intro = MakeText(page, 11, 0.85, 0.88, 0.92)
        intro:SetPoint("TOPLEFT", 0, 0)
        intro:SetWidth(PAGE_W)
        intro:SetText("Small helpers. Off by default - turn on what you like. You can move all of them later in Layout Mode.")
        f.extraRows = {}
        local prev
        for _, e in ipairs(EXTRAS) do
            local row = MakeToggle(page, PAGE_W, e.label, e.desc, ar, ag, ab, function(on)
                state.extras[e.id] = on
            end)
            if prev then row:SetPoint("TOPLEFT", prev, "BOTTOMLEFT", 0, -2) else row:SetPoint("TOPLEFT", 0, -34) end
            f.extraRows[e.id] = row
            prev = row
        end
    end

    -- Page 7: done
    do
        local page = P.done
        f.doneTitle = MakeText(page, 14, lr, lg, lb, "OUTLINE")
        f.doneTitle:SetPoint("TOPLEFT", 0, 0)
        f.doneTitle:SetText("Your setup is applied")
        f.doneBody = MakeText(page, 12, 0.9, 0.92, 0.95)
        f.doneBody:SetPoint("TOPLEFT", f.doneTitle, "BOTTOMLEFT", 0, -12)
        f.doneBody:SetWidth(PAGE_W)
        f.doneBody:SetSpacing(6)
        f.doneHint = MakeText(page, 11, 0.75, 0.8, 0.85)
        f.doneHint:SetPoint("TOPLEFT", f.doneBody, "BOTTOMLEFT", 0, -16)
        f.doneHint:SetWidth(PAGE_W)

        f.importPlater = MakeButton(page, "Import into Plater", 180, 30, true, ar, ag, ab, function()
            f:Hide()
            if ns.Popups and ns.Popups["H3Z0UI_PLATER_IMPORT"] then
                ns.ShowPopup("H3Z0UI_PLATER_IMPORT")
            else
                Say("Open Options > Nameplates and use \"Import into Plater\".")
            end
        end)
        f.importPlater:SetPoint("BOTTOMLEFT", 0, 40)
        f.openOptions = MakeButton(page, "Open H3z0 UI options", 180, 30, true, ar, ag, ab, function()
            f:Hide()
            local gui = _G.H3z0UI and _G.H3z0UI.GUI
            if gui and gui.Show then gui:Show() end
            Say("Go to |cffFFFF00Nameplates|r, copy the string and import it in the nameplate addon.")
        end)
        f.openOptions:SetPoint("BOTTOMLEFT", 0, 40)
        f.reloadBtn = MakeButton(page, "Reload UI now", 180, 30, false, ar, ag, ab, function()
            local ui = _G.H3z0UI
            if ui and ui.SafeReload then ui:SafeReload() else ReloadUI() end
        end)
        f.reloadBtn:SetPoint("BOTTOMLEFT", 0, 4)
        f.layoutBtn = MakeButton(page, "Open Layout Mode", 160, 30, false, ar, ag, ab, function()
            f:Hide()
            if _G.H3z0UI_ToggleLayoutMode then _G.H3z0UI_ToggleLayoutMode() end
        end)
        f.layoutBtn:SetPoint("BOTTOMRIGHT", 0, 40)
        local rl = MakeText(page, 10, 0.6, 0.65, 0.7)
        rl:SetPoint("LEFT", f.reloadBtn, "RIGHT", 10, 0)
        rl:SetText("A reload finishes switching frames and modules on or off.")
    end

    -- Footer
    f.back = MakeButton(f, "Back", 90, 32, false, ar, ag, ab, function()
        if f.step > 1 then ShowStep(f, f.step - 1) end
    end)
    f.back:SetPoint("BOTTOMLEFT", 20, 18)

    f.skip = MakeButton(f, "Skip (use defaults)", 150, 32, false, ar, ag, ab, function()
        Setup.Skip()
        f:Hide()
        Say("Setup skipped - default settings kept. Run |cffFFFF00/h3z0ui setup|r any time to open the wizard again.")
    end)
    f.skip:SetPoint("LEFT", f.back, "RIGHT", 8, 0)

    f.next = MakeButton(f, "Next", 150, 32, true, ar, ag, ab, function()
        if f.step == 1 and state.profile == "fresh" then
            local result = Setup.Apply()
            BuildDoneText(f, result)
            ShowStep(f, TOTAL_STEPS + 1)
            return
        end
        if f.step < TOTAL_STEPS then
            ShowStep(f, f.step + 1)
        else
            local result = Setup.Apply()
            BuildDoneText(f, result)
            ShowStep(f, TOTAL_STEPS + 1)
        end
    end)
    f.next:SetPoint("BOTTOMRIGHT", -20, 18)

    f.close = MakeButton(f, "Close", 120, 32, true, ar, ag, ab, function() f:Hide() end)
    f.close:SetPoint("BOTTOMRIGHT", -20, 18)

    local hint = MakeText(f, 10, 0.6, 0.65, 0.7)
    hint:SetPoint("BOTTOM", 0, 4)
    hint:SetText("Open this window any time with /h3z0ui setup")

    pcall(Roundify, f, 14)
    pcall(RoundifyAll, f)
    return f
end

---------------------------------------------------------------------------
-- Public API
---------------------------------------------------------------------------
function Setup.Show()
    if InCombatLockdown() then
        Say("Setup wizard opens after combat.")
        local w = CreateFrame("Frame")
        w:RegisterEvent("PLAYER_REGEN_ENABLED")
        w:SetScript("OnEvent", function(self)
            self:UnregisterAllEvents()
            Setup.Show()
        end)
        return
    end
    -- already open (first-run start and the login check can both ask for it)
    if wizard and wizard:IsShown() then return end
    LoadState()
    if not wizard then wizard = CreateWizard() end
    wizard:Show()
    Motion(wizard, "wizopen", 0.25, function(w, e) w:SetAlpha(0.1 + 0.9 * e) end, function(w) w:SetAlpha(1) end)
    wizard.step = nil
    wizard.progressAt = 0
    ShowStep(wizard, 1)
end

--- Short text for the options tab ("what did I pick last time")
function Setup.Describe()
    local s = SetupTable()
    if not s or not s.completed then return "The wizard has not been completed on this profile yet." end
    if s.skipped then return "The wizard was skipped - default settings are in use." end
    local np = s.nameplates or "none"
    for _, o in ipairs(NAMEPLATES) do if o.value == np then np = o.label end end
    return string.format("Last choices: %s  |  Nameplates: %s",
        s.device == "handheld" and "Steam Deck / Handheld" or (s.device == "pccontroller" and "PC + Controller" or "PC"), np)
end
