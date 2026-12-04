local ADDON_NAME, ns = ...
local env = ns.ActionBarsEnv
env.ADDON_NAME = ADDON_NAME
env.ns = ns
env.SetChunkEnv(1, env)

---@diagnostic disable: lowercase-global -- SetChunkEnv installs a setfenv

function CreateEditOverlay(container, barKey)
    local overlay = CreateFrame("Frame", nil, container, "BackdropTemplate")
    overlay:SetAllPoints(container)
    ns.SkinBase.ApplyPixelBackdrop(overlay, 2, true, false, {0.376, 0.647, 0.980, 1}, {0.2, 0.8, 0.6, 0.3})
    overlay:EnableMouse(true)
    overlay:SetMovable(true)
    overlay:RegisterForDrag("LeftButton")
    overlay:SetFrameStrata("HIGH")
    overlay:Hide()

    local text = overlay:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
    text:SetPoint("CENTER")
    local displayName = barKey:gsub("bar", "Bar ")
    text:SetText(displayName)
    overlay.label = text

    overlay:SetScript("OnDragStart", function()
        container:StartMoving()
    end)

    overlay:SetScript("OnDragStop", function()
        container:StopMovingOrSizing()
        SaveContainerPosition(barKey)
    end)

    return overlay
end

function EnsureEditOverlay(barKey)
    local container = ActionBarsOwned.containers[barKey]
    if not container then return nil end

    local overlay = ActionBarsOwned.editOverlays[barKey]
    if not overlay then
        overlay = CreateEditOverlay(container, barKey)
        ActionBarsOwned.editOverlays[barKey] = overlay
    end

    return overlay
end

function SetEditOverlayVisible(barKey, visible)
    local overlay = EnsureEditOverlay(barKey)
    if not overlay then return end

    if visible then
        overlay:Show()
    else
        overlay:Hide()
    end
end

function OnEditModeEnter()
    ActionBarsOwned.editModeActive = true
    if ActionBarsOwned.HideOwnedFlyout then
        ActionBarsOwned.HideOwnedFlyout()
    end

    for _, barKey in ipairs(ALL_MANAGED_BAR_KEYS) do
        local container = ActionBarsOwned.containers[barKey]
        if container then
            container:SetMovable(true)

            local state = GetOwnedBarFadeState(barKey)
            state.isFading = false
            CancelOwnedBarFadeTimers(state)
            SetOwnedBarAlpha(barKey, 1)

            SetEditOverlayVisible(barKey, true)
        end
    end
end

function OnEditModeExit()
    ActionBarsOwned.editModeActive = false

    for _, barKey in ipairs(ALL_MANAGED_BAR_KEYS) do
        if ActionBarsOwned.editOverlays[barKey] then
            ActionBarsOwned.editOverlays[barKey]:Hide()
        end

        SaveContainerPosition(barKey)
        LayoutNativeButtons(barKey)
        SetupOwnedBarMouseover(barKey)
    end
end

function IsVehicleBarActive()
    return SecureCmdOptionParse("[overridebar][vehicleui] hide; show") == "hide"
end

function IsPetBattleActive()
    return C_PetBattles and C_PetBattles.IsInBattle and C_PetBattles.IsInBattle()
end

function ApplyBarOverrideBindings(barKey)
    if ActionBarsOwned.useNativeButtons then return end
    if InCombatLockdown() and not inInitSafeWindow then
        ActionBarsOwned.pendingBindings = true
        return
    end

    local container = ActionBarsOwned.containers[barKey]
    if not container then return end

    ClearOverrideBindings(container)

    if barKey == "bar1" and IsVehicleBarActive() then
        return
    end

    if IsPetBattleActive() then
        return
    end

    if ActionBarsOwned._inHousing then
        return
    end

    local buttons = ActionBarsOwned.nativeButtons[barKey]
    local prefix = BINDING_COMMANDS[barKey]
    if not buttons or not prefix then return end

    for i, btn in ipairs(buttons) do
        local command = prefix .. i
        for ki = 1, select("#", GetBindingKey(command)) do
            local key = select(ki, GetBindingKey(command))
            if key then
                local existing = GetBindingAction(key, true)
                if not existing or existing == "" or existing == command then
                    local vBtn = ((barKey == "pet" or barKey == "stance") or btn:GetAttribute("gse-button"))
                        and "LeftButton" or "Keybind"
                    SetOverrideBindingClick(container, false, key, btn:GetName(), vBtn)
                end
            end
        end
    end
end

function ApplyAllOverrideBindings()
    for _, barKey in ipairs(ALL_MANAGED_BAR_KEYS) do
        ApplyBarOverrideBindings(barKey)
    end
end

ApplyBar1OverrideBindings = function() ApplyBarOverrideBindings("bar1") end

function BuildPagingCondition()
    local parts = {}
    table.insert(parts, "[overridebar] override")
    table.insert(parts, "[vehicleui][possessbar][shapeshift] possess")
    table.insert(parts, "[bonusbar:5] 11")
    for i = 4, 1, -1 do
        table.insert(parts, "[bonusbar:" .. i .. "] " .. (6 + i))
    end
    -- action bar pages (Shift+1..6, Shift+mouse wheel, the page arrows) only when asked for:
    -- page 4 puts the buttons of Bar 5 on Bar 1 and page 3 / 5 / 6 the ones of other bars,
    -- which looks like Bar 1 turned into another bar
    local g = GetGlobalSettings and GetGlobalSettings()
    if g and g.allowBarPaging == true then
        for i = 6, 2, -1 do
            table.insert(parts, "[bar:" .. i .. "] " .. i)
        end
    end
    table.insert(parts, "1")
    return table.concat(parts, "; ")
end

local bar1PagingContainer
-- builds the page rule again (after the setting changed); waits for the end of combat
function ApplyBar1PagingDriver()
    local container = bar1PagingContainer
    if not container then return end
    if InCombatLockdown() then
        if not ApplyBar1PagingDriverQueued then
            ApplyBar1PagingDriverQueued = true
            local f = CreateFrame("Frame")
            f:RegisterEvent("PLAYER_REGEN_ENABLED")
            f:SetScript("OnEvent", function(self)
                self:UnregisterAllEvents()
                ApplyBar1PagingDriverQueued = false
                ApplyBar1PagingDriver()
            end)
        end
        return
    end
    RegisterStateDriver(container, "page", BuildPagingCondition())
    local g = GetGlobalSettings and GetGlobalSettings()
    -- paging off: the game's own page goes back to 1 too
    if not (g and g.allowBarPaging == true) and GetActionBarPage and ChangeActionBarPage
        and GetActionBarPage() ~= 1 then
        pcall(ChangeActionBarPage, 1)
    end
end
_G.H3z0UI_ApplyBar1Paging = function() ApplyBar1PagingDriver() end

bar1PagingInitialized = false

function SetupBar1Paging(container)
    if bar1PagingInitialized then return end
    bar1PagingInitialized = true

    bar1PagingContainer = container
    container:Execute([[self:SetAttribute("h3z0ui-action-page", 1)]])
    container:SetAttribute("_onstate-page", [[
        local page = newstate
        if page == "override" then
            if HasVehicleActionBar and HasVehicleActionBar() then
                page = GetVehicleBarIndex()
            elseif HasOverrideActionBar and HasOverrideActionBar() then
                page = GetOverrideBarIndex()
            elseif HasTempShapeshiftActionBar and HasTempShapeshiftActionBar() then
                page = GetTempShapeshiftBarIndex()
            else
                page = 1
            end
        elseif page == "possess" then
            if HasVehicleActionBar and HasVehicleActionBar() then
                page = GetVehicleBarIndex()
            elseif HasOverrideActionBar and HasOverrideActionBar() then
                page = GetOverrideBarIndex()
            elseif HasTempShapeshiftActionBar and HasTempShapeshiftActionBar() then
                page = GetTempShapeshiftBarIndex()
            elseif HasBonusActionBar and HasBonusActionBar() then
                page = GetBonusBarIndex()
            else
                page = 1
            end
        end
        page = tonumber(page) or 1
        self:SetAttribute("h3z0ui-action-page", page)
        local offset = (page - 1) * 12
        control:ChildUpdate("offset", offset)
    ]])
    RegisterStateDriver(container, "page", BuildPagingCondition())
end

function SetupSecureActionFlagRefresh(container)
    if not container or container._h3z0uiActionFlagRefreshSetup then return end
    container._h3z0uiActionFlagRefreshSetup = true
    container:SetAttribute("h3z0ui-refresh-target", nil)
    container:SetAttribute("_onattributechanged", [[
        if name ~= "h3z0ui-refresh-target" then return end
        local ref = value and self:GetFrameRef(value)
        if ref then
            ref:RunAttribute("H3z0UI_UpdateActionFlags")
        end
    ]])
end
