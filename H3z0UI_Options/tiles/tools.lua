local ADDON_NAME, ns = ...

---------------------------------------------------------------------------
-- Tools page (Tools group of the options menu): Gear Lens, Gold Desk, Roster and Pathfinder.
-- Each tool has its own window (the rows under Tools open them); this page switches them on and off.
---------------------------------------------------------------------------
local ToolsTile = {}
ns.H3z0UI_ToolsTile = ToolsTile

local FORM_ROW = 32

local function Tools()
    local SB = _G.H3z0UI_SB
    return SB and SB.Tools
end

local function Reload()
    local GUI = H3z0UI and H3z0UI.GUI
    if GUI and GUI.ShowConfirmation then
        GUI:ShowConfirmation({
            reload = true,
            title = "Reload UI?",
            message = "A tool switched on or off takes effect after a reload.",
            acceptText = "Reload",
            cancelText = "Later",
            onAccept = function() if H3z0UI and H3z0UI.SafeReload then H3z0UI:SafeReload() else ReloadUI() end end,
        })
    end
end

local function BuildPage(body)
    local GUI = H3z0UI.GUI
    local C = GUI.Colors
    local y = -10
    local PAD = 10
    local function Place(w, h)
        w:SetPoint("TOPLEFT", PAD, y)
        w:SetPoint("RIGHT", body, "RIGHT", -PAD, 0)
        y = y - (h or FORM_ROW)
    end
    local function Header(text)
        y = y - 6
        if GUI.SetSearchSection then GUI:SetSearchSection(text) end
        local h = GUI:CreateSectionHeader(body, text)
        h:SetPoint("TOPLEFT", PAD, y)
        y = y - (h.gap or 30)
    end
    local function Info(text, h)
        local l = GUI:CreateLabel(body, text, 11, C.textMuted)
        l:SetJustifyH("LEFT")
        Place(l, h or 22)
    end

    local T = Tools()
    if not T then
        Header("Tools")
        Info("The Tools module is not loaded. Turn on H3z0 UI Tools in Setup > General > Modules (or the game's AddOns list) and reload.", 34)
        body:SetHeight(math.abs(y) + 30)
        return
    end

    Header("Tools")
    Info("Each tool has its own window: the rows under Tools in this menu open them. Switch a tool off here and it does nothing at all (no events, no tooltip lines, nothing on screen). A switch takes effect after a reload.", 46)

    Header("Minimap Button")
    local mm = setmetatable({}, {
        __index = function(_, k)
            if k == "show" then
                local st = T.Settings()
                return not (st and type(st.minimap) == "table" and st.minimap.hide)
            end
        end,
        __newindex = function(_, k, v)
            if k ~= "show" then return end
            local st = T.Settings()
            if not st then return end
            st.minimap = type(st.minimap) == "table" and st.minimap or {}
            st.minimap.hide = not v
            if T.ApplyMinimap then T.ApplyMinimap() end
        end,
    })
    Place(GUI:CreateFormCheckbox(body, "Tools Button on the Minimap", "show", mm, nil))
    Info("Left-click it for a button per tool, right-click for this page, drag it round the minimap's edge. The minimap's button bag (Minimap page) can hold it with the other addon buttons.", 34)

    for _, def in ipairs(T.DEFS) do
        Header(def.name)
        Info(def.desc, 34)
        local proxy = setmetatable({}, {
            __index = function(_, k) if k == "on" then return T.Enabled(def.id) end end,
            __newindex = function(_, k, v) if k == "on" then T.SetEnabled(def.id, v); Reload() end end,
        })
        Place(GUI:CreateFormCheckbox(body, "Use " .. def.name, "on", proxy, nil))
        local row = CreateFrame("Frame", nil, body)
        row:SetHeight(FORM_ROW)
        local btn = GUI:CreateButton(row, "Open " .. def.name, 180, 24, function()
            if GUI.Hide then GUI:Hide() end
            T.Open(def.id)
        end)
        btn:SetPoint("LEFT", row, "LEFT", 0, 0)
        Place(row)
        -- WoW: Forever: Pathfinder's trip on the arrow (flight masters, boats, zeppelins) and whether it is printed in chat
        local SB = _G.H3z0UI_SB
        local J = SB and SB.Journey
        if def.id == "pathfinder" and J and J.Trip and SB.settings then
            local st = SB.settings
            local trip = setmetatable({}, {
                __index = function(_, k)
                    if k == "on" then return st.tripPlanner ~= false end
                    if k == "chat" then return st.tripChatShow == true end
                end,
                __newindex = function(_, k, v)
                    if k == "on" then st.tripPlanner = v and true or false; if J.Trip.Dirty then J.Trip:Dirty() end end
                    if k == "chat" then st.tripChatShow = v and true or false end
                end,
            })
            Place(GUI:CreateFormCheckbox(body, "Trip on the Arrow (Flights, Boats, Zeppelins)", "on", trip, nil))
            Place(GUI:CreateFormCheckbox(body, "Print the Trip in Chat", "chat", trip, nil))
            Info("The arrow takes you to a far quest one part at a time: the flight master and where to fly, the boat or zeppelin, then the walk. The whole trip is always in the arrow's tooltip; the chat lines are off unless you turn them on.", 34)
        end
    end

    Header("Good to Know")
    Info("Pathfinder's guides are made for WoW Forever and Classic; it starts switched off on Midnight. Its own quest automation, junk selling, repairs and quest tracker hiding start off, since H3z0 UI already does those (Quests and Gameplay pages); its page can turn them on.", 46)
    Info("Typed words: /h3z0ui tools lists every tool word (gear, farm, sell, scan, profit, guide, next, find, guidearrow ...).", 22)
    body:SetHeight(math.abs(y) + 30)
end

function ToolsTile.Register(frame)
    local GUI = H3z0UI and H3z0UI.GUI
    if not (GUI and GUI.AddFeatureTile) then return end
    local ok, err = pcall(GUI.AddFeatureTile, GUI, frame, {
        id = "h3z_tools",
        name = "Tools",
        subtitle = "Gear Lens · Gold Desk · Roster · Pathfinder",
        subPages = {
            { id = "tools", name = "Tools", buildFunc = function(body)
                local was = GUI._suppressSearchRegistration
                local ok2, err2 = pcall(BuildPage, body)
                GUI._suppressSearchRegistration = was
                if not ok2 and geterrorhandler then geterrorhandler()(err2) end
            end },
        },
    })
    if not ok and geterrorhandler then geterrorhandler()(err) end

    -- one row per tool under Tools in the menu
    local T = Tools()
    if not (T and GUI.AddToolsStripButton) then return end
    for _, def in ipairs(T.DEFS) do
        if T.Enabled(def.id) then
            GUI:AddToolsStripButton(frame, {
                id = "tool_" .. def.id,
                label = def.name,
                iconTexture = def.icon,
                onClick = function()
                    if GUI.Hide then GUI:Hide() end
                    T.Toggle(def.id)
                end,
            })
        end
    end
end
