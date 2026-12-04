--[[
    H3z0 UI - Nameplates: more tools (0.28.7)

      - Kick marker: while your interrupt is on cooldown, a thin marker on an
        enemy's cast bar shows the moment it is ready again (left of it you
        can't kick, right of it you can)
      - Important casts: casts the game marks as important get their own colour
      - Off-tank aware threat: as a tank, a mob held by the other tank is not
        shown as "lost aggro"
      - Execute: the percent follows the execute spell you know, and the whole
        health bar can take a colour in execute range
      - Class resource pips (combo points, holy power, chi, shards, charges,
        essence, runes) above your target's name
      - Incoming heals on the health bar
      - Hover highlight on the plate under your mouse
      - PvP icon next to the name of players flagged for PvP

    Every tool has its own switch and settings (Nameplates > More Tools).
    Hidden ("secret") values are never compared or calculated with here: they
    only go into the game's own widget setters (SetValue, SetMinMaxValues,
    SetTimerDuration, SetAlphaFromBoolean, SetAlpha), and a tool hides itself
    when the game does not give a usable value.
]]

local ADDON_NAME, ns = ...
local NP = ns.H3zPlates
if not NP then return end

local WHITE = "Interface\\Buttons\\WHITE8x8"

local function S(v) return issecretvalue ~= nil and type(v) ~= "nil" and issecretvalue(v) or false end
local function Plain(v, kind)
    if type(v) == "nil" or S(v) then return nil end
    if kind and type(v) ~= kind then return nil end
    return v
end
local function Call(fn, ...)
    if type(fn) ~= "function" then return nil end
    local ok, a, b, c, d, e = pcall(fn, ...)
    if not ok then return nil end
    return a, b, c, d, e
end
local function DB() return NP.GetSettings and NP.GetSettings() end
local function Col(key)
    local s = DB()
    local c = (s and s.colors and s.colors[key]) or (NP.DEFAULT_COLORS and NP.DEFAULT_COLORS[key]) or { 1, 1, 1, 1 }
    return c[1], c[2], c[3], c[4] or 1
end
local function On(key)
    local s = DB()
    return s and s[key] ~= false
end

---------------------------------------------------------------------------
-- Building the pieces on each plate (also on the settings preview plates)
---------------------------------------------------------------------------
function NP.PlusBuild(p)
    if p.h3zPlus then return end
    p.h3zPlus = true

    -- important cast colour: a coloured layer over the cast fill, under the
    -- "can't interrupt" grey layer
    p.castImp = p.cast:CreateTexture(nil, "ARTWORK", nil, 2)
    p.castImp:SetPoint("TOPLEFT", p.cast:GetStatusBarTexture(), "TOPLEFT")
    p.castImp:SetPoint("BOTTOMRIGHT", p.cast:GetStatusBarTexture(), "BOTTOMRIGHT")
    p.castImp:SetAlpha(0)

    -- kick marker: an invisible bar that starts where the cast is now and is as
    -- long as the time your interrupt still needs; its end is the marker. A clip
    -- frame keeps it inside the cast bar.
    p.kickClip = CreateFrame("Frame", nil, p.castBorder)
    p.kickClip:SetAllPoints(p.castBorder)
    p.kickClip:SetFrameLevel(p.cast:GetFrameLevel() + 3)
    p.kickClip:SetClipsChildren(true)
    p.kickBar = CreateFrame("StatusBar", nil, p.kickClip)
    p.kickBar.h3zNPOwn = true
    p.kickBar:SetStatusBarTexture(WHITE)
    p.kickBar:SetStatusBarColor(0, 0, 0, 0)
    p.kickBar:SetMinMaxValues(0, 1)
    p.kickBar:SetValue(0)
    p.kickBar:SetPoint("TOPLEFT", p.cast:GetStatusBarTexture(), "TOPRIGHT", 0, 0)
    p.kickBar:SetPoint("BOTTOMLEFT", p.cast:GetStatusBarTexture(), "BOTTOMRIGHT", 0, 0)
    p.kickBar:SetWidth(100)
    p.kickTick = p.kickBar:CreateTexture(nil, "OVERLAY", nil, 6)
    p.kickTick:SetPoint("TOP", p.kickBar:GetStatusBarTexture(), "TOPRIGHT", 0, 1)
    p.kickTick:SetPoint("BOTTOM", p.kickBar:GetStatusBarTexture(), "BOTTOMRIGHT", 0, -1)
    p.kickTick:SetWidth(2)
    p.kickClip:Hide()

    -- health bar layers: execute colour, incoming heals, hover light
    local lvl = p.hp:GetFrameLevel()
    p.execTint = CreateFrame("Frame", nil, p.hp)
    p.execTint:SetAllPoints(p.hp)
    p.execTint:SetFrameLevel(lvl + 1)
    p.execTintTex = p.execTint:CreateTexture(nil, "ARTWORK")
    p.execTintTex:SetPoint("TOPLEFT", p.hp:GetStatusBarTexture(), "TOPLEFT")
    p.execTintTex:SetPoint("BOTTOMRIGHT", p.hp:GetStatusBarTexture(), "BOTTOMRIGHT")
    p.execTint:SetAlpha(0)

    p.healClip = CreateFrame("Frame", nil, p.hp)
    p.healClip:SetAllPoints(p.hp)
    p.healClip:SetFrameLevel(lvl + 1)
    p.healClip:SetClipsChildren(true)
    p.healPred = CreateFrame("StatusBar", nil, p.healClip)
    p.healPred.h3zNPOwn = true
    p.healPred:SetPoint("TOPLEFT", p.hp:GetStatusBarTexture(), "TOPRIGHT", 0, 0)
    p.healPred:SetPoint("BOTTOMLEFT", p.hp:GetStatusBarTexture(), "BOTTOMRIGHT", 0, 0)
    p.healPred:SetWidth(150)
    p.healPred:SetStatusBarTexture(WHITE)
    p.healPred:SetMinMaxValues(0, 1)
    p.healPred:SetValue(0)
    p.healClip:Hide()

    p.hoverTex = p.hp:CreateTexture(nil, "OVERLAY", nil, 5)
    p.hoverTex:SetAllPoints(p.hp)
    p.hoverTex:SetColorTexture(1, 1, 1, 1)
    p.hoverTex:SetBlendMode("ADD")
    p.hoverTex:Hide()

    -- PvP icon left of the health bar (placed in UpdatePvP)
    p.pvpIcon = p:CreateTexture(nil, "OVERLAY", nil, 7)
    p.pvpIcon:SetPoint("RIGHT", p.border, "LEFT", -2, 0)
    p.pvpIcon:SetSize(16, 16)
    p.pvpIcon:Hide()
end

---------------------------------------------------------------------------
-- Layout: sizes from the settings, never read back from the frames
---------------------------------------------------------------------------
-- the cast bar's inside width in its own units: its own width when one is
-- set, otherwise the plate width (times the plate's own scale) minus the icon
local function CastInnerWidth(p)
    local s = DB()
    if not s then return 100 end
    local cw = tonumber(s.castWidth) or 0
    if cw > 0 then return math.max(1, cw - 2) end
    local sc = p.border.GetScale and p.border:GetScale() or 1
    if type(sc) ~= "number" or S(sc) then sc = 1 end
    return math.max(1, (tonumber(s.width) or 150) * sc - (p.h3zCastReserve or 0) - 2)
end

function NP.PlusLayout(p, tex)
    local s = DB()
    if not (s and p.h3zPlus) then return end
    local W = tonumber(s.width) or 150
    local CH = tonumber(s.castHeight) or 16
    p.castImp:SetTexture(tex or WHITE)
    p.castImp:SetVertexColor(Col("important"))
    p.kickTick:SetColorTexture(Col("kickMarker"))
    p.kickTick:SetWidth(math.max(1, tonumber(s.kickWidth) or 2))
    p.kickBar:SetWidth(CastInnerWidth(p))
    p.kickTick:ClearAllPoints()
    p.kickTick:SetPoint("TOP", p.kickBar:GetStatusBarTexture(), "TOPRIGHT", 0, 1)
    p.kickTick:SetPoint("BOTTOM", p.kickBar:GetStatusBarTexture(), "BOTTOMRIGHT", 0, -1)
    local er, eg, eb = Col("execute")
    p.execTintTex:SetColorTexture(er, eg, eb, 1)
    local hr, hg, hb, ha = Col("healPred")
    p.healPred:SetStatusBarColor(hr, hg, hb, ha)
    p.healPred:SetWidth(W)
    p.hoverTex:SetAlpha(math.max(0.05, math.min(0.6, tonumber(s.hoverAlpha) or 0.18)))
    local isz = math.max(8, tonumber(s.pvpIconSize) or 16)
    p.pvpIcon:SetSize(isz, isz)
    p.h3zCastH = CH
end

---------------------------------------------------------------------------
-- Execute: the percent from the execute spell you know (or your own number)
---------------------------------------------------------------------------
local EXECUTE_SPELLS = {
    [5308] = 20, [163201] = 20, [281000] = 20, [280735] = 35,   -- Execute, Massacre
    [53351] = 20, [320976] = 20, [273887] = 35,                   -- Kill Shot, Killer Instinct
    [24275] = 20, [32379] = 20, [199853] = 35,                    -- Hammer of Wrath, Shadow Word: Death
    [343294] = 35,                                                -- Soul Reaper
}
local autoPct, autoKnown = nil, false
local function Knows(id)
    local ok, v = pcall(IsPlayerSpell or function() return false end, id)
    if ok and Plain(v, "boolean") == true then return true end
    if IsSpellKnown then
        ok, v = pcall(IsSpellKnown, id)
        if ok and Plain(v, "boolean") == true then return true end
    end
    return false
end
local function ResolveAuto()
    autoKnown = true
    autoPct = nil
    for id, pct in pairs(EXECUTE_SPELLS) do
        if Knows(id) and (not autoPct or pct > autoPct) then autoPct = pct end
    end
end
function NP.ExecutePct()
    local s = DB()
    local manual = tonumber(s and s.executePct) or 20
    if s and s.executeAuto ~= false then
        if not autoKnown then ResolveAuto() end
        if autoPct then return autoPct end
    end
    return manual
end
function NP.ExecuteAutoPct()
    if not autoKnown then ResolveAuto() end
    return autoPct
end

-- a step curve: 1 at or under the percent, 0 above it (the game applies it to
-- the health percent, so the value never has to be read)
local curve, curvePct
local function ExecCurve(pct)
    if curve and curvePct == pct then return curve end
    if not (C_CurveUtil and C_CurveUtil.CreateCurve and Enum and Enum.LuaCurveType and Enum.LuaCurveType.Step) then return nil end
    local ok, c = pcall(C_CurveUtil.CreateCurve)
    if not ok or not c then return nil end
    pcall(c.SetType, c, Enum.LuaCurveType.Step)
    pcall(c.AddPoint, c, 0, 1)
    pcall(c.AddPoint, c, pct / 100, 0)
    curve, curvePct = c, pct
    return c
end

local function UpdateExecTint(p)
    local s = DB()
    local u = p.unit
    if not (s and u and s.executeColor) or Plain(UnitIsPlayer(u), "boolean") == true then p.execTint:SetAlpha(0) return end
    local pct = NP.ExecutePct()
    local c = ExecCurve(pct)
    if c and UnitHealthPercent then
        local ok, a = pcall(UnitHealthPercent, u, false, c)
        if ok and type(a) ~= "nil" and pcall(p.execTint.SetAlpha, p.execTint, a) then return end
    end
    -- no curve on this client: plain numbers only
    local cur, max = Plain(UnitHealth(u), "number"), Plain(UnitHealthMax(u), "number")
    if cur and max and max > 0 then
        p.execTint:SetAlpha((cur / max * 100 <= pct) and 1 or 0)
    else
        p.execTint:SetAlpha(0)
    end
end

---------------------------------------------------------------------------
-- Incoming heals
---------------------------------------------------------------------------
local function UpdateHealPred(p)
    local s = DB()
    local u = p.unit
    if not (s and u and s.healPrediction ~= false) or not UnitGetIncomingHeals then p.healClip:Hide() return end
    local heals = Call(UnitGetIncomingHeals, u)
    local max = UnitHealthMax(u)
    if type(heals) == "nil" or type(max) == "nil" then p.healClip:Hide() return end
    if not pcall(p.healPred.SetMinMaxValues, p.healPred, 0, max) then p.healClip:Hide() return end
    if not pcall(p.healPred.SetValue, p.healPred, heals) then p.healClip:Hide() return end
    p.healClip:Show()
end

function NP.PlusHealth(p)
    if not (p and p.h3zPlus and p.unit) then return end
    pcall(UpdateExecTint, p)
    pcall(UpdateHealPred, p)
end

---------------------------------------------------------------------------
-- PvP icon
---------------------------------------------------------------------------
local PVP_TEX = {
    Horde = "Interface\\TargetingFrame\\UI-PVP-Horde",
    Alliance = "Interface\\TargetingFrame\\UI-PVP-Alliance",
    FFA = "Interface\\TargetingFrame\\UI-PVP-FFA",
}
local function UpdatePvP(p)
    local s = DB()
    local u = p.unit
    if not (s and u and s.pvpIcon ~= false) or Plain(UnitIsPlayer(u), "boolean") ~= true then p.pvpIcon:Hide() return end
    local tex
    if Plain(Call(UnitIsPVPFreeForAll, u), "boolean") == true then
        tex = PVP_TEX.FFA
    elseif Plain(Call(UnitIsPVP, u), "boolean") == true then
        local fac = Plain(Call(UnitFactionGroup, u), "string")
        tex = fac and PVP_TEX[fac]
    end
    if not tex then p.pvpIcon:Hide() return end
    p.pvpIcon:SetTexture(tex)
    p.pvpIcon:SetTexCoord(0.08, 0.6, 0.06, 0.6)
    -- next to the bar; further out when the target arrows are there
    local x = -2
    if p.isTarget and s.arrows then x = x - ((tonumber(s.height) or 16) + 4) * 2 - 2 end
    p.pvpIcon:ClearAllPoints()
    p.pvpIcon:SetPoint("RIGHT", p.border, "LEFT", x + (tonumber(s.pvpX) or 0), tonumber(s.pvpY) or 0)
    p.pvpIcon:Show()
end

---------------------------------------------------------------------------
-- Cast: important colour and the kick marker
---------------------------------------------------------------------------
local function TotalOf(dur)
    if not dur then return nil end
    for _, m in ipairs({ "GetTotalDuration", "GetDuration", "GetMaxDuration" }) do
        local fn = dur[m]
        if type(fn) == "function" then
            local ok, v = pcall(fn, dur)
            if ok and type(v) ~= "nil" then return v end
        end
    end
end

local function HideKick(p)
    if p.kickClip then
        p.kickClip:Hide()
        p.kickBar:SetScript("OnUpdate", nil)
    end
end

-- plain fallback: your interrupt's time left as a number (nil when hidden)
local function KickLeft(id)
    if not (id and C_Spell and C_Spell.GetSpellCooldown) then return nil end
    local ok, info = pcall(C_Spell.GetSpellCooldown, id)
    if not ok or type(info) ~= "table" then return nil end
    local st, du = Plain(info.startTime, "number"), Plain(info.duration, "number")
    if not (st and du) or du <= 1.6 or st == 0 then return 0 end
    return math.max(0, st + du - GetTime())
end

local function KickPlainTick(self, elapsed)
    self.t = (self.t or 0) + elapsed
    if self.t < 0.05 then return end
    self.t = 0
    local left = KickLeft(self.spell)
    if not left or left <= 0 then self:GetParent():Hide(); self:SetScript("OnUpdate", nil) return end
    self:SetValue(left)
end

local function UpdateKick(p, notInt)
    local s = DB()
    if not (s and s.kickMarker ~= false) or p.castChannel then HideKick(p) return end
    local spell, ready = nil, true
    if NP.GetInterrupt then spell, ready = NP.GetInterrupt() end
    if not spell or ready then HideKick(p) return end
    -- a cast that plainly can't be interrupted needs no marker
    if Plain(notInt, "boolean") == true then HideKick(p) return end
    local bar = p.kickBar
    bar:SetWidth(CastInnerWidth(p))
    bar:SetScript("OnUpdate", nil)
    local placed = false
    -- the game's own objects: cast length and the cooldown that is left
    local total = TotalOf(p.castDuration)
    if type(total) ~= "nil" and C_Spell and C_Spell.GetSpellCooldownDuration and bar.SetTimerDuration then
        local okCD, cd = pcall(C_Spell.GetSpellCooldownDuration, spell)
        if okCD and cd and pcall(bar.SetMinMaxValues, bar, 0, total) then
            local dir = Enum and Enum.StatusBarTimerDirection
            local interp = Enum and Enum.StatusBarInterpolation and Enum.StatusBarInterpolation.Immediate
            placed = pcall(bar.SetTimerDuration, bar, cd, interp, dir and dir.RemainingTime or 1)
        end
    end
    -- plain numbers (cast times and cooldown both readable)
    if not placed and p.castStart and p.castEnd then
        local tot = (p.castEnd - p.castStart) / 1000
        local left = KickLeft(spell)
        if tot > 0 and left and left > 0 then
            bar:SetMinMaxValues(0, tot)
            bar:SetValue(left)
            bar.spell = spell
            bar:SetScript("OnUpdate", KickPlainTick)
            placed = true
        end
    end
    if not placed then HideKick(p) return end
    -- hidden "can't interrupt": the game sets the marker's visibility itself
    if S(notInt) and p.kickClip.SetAlphaFromBoolean then
        pcall(p.kickClip.SetAlphaFromBoolean, p.kickClip, notInt, 0, 1)
    else
        p.kickClip:SetAlpha(1)
    end
    p.kickClip:Show()
end

local function UpdateImportant(p, spellID)
    local s = DB()
    if not (s and s.importantCasts ~= false) or type(spellID) == "nil"
        or not (C_Spell and C_Spell.IsSpellImportant) then p.castImp:SetAlpha(0) return end
    local ok, imp = pcall(C_Spell.IsSpellImportant, spellID)
    if not ok or type(imp) == "nil" then p.castImp:SetAlpha(0) return end
    if S(imp) then
        if not (p.castImp.SetAlphaFromBoolean and pcall(p.castImp.SetAlphaFromBoolean, p.castImp, imp, 1, 0)) then
            p.castImp:SetAlpha(0)
        end
    else
        p.castImp:SetAlpha(imp and 1 or 0)
    end
end

function NP.PlusCast(p, spellID, notInt)
    if not (p and p.h3zPlus) then return end
    pcall(UpdateImportant, p, spellID)
    p.h3zNotInt = notInt
    pcall(UpdateKick, p, notInt)
end

function NP.PlusHideCast(p)
    if not (p and p.h3zPlus) then return end
    p.castImp:SetAlpha(0)
    HideKick(p)
end

-- your interrupt came off cooldown (or went on it): the markers follow
function NP.PlusInterruptChanged()
    for _, p in pairs(NP.plates or {}) do
        if p.h3zPlus and p.castBorder:IsShown() and not (p.interruptedUntil and GetTime() < p.interruptedUntil) then
            pcall(UpdateKick, p, p.h3zNotInt)
        end
    end
end

---------------------------------------------------------------------------
-- Hover highlight
---------------------------------------------------------------------------
local hovered
local hoverWatch = CreateFrame("Frame")
hoverWatch:Hide()
local function ClearHover()
    if hovered and hovered.hoverTex then hovered.hoverTex:Hide() end
    hovered = nil
    hoverWatch:Hide()
end
local function SetHover()
    local s = DB()
    if not (s and s.hoverHighlight ~= false) then ClearHover() return end
    local np = C_NamePlate and C_NamePlate.GetNamePlateForUnit and Call(C_NamePlate.GetNamePlateForUnit, "mouseover")
    local p = np and NP.pool and NP.pool[np]
    if p ~= hovered then ClearHover() end
    if p and p.unit and p.h3zPlus then
        hovered = p
        p.hoverTex:Show()
        hoverWatch:Show()
    end
end
local hoverT = 0
hoverWatch:SetScript("OnUpdate", function(_, e)
    hoverT = hoverT + e
    if hoverT < 0.1 then return end
    hoverT = 0
    if Plain(Call(UnitExists, "mouseover"), "boolean") ~= true or not (hovered and hovered.unit) then ClearHover() return end
    local np = Call(C_NamePlate.GetNamePlateForUnit, "mouseover")
    if not (np and NP.pool and NP.pool[np] == hovered) then ClearHover() end
end)

---------------------------------------------------------------------------
-- Class resource pips above your target's name
---------------------------------------------------------------------------
local PT = Enum and Enum.PowerType or {}
local CLASS_POWER = {
    ROGUE = PT.ComboPoints or 4, DRUID = PT.ComboPoints or 4, PALADIN = PT.HolyPower or 9,
    MONK = PT.Chi or 12, WARLOCK = PT.SoulShards or 7, MAGE = PT.ArcaneCharges or 16,
    EVOKER = PT.Essence or 19, DEATHKNIGHT = "runes",
}
local pipRow, pipHost
local function PipRow()
    if pipRow then return pipRow end
    pipRow = CreateFrame("Frame", nil, UIParent)
    pipRow:SetSize(1, 1)
    pipRow.pips = {}
    pipRow:Hide()
    return pipRow
end
local function Pip(i)
    local r = PipRow()
    local t = r.pips[i]
    if not t then
        t = CreateFrame("Frame", nil, r)
        t.edge = t:CreateTexture(nil, "BACKGROUND"); t.edge:SetAllPoints(); t.edge:SetColorTexture(0, 0, 0, 1)
        t.fill = t:CreateTexture(nil, "ARTWORK"); t.fill:SetPoint("TOPLEFT", 1, -1); t.fill:SetPoint("BOTTOMRIGHT", -1, 1)
        r.pips[i] = t
    end
    return t
end

-- current / max of your class resource, plain numbers or nil
local function ReadPower()
    local _, class = UnitClass("player")
    local pt = CLASS_POWER[class or ""]
    if not pt then return nil end
    if pt == "runes" then
        if not GetRuneCooldown then return nil end
        local ready = 0
        for i = 1, 6 do
            local _, _, isReady = Call(GetRuneCooldown, i)
            if Plain(isReady, "boolean") == true then ready = ready + 1 end
        end
        return ready, 6
    end
    if class == "DRUID" then
        -- combo points only matter in cat form (energy)
        local cur = Plain(UnitPowerType("player"), "number")
        if cur ~= (PT.Energy or 3) then return nil end
    end
    -- WoW: Forever and the Classic games keep combo points on the target
    if pt == (PT.ComboPoints or 4) and ns.Client and ns.Client.isLegacy and GetComboPoints then
        local c = Plain(Call(GetComboPoints, "player", "target"), "number")
        if c then return c, 5 end
    end
    local cur = Plain(Call(UnitPower, "player", pt), "number")
    local max = Plain(Call(UnitPowerMax, "player", pt), "number")
    if not (cur and max) or max <= 0 or max > 10 then return nil end
    return cur, max
end

-- how far the debuff row moves up on this plate for the pips (0 without pips)
local pipPushPlate, pipPushBy = nil, 0
function NP.PipPush(p)
    if p and p == pipPushPlate then return pipPushBy end
    return 0
end
local function SetPipPush(p, by)
    if p == pipPushPlate and by == pipPushBy then return end
    local old = pipPushPlate
    pipPushPlate, pipPushBy = p, by or 0
    if old and old ~= p and NP.RefreshAuras then pcall(NP.RefreshAuras, old) end
    if p and NP.RefreshAuras then pcall(NP.RefreshAuras, p) end
end

local function UpdatePips()
    local s = DB()
    local r = PipRow()
    if not (s and s.classPips ~= false) then r:Hide(); SetPipPush(nil, 0) return end
    local np = Call(C_NamePlate.GetNamePlateForUnit, "target")
    local p = np and NP.pool and NP.pool[np]
    if not (p and p.unit and p.h3zPlus) or Plain(UnitCanAttack("player", "target"), "boolean") ~= true then r:Hide(); SetPipPush(nil, 0) return end
    local cur, max = ReadPower()
    if not cur then r:Hide(); SetPipPush(nil, 0) return end
    if pipHost ~= p then
        r:SetParent(p)
        r:SetFrameLevel(p.border:GetFrameLevel() + 5)
        pipHost = p
    end
    local w = math.max(3, tonumber(s.pipWidth) or 10)
    local h = math.max(2, tonumber(s.pipHeight) or 5)
    local gap = 2
    local full = max * w + (max - 1) * gap
    r:SetSize(full, h)
    r:ClearAllPoints()
    local where = s.pipAnchor or "name"
    local px, py = tonumber(s.pipX) or 0, tonumber(s.pipY) or 2
    if where == "below" then
        -- under the health bar, or under the cast bar while it shows
        local under = (p.castBorder and p.castBorder:IsShown()) and p.castBorder or p.border
        r:SetPoint("TOP", under, "BOTTOM", px, -3 + (py - 2))
    elseif where == "left" then
        r:SetPoint("RIGHT", p.border, "LEFT", -4 + px, py - 2)
    elseif where == "right" then
        r:SetPoint("LEFT", p.border, "RIGHT", 4 + px, py - 2)
    else
        -- right above the name; the debuff row moves up by the pips' height (NP.PipPush)
        local base = 4
        if p.name and p.name:IsShown() then base = (tonumber(s.nameGap) or 3) + (tonumber(s.nameSize) or 11) + 3 end
        r:SetPoint("BOTTOM", p.border, "TOP", px, base + py)
    end
    local cr, cg, cb = Col("pips")
    for i = 1, math.max(max, #r.pips) do
        local t = Pip(i)
        if i <= max then
            t:SetSize(w, h)
            t:ClearAllPoints()
            t:SetPoint("LEFT", r, "LEFT", (i - 1) * (w + gap), 0)
            if i <= cur then t.fill:SetColorTexture(cr, cg, cb, 1) else t.fill:SetColorTexture(0.15, 0.15, 0.17, 0.9) end
            t:Show()
        else
            t:Hide()
        end
    end
    r:Show()
    if where == "name" then SetPipPush(p, h + 3 + math.max(0, py)) else SetPipPush(nil, 0) end
end
NP.UpdatePips = function() pcall(UpdatePips) end

---------------------------------------------------------------------------
-- Off-tank: is another tank of the group holding this mob?
---------------------------------------------------------------------------
function NP.OtherTankHasIt(unit)
    if not (UnitGroupRolesAssigned and unit) then return false end
    local raid = IsInRaid and IsInRaid()
    local n = (GetNumGroupMembers and GetNumGroupMembers()) or 0
    for i = 1, raid and n or 4 do
        local m = (raid and "raid" or "party") .. i
        if Plain(Call(UnitExists, m), "boolean") == true and Plain(Call(UnitIsUnit, m, "player"), "boolean") ~= true then
            local role = Plain(Call(UnitGroupRolesAssigned, m), "string")
            if role == "TANK" then
                local st = Plain(Call(UnitThreatSituation, m, unit), "number")
                if st and st >= 2 then return true end
            end
        end
    end
    return false
end

---------------------------------------------------------------------------
-- Plate added / removed / full update
---------------------------------------------------------------------------
function NP.PlusUpdate(p)
    if not (p and p.h3zPlus and p.unit) then return end
    pcall(NP.PlusHealth, p)
    pcall(UpdatePvP, p)
    if p.isTarget then NP.UpdatePips() end
end

function NP.PlusRemove(p)
    if not (p and p.h3zPlus) then return end
    NP.PlusHideCast(p)
    p.hoverTex:Hide()
    p.healClip:Hide()
    p.execTint:SetAlpha(0)
    p.pvpIcon:Hide()
    if hovered == p then ClearHover() end
    if pipPushPlate == p then pipPushPlate, pipPushBy = nil, 0 end
    if pipHost == p then
        pipHost = nil
        if pipRow then pipRow:Hide(); pipRow:SetParent(UIParent) end
    end
end

---------------------------------------------------------------------------
-- Events
---------------------------------------------------------------------------
local ev = CreateFrame("Frame")
for _, e in ipairs({ "UPDATE_MOUSEOVER_UNIT", "PLAYER_TARGET_CHANGED", "SPELLS_CHANGED",
    "PLAYER_SPECIALIZATION_CHANGED", "UNIT_MAXPOWER", "RUNE_POWER_UPDATE", "UPDATE_SHAPESHIFT_FORM",
    "UNIT_HEAL_PREDICTION", "UNIT_FACTION", "PLAYER_FLAGS_CHANGED", "UNIT_COMBO_POINTS" }) do
    pcall(ev.RegisterEvent, ev, e)
end
pcall(ev.RegisterUnitEvent, ev, "UNIT_POWER_UPDATE", "player")
pcall(ev.RegisterUnitEvent, ev, "UNIT_POWER_FREQUENT", "player")
ev:SetScript("OnEvent", function(_, event, unit)
    local s = DB()
    if not (s and s.enabled) then return end
    if S(unit) then return end
    if event == "UNIT_COMBO_POINTS" then
        NP.UpdatePips()
    elseif event == "UPDATE_MOUSEOVER_UNIT" then
        pcall(SetHover)
    elseif event == "PLAYER_TARGET_CHANGED" then
        C_Timer.After(0, function()
            NP.UpdatePips()
            for _, p in pairs(NP.plates or {}) do if p.pvpIcon and p.pvpIcon:IsShown() then pcall(UpdatePvP, p) end end
        end)
    elseif event == "SPELLS_CHANGED" or event == "PLAYER_SPECIALIZATION_CHANGED" then
        autoKnown = false
        for _, p in pairs(NP.plates or {}) do pcall(NP.PlusHealth, p) end
        NP.UpdatePips()
    elseif event == "UNIT_HEAL_PREDICTION" then
        if not unit or S(unit) then return end
        local p = NP.plates and NP.plates[unit]
        if p then pcall(UpdateHealPred, p) end
    elseif event == "UNIT_FACTION" or event == "PLAYER_FLAGS_CHANGED" then
        if not unit or S(unit) then return end
        local p = NP.plates and NP.plates[unit]
        if p then pcall(UpdatePvP, p) end
    elseif event == "UNIT_MAXPOWER" then
        if unit == "player" then NP.UpdatePips() end
    else
        NP.UpdatePips()
    end
end)
