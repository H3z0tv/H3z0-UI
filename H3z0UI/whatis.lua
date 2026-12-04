local ADDON_NAME, ns = ...

---------------------------------------------------------------------------
-- /h3z0what : finds what draws something on the screen (a red ? square, a stray icon).
-- Type it, put the mouse on the thing and keep it still: 5 seconds later it lists the
-- pictures and frames under the mouse. Lives in the main addon on its own, so it works
-- even when other command files did not load.
---------------------------------------------------------------------------

local PREFIX = "|cFF30D1FFH3z0 UI:|r "

local function Out(msg)
    local cf = DEFAULT_CHAT_FRAME or ChatFrame1
    if cf and cf.AddMessage then cf:AddMessage(PREFIX .. msg) else print(PREFIX .. msg) end
end

local function Flash(msg)
    if UIErrorsFrame and UIErrorsFrame.AddMessage then
        pcall(UIErrorsFrame.AddMessage, UIErrorsFrame, msg, 0.2, 0.8, 1)
    end
end

local function Path(f)
    local parts, n = {}, 0
    while f and n < 7 do
        local okN, nm = pcall(f.GetName, f)
        if not (okN and nm) then
            local okT, t = pcall(f.GetObjectType, f)
            nm = okT and t or "?"
        end
        parts[#parts + 1] = tostring(nm)
        local okP, p = pcall(f.GetParent, f)
        f = okP and p or nil
        n = n + 1
    end
    return table.concat(parts, " < ")
end

local function Plain(v)
    if v == nil then return "-" end
    if issecretvalue and issecretvalue(v) then return "(secret)" end
    return tostring(v)
end

local function Inside(obj, cx, cy, maxSize)
    local okS, sc = pcall(obj.GetEffectiveScale, obj)
    if not (okS and sc and sc > 0) then return false end
    local okR, l, b, w, h = pcall(obj.GetRect, obj)
    if not (okR and l and b and w and h) then return false end
    if issecretvalue and (issecretvalue(l) or issecretvalue(w)) then return false end
    if w <= 0 or h <= 0 or w > maxSize or h > maxSize then return false end
    local x, y = cx / sc, cy / sc
    return x >= l and x <= l + w and y >= b and y <= b + h, w, h
end

local function Scan()
    local cx, cy = GetCursorPosition()
    local pics, frames = {}, {}
    local f = EnumerateFrames()
    while f do
        local okF, forbidden = pcall(function() return f.IsForbidden and f:IsForbidden() end)
        if okF and not forbidden then
            local okV, vis = pcall(f.IsVisible, f)
            if okV and vis then
                local hit, w, h = Inside(f, cx, cy, 200)
                if hit and #frames < 10 then
                    frames[#frames + 1] = string.format("  frame %dx%d  %s", w, h, Path(f))
                end
                local okG, regions = pcall(function() return { f:GetRegions() } end)
                if okG then
                    for _, r in ipairs(regions) do
                        local okT, kind = pcall(r.GetObjectType, r)
                        if okT and kind == "Texture" then
                            local okRV, rv = pcall(r.IsVisible, r)
                            if okRV and rv then
                                local rhit, rw, rh = Inside(r, cx, cy, 300)
                                if rhit and #pics < 12 then
                                    local _, tex = pcall(r.GetTexture, r)
                                    local _, atlas = pcall(r.GetAtlas, r)
                                    pics[#pics + 1] = string.format("  picture %dx%d  texture=%s  atlas=%s  on %s",
                                        rw, rh, Plain(tex), Plain(atlas), Path(f))
                                end
                            end
                        end
                    end
                end
            end
        end
        f = EnumerateFrames(f)
    end
    if #pics == 0 and #frames == 0 then
        Out("Nothing found under the mouse. Try again with the mouse right on it.")
        Flash("H3z0 UI: nothing found under the mouse")
        return
    end
    Out(#pics .. " picture(s) and " .. #frames .. " frame(s) under the mouse:")
    for _, line in ipairs(pics) do Out(line) end
    for _, line in ipairs(frames) do Out(line) end
    Flash("H3z0 UI: done, the result is in the chat")
end

local function Start()
    Out("Put the mouse on the thing now and keep it still. Reading in 5 seconds...")
    Flash("H3z0 UI: mouse on it now, reading in 5 seconds")
    if C_Timer and C_Timer.After then
        C_Timer.After(5, function()
            local ok, err = pcall(Scan)
            if not ok then Out("The check failed: " .. tostring(err)) end
        end)
    else
        local ok, err = pcall(Scan)
        if not ok then Out("The check failed: " .. tostring(err)) end
    end
end

_G.H3z0UI_WhatIsUnderMouse = Start

SLASH_H3Z0WHAT1 = "/h3z0what"
SlashCmdList["H3Z0WHAT"] = Start
