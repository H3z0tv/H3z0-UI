--[[
    H3z0UI Frame Style - Modern v4 "Slab"

    One cut-corner slab holds the health bar and a thin power strip on a dark
    trough with a crisp black edge. The name sits over the left end of the bar,
    the level over its right end, the health readout inside the bar's end.
    A portrait in the same cut shape sits on the outer side of the frame; on
    the player it can show your shapeshift form (cat, bear, ghost wolf ...)
    while you are shifted.

    A purely visual layer on top of the normal unit frames, like the other
    versions: the frame's own bars are moved into the slab, its own texts are
    parked out of sight, and turning the version off re-runs the normal refresh.
]]

local ADDON_NAME, ns = ...

local FS = ns.FrameStyle
if not FS then return end

local MEDIA = "Interface\\AddOns\\H3z0UI\\assets\\hub\\"
local WHITE = "Interface\\Buttons\\WHITE8x8"
local FONT = MEDIA .. "Barlow-SemiBold.ttf"

local C = {
    trough = { 0.063, 0.071, 0.087 },
    gold = { 0.902, 0.710, 0.337 },
    frost = { 0.86, 0.90, 0.96 },
    tx = { 0.953, 0.965, 0.980 },
    tx3 = { 0.592, 0.639, 0.718 },
}

-- classes whose stance bar is always in use (stances, auras, presences): their icon would
-- replace the portrait all the time, so they count only when you ask for it
local STANCE_CLASS = { WARRIOR = true, PALADIN = true, DEATHKNIGHT = true }

local function I() return FS._I or {} end

local function IsSecret(v)
    return issecretvalue and v ~= nil and issecretvalue(v) or false
end

local function Read(v)
    if v == nil or IsSecret(v) then return nil end
    return v
end

local function PixelRound(v, frame)
    local f = I().PixelRound
    if f then return f(v, frame) end
    return math.floor(v + 0.5)
end

local function Font(o)
    if o and o.barlow == false and ns.BoxStyle and ns.BoxStyle.Font then return ns.BoxStyle.Font() end
    return FONT
end

local function SetFont(fs, o, size)
    local ok = pcall(fs.SetFont, fs, Font(o), size, "OUTLINE")
    if not ok then pcall(fs.SetFont, fs, STANDARD_TEXT_FONT, size, "OUTLINE") end
end

local function Text(parent, justify, layer)
    local fs = parent:CreateFontString(nil, layer or "OVERLAY")
    pcall(fs.SetFont, fs, FONT, 12, "OUTLINE")
    fs:SetShadowOffset(1, -1)
    fs:SetShadowColor(0, 0, 0, 0.8)
    fs:SetJustifyH(justify or "LEFT")
    fs:SetWordWrap(false)
    return fs
end

---------------------------------------------------------------------------
-- Cut corners: two corner masks (top left, bottom right) per owner frame.
-- A corner of size 0 is not cut. Outside its own square a mask lets
-- everything through, so one small mask per corner is enough.
---------------------------------------------------------------------------
local function MaskSet(owner)
    if not (owner and owner.CreateMaskTexture) then return nil end
    local ok, m = pcall(function()
        local out = { on = {}, size = { tl = 0, br = 0 } }
        out.tl = owner:CreateMaskTexture()
        out.tl:SetTexture(MEDIA .. "PlateCutTL", "CLAMPTOWHITE", "CLAMPTOWHITE")
        out.br = owner:CreateMaskTexture()
        out.br:SetTexture(MEDIA .. "PlateCutBR", "CLAMPTOWHITE", "CLAMPTOWHITE")
        return out
    end)
    return ok and m or nil
end

local function Sync(m, t)
    local have = m.on[t]
    if not have then return end
    for _, k in ipairs({ "tl", "br" }) do
        local want = (m.size[k] or 0) > 0
        if want and not have[k] then
            if pcall(t.AddMaskTexture, t, m[k]) then have[k] = true end
        elseif not want and have[k] then
            pcall(t.RemoveMaskTexture, t, m[k])
            have[k] = nil
        end
    end
end

local function MaskOn(m, t)
    if not (m and t and t.AddMaskTexture) or m.on[t] then return end
    m.on[t] = {}
    Sync(m, t)
end

-- fit the corners round `around`: tl / br are the cut sizes (0 = square corner)
local function Fit(m, around, tl, br)
    if not m then return end
    tl = math.max(0, math.floor((tl or 0) + 0.5))
    br = math.max(0, math.floor((br or 0) + 0.5))
    m.size.tl, m.size.br = tl, br
    m.tl:ClearAllPoints()
    m.br:ClearAllPoints()
    if tl > 0 then m.tl:SetSize(tl, tl); m.tl:SetPoint("TOPLEFT", around, "TOPLEFT", 0, 0) end
    if br > 0 then m.br:SetSize(br, br); m.br:SetPoint("BOTTOMRIGHT", around, "BOTTOMRIGHT", 0, 0) end
    for t in pairs(m.on) do Sync(m, t) end
end

-- a bar of the frame (health, power, absorbs) gets its own mask set on its fill
local function BarMasks(bar)
    if not bar then return nil end
    local m = bar.h3zSlabMask
    if m == nil then
        m = MaskSet(bar) or false
        bar.h3zSlabMask = m
    end
    if not m then return nil end
    local tex = bar.GetStatusBarTexture and bar:GetStatusBarTexture()
    if tex then MaskOn(m, tex) end
    return m
end

local function ShapeCut(o, h)
    local shape = o.shape or "chamfer"
    if shape == "square" then return 0 end
    if shape == "sharp" then return math.floor(h * 0.5 + 0.5) end
    if shape == "slant" then return math.floor(h + 0.5) end
    return math.max(2, math.floor(h * 0.22 + 0.5))
end

---------------------------------------------------------------------------
-- Shapeshift form (player): the icon of the form you are in, or nil
---------------------------------------------------------------------------
local function FormKey(spellID, icon)
    if spellID then return "s" .. tostring(spellID) end
    if icon then return "i" .. tostring(icon) end
    return nil
end

local function FormInfo(index)
    if not GetShapeshiftFormInfo then return nil end
    local ok, icon, a2, a3, a4, a5 = pcall(GetShapeshiftFormInfo, index)
    if not ok then return nil end
    -- (icon, active, castable, spellID) on current clients; some older ones put the name second
    local spellID = Read(a4)
    if type(a2) == "string" then spellID = Read(a5) end
    icon = Read(icon)
    if type(spellID) ~= "number" then spellID = nil end
    if spellID then
        local tex
        if C_Spell and C_Spell.GetSpellTexture then
            local okT, t = pcall(C_Spell.GetSpellTexture, spellID)
            if okT then tex = Read(t) end
        elseif GetSpellTexture then
            local okT, t = pcall(GetSpellTexture, spellID)
            if okT then tex = Read(t) end
        end
        icon = tex or icon
    end
    return icon, spellID
end

local function FormName(spellID, index)
    if spellID then
        if C_Spell and C_Spell.GetSpellName then
            local ok, n = pcall(C_Spell.GetSpellName, spellID)
            if ok and Read(n) then return n end
        end
        if GetSpellInfo then
            local ok, n = pcall(GetSpellInfo, spellID)
            if ok and Read(n) then return n end
        end
    end
    return "Form " .. tostring(index)
end

-- every form on your stance bar: { key, name, icon }
function FS.SlabForms()
    local out = {}
    if not GetNumShapeshiftForms then return out end
    local ok, n = pcall(GetNumShapeshiftForms)
    n = ok and Read(n) or 0
    for i = 1, n do
        local icon, spellID = FormInfo(i)
        local key = FormKey(spellID, icon)
        if key then out[#out + 1] = { key = key, name = FormName(spellID, i), icon = icon } end
    end
    return out
end

local function CurrentForm(o)
    if o.formIcon == false or not GetShapeshiftForm then return nil end
    local ok, idx = pcall(GetShapeshiftForm)
    idx = ok and Read(idx) or nil
    if type(idx) ~= "number" or idx <= 0 then return nil end
    local _, class = UnitClass("player")
    if class and not IsSecret(class) and STANCE_CLASS[class] and not o.formStances then return nil end
    local icon, spellID = FormInfo(idx)
    if not icon then return nil end
    local key = FormKey(spellID, icon)
    if key and type(o.formShow) == "table" and o.formShow[key] == false then return nil end
    return icon
end

---------------------------------------------------------------------------
-- Parts
---------------------------------------------------------------------------
local function Parts(frame)
    local x = frame.h3zSlab
    if x then return x end
    local hb = frame.healthBar
    if not hb then return nil end
    x = {}
    local base = math.max(0, hb:GetFrameLevel() - 1)

    -- the slab: black edge, trough, separator line under the health bar
    local back = CreateFrame("Frame", nil, frame)
    back:SetFrameLevel(base)
    back:EnableMouse(false)
    x.back = back
    x.edge = back:CreateTexture(nil, "BACKGROUND", nil, -8)
    x.edge:SetTexture(WHITE)
    x.edge:SetVertexColor(0, 0, 0, 1)
    x.trough = back:CreateTexture(nil, "BACKGROUND", nil, -6)
    x.trough:SetTexture(WHITE)
    x.trough:SetAllPoints(back)
    x.trough:SetVertexColor(C.trough[1], C.trough[2], C.trough[3], 1)
    x.sep = back:CreateTexture(nil, "BACKGROUND", nil, -4)
    x.sep:SetTexture(WHITE)
    x.sep:SetVertexColor(0, 0, 0, 1)
    x.edgeMask = MaskSet(back)
    x.slabMask = MaskSet(back)
    MaskOn(x.edgeMask, x.edge)
    MaskOn(x.slabMask, x.trough)
    MaskOn(x.slabMask, x.sep)

    -- a soft ink under the numbers at the bar's end (white figures stay readable on a bright fill)
    x.scrim = hb:CreateTexture(nil, "ARTWORK", nil, 3)
    x.scrim:SetTexture(WHITE)
    if x.scrim.SetGradient and CreateColor then
        x.scrim:SetGradient("HORIZONTAL", CreateColor(0, 0, 0, 0), CreateColor(0, 0, 0, 0.42))
    else
        x.scrim:SetVertexColor(0, 0, 0, 0.2)
    end
    local hm = BarMasks(hb)
    if hm then MaskOn(hm, x.scrim) end

    -- rank notch in the bar's top right corner (elite gold, rare silver)
    x.notch = hb:CreateTexture(nil, "OVERLAY", nil, 3)
    x.notch:SetTexture(MEDIA .. "UnitNotch")
    x.notch:SetPoint("TOPRIGHT", hb, "TOPRIGHT", 0, 0)
    x.notch:Hide()
    x.notchCore = hb:CreateTexture(nil, "OVERLAY", nil, 4)
    x.notchCore:SetTexture(MEDIA .. "UnitNotch")
    x.notchCore:SetPoint("TOPRIGHT", hb, "TOPRIGHT", 0, 0)
    x.notchCore:Hide()

    -- portrait in the same cut shape
    local pf = CreateFrame("Frame", nil, frame)
    pf:EnableMouse(false)
    x.pf = pf
    x.pEdge = pf:CreateTexture(nil, "BACKGROUND")
    x.pEdge:SetTexture(WHITE)
    x.pEdge:SetAllPoints(pf)
    x.pBack = pf:CreateTexture(nil, "BORDER")
    x.pBack:SetTexture(WHITE)
    x.pBack:SetVertexColor(C.trough[1], C.trough[2], C.trough[3], 1)
    x.pTex = pf:CreateTexture(nil, "ARTWORK")
    x.pShade = pf:CreateTexture(nil, "ARTWORK", nil, 2)
    x.pShade:SetTexture(WHITE)
    if x.pShade.SetGradient and CreateColor then
        x.pShade:SetGradient("VERTICAL", CreateColor(0, 0, 0, 0.35), CreateColor(0, 0, 0, 0))
    else
        x.pShade:SetVertexColor(0, 0, 0, 0.15)
    end
    x.pEdgeMask = MaskSet(pf)
    x.pMask = MaskSet(pf)
    MaskOn(x.pEdgeMask, x.pEdge)
    MaskOn(x.pMask, x.pBack)
    MaskOn(x.pMask, x.pTex)
    MaskOn(x.pMask, x.pShade)

    -- texts on their own layer above every bar
    local tx = CreateFrame("Frame", nil, frame)
    tx:SetAllPoints(frame)
    tx:EnableMouse(false)
    x.tx = tx
    x.name = Text(tx, "LEFT")
    x.level = Text(tx, "RIGHT")
    x.hp = Text(tx, "RIGHT")
    x.pw = Text(tx, "RIGHT")
    x.pw:Hide()

    frame.h3zSlab = x
    return x
end

---------------------------------------------------------------------------
-- Layout (out of combat only: the bars of a secure frame are moved)
---------------------------------------------------------------------------
local function Layout(frame, unitKey)
    local x = frame.h3zSlab
    local o = x and x.o
    if not (x and o) or InCombatLockdown() then return end
    local hb, pw = frame.healthBar, frame.powerBar
    local px = PixelRound(1, frame)
    local H = frame:GetHeight() or 30
    local right = I().RIGHT_SIDE and I().RIGHT_SIDE[unitKey]

    -- portrait: square, the frame's height by default, on the outer side
    local P = 0
    if x.portraitOn then
        P = tonumber(o.pSize) or 0
        if P <= 0 then P = H end
        P = PixelRound(P, frame)
    end
    local gap = P > 0 and PixelRound(tonumber(o.pGap) or 4, frame) or 0
    local inL, inR = P + gap, 0
    if right then inL, inR = 0, P + gap end

    x.back:ClearAllPoints()
    x.back:SetPoint("TOPLEFT", frame, "TOPLEFT", inL, 0)
    x.back:SetPoint("BOTTOMRIGHT", frame, "BOTTOMRIGHT", -inR, 0)
    x.back:Show()

    -- health on top, the power strip under it
    local showPw = pw and x.powerOn
    local hpH = H
    if showPw then hpH = PixelRound(math.max(6, H * 0.68), frame) end
    hb:ClearAllPoints()
    hb:SetPoint("TOPLEFT", x.back, "TOPLEFT", 0, 0)
    hb:SetPoint("TOPRIGHT", x.back, "TOPRIGHT", 0, 0)
    hb:SetHeight(hpH)
    if pw then
        pw:ClearAllPoints()
        if showPw then
            pw:SetPoint("TOPLEFT", hb, "BOTTOMLEFT", 0, -px)
            pw:SetPoint("BOTTOMRIGHT", x.back, "BOTTOMRIGHT", 0, 0)
            pw:SetAlpha(1)
        else
            pw:SetPoint("TOPLEFT", x.back, "BOTTOMLEFT", 0, 0)
            pw:SetSize(1, 1)
            pw:SetAlpha(0)
        end
    end
    x.sep:ClearAllPoints()
    x.sep:SetPoint("TOPLEFT", hb, "BOTTOMLEFT", 0, 0)
    x.sep:SetPoint("TOPRIGHT", hb, "BOTTOMRIGHT", 0, 0)
    x.sep:SetHeight(px)
    x.sep:SetShown(showPw and true or false)

    -- the cuts: the slab's, the edge's (grown by its width), each bar's share of them
    local c = ShapeCut(o, H)
    local t = (o.border ~= false) and px or 0
    x.edge:ClearAllPoints()
    x.edge:SetPoint("TOPLEFT", x.back, "TOPLEFT", -t, t)
    x.edge:SetPoint("BOTTOMRIGHT", x.back, "BOTTOMRIGHT", t, -t)
    x.edge:SetShown(t > 0)
    local grow = c > 0 and t * 0.586 or 0
    Fit(x.edgeMask, x.edge, c + grow, c + grow)
    Fit(x.slabMask, x.back, c, c)
    local below = H - hpH
    Fit(BarMasks(hb), hb, c, showPw and (c - below) or c)
    if showPw then Fit(BarMasks(pw), pw, c - hpH - px, c) end
    for _, k in ipairs({ "absorbBar", "healAbsorbBar" }) do
        local b = frame[k]
        if b then Fit(BarMasks(b), b, c, showPw and (c - below) or c) end
    end

    -- the fill: flat by default (the matte look), or your own bar texture
    if o.flatFill ~= false then
        hb:SetStatusBarTexture(WHITE)
        if showPw then pw:SetStatusBarTexture(WHITE) end
        BarMasks(hb)
        if showPw then BarMasks(pw) end
    end

    -- portrait
    if P > 0 then
        local pt = PixelRound(tonumber(o.ringThickness) or 1, frame)
        x.pf:ClearAllPoints()
        x.pf:SetSize(P, P)
        if right then x.pf:SetPoint("RIGHT", frame, "RIGHT", 0, 0)
        else x.pf:SetPoint("LEFT", frame, "LEFT", 0, 0) end
        x.pf:SetFrameLevel(hb:GetFrameLevel() + 2)
        x.pBack:ClearAllPoints()
        x.pBack:SetPoint("TOPLEFT", x.pf, "TOPLEFT", pt, -pt)
        x.pBack:SetPoint("BOTTOMRIGHT", x.pf, "BOTTOMRIGHT", -pt, pt)
        x.pTex:ClearAllPoints()
        x.pTex:SetAllPoints(x.pBack)
        x.pShade:ClearAllPoints()
        x.pShade:SetPoint("BOTTOMLEFT", x.pBack, "BOTTOMLEFT", 0, 0)
        x.pShade:SetPoint("BOTTOMRIGHT", x.pBack, "BOTTOMRIGHT", 0, 0)
        x.pShade:SetHeight(math.floor(P * 0.4))
        local pc = (o.shape == "square") and 0 or math.max(2, math.floor(P * 0.22 + 0.5))
        Fit(x.pEdgeMask, x.pf, pc, pc)
        local ic = pc > 0 and math.max(1, pc - pt * 0.586) or 0
        Fit(x.pMask, x.pBack, ic, ic)
        x.pCut, x.pThick, x.pInset = pc, pt, pt
        x.pKey = nil   -- the rank border is drawn again with the new sizes
        x.pf:Show()
    else
        x.pf:Hide()
    end

    -- texts
    local ts = tonumber(o.textSize) or 12
    local lvl = math.max(hb:GetFrameLevel(), pw and pw:GetFrameLevel() or 0) + 8
    x.tx:SetFrameLevel(lvl)
    SetFont(x.name, o, ts + 1)
    SetFont(x.level, o, ts)
    SetFont(x.hp, o, ts)
    SetFont(x.pw, o, math.max(8, ts - 3))
    x.level:ClearAllPoints()
    x.level:SetPoint("BOTTOMRIGHT", x.back, "TOPRIGHT", -2, 2)
    x.level:SetHeight(ts + 3)
    x.name:ClearAllPoints()
    x.name:SetPoint("BOTTOMLEFT", x.back, "TOPLEFT", 2, 2)
    x.name:SetPoint("RIGHT", x.level, "LEFT", -6, 0)
    x.name:SetHeight(ts + 4)
    x.hp:ClearAllPoints()
    x.hp:SetPoint("RIGHT", hb, "RIGHT", -(7 + (showPw and 0 or math.floor(c * 0.5))), 0)
    x.hp:SetWidth(140)
    x.scrim:ClearAllPoints()
    x.scrim:SetPoint("TOPRIGHT", hb, "TOPRIGHT", 0, 0)
    x.scrim:SetPoint("BOTTOMRIGHT", hb, "BOTTOMRIGHT", 0, 0)
    x.scrim:SetWidth(84)
    x.scrim:SetShown(x.hpMode ~= "none")
    x.pw:ClearAllPoints()
    if showPw then x.pw:SetPoint("RIGHT", pw, "RIGHT", -(5 + math.floor(c * 0.5)), 0) end
    x.pw:SetShown(showPw and o.powerText and true or false)
    local ns_ = PixelRound(math.max(7, math.floor(hpH * 0.45)), frame)
    x.notch:SetSize(ns_, ns_)
    x.notchCore:SetSize(math.floor(ns_ * 0.55 + 0.5), math.floor(ns_ * 0.55 + 0.5))

    -- the player's extra bars (druid mana while shifted ...) hang under the slab when you want them
    local uf = ns.H3z0UI_UnitFrames
    if uf and uf.StackSubBars then pcall(uf.StackSubBars, frame, x.back, px) end
end
FS.LayoutSlab = Layout

---------------------------------------------------------------------------
-- Updates
---------------------------------------------------------------------------
local function Abbrev(v)
    local fn = AbbreviateNumbers or AbbreviateLargeNumbers
    if fn then
        local ok, t = pcall(fn, v)
        if ok then return t end
    end
    return v
end

-- health percent (0-100) for the readout: the client's secret-safe percent when it has one
local function HealthPct(unit)
    if UnitHealthPercent then
        local curve = CurveConstants and CurveConstants.ScaleTo100
        if curve then
            local ok, pct = pcall(UnitHealthPercent, unit, true, curve)
            if ok and pct ~= nil then return pct end
        end
    end
    local okC, cur = pcall(UnitHealth, unit)
    local okM, max = pcall(UnitHealthMax, unit)
    if okC and okM and Read(cur) and Read(max) and max > 0 then return cur / max * 100 end
    return nil
end

local function StateWord(unit)
    local ok, off = pcall(UnitIsConnected, unit)
    if ok and Read(off) == false then return "Offline" end
    local okG, ghost = pcall(UnitIsGhost, unit)
    if okG and Read(ghost) then return "Ghost" end
    local okD, dead = pcall(UnitIsDead, unit)
    if okD and Read(dead) then return "Dead" end
    return nil
end

local function SetReadout(x, unit)
    local fs = x.hp
    local mode = x.hpMode
    if mode == "none" then fs:SetText(""); return end
    local word = StateWord(unit)
    if word then fs:SetText(word); return end
    local pct = (mode == "percent" or mode == "both") and HealthPct(unit) or nil
    local val
    if mode == "value" or mode == "both" then
        local ok, cur = pcall(UnitHealth, unit)
        if ok and cur ~= nil then val = Abbrev(cur) end
    end
    if val ~= nil and pct ~= nil then
        if pcall(fs.SetFormattedText, fs, "%s  |cffb0b8c6%.0f%%|r", val, pct) then return end
    end
    if pct ~= nil and mode ~= "value" then
        if pcall(fs.SetFormattedText, fs, "%.0f%%", pct) then return end
    end
    if val ~= nil then
        if pcall(fs.SetFormattedText, fs, "%s", val) then return end
    end
    fs:SetText("")
end

local function SetPowerText(x, unit)
    if not x.pw:IsShown() then return end
    local okT, pType = pcall(UnitPowerType, unit)
    local ok, cur = pcall(UnitPower, unit, okT and pType or nil)
    if ok and cur ~= nil and pcall(x.pw.SetFormattedText, x.pw, "%s", Abbrev(cur)) then return end
    x.pw:SetText("")
end

local NOTCH = {
    elite = { C.gold }, worldboss = { C.gold }, rare = { C.frost }, rareelite = { C.frost, C.gold },
}

-- elite / rare portrait border: a thicker ring in the rank's colour (rare elite: silver over gold)
local RANK_RING = {
    elite = { C.gold }, worldboss = { C.gold }, rare = { C.frost }, rareelite = { C.frost, C.gold },
}
local function PortraitInset(x, frame, t)
    if not (x.pf and x.pCut) or x.pInset == t then return end
    x.pInset = t
    x.pBack:ClearAllPoints()
    x.pBack:SetPoint("TOPLEFT", x.pf, "TOPLEFT", t, -t)
    x.pBack:SetPoint("BOTTOMRIGHT", x.pf, "BOTTOMRIGHT", -t, t)
    local ic = x.pCut > 0 and math.max(1, x.pCut - t * 0.586) or 0
    Fit(x.pMask, x.pBack, ic, ic)
end

local function UnitPortrait(x, unit)
    pcall(SetPortraitTexture, x.pTex, unit, true)
    x.pTex:SetTexCoord(0.12, 0.88, 0.12, 0.88)
    x.pTex:Show()
end

local function UpdatePortraitTex(x, unitKey, unit, o, force, rank)
    if not x.pf:IsShown() then return end
    local form = unitKey == "player" and CurrentForm(o)
    -- the portrait is drawn again only when the unit, the form or the settings change (or the game says so)
    local guid
    if UnitGUID then
        local ok, gd = pcall(UnitGUID, unit)
        guid = ok and Read(gd) or nil
    end
    local key = guid and (guid .. "|" .. tostring(form) .. "|" .. tostring(o.portrait) .. "|" .. tostring(o.classRing) .. "|" .. tostring(o.formTint) .. "|" .. tostring(rank)) or nil
    if not force and key and key == x.pKey then return end
    x.pKey = key
    local ring = I().RingColor
    local r, g, b = 0, 0, 0
    if o.classRing ~= false and ring then r, g, b = ring(unit) end
    if form then
        x.pTex:SetTexture(form)
        x.pTex:SetTexCoord(0.08, 0.92, 0.08, 0.92)
        x.pTex:Show()
        if o.formTint ~= false then r, g, b = C.gold[1], C.gold[2], C.gold[3] end
    elseif o.portrait == "class" and ns.BoxStyle and ns.BoxStyle.SetClassIcon then
        ns.BoxStyle.SetClassIcon(x.pTex, unit)
        if not x.pTex:IsShown() then UnitPortrait(x, unit) end
    else
        UnitPortrait(x, unit)
    end
    local rr = rank and RANK_RING[rank]
    if rr then
        -- a ranked enemy: the border in its rank's colour, twice as thick (at least 2), so it shows at a glance
        local top, bottom = rr[1], rr[2] or rr[1]
        if x.pEdge.SetGradient and CreateColor then
            x.pEdge:SetVertexColor(1, 1, 1, 1)
            x.pEdge:SetGradient("VERTICAL", CreateColor(bottom[1], bottom[2], bottom[3], 1), CreateColor(top[1], top[2], top[3], 1))
        else
            x.pEdge:SetVertexColor(top[1], top[2], top[3], 1)
        end
        PortraitInset(x, nil, math.max(2, (x.pThick or 1) * 2))
    else
        if x.pEdge.SetGradient and CreateColor then
            x.pEdge:SetGradient("VERTICAL", CreateColor(r, g, b, 1), CreateColor(r, g, b, 1))
        end
        x.pEdge:SetVertexColor(r, g, b, 1)
        PortraitInset(x, nil, x.pThick or 1)
    end
    x.formShown = form and true or false
end

function FS.SlabHealth(frame)
    local x = frame and frame.h3zSlab
    if not (x and x.on) then return end
    local unit = x.unit
    if not (unit and UnitExists(unit)) then return end
    SetReadout(x, unit)
    SetPowerText(x, unit)
end

function FS.UpdateSlab(unitKey, forcePortrait)
    local G = I().GetFrame
    local frame = G and G(unitKey)
    local x = frame and frame.h3zSlab
    if not (x and x.on) then return end
    local o = x.o
    local unit = x.unit
    if not UnitExists(unit) then return end
    local BX = ns.BoxStyle
    if BX then
        for _, k in ipairs({ "nameText", "healthText", "powerText", "levelBadge" }) do
            if frame[k] then BX.Park(frame[k]) end
        end
    end
    -- name (class colour for players when asked), level
    pcall(x.name.SetText, x.name, UnitName(unit))
    local nr, ng, nb = C.tx[1], C.tx[2], C.tx[3]
    if o.nameClass and BX and BX.UnitColor then
        local ok, r, g, b = pcall(BX.UnitColor, unit)
        if ok and r then nr, ng, nb = r, g, b end
    end
    x.name:SetTextColor(nr, ng, nb)
    if o.showLevel ~= false then
        local ok, lvl = pcall(UnitLevel, unit)
        lvl = ok and Read(lvl) or nil
        if type(lvl) == "number" and lvl > 0 then
            x.level:SetText(lvl)
            local c = GetCreatureDifficultyColor and unitKey ~= "player" and GetCreatureDifficultyColor(lvl)
            if c and o.levelColor ~= false then x.level:SetTextColor(c.r, c.g, c.b)
            else x.level:SetTextColor(C.tx3[1], C.tx3[2], C.tx3[3]) end
        elseif type(lvl) == "number" then
            x.level:SetText("??")
            x.level:SetTextColor(1, 0.3, 0.25)
        else
            x.level:SetText("")
        end
        x.level:Show()
    else
        x.level:SetText("")
        x.level:Hide()
    end
    -- rank notch (and the rank's portrait border)
    local kind
    if unitKey ~= "player" and (o.rankNotch ~= false or o.rankRing ~= false) then
        local ok, c = pcall(UnitClassification, unit)
        kind = ok and Read(c) or nil
    end
    local n = kind and o.rankNotch ~= false and NOTCH[kind]
    if n then
        x.notch:SetVertexColor(n[1][1], n[1][2], n[1][3], 1)
        x.notch:Show()
        if n[2] then
            x.notchCore:SetVertexColor(n[2][1], n[2][2], n[2][3], 1)
            x.notchCore:Show()
        else
            x.notchCore:Hide()
        end
    else
        x.notch:Hide()
        x.notchCore:Hide()
    end
    UpdatePortraitTex(x, unitKey, unit, o, forcePortrait, (o.rankRing ~= false) and kind or nil)
    SetReadout(x, unit)
    SetPowerText(x, unit)
end

---------------------------------------------------------------------------
-- Apply / hide
---------------------------------------------------------------------------
function FS.HideSlab(frame)
    local x = frame and frame.h3zSlab
    if not (x and x.on) then return end
    x.on = false
    x.back:Hide()
    x.pf:Hide()
    x.tx:Hide()
    x.notch:Hide()
    x.notchCore:Hide()
    -- the corner cuts come off the frame's own bars
    for _, k in ipairs({ "healthBar", "powerBar", "absorbBar", "healAbsorbBar" }) do
        local b = frame[k]
        if b and b.h3zSlabMask then Fit(b.h3zSlabMask, b, 0, 0) end
    end
    if frame.powerBar then frame.powerBar:SetAlpha(1) end
    if x.backdrop and frame.SetBackdropColor then
        local d = x.backdrop
        pcall(frame.SetBackdropColor, frame, d[1], d[2], d[3], d[4])
        pcall(frame.SetBackdropBorderColor, frame, d[5], d[6], d[7], d[8])
        x.backdrop = nil
    end
    local BX = ns.BoxStyle
    if BX then
        for _, k in ipairs({ "nameText", "healthText", "powerText", "levelBadge" }) do
            if frame[k] then BX.Unpark(frame[k]) end
        end
    end
    if frame.h3zNoSubBars then
        frame.h3zNoSubBars = nil
        if FS.HideSubBars then FS.HideSubBars(frame, false) end
        if FS.SubBarsChanged then FS.SubBarsChanged() end
    end
end

function FS.ApplySlab(frame, unitKey, s)
    local x = Parts(frame)
    if not x then return end
    local i = I()
    if frame.h3zRound then frame.h3zRound:Hide() end
    if frame.h3zSquare then frame.h3zSquare:Hide() end
    if frame.h3zTint then frame.h3zTint:Hide() end
    if i.HideV3 then i.HideV3(frame) end
    if FS.HideBox then FS.HideBox(frame) end
    if frame.portrait then frame.portrait:SetAlpha(0) end

    x.on = true
    x.o = s
    x.unit = (i.UNIT_OF and i.UNIT_OF[unitKey]) or unitKey
    x.portraitOn = s.portrait ~= "none"
    x.hpMode = s.hpText or "both"
    x.powerOn = s.powerStrip ~= false
    x.tx:Show()

    -- the frame's own background and border step aside: the slab draws its own
    if frame.GetBackdropColor and frame.SetBackdropColor and not x.backdrop then
        local ok, r, g, b, a = pcall(frame.GetBackdropColor, frame)
        local ok2, r2, g2, b2, a2 = pcall(frame.GetBackdropBorderColor, frame)
        if ok and r then
            x.backdrop = { r, g, b, a or 1, ok2 and r2 or 0, ok2 and g2 or 0, ok2 and b2 or 0, ok2 and a2 or 1 }
        end
    end
    if frame.SetBackdropColor then
        pcall(frame.SetBackdropColor, frame, 0, 0, 0, 0)
        pcall(frame.SetBackdropBorderColor, frame, 0, 0, 0, 0)
    end
    local shape = frame.h3zShape
    if shape then shape:SetAlpha(1) end

    -- the player's extra bars: hidden unless you want them under the slab
    local hideSubs = unitKey == "player" and s.subBars ~= true
    if unitKey == "player" and (frame.h3zNoSubBars or false) ~= hideSubs then
        frame.h3zNoSubBars = hideSubs or nil
        if FS.SubBarsChanged then FS.SubBarsChanged() end
    end
    if unitKey == "player" and FS.HideSubBars then FS.HideSubBars(frame, hideSubs) end

    Layout(frame, unitKey)
    x.pKey = nil

    frame.h3zSplitHealth = function(f)
        pcall(FS.SlabHealth, f)
    end
    FS.UpdateSlab(unitKey)
end

---------------------------------------------------------------------------
-- Events the frame style does not already send (power text, forms learned)
---------------------------------------------------------------------------
local ev = CreateFrame("Frame")
for _, e in ipairs({ "UPDATE_SHAPESHIFT_FORMS", "UNIT_CONNECTION", "UNIT_FLAGS" }) do
    pcall(ev.RegisterEvent, ev, e)
end
ev:SetScript("OnEvent", function(_, event, unit)
    if event == "UPDATE_SHAPESHIFT_FORMS" then
        FS.UpdateSlab("player", true)
        return
    end
    local i = I()
    if unit and i.UNIT_OF and i.UNIT_OF[unit] then
        local G = i.GetFrame
        local frame = G and G(unit)
        if frame then FS.SlabHealth(frame) end
    end
end)
