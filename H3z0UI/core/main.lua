local ADDON_NAME, ns = ...
local H3z0UI = H3z0UI

local type = type
local pairs = pairs
local ipairs = ipairs
local pcall = pcall
local tostring = tostring
local tonumber = tonumber
local select = select
local wipe = wipe
local CreateFrame = CreateFrame
local InCombatLockdown = InCombatLockdown
local C_Timer = C_Timer
local hooksecurefunc = hooksecurefunc

local function RunAfterFirstFrame(callback, delay)
    if ns and ns.RunAfterFirstFrame then
        return ns.RunAfterFirstFrame(callback, delay)
    end
    if C_Timer and C_Timer.After then
        return C_Timer.After(delay or 0, callback)
    end
    if type(callback) == "function" then
        return callback()
    end
    return nil
end

local H3z0UICore = H3z0UI:NewModule("H3z0UICore", "AceConsole-3.0", "AceEvent-3.0")
H3z0UI.H3z0UICore = H3z0UICore

ns.Addon = H3z0UICore

H3z0UICore.__pendingReload = false
H3z0UICore.__reloadEventFrame = nil

local function EnsureReloadEventFrame(self)
    if self.__reloadEventFrame then
        return self.__reloadEventFrame
    end

    self.__reloadEventFrame = CreateFrame("Frame")
    self.__reloadEventFrame:RegisterEvent("PLAYER_REGEN_ENABLED")
    self.__reloadEventFrame:SetScript("OnEvent", function(frame, event)
        if event == "PLAYER_REGEN_ENABLED" and H3z0UICore.__pendingReload then
            H3z0UICore.__pendingReload = false
            H3z0UICore:ShowReloadPopup()
        end
    end)

    return self.__reloadEventFrame
end

-- Some clients (Forever) only let the game itself reload the UI: a call from addon code is blocked
-- (ADDON_ACTION_BLOCKED "Reload()"). There the reload is done by a secure button that runs /reload,
-- which counts as the player's own click.
local secureReloadPrompt
local function ReloadNeedsClick()
    if ns.Client and ns.Client.isForever then return true end
    local db = H3z0UI.db and H3z0UI.db.global
    return db and db.reloadNeedsClick == true or ns._reloadBlockedSeen == true
end
ns.ReloadNeedsClick = ReloadNeedsClick

local function MakeSecureReload(parent, template)
    local b = CreateFrame("Button", nil, parent, template or "SecureActionButtonTemplate")
    b:SetAttribute("type", "macro")
    b:SetAttribute("type1", "macro")
    b:SetAttribute("macrotext", "/reload")
    b:SetAttribute("macrotext1", "/reload")
    -- acts on mouse-up on every client (with key-down action buttons on, a down/up pair can be skipped)
    b:SetAttribute("useOnKeyDown", false)
    b:RegisterForClicks("AnyUp")
    return b
end

-- puts a secure /reload layer over an existing button; preClick runs first (saving settings etc.)
-- The layer is a child of UIParent (never of our windows, so they don't become protected) and is
-- detached as soon as combat starts; it comes back after combat if its button is still shown.
local secureLayers = {}
local function SyncLayer(layer)
    if InCombatLockdown() then return end
    local button = layer._h3zButton
    if layer._h3zWanted and button and button:IsVisible() then
        layer:ClearAllPoints()
        layer:SetAllPoints(button)
        -- above every window: our dialogs raise themselves when shown and would cover a same-strata layer
        layer:SetFrameStrata("TOOLTIP")
        layer:SetFrameLevel(50)
        layer:Show()
    else
        layer:Hide()
        layer:ClearAllPoints()
    end
end
do
    local w = CreateFrame("Frame")
    w:RegisterEvent("PLAYER_REGEN_DISABLED")
    w:RegisterEvent("PLAYER_REGEN_ENABLED")
    w:SetScript("OnEvent", function(_, event)
        for layer in pairs(secureLayers) do
            if event == "PLAYER_REGEN_DISABLED" then
                layer:Hide()
                layer:ClearAllPoints()
            else
                SyncLayer(layer)
            end
        end
    end)
end

function H3z0UI:AttachSecureReload(button, preClick)
    if not button or InCombatLockdown() then return nil end
    local layer = button._h3zSecureReload
    if not layer then
        layer = MakeSecureReload(UIParent)
        layer._h3zButton = button
        layer:HookScript("PreClick", function(self)
            ns._secureReloadClick = true
            if C_Timer and C_Timer.After then C_Timer.After(0, function() ns._secureReloadClick = nil end) end
            if self._h3zPreClick then pcall(self._h3zPreClick) end
        end)
        layer:HookScript("OnEnter", function()
            local sc = button:GetScript("OnEnter"); if sc then sc(button) end
        end)
        layer:HookScript("OnLeave", function()
            local sc = button:GetScript("OnLeave"); if sc then sc(button) end
        end)
        button:HookScript("OnShow", function() SyncLayer(layer) end)
        button:HookScript("OnHide", function() SyncLayer(layer) end)
        button._h3zSecureReload = layer
        secureLayers[layer] = true
    end
    layer._h3zPreClick = preClick
    layer._h3zWanted = true
    SyncLayer(layer)
    if C_Timer and C_Timer.After then C_Timer.After(0, function() SyncLayer(layer) end) end
    return layer
end

function H3z0UI:DetachSecureReload(button)
    local layer = button and button._h3zSecureReload
    if layer then
        layer._h3zWanted = false
        SyncLayer(layer)
    end
end

local function ShowSecureReloadPrompt(message)
    if InCombatLockdown() then
        H3z0UICore.__pendingReload = true
        EnsureReloadEventFrame(H3z0UICore)
        print("|cFF30D1FFH3z0UI:|r " .. ns.L["Reload queued - will execute when combat ends."])
        return
    end
    local f = secureReloadPrompt
    if not f then
        f = CreateFrame("Frame", "H3z0UI_SecureReloadPrompt", UIParent, "BackdropTemplate")
        f:SetSize(300, 120)
        f:SetPoint("CENTER", 0, 120)
        f:SetFrameStrata("FULLSCREEN_DIALOG")
        f:SetFrameLevel(600)
        f:SetToplevel(true)
        f:EnableMouse(true)
        f:SetClampedToScreen(true)
        if f.SetBackdrop then
            f:SetBackdrop({ bgFile = "Interface\\Buttons\\WHITE8x8", edgeFile = "Interface\\Buttons\\WHITE8x8", edgeSize = 1 })
            f:SetBackdropColor(0.06, 0.07, 0.09, 0.97)
            f:SetBackdropBorderColor(0.2, 0.83, 0.6, 1)
        end
        f.title = f:CreateFontString(nil, "OVERLAY", "GameFontNormal")
        f.title:SetPoint("TOP", 0, -14)
        f.title:SetText("H3z0 UI")
        f.text = f:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
        f.text:SetPoint("TOP", 0, -36)
        f.text:SetWidth(270)
        f.text:SetJustifyH("CENTER")

        local function Btn(label, x, secure)
            local b = secure and MakeSecureReload(f, "SecureActionButtonTemplate,BackdropTemplate")
                or CreateFrame("Button", nil, f, "BackdropTemplate")
            b:SetSize(110, 26)
            b:SetPoint("BOTTOM", x, 14)
            if b.SetBackdrop then
                b:SetBackdrop({ bgFile = "Interface\\Buttons\\WHITE8x8", edgeFile = "Interface\\Buttons\\WHITE8x8", edgeSize = 1 })
                b:SetBackdropColor(0.12, 0.13, 0.16, 1)
                b:SetBackdropBorderColor(0.35, 0.35, 0.35, 1)
            end
            b.label = b:CreateFontString(nil, "OVERLAY", "GameFontNormal")
            b.label:SetPoint("CENTER")
            b.label:SetText(label)
            b:SetScript("OnEnter", function(self) if self.SetBackdropBorderColor then self:SetBackdropBorderColor(0.2, 0.83, 0.6, 1) end end)
            b:SetScript("OnLeave", function(self) if self.SetBackdropBorderColor then self:SetBackdropBorderColor(0.35, 0.35, 0.35, 1) end end)
            return b
        end
        -- the Reload UI button itself is the secure /reload button (no layer that could end up underneath)
        f.reload = Btn("Reload UI", -60, true)
        f.reload:HookScript("PreClick", function()
            ns._secureReloadClick = true
            if C_Timer and C_Timer.After then C_Timer.After(0, function() ns._secureReloadClick = nil end) end
        end)
        f.later = Btn("Later", 60)
        f.later:SetScript("OnClick", function() f:Hide() end)
        -- closed before combat starts (it holds a secure button, which can't be hidden in combat)
        f:RegisterEvent("PLAYER_REGEN_DISABLED")
        f:SetScript("OnEvent", function(self)
            if self:IsShown() then
                self:Hide()
                H3z0UICore.__pendingReload = true
                EnsureReloadEventFrame(H3z0UICore)
            end
        end)
        f:Hide()
        secureReloadPrompt = f
    end
    f.text:SetText((message or "Click Reload UI to finish.") .. "\n|cff999999(or type /reload)|r")
    f:Show()
end
H3z0UI.ShowSecureReloadPrompt = function(_, message) ShowSecureReloadPrompt(message) end

-- one reload entry for every H3z0 UI module (prompt on clients that block addon reloads)
_G.H3z0UI_ReloadUI = function()
    if H3z0UI.SafeReload then H3z0UI:SafeReload() end
end

-- learn it the first time the game blocks a reload, so it never shows as an error again
do
    local watch = CreateFrame("Frame")
    watch:RegisterEvent("ADDON_ACTION_BLOCKED")
    watch:SetScript("OnEvent", function(_, _, addon, func)
        if type(addon) ~= "string" or not addon:find("^H3z0UI") then return end
        if func ~= "Reload()" and func ~= "UIReload()" then return end
        ns._reloadBlockedSeen = true
        local db = H3z0UI.db and H3z0UI.db.global
        if db then db.reloadNeedsClick = true end
        if C_Timer and C_Timer.After then C_Timer.After(0.1, function() ShowSecureReloadPrompt() end) end
    end)
end

local function ReloadClientUI()
    -- a secure /reload button is doing it already
    if ns._secureReloadClick then return end
    if ReloadNeedsClick() then
        ShowSecureReloadPrompt()
        return
    end
    -- ReloadUI / C_UI.Reload are allowed from our code; UIReload is protected on Forever
    -- (calling it from here is reported as a blocked action), so it is only the last resort
    local tries = {
        type(_G.ReloadUI) == "function" and _G.ReloadUI,
        _G.C_UI and type(_G.C_UI.Reload) == "function" and _G.C_UI.Reload,
        type(_G.UIReload) == "function" and _G.UIReload,
    }
    for i = 1, 3 do
        local fn = tries[i]
        if fn and pcall(fn) then return end
    end
end

function H3z0UI:BindReloadButton(button)
    if not (ns.Client and ns.Client.isForever) then return end
    local onClick = button:GetScript("OnClick")
    if type(onClick) ~= "function" then return end
    local onMouseDown = button:GetScript("OnMouseDown")
    local onMouseUp = button:GetScript("OnMouseUp")

    button._h3z0uiReloadPressed = nil
    button:SetScript("OnClick", nil)
    button:SetScript("OnMouseDown", function(self, mouseButton)
        if onMouseDown then onMouseDown(self, mouseButton) end
        self._h3z0uiReloadPressed = mouseButton == "LeftButton" and self:IsEnabled()
    end)
    button:SetScript("OnMouseUp", function(self, mouseButton)
        local pressed = self._h3z0uiReloadPressed
        self._h3z0uiReloadPressed = nil
        if onMouseUp then onMouseUp(self, mouseButton) end
        if pressed and mouseButton == "LeftButton" and self:IsEnabled() and self:IsMouseOver() then
            onClick(self, mouseButton)
        end
    end)
    if not button._h3z0uiReloadHideHooked then
        button._h3z0uiReloadHideHooked = true
        button:HookScript("OnHide", function(self) self._h3z0uiReloadPressed = nil end)
    end
end

function H3z0UICore:SafeReload()
    if InCombatLockdown() and not (H3z0UI.db and H3z0UI.db.profile and H3z0UI.db.profile.general and H3z0UI.db.profile.general.allowReloadInCombat) then
        if not self.__pendingReload then
            self.__pendingReload = true
            print("|cFF30D1FFH3z0UI:|r " .. ns.L["Reload queued - will execute when combat ends."])
            EnsureReloadEventFrame(self)
        end
    else
        ReloadClientUI()
    end
end

function H3z0UICore:ShowReloadPopup()
    if H3z0UI and H3z0UI.GUI and H3z0UI.GUI.ShowConfirmation then
        H3z0UI.GUI:ShowConfirmation({
            title = ns.L["Reload Ready"],
            message = ns.L["Combat ended. Click to reload the UI."],
            acceptText = ns.L["Reload Now"],
            cancelText = ns.L["Later"],
            reload = true,
            onAccept = function() self:SafeReload() end,
        })
    else
        print("|cFF30D1FFH3z0UI:|r " .. ns.L["Combat ended. Type /reload to reload."])
    end
end

function H3z0UI:SafeReload()
    if self.H3z0UICore then
        self.H3z0UICore:SafeReload()
    else
        if InCombatLockdown() and not (self.db and self.db.profile and self.db.profile.general and self.db.profile.general.allowReloadInCombat) then
            print("|cFF30D1FFH3z0UI:|r " .. ns.L["Cannot reload during combat."])
        else
            ReloadClientUI()
        end
    end
end

local function ResolveSmartDefaultScale()
    local _, screenHeight = GetPhysicalScreenSize()
    if screenHeight >= 2160 then
        return 0.53
    elseif screenHeight >= 1440 then
        return 0.64
    end
    return 1.0
end

local function RepositionFramesAfterScale()
    local ApplyAnchors = _G.H3z0UI_ApplyAllFrameAnchors
    if ApplyAnchors then ns.SafeCall("bulkhead", ApplyAnchors, true) end
    local RefreshUnitFrames = _G.H3z0UI_RefreshUnitFrames
    if RefreshUnitFrames then ns.SafeCall("bulkhead", RefreshUnitFrames) end
    local RefreshGroupFrames = _G.H3z0UI_RefreshGroupFrames
    if RefreshGroupFrames then ns.SafeCall("bulkhead", RefreshGroupFrames) end
end

local LSM = ns.LSM
local LCG = LibStub("LibCustomGlow-1.0", true)

local LibDualSpec   = LibStub("LibDualSpec-1.0", true)

function H3z0UICore:GetHUDFrameLevel(priority)
    return 100 + (priority or 5) * 20
end

local defaults = ns.defaults

function H3z0UICore:SeedNewProfile(event, db, profileKey)
    if ns.ApplyNewProfileSeed then
        ns.ApplyNewProfileSeed(db.profile)
    end
    if ns.Migrations and ns.Migrations.RunOnProfile then
        ns.Migrations.RunOnProfile(db.profile)
    end
end

-- Reset Profile: back to the full H3z0 UI setup (same as a new profile), with
-- the H3z0 UI Blizzard Edit Mode layout
function H3z0UICore:OnProfileResetSeed(event, db, profileKey)
    self:SeedNewProfile(event, db, profileKey)
    local em = ns.GetH3z0DefaultEditMode and ns.GetH3z0DefaultEditMode()
    local ES = ns.H3z0EditModeShare
    if em and ES and ES.Import then
        local ok, err = ES.Import(em)
        if not ok and err then print("|cff60A5FAH3z0UI:|r Edit Mode layout not applied: " .. tostring(err)) end
    end
    return self:OnProfileChanged(event, db, profileKey)
end

function H3z0UICore:OnInitialize()
    ns._freshInstall = rawget(_G, "H3z0UIDB") == nil

    self.db = ns.Compatibility.CreateDatabase(defaults)
    H3z0UI.db = self.db

    self.db.RegisterCallback(self, "OnNewProfile", "SeedNewProfile")

    if ns.Compatibility and ns.Compatibility.RunShippedDefaultsMaintenance then
        ns.Compatibility.RunShippedDefaultsMaintenance(self.db)
    end

    if ns.Migrations and ns.Migrations.Run then
        ns.Migrations.Run(self.db)
    end

    ns._startupTierPassDone = true

    if ns.Migrations and ns.Migrations.RunLate then
        self:RegisterEvent("PLAYER_LOGIN", function(event)
            ns.Migrations.RunLate(self.db)
            self:UnregisterEvent("PLAYER_LOGIN")
        end)
    end

    local profile = self.db.profile

    self._preservedUIScale = nil

    self._lastKnownProfile = self.db:GetCurrentProfile()

    self.db.RegisterCallback(self, "OnProfileChanged", "OnProfileChanged")
    self.db.RegisterCallback(self, "OnProfileCopied",  "OnProfileChanged")
    self.db.RegisterCallback(self, "OnProfileReset",   "OnProfileResetSeed")

    if LibDualSpec then
        LibDualSpec:EnhanceDatabase(self.db, ADDON_NAME)
    end

    local pins = ns.Settings and ns.Settings.Pins
    if pins and type(pins.ApplyProfileFeaturePins) == "function" then
        pins:ApplyProfileFeaturePins(self.db)
        if type(pins.ApplyAllForDB) == "function" then
            pins:ApplyAllForDB(self.db)
        end
    end

    RunAfterFirstFrame(function()
        self:CreateMinimapButton()
    end, 0.1)

    local GUI = H3z0UI.GUI
    if GUI and GUI.ApplyAccentColor and GUI.ResolveThemePreset then
        local general = profile and profile.general
        local preset = general and general.themePreset
        if preset then
            local r, g, b = GUI:ResolveThemePreset(preset)
            GUI:ApplyAccentColor(r, g, b)
        elseif general and general.addonAccentColor then
            local ac = general.addonAccentColor
            if ac[1] and ac[2] and ac[3] then
                GUI:ApplyAccentColor(ac[1], ac[2], ac[3])
            end
        end
    end

	self._didInitialize = true
	for _, callback in ipairs(self._postInitializeCallbacks or {}) do
		ns.SafeCall("bulkhead", callback, self)
	end

end

local function IsInChallengeModeContext()
    if not C_ChallengeMode then return false end
    if C_ChallengeMode.IsChallengeModeActive and C_ChallengeMode.IsChallengeModeActive() then
        return true
    end
    return (C_ChallengeMode.GetActiveChallengeMapID and C_ChallengeMode.GetActiveChallengeMapID() ~= nil) or false
end

function H3z0UICore:_ParkProfileChangeDuringChallenge(event, profileKey)
    local alreadyParked = self._parkedProfileChange ~= nil
    self._parkedProfileChange = { event = event, profileKey = profileKey }

    if not self._challengeParkWatcher then
        local watcher = CreateFrame("Frame")
        self._challengeParkWatcher = watcher
        watcher:SetScript("OnEvent", function()
            local parked = H3z0UICore._parkedProfileChange
            if not parked then
                watcher:UnregisterAllEvents()
                return
            end
            if IsInChallengeModeContext() or InCombatLockdown() then return end
            H3z0UICore._parkedProfileChange = nil
            watcher:UnregisterAllEvents()
            H3z0UICore:OnProfileChanged(parked.event, H3z0UICore.db, parked.profileKey)
        end)
    end
    local watcher = self._challengeParkWatcher
    watcher:RegisterEvent("PLAYER_ENTERING_WORLD")
    watcher:RegisterEvent("CHALLENGE_MODE_COMPLETED")
    watcher:RegisterEvent("CHALLENGE_MODE_RESET")
    watcher:RegisterEvent("PLAYER_REGEN_ENABLED")

    if not alreadyParked then
        print("|cFF34D399H3z0UI:|r Profile change deferred — it will be applied when you leave the Mythic+ dungeon.")
    end
end

function H3z0UICore:OnProfileChanged(event, db, profileKey)

    if IsInChallengeModeContext() then
        self:_ParkProfileChangeDuringChallenge(event, profileKey)
        return
    end

    local currentProfile = self.db:GetCurrentProfile()
    local effectiveProfileKey = profileKey
    local isCopyOrReset = event == "OnProfileCopied" or event == "OnProfileReset"
    if isCopyOrReset then
        effectiveProfileKey = currentProfile
    end
    if type(effectiveProfileKey) ~= "string" or effectiveProfileKey == "" then
        effectiveProfileKey = currentProfile
    end

    if not isCopyOrReset
        and effectiveProfileKey == self._lastKnownProfile and effectiveProfileKey == currentProfile then
        return
    end
    self._lastKnownProfile = effectiveProfileKey

    if ns.CDMResolvers and ns.CDMResolvers._RebuildCatalog then
        ns.CDMResolvers._RebuildCatalog()
    end

    local pins = ns.Settings and ns.Settings.Pins
    if pins and type(pins.HandleProfileEvent) == "function" then
        pins:HandleProfileEvent(event, self.db, effectiveProfileKey)
    end

    local addon = _G.H3z0UI
    if addon and addon.BackwardsCompat then
        addon:BackwardsCompat()
    end

    if ns.Migrations and ns.Migrations.RunLate then
        ns.Migrations.RunLate(self.db)
    end

    if pins and type(pins.ApplyProfileFeaturePins) == "function" then
        pins:ApplyProfileFeaturePins(self.db)
        if type(pins.ApplyAllForDB) == "function" then
            pins:ApplyAllForDB(self.db)
        end
    end

    if self.CleanupFontRegistry then
        self:CleanupFontRegistry()
    end

    local profileScaleChanged = false
    local function FinalizeProfileScale(scale)
        self.uiscale = scale or UIParent:GetScale()
        self.screenWidth, self.screenHeight = GetScreenWidth(), GetScreenHeight()
        if self.RefreshAllFonts then
            self:RefreshAllFonts()
        end
        if ns.UIKit and ns.UIKit.RefreshScaleBoundWidgets then
            ns.UIKit.RefreshScaleBoundWidgets()
        end
    end
    local function DeferUIScale(scale)
        H3z0UICore._pendingUIScale = scale
        if not H3z0UICore._scaleRegenFrame then
            H3z0UICore._scaleRegenFrame = CreateFrame("Frame")
            H3z0UICore._scaleRegenFrame:SetScript("OnEvent", function(self)
                if H3z0UICore._pendingUIScale and not InCombatLockdown() then
                    local ok = ns.SafeCallMethod("defer-ooc", UIParent, "SetScale", H3z0UICore._pendingUIScale)
                    if ok then
                        FinalizeProfileScale(H3z0UICore._pendingUIScale)
                        H3z0UICore._pendingUIScale = nil
                        self:UnregisterAllEvents()
                    end
                end
            end)
        end
        H3z0UICore._scaleRegenFrame:RegisterEvent("PLAYER_REGEN_ENABLED")
        H3z0UICore._scaleRegenFrame:RegisterEvent("PLAYER_ENTERING_WORLD")
    end
    local function ApplyUIScale(scale)
        if InCombatLockdown() then
            DeferUIScale(scale)
        else
            local ok = ns.SafeCallMethod("defer-ooc", UIParent, "SetScale", scale)
            if not ok then
                DeferUIScale(scale)
            else
                FinalizeProfileScale(scale)
            end
        end
    end

    if self.db.profile.general then
        local newProfileScale = self.db.profile.general.uiScale

        if not newProfileScale or newProfileScale == 0 then
            local scaleToUse = self._preservedUIScale

            if not scaleToUse then
                if self.GetSmartDefaultScale then
                    scaleToUse = self:GetSmartDefaultScale()
                else
                    scaleToUse = ResolveSmartDefaultScale()
                end
            end

            self.db.profile.general.uiScale = scaleToUse
            ApplyUIScale(scaleToUse)
        else
            local currentScale = UIParent:GetScale()
            if currentScale and math.abs(newProfileScale - currentScale) > 0.001 then
                profileScaleChanged = true
            end

            ApplyUIScale(newProfileScale)
            self._preservedUIScale = newProfileScale
        end
    end

    if self._preservedPanelScale then
        self.db.profile.configPanelScale = self._preservedPanelScale
    end
    if self._preservedPanelAlpha then
        self.db.profile.configPanelAlpha = self._preservedPanelAlpha
    end

    if H3z0UI.GUI and H3z0UI.GUI.MainFrame then
        if type(H3z0UI.GUI.TeardownFrameTree) == "function" then
            ns.SafeCallMethod("bulkhead", H3z0UI.GUI, "TeardownFrameTree", H3z0UI.GUI.MainFrame, { includeRoot = true })
        else
            ns.SafeCallMethod("bulkhead", H3z0UI.GUI.MainFrame, "Hide")
            ns.SafeCallMethod("bulkhead", H3z0UI.GUI.MainFrame, "SetParent", nil)
        end
        H3z0UI.GUI.MainFrame = nil
        H3z0UI.GUI.SettingsRegistry = {}
        H3z0UI.GUI.SettingsRegistryKeys = {}
    end

    if self.RefreshAll then
        ns.SafeCallMethod("bulkhead", self, "RefreshAll")
    end

    if H3z0UICore.Minimap then
        C_Timer.After(0.1, function()
            if H3z0UICore.Minimap.Refresh then
                H3z0UICore.Minimap:Refresh()
            end
        end)
    end

    if ns.Migrations and ns.Migrations.ResetCastbarPreviewModes then
        ns.Migrations.ResetCastbarPreviewModes(self.db.profile)
    end

    if _G.H3z0UI_RefreshSpecProfilesTab then
        _G.H3z0UI_RefreshSpecProfilesTab()
    end

    local refreshGroups = { "cooldowns", "frames", "castbars", "qol", "combat", "trackers", "data", "chat", "character", "utility", "ui", "anchoring", "bags" }
    C_Timer.After(0.2, function()
        if ns.Registry then
            for _, group in ipairs(refreshGroups) do
                ns.Registry:RefreshAll(group)
            end
        end
        self:ShowProfileChangeNotification()
    end)

    C_Timer.After(0.5, function()
        if ns.Registry then
            ns.Registry:RefreshAll("skinning")
        end
        if _G.H3z0UI_RefreshStatusTrackingBarSkin then
            _G.H3z0UI_RefreshStatusTrackingBarSkin()
        end
    end)

    C_Timer.After(1.0, function()
        if not InCombatLockdown() then
            RepositionFramesAfterScale()
        end
    end)

    if profileScaleChanged then
        C_Timer.After(1.8, function()
            if InCombatLockdown() then
                return
            end

            if ns.Registry then
                for _, group in ipairs(refreshGroups) do
                    ns.Registry:RefreshAll(group)
                end
            end

            RepositionFramesAfterScale()
        end)
    end

    if ns.AddonLoader then
        ns.AddonLoader:LoadEnabledLODModules()
    end
end

function H3z0UICore:ShowProfileChangeNotification()
    local profileName = self.db and self.db:GetCurrentProfile() or "Unknown"
    print(ns.L["|cff60A5FAH3z0UI:|r Profile switched to |cFFFFD700%s|r. Use |cFFFFD700/editmode|r to adjust frame positions."]:format(profileName))
end

H3z0UICore._editModeEnterCallbacks = {}
H3z0UICore._editModeExitCallbacks = {}
H3z0UICore._postInitializeCallbacks = H3z0UICore._postInitializeCallbacks or {}
H3z0UICore._postEnableCallbacks = H3z0UICore._postEnableCallbacks or {}

function H3z0UICore:RegisterEditModeEnter(callback)
    local um = ns.H3z0UI_LayoutMode
    if um then
        um:RegisterEnterCallback(callback)
    else
        table.insert(self._editModeEnterCallbacks, callback)
    end
end

function H3z0UICore:RegisterEditModeExit(callback)
    local um = ns.H3z0UI_LayoutMode
    if um then
        um:RegisterExitCallback(callback)
    else
        table.insert(self._editModeExitCallbacks, callback)
    end
end

function H3z0UICore:RegisterPostInitialize(callback)
    if type(callback) ~= "function" then
        return
    end
    if self._didInitialize then
        ns.SafeCall("bulkhead", callback, self)
        return
    end
    table.insert(self._postInitializeCallbacks, callback)
end

function H3z0UICore:RegisterLayoutModeEnter(callback)
    return self:RegisterEditModeEnter(callback)
end

function H3z0UICore:RegisterLayoutModeExit(callback)
    return self:RegisterEditModeExit(callback)
end

function H3z0UICore:RegisterPostEnable(callback)
    if type(callback) ~= "function" then
        return
    end
    if self._didEnable then
        ns.SafeCall("bulkhead", callback, self)
        return
    end
    table.insert(self._postEnableCallbacks, callback)
end

function H3z0UICore:OnEnable()
    -- the game's own /reload is left alone: replacing it makes every /reload (typed or from a
    -- button) run as addon code, which Forever blocks

    if self.InitializePixelPerfect then
        self:InitializePixelPerfect()
    end

    ns._inInitSafeWindow = true

    if self.ApplyUIScale then
        self:ApplyUIScale()
    elseif self.db.profile.general then
        local savedScale = self.db.profile.general.uiScale
        local scaleToApply
        if savedScale and savedScale > 0 then
            scaleToApply = savedScale
        else
            scaleToApply = ResolveSmartDefaultScale()
            self.db.profile.general.uiScale = scaleToApply
        end
        UIParent:SetScale(scaleToApply)
    end

    self._preservedUIScale = UIParent:GetScale()
    self._preservedPanelScale = self.db.profile.configPanelScale
    self._preservedPanelAlpha = self.db.profile.configPanelAlpha

    local function ApplyFrameOverrides()
        if ns.H3z0UI_Anchoring then
            ns.H3z0UI_Anchoring:ApplyAllFrameAnchors()
        end
    end

    if H3z0UI.BuffBorders and H3z0UI.BuffBorders.Init then
        H3z0UI.BuffBorders.Init()
    end

    if ns.AddonLoader and ns.AddonLoader.LoadEnabledLODModulesEager then
        ns.AddonLoader:LoadEnabledLODModulesEager()
    end

    if self.Minimap and self.Minimap.InitializeOnce then
        self.Minimap:InitializeOnce()
    end

    if self.InfoBar and self.InfoBar.ApplyAll then
        self.InfoBar:ApplyAll()
    end

    ApplyFrameOverrides()

    ns._inInitSafeWindow = false

    RunAfterFirstFrame(function()
        self:HookEditMode()
    end, 0.1)

    RunAfterFirstFrame(function()
        if self.Alerts and self.db.profile.general then
            self.Alerts:Initialize()
        end
        if self.ApplyGlobalFont then
            self:ApplyGlobalFont()
        end
        if self.ApplyGlobalDefaultFont then
            self:ApplyGlobalDefaultFont()
        end
        ApplyFrameOverrides()
    end, 0.2)

    RunAfterFirstFrame(function()
        local RefreshUIHider = _G.H3z0UI_RefreshUIHider
        local RefreshBuffBorders = _G.H3z0UI_RefreshBuffBorders
        if RefreshUIHider then
            RefreshUIHider()
        end
        if RefreshBuffBorders then
            RefreshBuffBorders()
        end
        ApplyFrameOverrides()
    end, 0.35)

    RunAfterFirstFrame(function()
        ApplyFrameOverrides()
    end, 0.8)

    RunAfterFirstFrame(function()
        if ns.H3z0UI_Anchoring then
            ns.H3z0UI_Anchoring:RegisterAllFrameTargets()
        end
        ApplyFrameOverrides()
    end, 1.0)

    self:SetupEncounterWarningsSecretValuePatch()
end

function H3z0UICore:OpenConfig()
    if H3z0UI and H3z0UI.OpenOptions then
        H3z0UI:OpenOptions()
    end
end

function H3z0UICore:CreateMinimapButton()
    local LDB = LibStub("LibDataBroker-1.1", true)
    local LibDBIcon = LibStub("LibDBIcon-1.0", true)

    if not LDB or not LibDBIcon then
        return
    end

    if not self.db.profile.minimapButton then
        self.db.profile.minimapButton = {
            hide = false,
        }
    end

    local dataObj = LDB:NewDataObject(ADDON_NAME, {
        type = "launcher",
        icon = ns.Helpers.AssetPath .. "minimap_icon.tga",
        label = "H3z0UI",
        OnClick = function(clickedframe, button)
            if button == "LeftButton" then
                self:OpenConfig()
            elseif button == "RightButton" then
                if _G.H3z0UI_ToggleLayoutMode then
                    _G.H3z0UI_ToggleLayoutMode()
                end
            end
        end,
        OnTooltipShow = function(tooltip)
            tooltip:SetText("|cFF30D1FFH3z0UI|r")
            tooltip:AddLine(ns.L["Left-click to open configuration"], 1, 1, 1)
            tooltip:AddLine(ns.L["Right-click to toggle Edit Mode"], 1, 1, 1)
        end,
    })

    LibDBIcon:Register(ADDON_NAME, dataObj, self.db.profile.minimapButton)
end

function H3z0UICore:HookEditMode()
    if self.__editModeHooked then return end
    self.__editModeHooked = true

    if EditModeManagerFrame then
        local _bossContainerScaledSidesHooked = false

        local _editModeSuppressedFrames = {}
        local _editModeSuppressedFrameNames = {
            "PlayerFrame", "PartyFrame",
            "BossTargetFrameContainer",
            "BuffFrame", "DebuffFrame",
            "MainMenuBar", "MainActionBar",
            "MultiBarBottomLeft", "MultiBarBottomRight",
            "MultiBarRight", "MultiBarLeft",
            "MultiBar5", "MultiBar6", "MultiBar7",
            "StanceBar", "MicroMenuContainer", "BagsBar",
            "PetActionBar", "ExtraAbilityContainer",
            "ExtraActionBarFrame", "ZoneAbilityFrame",
            "OverrideActionBar", "MainMenuBarVehicleLeaveButton",
            "ObjectiveTrackerFrame",
            "DurabilityFrame",
            "SwingTimerMainHandFrame", "SwingTimerOffHandFrame", "SwingTimerRangedFrame",
            "PlayerCastingBarFrame",
            "GameTooltipDefaultContainer",
        }

        local function ShouldSuppressEditModeFrame(name)
            if name == "PartyFrame" then
                local gfDB = H3z0UI.db and H3z0UI.db.profile and H3z0UI.db.profile.h3z0uiGroupFrames
                return gfDB and gfDB.enabled ~= false
            end
            return true
        end

        local function SuppressEditModeSelection(frame)
            if not frame then return end
            ns.SafeCallMethodIfPresent("best-effort-style", frame, "ClearHighlight")
            local selection = frame.Selection
            ns.SafeCallMethodIfPresent("best-effort-style", selection, "Hide")
            ns.SafeCallMethodIfPresent("best-effort-style", EditModeMagnetismManager, "UnregisterFrame", frame)
        end

        local function InstallEditModeSuppression()
            for _, name in ipairs(_editModeSuppressedFrameNames) do
                if ShouldSuppressEditModeFrame(name) then
                    local frame = _G[name]
                    if frame and not _editModeSuppressedFrames[frame] then
                        _editModeSuppressedFrames[frame] = true
                        if frame.HighlightSystem then
                            hooksecurefunc(frame, "HighlightSystem", function(f)
                                SuppressEditModeSelection(f)
                            end)
                        end
                        if frame.SelectSystem then
                            hooksecurefunc(frame, "SelectSystem", function(f)
                                SuppressEditModeSelection(f)
                            end)
                        end
                        SuppressEditModeSelection(frame)
                    end
                end
            end
        end

        local suppressFrame = CreateFrame("Frame")
        suppressFrame:RegisterEvent("PLAYER_ENTERING_WORLD")
        suppressFrame:SetScript("OnEvent", function(f)
            f:UnregisterAllEvents()
            InstallEditModeSuppression()
        end)

        hooksecurefunc(EditModeManagerFrame, "EnterEditMode", function()
            InstallEditModeSuppression()
            C_Timer.After(0, function()
                for _, name in ipairs(_editModeSuppressedFrameNames) do
                    if ShouldSuppressEditModeFrame(name) then
                        local frame = _G[name]
                        SuppressEditModeSelection(frame)
                    end
                end
            end)

            if not InCombatLockdown() and BossTargetFrameContainer and not _bossContainerScaledSidesHooked then
                if BossTargetFrameContainer.GetScaledSelectionSides then
                    local original = BossTargetFrameContainer.GetScaledSelectionSides
                    BossTargetFrameContainer.GetScaledSelectionSides = function(frame)
                        local left = frame:GetLeft()
                        if left == nil then
                            return -10000, -9999, 10000, 10001
                        end
                        return original(frame)
                    end
                    _bossContainerScaledSidesHooked = true
                end
            end
        end)

        hooksecurefunc(EditModeManagerFrame, "ExitEditMode", function()
            C_Timer.After(0.15, function()
                for _, barName in ipairs({"H3z0UIPowerBar", "H3z0UISecondaryPowerBar"}) do
                    local bar = _G[barName]
                    if bar and bar.editOverlay and bar.editOverlay:IsShown() then
                        bar.editOverlay:Hide()
                    end
                end
            end)
        end)
    end

    local combatEndFrame = CreateFrame("Frame")
    combatEndFrame:RegisterEvent("PLAYER_REGEN_ENABLED")
    combatEndFrame:SetScript("OnEvent", function(frame, event)
        if event == "PLAYER_REGEN_ENABLED" then
            C_Timer.After(0.3, function()
                local ApplyAllFrameAnchors = _G.H3z0UI_ApplyAllFrameAnchors
                if ApplyAllFrameAnchors then
                    ApplyAllFrameAnchors()
                end
            end)
        end
    end)
end

function H3z0UICore:SetupEncounterWarningsSecretValuePatch()
    if self.__encounterWarningsPatchSetup then return end
    self.__encounterWarningsPatchSetup = true

    local function TryPatch()
        if self.__encounterWarningsPatched then return true end
        if not EncounterWarningsTextElementMixin
            or type(EncounterWarningsTextElementMixin.Init) ~= "function"
            or not EncounterWarningsViewElementMixin
            or not EncounterWarningsUtil then
            return false
        end

        local originalInit = EncounterWarningsTextElementMixin.Init
        EncounterWarningsTextElementMixin.Init = function(textElement, encounterWarningInfo, parentView)
            local ok, err = pcall(originalInit, textElement, encounterWarningInfo, parentView)
            if ok then
                return
            end

            if type(err) == "string" and err:find("secret value") then
                pcall(EncounterWarningsViewElementMixin.Init, textElement, encounterWarningInfo, parentView)

                local maximumTextSize = EncounterWarningsUtil.GetMaximumTextSizeForSeverity(encounterWarningInfo.severity)
                if type(maximumTextSize) ~= "table" then
                    maximumTextSize = { width = 0, height = 0 }
                end
                local textFontObject = EncounterWarningsUtil.GetFontObjectForSeverity(encounterWarningInfo.severity)
                local textColor = EncounterWarningsUtil.GetTextColorForSeverity(encounterWarningInfo.severity)

                if textFontObject then
                    textElement:SetFontObject(textFontObject)
                end
                if textColor and textColor.GetRGB then
                    textElement:SetTextColor(textColor:GetRGB())
                end
                textElement:SetTextScale(1)

                local setOk = pcall(textElement.SetTextToFit, textElement, encounterWarningInfo.text)
                if not setOk then
                    pcall(textElement.SetText, textElement, "")
                end

                local maxHeight = maximumTextSize.height or 0
                local maxWidth = maximumTextSize.width or 0
                textElement:SetHeight(maxHeight)

                local widthOk, tooWide = pcall(function()
                    return textElement:GetStringWidth() > maxWidth
                end)
                if widthOk and tooWide then
                    textElement:SetWidth(maxWidth)
                    pcall(textElement.ScaleTextToFit, textElement)
                end
                return
            end

            error(err, 0)
        end

        self.__encounterWarningsPatched = true
        return true
    end

    local patched = TryPatch()

    self._didEnable = true
    for _, callback in ipairs(self._postEnableCallbacks or {}) do
        ns.SafeCall("bulkhead", callback, self)
    end

    if patched then
        return
    end

    local patchFrame = CreateFrame("Frame")
    patchFrame:RegisterEvent("ADDON_LOADED")
    patchFrame:RegisterEvent("PLAYER_ENTERING_WORLD")
    patchFrame:SetScript("OnEvent", function(_, event, addonName)
        if event == "ADDON_LOADED" and addonName == "Blizzard_EncounterWarnings" then
            if TryPatch() then
                patchFrame:UnregisterAllEvents()
            end
        elseif event == "PLAYER_ENTERING_WORLD" then
            patchFrame:UnregisterEvent("PLAYER_ENTERING_WORLD")
            if not self.__encounterWarningsPatched then
                TryPatch()
            end
            if self.__encounterWarningsPatched then
                patchFrame:UnregisterAllEvents()
            end
        end
    end)

    self.__encounterWarningsPatchFrame = patchFrame
end

function H3z0UI:GetAddonAccentColor()
    local db = H3z0UI.db and H3z0UI.db.profile
    if not db then
        return 0.376, 0.647, 0.980, 1
    end
    local preset = db.general and db.general.themePreset
    if preset and H3z0UI.GUI and H3z0UI.GUI.ResolveThemePreset then
        local r, g, b = H3z0UI.GUI:ResolveThemePreset(preset)
        return r, g, b, 1
    end
    local c = (db.general and db.general.addonAccentColor)
        or db.addonAccentColor
        or {0.376, 0.647, 0.980, 1}
    return c[1], c[2], c[3], c[4] or 1
end

function H3z0UI:GetSkinColor()
    local db = H3z0UI.db and H3z0UI.db.profile
    if not db then
        return 0.376, 0.647, 0.980, 1
    end

    local preset = db.general and db.general.themePreset
    if preset and H3z0UI.GUI and H3z0UI.GUI.ResolveThemePreset then
        local r, g, b = H3z0UI.GUI:ResolveThemePreset(preset)
        return r, g, b, 1
    end

    if db.general and db.general.skinUseClassColor then
        local _, class = UnitClass("player")
        local color = ns.Helpers and ns.Helpers.GetClassColorTable(class)
        if color then
            return color.r, color.g, color.b, 1
        end
    end

    local c = (db.general and db.general.addonAccentColor)
        or db.addonAccentColor
        or {0.376, 0.647, 0.980, 1}
    return c[1], c[2], c[3], c[4] or 1
end

function H3z0UI:GetSkinBgColor()
    local db = H3z0UI.db and H3z0UI.db.profile
    if not db or not db.general then
        return 0.05, 0.05, 0.05, 0.95
    end

    local c = db.general.skinBgColor or { 0.105, 0.125, 0.16, 0.97 }
    if ns.Round and ns.Round.ApplyUiColor then ns.Round.ApplyUiColor() end
    -- the old black defaults show as slate (same as the bags)
    local function isOld(v) return math.abs((c[1] or 0) - v) < 0.002 and math.abs((c[2] or 0) - v) < 0.002 and math.abs((c[3] or 0) - v) < 0.002 end
    if isOld(0.05) or isOld(0.008) then return 0.105, 0.125, 0.16, 0.97 end
    if ns.Round and ns.Round.DarkBg then
        local r, g, b = ns.Round.DarkBg(c[1], c[2], c[3])
        return r, g, b, c[4] or 0.95
    end
    return c[1], c[2], c[3], c[4] or 0.95
end

function H3z0UICore:RefreshAll()
    self:UpdatePowerBar()
    self:UpdateSecondaryPowerBar()
    if self.ApplyGlobalFont then
        self:ApplyGlobalFont()
    end
    if self.ApplyGlobalDefaultFont then
        self:ApplyGlobalDefaultFont()
    end
    local RefreshSkyriding = _G.H3z0UI_RefreshSkyriding
    if RefreshSkyriding then
        RefreshSkyriding()
    end
end
