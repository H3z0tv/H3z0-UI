local ADDON_NAME, ns = ...

local Helpers = ns.Helpers

local PREVIEW_HP = 65
local PREVIEW_ABSORB = 12
local PREVIEW_HEAL = 22
local PREVIEW_POWER = 55
local PREVIEW_ABS_TEXT = "1.4M"
local PREVIEW_ABSORB_TEXT = "+240K"
local PREVIEW_EXECUTE_ALPHA = 0.75
local CAST_PROGRESS = 0.62

local PREVIEW_BASE_OFFSET_X = 0
local PREVIEW_BASE_OFFSET_Y = 0
local PREVIEW_MEASURE_ATTEMPTS = 4
local previewZoom = 2   -- H3z0 UI: the preview is always 2x

local PREVIEW_DEFAULT_STATE = {
    reaction = "hostile",
    isTarget = true,
    inCombat = true,
    casting = true,
}

local state = {
    host = nil,
    plate = nil,
    offsetX = PREVIEW_BASE_OFFSET_X,
    offsetY = PREVIEW_BASE_OFFSET_Y,
    extentW = nil,
    extentH = nil,
    observer = nil,
    preview = nil,
    byHost = setmetatable({}, { __mode = "k" }),
}

local PreviewDriver = {}

local FAKE_STATE = {
    petMinion    = { isMinion = true,  reaction = 2, classification = "normal",    isPlayer = false, name = "Voidwalker" },
    friendly     = { isMinion = false, reaction = 5, classification = "normal",    isPlayer = true,  name = "Ally" },
    bossElite    = { isMinion = false, reaction = 2, classification = "worldboss", isPlayer = false, name = "Boss" },
    minorTrivial = { isMinion = false, reaction = 2, classification = "minus",     isPlayer = false, name = "Critter" },
    enemyPlayer  = { isMinion = false, reaction = 2, classification = "normal",    isPlayer = true,  name = "Rival" },
    enemyNPC     = { isMinion = false, reaction = 2, classification = "normal",    isPlayer = false, name = "Target Dummy" },
}
PreviewDriver.FAKE_STATE = FAKE_STATE

local selectedType = nil

local function NP()
    return ns.H3z0UI_Nameplates
end

local function SelectedType()
    if selectedType then return selectedType end
    local np = NP()
    local plateType = np and np.PlateType
    return (plateType and plateType.DEFAULT_KEY)
        or (plateType and plateType.ORDER and plateType.ORDER[1])
        or "enemyNPC"
end

local function PreviewState()
    return state.preview or PREVIEW_DEFAULT_STATE
end

local function PlayerClassToken()
    if type(UnitClass) ~= "function" then return nil end
    local ok, _, token = pcall(UnitClass, "player")
    if ok and type(token) == "string" then return token end
    return nil
end

local function GetSettings()
    local profile = Helpers and Helpers.GetProfile and Helpers.GetProfile()
    return profile and profile.nameplates or nil
end

local function GetTypeSettings(plate)
    local np = NP()
    if not (np and np.GetTypeSettings) then return nil end
    return np.GetTypeSettings(plate)
end

local function FriendlyIsOff(settings)
    local friendlySettings = settings and settings.friendly
    return type(friendlySettings) == "table" and friendlySettings.enabled == false
end

local function ReactionNameFor(value)
    if type(value) ~= "number" then return "hostile" end
    if value >= 5 then return "friendly" end
    if value == 4 then return "neutral" end
    return "hostile"
end

local function StampPreviewType(plate, settings)
    local key = SelectedType()
    local fake = FAKE_STATE[key] or {}
    plate.npType = key
    local np = NP()
    local typeSettings = GetTypeSettings(plate)
    local mode = (np and np.ResolveRenderMode and np.ResolveRenderMode(typeSettings)) or "bars"
    if key == "friendly" and FriendlyIsOff(settings) then mode = "off" end
    plate.npRenderMode = mode
    plate.npIsTarget = PreviewState().isTarget == true
    plate.npReaction = ReactionNameFor(fake.reaction)
    plate.npIsPlayer = fake.isPlayer == true
    plate.npClassToken = plate.npIsPlayer and PlayerClassToken() or nil
end

local function ResolvePreviewElements(settings)
    local NPAuras = ns.H3z0UI_Nameplates and ns.H3z0UI_Nameplates.Auras
    return (NPAuras and NPAuras.ResolveElements and NPAuras.ResolveElements(settings, true)) or {}
end

local function MakeAuraPin(plate)
    local H3z0UICore = ns.Addon
    return function(element)
        local AuraGlue = ns.AuraGlue or (_G.H3z0UI and _G.H3z0UI.AuraGlue)
        if not (AuraGlue and AuraGlue.ElementProfile) then return nil end
        return AuraGlue.ElementProfile(element), element.anchor or "TOP",
            H3z0UICore:Pixels(element.offsetX or 0, plate),
            H3z0UICore:Pixels(element.offsetY or 0, plate)
    end
end

local function PaintFakeAuras(plate, settings)
    local Preview = ns.AuraPreview or (_G.H3z0UI and _G.H3z0UI.AuraPreview)
    if not Preview then return end
    local np = NP()
    if np and np.IsLightweightMode and np.IsLightweightMode(plate.npRenderMode) then
        Preview.Show(plate, {}, {
            anchorTo = plate.healthBar,
            resolve = MakeAuraPin(plate),
        })
        return
    end
    Preview.Show(plate, ResolvePreviewElements(settings), {
        anchorTo = plate.healthBar,
        resolve = MakeAuraPin(plate),
    })
end

local function PaintFakeData(plate, settings)
    local np = NP()
    local H3z0UICore = ns.Addon

    local ps = PreviewState()
    local colors = settings.colors or {}

    local hp = PREVIEW_HP
    if ps.execute == true then
        local threshold = tonumber(colors.executeThreshold) or 35
        hp = math.max(5, threshold - 10)
    end

    plate.healthBar:SetMinMaxValues(0, 100)
    plate.healthBar:SetValue(hp)
    local reaction = ps.reaction
    if reaction == nil or reaction == PREVIEW_DEFAULT_STATE.reaction then
        reaction = plate.npReaction or PREVIEW_DEFAULT_STATE.reaction
    end
    local isPlayer = (ps.player == true) or (plate.npIsPlayer == true)
    local fakeState = {
        npReaction = (reaction == "tapped") and "hostile" or reaction,
        npInCombat = ps.inCombat ~= false,
        npIsPlayer = isPlayer,
        npTapDenied = reaction == "tapped",
        npIsQuest = ps.quest == true,
        npIsTarget = ps.isTarget == true,
        npIsFocus = ps.isFocus == true,
        npThreat = (ps.aggro == true) and "high" or nil,
        npClassToken = isPlayer and (plate.npClassToken or PlayerClassToken()) or nil,
    }
    if np.Colors then
        local r, g, b = np.Colors.Resolve(fakeState, settings,
            { role = "DAMAGER", inInstance = ps.aggro == true })
        plate.healthBar:SetStatusBarColor(r, g, b)
    end

    local absorbS = settings.absorbs or {}
    if plate.absorbBar then
        if absorbS.enabled ~= false then
            plate.absorbBar:SetMinMaxValues(0, 100)
            plate.absorbBar:SetValue(PREVIEW_ABSORB)
            plate.absorbBar:Show()
        else
            plate.absorbBar:Hide()
        end
    end
    if plate.npAbsorbText then
        if plate.npAbsorbTextEnabled and absorbS.enabled ~= false then
            plate.npAbsorbText:SetText(PREVIEW_ABSORB_TEXT)
            plate.npAbsorbText:Show()
        else
            plate.npAbsorbText:Hide()
        end
    end

    if plate.healPredictBar then
        if plate.npHealPredictEnabled then
            plate.healPredictBar:SetMinMaxValues(0, 100)
            plate.healPredictBar:SetValue(PREVIEW_HEAL)
            plate.healPredictBar:Show()
        else
            plate.healPredictBar:Hide()
        end
    end

    if plate.powerBar then
        if plate.npPowerBarEnabled then
            plate.powerBar:SetMinMaxValues(0, 100)
            plate.powerBar:SetValue(PREVIEW_POWER)
            local pc = _G.PowerBarColor and _G.PowerBarColor["MANA"]
            if pc then
                plate.powerBar:SetStatusBarColor(pc.r or 0.3, pc.g or 0.5, pc.b or 0.9)
            else
                plate.powerBar:SetStatusBarColor(0.3, 0.5, 0.9)
            end
            plate.powerBar:Show()
        else
            plate.powerBar:Hide()
        end
    end

    local nameS = settings.name or {}
    plate.nameText:SetText(ns.L["Cleave Training Dummy"])
    local nc = nameS.color or { 1, 1, 1 }
    if fakeState.npClassToken and nameS.classColorPlayers ~= false then
        local cc = _G.RAID_CLASS_COLORS and _G.RAID_CLASS_COLORS[fakeState.npClassToken]
        if cc then nc = { cc.r or 1, cc.g or 1, cc.b or 1 } end
    end
    plate.nameText:SetTextColor(nc[1] or 1, nc[2] or 1, nc[3] or 1)

    if plate.npTitleText then
        if plate.npTitleEnabled then
            plate.npTitleText:SetText(ns.L["Training Grounds"])
            plate.npTitleText:Show()
        else
            plate.npTitleText:Hide()
        end
    end

    -- H3z0 UI: the extra Health % text
    if plate.npPctText then
        if plate.npPctEnabled then
            plate.npPctText:SetFormattedText(plate.npPctOnlyFmt or "%.0f%%", hp)
            plate.npPctText:Show()
        else
            plate.npPctText:Hide()
        end
    end

    local style = plate.npHealthTextStyle or "percent"
    if style == "none" then
        plate.healthText:SetText("")
    elseif style == "absolute" then
        plate.healthText:SetText(PREVIEW_ABS_TEXT)
    elseif style == "both" then
        plate.healthText:SetFormattedText(plate.npBothFmt or "%s | %d%%", PREVIEW_ABS_TEXT, hp)
    else
        plate.healthText:SetFormattedText(plate.npPctFmt or "%d%%", hp)
    end

    local cast = settings.castbar or {}
    local castBar = plate.castBar
    if castBar then
        if cast.enabled ~= false and ps.casting ~= false then
            castBar:SetMinMaxValues(0, 1)
            castBar:SetValue(CAST_PROGRESS)
            plate.npPlainNotInterruptible = ps.uninterruptible == true
            if np.Castbar and np.Castbar.ReapplyInterruptibleVisuals then
                np.Castbar.ReapplyInterruptibleVisuals(plate)
            else
                local c = colors.castInterruptible or { 0.70, 0.40, 0.90 }
                castBar:SetStatusBarColor(c[1], c[2], c[3])
            end
            if plate.castIcon then
                plate.castIcon:SetTexture(135808)
            end
            if plate.castSpellText then
                plate.castSpellText:SetText(ns.L["Pyroblast"])
            end
            if castBar.timeText then
                castBar.timeText:SetText("1.1")
            end
            if plate.castTargetText then
                if plate.npShowCastTarget then
                    plate.castTargetText:SetText(ns.L["Player"])
                    plate.castTargetText:Show()
                else
                    plate.castTargetText:Hide()
                end
            end
            castBar:Show()

            if plate.kickBar then
                if cast.kickTick ~= false then
                    local fillTex = castBar:GetStatusBarTexture()
                    if fillTex then
                        plate.kickBar:ClearAllPoints()
                        plate.kickBar:SetPoint("TOPLEFT", fillTex, "TOPRIGHT", 0, 0)
                        plate.kickBar:SetPoint("BOTTOMLEFT", fillTex, "BOTTOMRIGHT", 0, 0)
                    end
                    plate.kickBar:SetMinMaxValues(0, 1)
                    plate.kickBar:SetValue(0.18)
                    plate.kickBar:Show()
                else
                    plate.kickBar:Hide()
                end
            end
        else
            castBar:Hide()
            if plate.kickBar then plate.kickBar:Hide() end
            if plate.castTargetText then plate.castTargetText:Hide() end
        end
    end

    local pvpS = settings.pvpIcon or {}
    if plate.npPvpIcon then
        if pvpS.enabled ~= false then
            local okPvp = pcall(plate.npPvpIcon.SetAtlas, plate.npPvpIcon,
                "nameplates-icon-flag-horde", false)
            if okPvp then plate.npPvpIcon:Show() else plate.npPvpIcon:Hide() end
        else
            plate.npPvpIcon:Hide()
        end
    end

    local markerS = settings.raidMarker or {}
    if plate.npRaidMarker then
        if markerS.enabled ~= false and SetRaidTargetIconTexture then
            pcall(SetRaidTargetIconTexture, plate.npRaidMarker, 8)
            plate.npRaidMarker:Show()
        else
            plate.npRaidMarker:Hide()
        end
    end

    local questS = settings.questIcon or {}
    if plate.npQuestIcon then
        local np2 = NP()
        if np2 and np2.Extras and np2.Extras.UpdateQuestIcon then
            np2.Extras.UpdateQuestIcon(plate, questS.enabled ~= false, false)
            if questS.enabled == false then
                plate.npQuestIcon:Hide()
                if plate.npQuestMark then plate.npQuestMark:Hide() end
                if plate.npQuestTick then plate.npQuestTick:Hide() end
            end
        end
    end

    local levelS = settings.level or {}
    if plate.npLevelText then
        if levelS.enabled == true then
            plate.npLevelText:SetText("80")
            plate.npLevelText:SetTextColor(1, 0.82, 0)
            plate.npLevelText:Show()
        else
            plate.npLevelText:Hide()
        end
    end
    if plate.npClassIcon then
        local Classification = levelS.showClassification == true and ns.Classification or nil
        local atlas, cr, cg, cb
        if Classification then
            local fake = FAKE_STATE[SelectedType()]
            atlas, cr, cg, cb = Classification.Resolve(fake and fake.classification or "normal")
        end
        local okAtlas = atlas
            and pcall(plate.npClassIcon.SetAtlas, plate.npClassIcon, atlas, false)
        if okAtlas then
            plate.npClassIcon:SetVertexColor(cr, cg, cb)
            plate.npClassIcon:Show()
        else
            plate.npClassIcon:Hide()
        end
    end
    local highlight = settings.highlight or {}
    local previewStyle = highlight.targetStyle or "border"
    local showTarget = ps.isTarget == true and highlight.targetGlow ~= false
    for _, key in ipairs({ "npTargetArrowL", "npTargetArrowR", "npTargetBrackets", "npTargetGlowline" }) do
        if plate[key] then plate[key]:Hide() end
    end
    if showTarget and previewStyle ~= "wash" and previewStyle ~= "border" then
        if previewStyle == "arrows" then
            if plate.npTargetArrowL then plate.npTargetArrowL:Show() end
            if plate.npTargetArrowR then plate.npTargetArrowR:Show() end
        elseif previewStyle == "brackets" then
            if plate.npTargetBrackets then plate.npTargetBrackets:Show() end
        elseif previewStyle == "glowline" then
            if plate.npTargetGlowline then plate.npTargetGlowline:Show() end
        end
    end
    if plate.npTargetEdges then
        for _, e in ipairs(plate.npTargetEdges) do e:SetShown(showTarget and previewStyle == "border") end
    end
    if plate.npTargetGlow then
        if showTarget and previewStyle == "wash" then
            plate.npTargetGlow:Show()
        else
            plate.npTargetGlow:Hide()
        end
    end
    if plate.npFocusGlow then
        if ps.isFocus == true and plate.npFocusGlowEnabled == true then
            plate.npFocusGlow:Show()
        else
            plate.npFocusGlow:Hide()
        end
    end
    if plate.npHoverHighlight then
        if ps.mouseover == true and plate.npHoverEnabled then
            plate.npHoverHighlight:SetAlpha(plate.npHoverAlpha or 0.3)
        else
            plate.npHoverHighlight:SetAlpha(0)
        end
    end
    if plate.npExecuteOverlay then
        if ps.execute == true and colors.executeEnabled == true then
            plate.npExecuteOverlay:SetAlpha(PREVIEW_EXECUTE_ALPHA)
        else
            plate.npExecuteOverlay:SetAlpha(0)
        end
    end
    if plate.npHitboxVis then plate.npHitboxVis:Hide() end

    if np.Power and np.Power.RenderPreview then
        np.Power.RenderPreview(plate)
    end

    PaintFakeAuras(plate, settings)
end

local function EffScale(frame)
    local scale = frame and frame.GetEffectiveScale and frame:GetEffectiveScale()
    if type(scale) ~= "number" or scale <= 0 then return 1 end
    return scale
end

local function IncludeBounds(region, bounds)
    if not region or type(region.GetTop) ~= "function" then return end
    if region.IsShown and not region:IsShown() then return end
    if region.GetAlpha and (region:GetAlpha() or 1) <= 0.01 then return end
    local top, bottom = region:GetTop(), region:GetBottom()
    if not top or not bottom then return end
    local eff = EffScale(region)
    top, bottom = top * eff, bottom * eff
    bounds.top = bounds.top and math.max(bounds.top, top) or top
    bounds.bottom = bounds.bottom and math.min(bounds.bottom, bottom) or bottom

    local left = region.GetLeft and region:GetLeft()
    local right = region.GetRight and region:GetRight()
    if not left or not right then return end
    left, right = left * eff, right * eff
    bounds.left = bounds.left and math.min(bounds.left, left) or left
    bounds.right = bounds.right and math.max(bounds.right, right) or right
end

local function IncludeTreeBounds(frame, bounds)
    if not frame then return end
    if frame.IsShown and not frame:IsShown() then return end
    if frame.GetAlpha and (frame:GetAlpha() or 1) <= 0.01 then return end

    if frame.GetRegions then
        local regions = { frame:GetRegions() }
        for i = 1, #regions do
            IncludeBounds(regions[i], bounds)
        end
    end
    if frame.GetChildren then
        local children = { frame:GetChildren() }
        for i = 1, #children do
            IncludeTreeBounds(children[i], bounds)
        end
    end
end

local function MeasureAndPlace()
    local host, plate = state.host, state.plate
    if not host or not plate then return false end
    -- H3z0 UI: keep the plate still while a part of it is dragged in the preview, and
    -- after a drag (until the zoom or the plate type changes), so it never jumps
    if host._h3zDragging or host._h3zPinned then return true end
    if type(host.GetTop) ~= "function" or type(host.GetLeft) ~= "function" then return false end

    -- A queued global scale refresh can paint borders while the specimen is
    -- temporarily fitted to a tiny viewport. Restore the live pixel reference
    -- before measuring; otherwise those oversized borders feed back into fit.
    local core = ns.Addon
    if core and core.PushPixelReference and core.PopPixelReference
        and ns.UIKit and ns.UIKit.RefreshPixelBorders then
        core:PushPixelReference(nil)
        ns.UIKit.RefreshPixelBorders(plate)
        core:PopPixelReference()
    end

    local bounds = {}
    IncludeTreeBounds(plate, bounds)
    if not (bounds.top and bounds.bottom and bounds.left and bounds.right) then return false end

    local hostEff = EffScale(host)
    local plateEff = EffScale(plate)

    local contentW = (bounds.right - bounds.left) / hostEff
    local contentH = (bounds.top - bounds.bottom) / hostEff
    if contentW <= 0 or contentH <= 0 then return false end

    if host._npPreviewFit and state.observer then
        -- Recover requested magnification after fitting, so repeated measures
        -- cannot progressively shrink the card. Width fitting also limits height.
        local ratio = (state.requestedScale or plate:GetScale()) / plate:GetScale()
        local requestedW, requestedH = contentW * ratio, contentH * ratio
        local widthFit = math.min(1, math.max(1, host:GetWidth() - 16) / requestedW)
        state.observer(contentW, contentH, requestedH * widthFit)
    end

    -- Fit the painted composition, including icons outside the health bar,
    -- into the fixed preview viewport. Live plate geometry stays untouched.
    if host._npPreviewFit then
        local availableW = math.max(1, host:GetWidth() - 16)
        local availableH = math.max(1, host:GetHeight() - 16)
        local fit = math.min(1, availableW / contentW, availableH / contentH)
        if fit < 0.999 then
            plate:SetScale(plate:GetScale() * fit)
            return false -- remeasure after WoW has applied the new scale
        end
    end
    -- H3z0 UI: the size the plate was fitted to; kept while a part is dragged
    state.fittedScale = plate:GetScale()

    local hostLeft, hostTop = host:GetLeft(), host:GetTop()
    if hostLeft and hostTop then
        local insetX, insetY = 0, 0
        if host._npPreviewFit then
            insetX = (host:GetWidth() - contentW) / 2
            insetY = (host:GetHeight() - contentH) / 2
        end
        local dx = ((hostLeft + insetX) * hostEff - bounds.left) / plateEff
        local dy = ((hostTop - insetY) * hostEff - bounds.top) / plateEff
        if math.abs(dx) >= 0.5 or math.abs(dy) >= 0.5 then
            state.offsetX = (state.offsetX or PREVIEW_BASE_OFFSET_X) + dx
            state.offsetY = (state.offsetY or PREVIEW_BASE_OFFSET_Y) + dy
            local bound = state.byHost[host]
            if bound then
                bound.offsetX, bound.offsetY = state.offsetX, state.offsetY
            end
            plate:ClearAllPoints()
            plate:SetPoint("TOPLEFT", host, "TOPLEFT", state.offsetX, state.offsetY)
        end
    end

    state.extentW, state.extentH = contentW, contentH
    if state.observer and not host._npPreviewFit then
        state.observer(contentW, contentH)
    end
    return true
end

local function RequestMeasure(attempt)
    local host = state.host
    if not host or host._npPreviewMeasurePending then return end
    host._npPreviewMeasurePending = true

    local function Apply()
        host._npPreviewMeasurePending = nil
        if state.host ~= host then return end
        if MeasureAndPlace() then
            if host._npPreviewFit then host:SetAlpha(1) end
            return
        end
        local next = (attempt or 1) + 1
        if next <= PREVIEW_MEASURE_ATTEMPTS then
            RequestMeasure(next)
        end
    end

    if C_Timer and C_Timer.After then
        C_Timer.After(0, Apply)
    else
        Apply()
    end
end

local function BuildPreviewPlate(host)
    local np = NP()
    if not (np and np.Health and np.Castbar) then return nil end

    local plate = CreateFrame("Frame", nil, host)
    plate:SetSize(1, 1)
    if plate.SetIgnoreParentScale then plate:SetIgnoreParentScale(true) end
    plate:SetPoint("TOPLEFT", host, "TOPLEFT", PREVIEW_BASE_OFFSET_X, PREVIEW_BASE_OFFSET_Y)
    plate.npPreview = true

    local core = ns.Addon
    local pushed = core and core.PushPixelReference and core.PopPixelReference
    if pushed then core:PushPixelReference(nil) end

    np.Health.Build(plate)
    np.Castbar.Build(plate)
    if np.Extras and np.Extras.BuildPlate then
        np.Extras.BuildPlate(plate)
    end

    if pushed then core:PopPixelReference() end
    return plate
end

local function PushLivePixelReference()
    local core = ns.Addon
    if core and core.PushPixelReference and core.PopPixelReference then
        core:PushPixelReference(nil)
        return core
    end
    return nil
end

local function PopLivePixelReference(core)
    if core then core:PopPixelReference() end
end

local function Refresh()
    local host = state.host
    local plate = state.plate
    if not host or not plate or not host:IsShown() then return end
    local settings = GetSettings()
    local np = NP()
    if not settings or not np then return end
    if np.Colors and np.Colors.SyncFromV1 then np.Colors.SyncFromV1(true) end
    -- WoW settles painted bounds on the next frame. Keep the requested zoom
    -- invisible until measurement has fitted and positioned the specimen.
    if host._npPreviewFit and not host._h3zDragging then host:SetAlpha(0) end
    StampPreviewType(plate, settings)
    local typeSettings = GetTypeSettings(plate) or {}

    local core = PushLivePixelReference()

    if np.Driver and np.Driver.PinPlateScale then np.Driver.PinPlateScale(plate) end
    if previewZoom ~= 1 then plate:SetScale(plate:GetScale() * previewZoom) end
    state.requestedScale = plate:GetScale()
    -- H3z0 UI: while a part is dragged (and after it, until the type changes) the plate
    -- keeps the size it was fitted to, so it never blows up past the preview
    if (host._h3zDragging or host._h3zPinned) and state.fittedScale then
        plate:SetScale(state.fittedScale)
    end
    np.Health.ApplyAppearance(plate, typeSettings)
    np.Castbar.ApplyAppearance(plate, typeSettings)
    if np.Extras and np.Extras.ApplyAppearance then
        np.Extras.ApplyAppearance(plate, typeSettings)
    end
    plate.npLiftOverlay = false
    if np.Castbar.ApplyLift then
        np.Castbar.ApplyLift(plate)
    end

    PaintFakeData(plate, typeSettings)

    if np.Driver and np.Driver.ApplyRenderMode then
        np.Driver.ApplyRenderMode(plate, plate.npRenderMode)
    end

    PopLivePixelReference(core)
    if PreviewDriver.UpdateHotspots then PreviewDriver.UpdateHotspots(host, plate) end
    RequestMeasure()
end

function PreviewDriver.SetZoom(value)
    value = 2   -- H3z0 UI: one zoom only (2x)
    if previewZoom == value then return false end
    previewZoom = value
    if state.host then state.host._h3zPinned = nil end
    Refresh()
    return true
end

function PreviewDriver.SetSelectedType(key)
    if type(key) ~= "string" or not FAKE_STATE[key] then return false end
    if selectedType == key then return false end
    selectedType = key
    if state.host then state.host._h3zPinned = nil end
    Refresh()
    return true
end


---------------------------------------------------------------------------
-- H3z0 UI: the preview is also an editor.
--   Hover a part of the plate: it lights up and says what it is.
--   Click it: the settings tab for that part opens.
--   Drag a text (name, health text, level) or the cast bar: it moves, and the
--   offset sliders take the new value. Right-click a text: back to 0 / default.
-- Only on the settings page (the host has _h3zInteractive set).
---------------------------------------------------------------------------
local OFFSET_MIN, OFFSET_MAX = -100, 100
-- where an aura group was before it was first dragged (right-click puts it back)
local AURA_HOME = setmetatable({}, { __mode = "k" })

local PARTS = {
    { key = "name",       region = "nameText",     label = "Name",           tab = "text",       move = "name" },
    { key = "healthText", region = "healthText",   label = "Health Text",    tab = "text",       move = "healthText" },
    { key = "percentText", region = "npPctText",   label = "Health %",       tab = "text",       move = "percentText" },
    { key = "level",      region = "npLevelText",  label = "Level",          tab = "text",       move = "level" },
    { key = "title",      region = "npTitleText",  label = "NPC Title",      tab = "text",       move = "npcTitle" },
    { key = "castbar",    region = "castBar",      label = "Cast Bar",       tab = "castbars",   move = "castbarGap" },
    { key = "castIcon",   region = "castIcon",     label = "Cast Icon",      tab = "castbars",   move = "castIcon" },
    { key = "raidMarker", region = "npRaidMarker", label = "Raid Marker",    tab = "indicators", move = "raidMarker" },
    { key = "questIcon",  region = "npQuestIcon",  label = "Quest Icon",     tab = "indicators", move = "questIcon" },
    { key = "questMark",  region = "npQuestMark",  label = "Quest Marker",   tab = "indicators", move = "questIcon" },
    { key = "pvpIcon",    region = "npPvpIcon",    label = "PvP Icon",       tab = "indicators", move = "pvpIcon" },
    { key = "classIcon",  region = "npClassIcon",  label = "Class Icon (moves with the level)", tab = "text", move = "level" },
    { key = "power",      region = "powerBar",     label = "Power Bar",      tab = "frame" },
    { key = "health",     region = "healthBar",    label = "Health Bar (the whole plate)", tab = "frame", move = "plate" },
}

local function Clamp(v)
    v = math.floor(v + 0.5)
    if v < OFFSET_MIN then return OFFSET_MIN end
    if v > OFFSET_MAX then return OFFSET_MAX end
    return v
end

local function Surface() return ns.H3z0UI_NameplatesSettingsSurface end

local function OpenTab(tabKey)
    local surface = Surface()
    if surface and surface.SetActiveTab then pcall(surface.SetActiveTab, tabKey) end
end

local function RepaintSettings()
    local surface = Surface()
    if surface and surface.RepaintActiveTab then pcall(surface.RepaintActiveTab) end
end

local function ApplyLive()
    if ns.H3z0UI_RefreshNameplatesV2 then pcall(ns.H3z0UI_RefreshNameplatesV2) end
end

local function IsRegionShown(region)
    if not region or not region.IsShown or not region:IsShown() then return false end
    if region.IsVisible and not region:IsVisible() then return false end
    local a = region.GetAlpha and region:GetAlpha() or 1
    if Helpers and Helpers.IsSecretValue and Helpers.IsSecretValue(a) then return true end
    return (a or 1) > 0.05
end

-- the table and the start values a drag writes to
local function MoveTarget(plate, part, hot)
    if part.move == "aura" then return hot and hot.element end
    if part.move == "plate" then
        local s = GetSettings()
        if type(s) ~= "table" then return nil end
        s.layout = type(s.layout) == "table" and s.layout or {}
        return s.layout
    end
    local ts = GetTypeSettings(plate)
    if type(ts) ~= "table" then return nil end
    if part.move == "castbarGap" or part.move == "castIcon" then
        ts.castbar = type(ts.castbar) == "table" and ts.castbar or {}
        return ts.castbar
    end
    ts[part.move] = type(ts[part.move]) == "table" and ts[part.move] or {}
    return ts[part.move]
end

-- which keys a drag writes
local function MoveKeys(part)
    if part.move == "castIcon" then return "iconOffsetX", "iconOffsetY" end
    if part.move == "plate" then return "_none", "verticalOffset" end
    return "offsetX", "offsetY"
end

local function ShowTip(hot, part)
    if not GameTooltip then return end
    GameTooltip:SetOwner(hot, "ANCHOR_TOP")
    GameTooltip:SetText(part.label, 1, 1, 1)
    GameTooltip:AddLine("Click: open its settings", 0.8, 0.8, 0.8)
    if part.move == "plate" then
        GameTooltip:AddLine("Drag up / down: move the whole plate over the unit", 0.8, 0.8, 0.8)
        GameTooltip:AddLine("Right-click: back to the middle", 0.8, 0.8, 0.8)
    elseif part.move == "aura" then
        GameTooltip:AddLine("Drag: move this aura group (all its icons)", 0.8, 0.8, 0.8)
        GameTooltip:AddLine("Right-click: back to where it was before you dragged it", 0.8, 0.8, 0.8)
    elseif part.move == "castbarGap" then
        GameTooltip:AddLine("Drag up / down: move the cast bar", 0.8, 0.8, 0.8)
        GameTooltip:AddLine("Right-click: back to no gap", 0.8, 0.8, 0.8)
    elseif part.move then
        GameTooltip:AddLine("Drag: move it", 0.8, 0.8, 0.8)
        GameTooltip:AddLine("Right-click: back to where it was by default", 0.8, 0.8, 0.8)
    end
    GameTooltip:Show()
end

local DEFAULT_OFFSETS = {
    name = { 0, 4 }, healthText = { -2, 0 }, level = { 2, 0 },
}

local function BuildHotspot(host, plate, part)
    local hot = CreateFrame("Button", nil, host)
    hot:SetFrameStrata(host:GetFrameStrata() or "DIALOG")
    hot:SetFrameLevel((host:GetFrameLevel() or 1) + 60 + (part.key == "health" and 0 or 5))
    hot:RegisterForClicks("LeftButtonUp", "RightButtonUp")
    hot.part = part
    hot.plate = plate
    local hl = hot:CreateTexture(nil, "OVERLAY")
    hl:SetAllPoints()
    local GUI = _G.H3z0UI and _G.H3z0UI.GUI
    local accent = GUI and GUI.Colors and GUI.Colors.accent or { 0.2, 0.83, 0.6, 1 }
    hl:SetColorTexture(accent[1], accent[2], accent[3], 0.22)
    hl:Hide()
    hot.hl = hl
    hot:SetScript("OnEnter", function(self)
        self.hl:Show()
        ShowTip(self, self.part)
    end)
    hot:SetScript("OnLeave", function(self)
        if not self.dragging then self.hl:Hide() end
        if GameTooltip then GameTooltip:Hide() end
    end)
    hot:SetScript("OnMouseDown", function(self) self.wasDragged = nil end)
    hot:SetScript("OnClick", function(self, button)
        if self.wasDragged then self.wasDragged = nil; return end
        if button == "RightButton" then
            if not self.part.move then return end
            local tbl = MoveTarget(self.plate, self.part, self)
            if not tbl then return end
            if self.part.move == "castbarGap" then
                tbl.gap = 0
            elseif self.part.move == "plate" then
                tbl.verticalOffset = 0
                host._h3zPinned = nil
            elseif self.part.move == "aura" then
                local home = AURA_HOME[tbl]
                if home then tbl.offsetX, tbl.offsetY = home[1], home[2] end
            else
                local d = DEFAULT_OFFSETS[self.part.move] or { 0, 0 }
                local kx, ky = MoveKeys(self.part)
                tbl[kx], tbl[ky] = d[1], d[2]
            end
            Refresh(); ApplyLive(); RepaintSettings()
            return
        end
        OpenTab(self.part.tab)
    end)
    if part.move then
        hot:RegisterForDrag("LeftButton")
        hot:SetScript("OnDragStart", function(self)
            local tbl = MoveTarget(self.plate, self.part, self)
            if not tbl then return end
            self.dragging, self.wasDragged = true, true
            host._h3zDragging = true
            host._h3zPinned = true
            local cx, cy = GetCursorPosition()
            self.startX, self.startY = cx, cy
            self.keyX, self.keyY = MoveKeys(self.part)
            if self.part.move == "plate" then
                local a, b, c, d, e = self.plate:GetPoint(1)
                self.platePoint = a and { a, b, c, d or 0, e or 0 } or nil
            end
            self.fromX, self.fromY = tonumber(tbl[self.keyX]) or 0, tonumber(tbl[self.keyY]) or 0
            if self.part.move == "name" and tbl[self.keyY] == nil then self.fromY = 4 end
            if self.part.move == "healthText" and tbl[self.keyX] == nil then self.fromX = -2 end
            if self.part.move == "level" and tbl[self.keyX] == nil then self.fromX = 2 end
            self.fromGap = tonumber(tbl.gap) or 0
            self.tbl = tbl
            if self.part.move == "aura" and not AURA_HOME[tbl] then
                AURA_HOME[tbl] = { self.fromX, self.fromY }
            end
            -- aura offsets are in screen pixels: frame units per pixel of the plate
            local core = ns.Addon
            self.unitsPerOffset = 1
            if core and core.Pixels then
                local okP, px = pcall(core.Pixels, core, 1, self.plate)
                if okP and type(px) == "number" and px > 0 then self.unitsPerOffset = px end
            end
            local last = 0
            self:SetScript("OnUpdate", function(s, elapsed)
                last = last + elapsed
                if last < 0.03 then return end
                last = 0
                local x, y = GetCursorPosition()
                local scale = (s.plate.GetEffectiveScale and s.plate:GetEffectiveScale()) or 1
                if scale <= 0 then scale = 1 end
                local dx, dy = (x - s.startX) / scale, (y - s.startY) / scale
                local u = s.unitsPerOffset or 1
                if s.part.move == "castbarGap" then
                    -- down = more gap under the health bar
                    local g = math.floor(s.fromGap - dy / u + 0.5)
                    if g < -10 then g = -10 elseif g > 20 then g = 20 end
                    s.tbl.gap = g
                elseif s.part.move == "plate" then
                    -- the plate is placed in plain frame units (no pixel snapping)
                    local sc = (s.plate.GetEffectiveScale and s.plate:GetEffectiveScale()) or 1
                    local ui = (UIParent and UIParent:GetEffectiveScale()) or 1
                    local v = math.floor(s.fromY + (dy * scale) / ui + 0.5)
                    if v < -50 then v = -50 elseif v > 50 then v = 50 end
                    s.tbl.verticalOffset = v
                    -- show it in the preview: move the plate itself
                    if s.platePoint then
                        local p = s.platePoint
                        s.plate:ClearAllPoints()
                        s.plate:SetPoint(p[1], p[2], p[3], p[4], p[5] + (v - s.fromY) * ui / sc)
                    end
                elseif s.part.move == "aura" then
                    s.tbl.offsetX = math.floor(s.fromX + dx / u + 0.5)
                    s.tbl.offsetY = math.floor(s.fromY + dy / u + 0.5)
                else
                    s.tbl[s.keyX] = Clamp(s.fromX + dx / u)
                    s.tbl[s.keyY] = Clamp(s.fromY + dy / u)
                end
                Refresh()
            end)
        end)
        hot:SetScript("OnDragStop", function(self)
            self:SetScript("OnUpdate", nil)
            self.dragging = nil
            host._h3zDragging = nil
            if not self:IsMouseOver() then self.hl:Hide() end
            RequestMeasure()
            ApplyLive()
            -- update the sliders of the open tab only if it is this part's tab (no jumping around)
            local surface = Surface()
            local activeTab = surface and surface._h3zActiveTab and surface._h3zActiveTab()
            if activeTab == nil or activeTab == self.part.tab then RepaintSettings()
            elseif surface and surface.InvalidateTabBodies then pcall(surface.InvalidateTabBodies) end
        end)
    end
    return hot
end

function PreviewDriver.UpdateHotspots(host, plate)
    if not (host and plate) then return end
    local hots = plate._h3zHotspots
    if not host._h3zInteractive then
        if hots then for _, hot in pairs(hots) do hot:Hide() end end
        return
    end
    if not hots or plate._h3zHotHost ~= host then
        if hots then for _, hot in pairs(hots) do hot:Hide() end end
        hots = {}
        plate._h3zHotspots = hots
        plate._h3zHotHost = host
        for _, part in ipairs(PARTS) do
            hots[part.key] = BuildHotspot(host, plate, part)
        end
    end
    -- aura icons: one spot per icon; dragging one moves its whole aura group
    local pool = plate._h3z0uiAuraPreview
    local auraPart = { key = "aura", label = "Auras", tab = "auras", move = "aura" }
    for i = 1, (pool and #pool or 0) do
        local f = pool[i]
        local key = "aura" .. i
        local hot = hots[key]
        if f and f:IsShown() and f._h3zElement then
            if not hot then
                hot = BuildHotspot(host, plate, auraPart)
                hot:SetFrameLevel((host:GetFrameLevel() or 1) + 70)
                hots[key] = hot
            end
            hot.element = f._h3zElement
            hot:ClearAllPoints()
            hot:SetAllPoints(f)
            hot:Show()
        elseif hot and not hot.dragging then
            hot:Hide()
        end
    end
    for i = (pool and #pool or 0) + 1, 60 do
        local hot = hots["aura" .. i]
        if not hot then break end
        if not hot.dragging then hot:Hide() end
    end

    for _, part in ipairs(PARTS) do
        local hot = hots[part.key]
        local region = plate[part.region]
        if hot and IsRegionShown(region) then
            hot:ClearAllPoints()
            local pad = (part.key == "health") and 0 or 2
            hot:SetPoint("TOPLEFT", region, "TOPLEFT", -pad, pad)
            hot:SetPoint("BOTTOMRIGHT", region, "BOTTOMRIGHT", pad, -pad)
            hot:Show()
        elseif hot and not hot.dragging then
            hot:Hide()
        end
    end
end

ns.H3z0UI_NameplatesPreviewDriver = PreviewDriver

function ns.H3z0UI_BuildNameplatePreview(host)
    if not host then return end
    if state.host ~= host or not state.plate then
        local bound = state.byHost[host]
        if not bound then
            local plate = BuildPreviewPlate(host)
            if plate then
                if ns.UIKit and ns.UIKit.RegisterScaleRefresh then
                    ns.UIKit.RegisterScaleRefresh(plate, "nameplatePreview", function(owner)
                        if owner == state.plate and owner:IsVisible() then Refresh() end
                    end)
                end
                bound = {
                    plate = plate,
                    offsetX = PREVIEW_BASE_OFFSET_X,
                    offsetY = PREVIEW_BASE_OFFSET_Y,
                }
                state.byHost[host] = bound
            end
        end
        state.host = host
        state.plate = bound and bound.plate or nil
        state.offsetX = bound and bound.offsetX or PREVIEW_BASE_OFFSET_X
        state.offsetY = bound and bound.offsetY or PREVIEW_BASE_OFFSET_Y
    end
    Refresh()
end

function ns.H3z0UI_RefreshNameplatePreview()
    Refresh()
end

function ns.H3z0UI_GetNameplatePreviewExtent()
    return state.extentW, state.extentH
end

function ns.H3z0UI_SetNameplatePreviewObserver(fn)
    state.observer = type(fn) == "function" and fn or nil
end

function ns.H3z0UI_SetNameplatePreviewState(previewState)
    state.preview = type(previewState) == "table" and previewState or nil
end

function ns.H3z0UI_GetNameplatePreviewStateDefaults()
    local copy = {}
    for k, v in pairs(PREVIEW_DEFAULT_STATE) do copy[k] = v end
    return copy
end
