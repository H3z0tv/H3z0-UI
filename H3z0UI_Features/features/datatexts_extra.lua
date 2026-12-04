--- H3z0UI Extra Datatexts
--- Datatexts that complete the "Bottom Bar" look: icon menu, difficulty, professions,
--- movement speed and location. They register into the normal Datatexts registry, so
--- they can be used in any datapanel slot.

local ADDON_NAME, ns = ...
local H3z0UICore = ns.Addon
local Datatexts = H3z0UICore and H3z0UICore.Datatexts
if not Datatexts then return end

-- Extra datatexts for the Bottom Bar (Info Bar). Where the core already has a
-- datatext with the same id (menu icons, professions, Great Vault), the core one is used.
local function Register(dt, id, def)
    if dt.registry and dt.registry[id] then return false end
    return dt:Register(id, def)
end

local floor = math.floor
local issecretvalue = issecretvalue or function() return false end
local Helpers = ns.Helpers

---------------------------------------------------------------------------
-- Helpers (same value-color logic as the built-in datatexts)
---------------------------------------------------------------------------
local function GetValueColor()
    local addon = ns and ns.Addon
    local db = addon and addon.db and addon.db.profile
    local dt = db and db.datatext
    if not dt then return 26, 255, 26 end
    if dt.useClassColor then
        local _, class = UnitClass("player")
        local color = class and RAID_CLASS_COLORS[class]
        if color then return floor(color.r * 255), floor(color.g * 255), floor(color.b * 255) end
    end
    local c = dt.valueColor or {0.1, 1.0, 0.1, 1}
    return floor(c[1] * 255), floor(c[2] * 255), floor(c[3] * 255)
end

local function EnsureText(slotFrame)
    local text = slotFrame.text
    if not text then
        text = slotFrame:CreateFontString(nil, "OVERLAY")
        text:SetPoint("CENTER")
        slotFrame.text = text
    end
    return text
end

local function HintLine(left, right)
    local r, g, b = GetValueColor()
    GameTooltip:AddLine("|cffFFFFFF" .. left .. ":|r " .. right, r / 255, g / 255, b / 255)
end

local function Try(fn, ...)
    if type(fn) ~= "function" then return false end
    return pcall(fn, ...)
end

-- Size options live on the panel config (Bottom Bar tab > Icons & Sizes); 0 / nil = automatic
local function Opt(settings, key, default)
    local v = settings and tonumber(settings[key])
    if v and v > 0 then return v end
    return default
end

---------------------------------------------------------------------------
-- Great Vault data (used by the Menu Icons button and the Great Vault datatext)
---------------------------------------------------------------------------
local VAULT_ROWS = {
    { key = "raid",  label = "Raid",      type = (Enum and Enum.WeeklyRewardChestThresholdType and Enum.WeeklyRewardChestThresholdType.Raid) or 3 },
    { key = "mplus", label = "Dungeons",  type = (Enum and Enum.WeeklyRewardChestThresholdType and Enum.WeeklyRewardChestThresholdType.Activities) or 1 },
    { key = "world", label = "World",     type = (Enum and Enum.WeeklyRewardChestThresholdType and Enum.WeeklyRewardChestThresholdType.World) or 6 },
}

local function PlainNum(v)
    if type(v) ~= "number" or issecretvalue(v) then return 0 end
    return v
end

-- { rows = { {label=, slots = { {unlocked=, progress=, threshold=, level=} ... }} ... }, unlocked = n, total = n, claimable = bool }
local function ReadVault()
    local result = { rows = {}, unlocked = 0, total = 0, claimable = false }
    if not (C_WeeklyRewards and C_WeeklyRewards.GetActivities) then return result end
    for _, row in ipairs(VAULT_ROWS) do
        local ok, acts = pcall(C_WeeklyRewards.GetActivities, row.type)
        local slots = {}
        if ok and type(acts) == "table" then
            table.sort(acts, function(a, b) return PlainNum(a.index) < PlainNum(b.index) end)
            for _, a in ipairs(acts) do
                local progress, threshold = PlainNum(a.progress), PlainNum(a.threshold)
                local unlocked = threshold > 0 and progress >= threshold
                slots[#slots + 1] = { unlocked = unlocked, progress = math.min(progress, threshold),
                                      threshold = threshold, level = PlainNum(a.level) }
                result.total = result.total + 1
                if unlocked then result.unlocked = result.unlocked + 1 end
            end
        end
        result.rows[#result.rows + 1] = { label = row.label, key = row.key, slots = slots }
    end
    if C_WeeklyRewards.HasAvailableRewards then
        local ok, has = pcall(C_WeeklyRewards.HasAvailableRewards)
        result.claimable = ok and has == true
    end
    return result
end

local function SlotDetail(rowKey, level)
    if level <= 0 then return "" end
    if rowKey == "raid" then
        local name = GetDifficultyInfo and GetDifficultyInfo(level)
        return type(name) == "string" and name or ("Difficulty " .. level)
    elseif rowKey == "mplus" then
        return "+" .. level
    end
    return "Tier " .. level
end

local function OpenHousing()
    if InCombatLockdown() then return end
    if C_AddOns and C_AddOns.LoadAddOn then pcall(C_AddOns.LoadAddOn, "Blizzard_HousingDashboard") end
    if HousingFramesUtil and HousingFramesUtil.ToggleHousingDashboard then
        pcall(HousingFramesUtil.ToggleHousingDashboard)
    elseif ToggleHousingDashboard then
        pcall(ToggleHousingDashboard)
    elseif HousingMicroButton and HousingMicroButton.Click then
        pcall(HousingMicroButton.Click, HousingMicroButton)
    end
end

local function OpenVault()
    if InCombatLockdown() then return end
    if C_AddOns and C_AddOns.LoadAddOn then pcall(C_AddOns.LoadAddOn, "Blizzard_WeeklyRewards") end
    if WeeklyRewards_ShowUI then
        pcall(WeeklyRewards_ShowUI)
    elseif WeeklyRewardsFrame then
        if WeeklyRewardsFrame:IsShown() then HideUIPanel(WeeklyRewardsFrame) else ShowUIPanel(WeeklyRewardsFrame) end
    end
end


-- Fills a tooltip with the Great Vault overview (shared by the menu button and the datatext)
local function FillVaultTooltip(v)
    GameTooltip:AddLine("Great Vault", 1, 1, 1)
    GameTooltip:AddLine(" ")
    for _, row in ipairs(v.rows) do
        if #row.slots > 0 then
            GameTooltip:AddLine(row.label, 1, 0.82, 0)
            for i, slot in ipairs(row.slots) do
                if slot.unlocked then
                    local detail = SlotDetail(row.key, slot.level)
                    GameTooltip:AddDoubleLine("  Slot " .. i, "|cff33ff33Unlocked|r" .. (detail ~= "" and (" - " .. detail) or ""), 0.7, 0.7, 0.7, 1, 1, 1)
                else
                    GameTooltip:AddDoubleLine("  Slot " .. i, string.format("%d/%d", slot.progress, slot.threshold), 0.7, 0.7, 0.7, 0.62, 0.62, 0.62)
                end
            end
        end
    end
    if v.claimable then
        GameTooltip:AddLine(" ")
        GameTooltip:AddLine("Rewards are ready to claim!", 0.2, 1, 0.2)
    end
end

-- Small numbers shown above some menu icons (online guild members, online friends, vault slots)
local COUNT_COLOR = { 0.36, 0.84, 1 }

local function OnlineGuild()
    if not (IsInGuild and IsInGuild()) then return 0 end
    local _, online = GetNumGuildMembers()
    return PlainNum(online)
end

local function OnlineFriends()
    local n = 0
    if C_FriendList and C_FriendList.GetNumOnlineFriends then n = n + PlainNum(C_FriendList.GetNumOnlineFriends()) end
    if BNGetNumFriends then
        local _, online = BNGetNumFriends()
        n = n + PlainNum(online)
    end
    return n
end

-- returns the text to show above the icon (nil = nothing) and an optional {r,g,b}
local COUNTERS = {
    guild = function()
        local n = OnlineGuild()
        return n > 0 and tostring(n) or nil
    end,
    social = function()
        local n = OnlineFriends()
        return n > 0 and tostring(n) or nil
    end,
    vault = function()
        local v = ReadVault()
        if v.claimable then return "!", { 0.2, 1, 0.2 } end
        return v.unlocked > 0 and tostring(v.unlocked) or nil
    end,
}

---------------------------------------------------------------------------
-- 1) MICRO MENU: a row of icon buttons
---------------------------------------------------------------------------
---------------------------------------------------------------------------
-- Opening Blizzard windows from addon code makes them run as addon code
-- ("... has been blocked from an action only available to the Blizzard UI",
-- "attempt to compare a secret number value (execution tainted ...)").
-- So the icons press Blizzard's own micro buttons instead:
--   * most icons: a secure button that clicks Blizzard's micro button
--   * Game Menu: Blizzard's menu button only reacts to a real mouse press,
--     so the real button sits (invisible) on top of the icon while the
--     Bottom Bar shows it; hovering it still lights the icon up.
---------------------------------------------------------------------------
local SECURE_TARGETS = {
    character = { "CharacterMicroButton" },
    spellbook = { "PlayerSpellsMicroButton", "TalentMicroButton", "SpellbookMicroButton" },
    achievements = { "AchievementMicroButton" },
    quest = { "QuestLogMicroButton" },
    guild = { "GuildMicroButton" },
    groupfinder = { "LFDMicroButton", "LFGMicroButton" },
    adventure = { "EJMicroButton" },
    collections = { "CollectionsMicroButton" },
    housing = { "HousingMicroButton" },
}

local gm = { orig = nil, host = nil, hooked = false, busy = false }
local function GameMenuButton() return _G.MainMenuMicroButton end
_G.H3z0UI_GameMenuButtonTaken = function() return gm.host ~= nil end

local function PlaceOnHost()
    local mb, host = GameMenuButton(), gm.host
    if not (mb and host) or InCombatLockdown() then return end
    gm.busy = true
    pcall(function()
        if mb:GetParent() ~= host then mb:SetParent(host) end
        mb:ClearAllPoints()
        mb:SetAllPoints(host)
        mb:SetFrameLevel(host:GetFrameLevel() + 5)
        mb:SetAlpha(0)
        -- clicks only: no hover on Blizzard's button, so it never builds its
        -- latency / addon memory tooltip (that caused the FPS spikes on hover)
        if mb.SetMouseMotionEnabled then mb:SetMouseMotionEnabled(false) end
        mb:Show()
    end)
    gm.busy = false
end

local function ReleaseGameMenuButton()
    local mb = GameMenuButton()
    if not (mb and gm.orig) or InCombatLockdown() then return end
    gm.host = nil
    gm.busy = true
    pcall(function()
        mb:SetParent(gm.orig.parent)
        mb:ClearAllPoints()
        for _, pt in ipairs(gm.orig.points) do mb:SetPoint(unpack(pt)) end
        mb:SetAlpha(1)
        if mb.SetMouseMotionEnabled then mb:SetMouseMotionEnabled(true) end
    end)
    gm.busy = false
end

local function AttachGameMenuButton(host)
    -- Never open the Game Menu from addon code (ToggleGameMenu -> SpellStopCasting
    -- is protected and gets blocked). Without the real button (combat at load),
    -- the icon waits and takes the real button as soon as combat ends.
    local mb = GameMenuButton()
    if not mb or InCombatLockdown() then
        local waiter = CreateFrame("Frame")
        waiter:RegisterEvent("PLAYER_REGEN_ENABLED")
        waiter:SetScript("OnEvent", function(self)
            self:UnregisterAllEvents()
            if host:IsVisible() then AttachGameMenuButton(host) end
        end)
        return
    end
    if not gm.orig then
        local pts = {}
        for i = 1, mb:GetNumPoints() do pts[i] = { mb:GetPoint(i) } end
        gm.orig = { parent = mb:GetParent(), points = pts }
    end
    gm.host = host
    if not gm.hooked then
        gm.hooked = true
        -- anything skipped during combat gets placed once combat ends
        local regen = CreateFrame("Frame")
        regen:RegisterEvent("PLAYER_REGEN_ENABLED")
        regen:SetScript("OnEvent", function()
            if gm.host and gm.host:IsVisible() then PlaceOnHost() end
        end)
        -- Blizzard's micro menu or the H3z0 UI micro menu bar can take it back: re-place it
        hooksecurefunc(mb, "SetParent", function(_, parent)
            if gm.busy or not gm.host or parent == gm.host then return end
            C_Timer.After(0, PlaceOnHost)
        end)
        hooksecurefunc(mb, "SetPoint", function()
            if gm.busy or not gm.host then return end
            C_Timer.After(0, PlaceOnHost)
        end)
        -- Blizzard's button gets no hover (see PlaceOnHost): light the icon up
        -- ourselves while the mouse is over it (a cheap check, only while shown)
        -- (20 checks a second, and only while the bar is shown)
        local watch = CreateFrame("Frame")
        gm.watch = watch
        local over, since = false, 0
        watch:SetScript("OnUpdate", function(self, elapsed)
            since = since + elapsed
            if since < 0.05 then return end
            since = 0
            local h = gm.host
            if not (h and h:IsVisible()) then
                if over and h then
                    local f = h:GetScript("OnLeave")
                    if f then pcall(f, h) end
                end
                over = false
                self:Hide()
                return
            end
            local now = h:IsMouseOver() or false
            if now == over then return end
            over = now
            if h then
                local f = h:GetScript(now and "OnEnter" or "OnLeave")
                if f then pcall(f, h) end
            end
        end)
    end
    host:HookScript("OnHide", function(self)
        if gm.host == self then C_Timer.After(0, function()
            if gm.host == self and not self:IsVisible() then ReleaseGameMenuButton() end
        end) end
    end)
    host:HookScript("OnShow", function(self)
        gm.host = self
        if gm.watch then gm.watch:Show() end
        C_Timer.After(0, PlaceOnHost)
    end)
    if gm.watch then gm.watch:Show() end
    PlaceOnHost()
end

---------------------------------------------------------------------------
-- UI Mode button: PC -> PC Controller -> PC Handheld -> Steam Deck -> PC
-- (left click next, right click back; the switch reloads the UI)
---------------------------------------------------------------------------
local UI_MODES = {
    { key = "pc",         name = "PC",            icon = "mode_pc" },
    { key = "controller", name = "PC Controller", icon = "mode_controller" },
    { key = "pchandheld", name = "PC Handheld",   icon = "mode_handheld" },
    { key = "deck",       name = "Steam Deck",    icon = "mode_deck" },
    { key = "gamepad",    name = "Controller (game UI)", icon = "mode_controller", forever = true },
}
-- the game's own controller UI exists on WoW: Forever only
do
    local forever = ns.Client and ns.Client.isForever
    for i = #UI_MODES, 1, -1 do
        if UI_MODES[i].forever and not forever then table.remove(UI_MODES, i) end
    end
end

local function UIModeIndex()
    local p = Helpers and Helpers.GetProfile and Helpers.GetProfile()
    local c = p and p.handheld
    local key = "pc"
    if c and c.gamepadUI and ns.Client and ns.Client.isForever then
        key = "gamepad"
    elseif c and c.enabled then
        key = c.pcHandheld and "pchandheld" or "deck"
    elseif c and c.pcController then
        key = "controller"
    end
    for i, m in ipairs(UI_MODES) do
        if m.key == key then return i end
    end
    return 1
end

local function UIModeIcon()
    return UI_MODES[UIModeIndex()].icon
end

local function UIModeTooltip()
    local cur = UIModeIndex()
    GameTooltip:AddLine("UI Mode: " .. UI_MODES[cur].name, 1, 1, 1)
    for i, m in ipairs(UI_MODES) do
        if i == cur then
            GameTooltip:AddLine("> " .. m.name, 0.2, 1, 0.6)
        else
            GameTooltip:AddLine("   " .. m.name, 0.7, 0.7, 0.7)
        end
    end
    GameTooltip:AddLine(" ")
    GameTooltip:AddLine("Click: choose a mode", 0.6, 0.8, 1)
    GameTooltip:AddLine("Switching reloads the UI.", 0.6, 0.6, 0.6)
end

-- the reload has to happen right inside the click (the game only allows it there on some clients);
-- if it still did not happen, a Reload button is offered
local function UIModeApply(key)
    local H = _G.H3z0UI_Handheld
    if not H then return end
    if InCombatLockdown() then
        print("|cff34D399H3z0 UI:|r Leave combat to switch the UI mode.")
        return
    end
    local p = Helpers.GetProfile()
    local c = p and p.handheld or {}
    -- the switch runs inside this click, then the reload (also inside the click)
    local ok, err = pcall(function()
        if key == "gamepad" then
            H.SetGamepadUI(true, true)
            return
        end
        if c.gamepadUI and H.SetGamepadUI then H.SetGamepadUI(false, true) end
        if key == "pc" then
            if c.enabled then
                H.SetEnabled(false)
            elseif c.pcController then
                H.SetPCController(false)
            end
        elseif key == "controller" then
            H.SetPCController(true)
        elseif key == "pchandheld" then
            H.SetPCHandheld(true)
        elseif key == "deck" then
            H.SetSteamDeck(true)
        end
    end)
    if not ok then
        local handler = geterrorhandler and geterrorhandler()
        if handler then handler(err) end
    end
    if H.Reload then H.Reload() else ReloadUI() end
end

-- Own small list instead of the game's context menu: a game menu opened by an addon carries the
-- addon's "taint", and on Forever the game's controller UI then fails when the menu closes
-- (SetPreferredGamepadInteractTarget blocked). This list is H3z0 UI's own frame, so nothing of the game's is touched.
local modePopup
local function UIModeList(owner)
    if not modePopup then
        local catcher = CreateFrame("Button", nil, UIParent)
        catcher:SetAllPoints(UIParent)
        catcher:SetFrameStrata("FULLSCREEN_DIALOG")
        catcher:RegisterForClicks("AnyUp")
        catcher:Hide()
        local p = CreateFrame("Frame", nil, catcher, "BackdropTemplate")
        p:SetFrameStrata("FULLSCREEN_DIALOG")
        p:SetFrameLevel(catcher:GetFrameLevel() + 5)
        p:SetBackdrop({ bgFile = "Interface\\Buttons\\WHITE8x8", edgeFile = "Interface\\Buttons\\WHITE8x8", edgeSize = 1 })
        p:SetBackdropColor(0.06, 0.07, 0.09, 0.97)
        p:SetBackdropBorderColor(0.35, 0.35, 0.35, 1)
        p:EnableMouse(true)
        p.title = p:CreateFontString(nil, "OVERLAY", "GameFontNormal")
        p.title:SetPoint("TOPLEFT", 10, -8)
        p.title:SetText("UI Mode")
        p.rows = {}
        catcher:SetScript("OnClick", function(self) self:Hide() end)
        catcher:SetScript("OnKeyDown", function(self, key)
            if key == "ESCAPE" then self:SetPropagateKeyboardInput(false); self:Hide()
            else self:SetPropagateKeyboardInput(true) end
        end)
        pcall(catcher.EnableKeyboard, catcher, true)
        catcher.panel = p
        modePopup = catcher
    end
    local p = modePopup.panel
    local cur = UIModeIndex()
    local width = 170
    for i, m in ipairs(UI_MODES) do
        local row = p.rows[i]
        if not row then
            row = CreateFrame("Button", nil, p)
            row:SetHeight(20)
            row:SetScript("OnClick", function(self)
                modePopup:Hide()
                if self.modeKey and not self.isCurrent then UIModeApply(self.modeKey) end
            end)
            local addon = _G.H3z0UI
            if addon and addon.BindReloadButton then addon:BindReloadButton(row) end
            row.hl = row:CreateTexture(nil, "HIGHLIGHT")
            row.hl:SetAllPoints()
            row.hl:SetColorTexture(1, 1, 1, 0.08)
            row.dot = row:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
            row.dot:SetPoint("LEFT", 8, 0)
            row.text = row:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
            row.text:SetPoint("LEFT", 24, 0)
            p.rows[i] = row
        end
        row:ClearAllPoints()
        row:SetPoint("TOPLEFT", 2, -26 - (i - 1) * 20)
        row:SetPoint("RIGHT", p, "RIGHT", -2, 0)
        row.text:SetText(m.name)
        row.dot:SetText(i == cur and "|cff34D399>|r" or "")
        if i == cur then row.text:SetTextColor(0.2, 1, 0.6) else row.text:SetTextColor(0.9, 0.9, 0.9) end
        width = math.max(width, (row.text:GetStringWidth() or 0) + 40)
        row.modeKey = m.key
        row.isCurrent = (i == cur)
        row:Show()
    end
    for i = #UI_MODES + 1, #p.rows do p.rows[i]:Hide() end
    p:SetSize(width, 32 + #UI_MODES * 20)
    p:ClearAllPoints()
    if owner and owner.GetCenter then
        p:SetPoint("BOTTOMLEFT", owner, "TOPLEFT", 0, 6)
    else
        p:SetPoint("CENTER")
    end
    p:SetClampedToScreen(true)
    modePopup:Show()
end

local function UIModeMenu(owner)
    if ns.Client and ns.Client.isForever then
        UIModeList(owner)
        return
    end
    local cur = UIModeIndex()
    if MenuUtil and MenuUtil.CreateContextMenu then
        MenuUtil.CreateContextMenu(owner, function(_, root)
            root:CreateTitle("UI Mode")
            for i, m in ipairs(UI_MODES) do
                root:CreateRadio(m.name, function() return i == cur end, function()
                    if i ~= cur then UIModeApply(m.key) end
                end)
            end
        end)
        return
    end
    -- no Blizzard menu (old client): next mode
    UIModeApply(UI_MODES[cur % #UI_MODES + 1].key)
end

local MICRO = {
    { name = "Game Menu", custom = "menu", file = "Interface\\Icons\\INV_Misc_Gear_01", atlas = "UI-HUD-MicroMenu-GameMenu-Up", letter = "M",
      click = nil },  -- handled by Blizzard's own menu button (see AttachGameMenuButton)
    { name = "Character", custom = "character", atlas = "UI-HUD-MicroMenu-Character-Up", letter = "C",
      click = function() ToggleCharacter("PaperDollFrame") end },
    { name = "Spellbook & Talents", custom = "spellbook", file = "Interface\\Icons\\INV_Misc_Book_09", atlas = "UI-HUD-MicroMenu-SpecTalents-Up", letter = "T",
      click = function()
          if PlayerSpellsUtil and PlayerSpellsUtil.TogglePlayerSpellsFrame then
              PlayerSpellsUtil.TogglePlayerSpellsFrame()
          elseif ToggleTalentFrame then ToggleTalentFrame() end
      end },
    { name = "Achievements", custom = "achievements", file = "Interface\\Icons\\Achievement_General", atlas = "UI-HUD-MicroMenu-Achievements-Up", letter = "A",
      click = function() ToggleAchievementFrame() end },
    { name = "Quest Log", custom = "quest", file = "Interface\\GossipFrame\\AvailableQuestIcon", atlas = "UI-HUD-MicroMenu-Questlog-Up", letter = "Q",
      click = function()
          if ToggleQuestLog then ToggleQuestLog() elseif ToggleWorldMap then ToggleWorldMap() end
      end },
    { name = "Guild & Communities", custom = "guild", counter = "guild", file = "Interface\\Icons\\INV_Shirt_GuildTabard_01", atlas = "UI-HUD-MicroMenu-GuildCommunities-Up", letter = "G",
      click = function()
          if ToggleGuildFrame then ToggleGuildFrame()
          elseif ToggleCommunitiesFrame then ToggleCommunitiesFrame() end
      end },
    { name = "Social", custom = "social", counter = "social", file = "Interface\\Icons\\INV_Misc_GroupNeedMore", atlas = "UI-HUD-MicroMenu-Socials-Up", letter = "S",
      click = function() ToggleFriendsFrame(1) end },
    { name = "Group Finder", custom = "groupfinder", file = "Interface\\LFGFrame\\UI-LFG-PORTRAIT", noCrop = true, atlas = "UI-HUD-MicroMenu-GroupFinder-Up", letter = "F",
      click = function() PVEFrame_ToggleFrame() end },
    { name = "Adventure Guide", custom = "adventure", file = "Interface\\Icons\\INV_Misc_Map_01", atlas = "UI-HUD-MicroMenu-AdventureGuide-Up", letter = "J",
      click = function() ToggleEncounterJournal() end },
    { name = "Collections", custom = "collections", file = "Interface\\Icons\\Ability_Mount_RidingHorse", atlas = "UI-HUD-MicroMenu-Collections-Up", letter = "P",
      click = function() ToggleCollectionsJournal() end },
    -- PC / PC Controller / PC Handheld / Steam Deck: the icon shows the mode you are in,
    -- a click opens a list to pick one
    { name = "UI Mode", custom = "mode_pc", letter = "D", anyButton = true, passOwner = true,
      iconFn = function() return UIModeIcon() end,
      tooltipFn = function() UIModeTooltip() end,
      click = function(_, owner) UIModeMenu(owner) end },
    { name = "Housing", custom = "housing", letter = "H", click = function() OpenHousing() end },
    { name = "Great Vault", custom = "vault", counter = "vault", letter = "V", click = function() OpenVault() end },
}

-- 0.24.4: WoW: Forever has no housing and no Great Vault, and its Adventure Guide opens on the
-- Legacy tab (the tab button is found by its name and clicked once the guide is open)
local IS_FOREVER = ns.Client and ns.Client.isForever
local function FindTab(root, depth)
    if not root or depth > 3 then return nil end
    for _, c in ipairs({ root:GetChildren() }) do
        if c.IsObjectType and c:IsObjectType("Button") and c:IsShown() then
            local t = c.GetText and c:GetText()
            if type(t) == "string" and t:lower():find("legacy", 1, true) then return c end
        end
        local found = FindTab(c, depth + 1)
        if found then return found end
    end
    return nil
end
local function OpenLegacyTab()
    local ej = _G.EncounterJournal
    if not (ej and ej:IsShown()) then return end
    local tab = FindTab(ej, 0)
    if tab and tab.Click then pcall(tab.Click, tab) end
end
if IS_FOREVER then
    for i = #MICRO, 1, -1 do
        local c = MICRO[i].custom
        if c == "housing" or c == "vault" then
            table.remove(MICRO, i)
        elseif c == "adventure" then
            local open = MICRO[i].click
            MICRO[i].name = "Adventure Guide (Legacy)"
            MICRO[i].click = function()
                local ej = _G.EncounterJournal
                local wasShown = ej and ej:IsShown()
                open()
                if not wasShown then C_Timer.After(0, OpenLegacyTab) end
            end
        end
    end
end
-- the Classic games: no achievements, adventure guide, collections, housing or
-- vault; the spellbook and the talents are two windows there
if ns.Client and ns.Client.isClassic then
    local GONE = { achievements = true, adventure = true, collections = true, housing = true, vault = true }
    for i = #MICRO, 1, -1 do
        local d = MICRO[i]
        if GONE[d.custom] then
            table.remove(MICRO, i)
        elseif d.custom == "spellbook" then
            d.name = "Spellbook"
            d.click = function()
                if ToggleSpellBook then ToggleSpellBook(BOOKTYPE_SPELL or "spell") end
            end
            table.insert(MICRO, i + 1, { name = "Talents", custom = "talents", file = "Interface\\Icons\\Ability_Marksmanship",
                letter = "N", click = function() if ToggleTalentFrame then ToggleTalentFrame() end end })
        elseif d.custom == "guild" then
            d.name = "Guild"
        end
    end
end

-- Own icon set (assets\\menuicons\\*.tga); a def's "custom" field picks the file
local MENU_ICON_PATH = "Interface\\AddOns\\H3z0UI\\assets\\menuicons\\"

local function AtlasExists(atlas)
    return C_Texture and C_Texture.GetAtlasInfo and C_Texture.GetAtlasInfo(atlas) ~= nil
end

-- One icon button of the menu row (also used by the Dock). o: r, g, b = hover colour (0-255),
-- rest = {r, g, b} colour of the icon at rest (0-1), font, counterSize, counterCorner, tooltipAnchor.
local function BuildMenuButton(parent, def, size, o)
    o = o or {}
    local r, g, b = o.r or 255, o.g or 255, o.b or 255
    local font = o.font or "Fonts\\FRIZQT__.TTF"
    local btn
    local target
    for _, n in ipairs(SECURE_TARGETS[def.custom or ""] or {}) do
        if _G[n] then target = _G[n] break end
    end
    if target and not InCombatLockdown() then
        btn = CreateFrame("Button", nil, parent, "SecureActionButtonTemplate")
        btn:SetAttribute("type", "click")
        btn:SetAttribute("clickbutton", target)
        btn:SetAttribute("useOnKeyDown", false)   -- acts on release, like a normal click
        btn._h3zSecure = true
    else
        btn = CreateFrame("Button", nil, parent)
    end
    btn:SetSize(size, size)

    local tex = btn:CreateTexture(nil, "ARTWORK")
    tex:SetAllPoints()
    local shown = false
    if def.file == "CLASS" then
        -- your class icon, in full color
        local _, classFile = UnitClass("player")
        local classAtlas = classFile and ("classicon-" .. classFile:lower())
        if classAtlas and AtlasExists(classAtlas) then
            tex:SetAtlas(classAtlas)
            shown = true
        elseif classFile then
            tex:SetTexture("Interface\\Icons\\ClassIcon_" .. classFile:sub(1, 1):upper() .. classFile:sub(2):lower())
            tex:SetTexCoord(0.08, 0.92, 0.08, 0.92)
            shown = true
        end
    elseif def.custom then
        tex:SetTexture(MENU_ICON_PATH .. ((def.iconFn and def.iconFn()) or def.custom))
        shown = true
    elseif def.file then
        tex:SetTexture(def.file)
        if not def.noCrop then tex:SetTexCoord(0.08, 0.92, 0.08, 0.92) end
        shown = true
    elseif def.atlas and AtlasExists(def.atlas) then
        tex:SetAtlas(def.atlas)
        shown = true
    end

    btn._rest = o.rest
    if shown then
        tex:SetAlpha(0.85)
        if def.custom and o.rest then tex:SetVertexColor(o.rest[1], o.rest[2], o.rest[3]) end
    else
        tex:Hide()
        local letter = btn:CreateFontString(nil, "OVERLAY")
        local fontPath = font
        letter:SetFont(fontPath, math.max(9, size - 4), "OUTLINE")
        letter:SetPoint("CENTER")
        letter:SetText(def.letter)
        letter:SetTextColor(1, 1, 1, 0.9)
        btn.letter = letter
    end
    btn.tex = tex

    -- thin border so non-custom icons read as buttons (the custom glyphs are drawn on transparent)
    if not def.custom then
        local border = btn:CreateTexture(nil, "BORDER")
        border:SetPoint("TOPLEFT", -1, 1)
        border:SetPoint("BOTTOMRIGHT", 1, -1)
        border:SetColorTexture(0, 0, 0, 0.8)
    end

    -- number above the icon
    if def.counter then
        local count = btn:CreateFontString(nil, "OVERLAY")
        local countFont = font
        count:SetFont(countFont, (o.counterSize or 11), "OUTLINE")
        if o.counterCorner then
            count:SetPoint("BOTTOMRIGHT", btn, "BOTTOMRIGHT", 3, -3)
        else
            count:SetPoint("BOTTOM", btn, "TOP", 0, -1)
        end
        count:SetTextColor(COUNT_COLOR[1], COUNT_COLOR[2], COUNT_COLOR[3], 1)
        btn.count = count
        btn.counterFn = COUNTERS[def.counter]
    end

    btn:SetScript("OnEnter", function(self)
        if self.letter then self.letter:SetTextColor(r / 255, g / 255, b / 255, 1)
        else
            self.tex:SetAlpha(1)
            if def.custom then self.tex:SetVertexColor(r / 255, g / 255, b / 255) end
        end
        GameTooltip:SetOwner(self, o.tooltipAnchor or "ANCHOR_TOP")
        GameTooltip:ClearLines()
        if def.tooltipFn then
            def.tooltipFn()
        elseif def.counter == "vault" then
            FillVaultTooltip(ReadVault())
        else
            GameTooltip:AddLine(def.name, 1, 1, 1)
            if def.counter == "guild" then
                GameTooltip:AddDoubleLine("Online:", tostring(OnlineGuild()), 0.7, 0.7, 0.7, 1, 1, 1)
            elseif def.counter == "social" then
                GameTooltip:AddDoubleLine("Friends online:", tostring(OnlineFriends()), 0.7, 0.7, 0.7, 1, 1, 1)
            end
        end
        GameTooltip:Show()
    end)
    btn:SetScript("OnLeave", function(self)
        if self.letter then self.letter:SetTextColor(1, 1, 1, 0.9)
        else
            self.tex:SetAlpha(0.85)
            if def.custom then
                local rc = self._rest
                if rc then self.tex:SetVertexColor(rc[1], rc[2], rc[3]) else self.tex:SetVertexColor(1, 1, 1) end
            end
        end
        GameTooltip:Hide()
    end)
    if btn._h3zSecure then
        btn:RegisterForClicks("AnyUp")
    elseif def.custom == "menu" then
        btn:RegisterForClicks("AnyUp")
        AttachGameMenuButton(btn)
    else
        btn:RegisterForClicks("AnyUp")
        btn:SetScript("OnClick", function(_, mouseButton)
            if mouseButton == "LeftButton" or def.anyButton then
                Try(def.click, mouseButton, def.passOwner and btn or nil)
            end
        end)
    end
    return btn
end

-- the numbers above the icons (guild / friends online, Great Vault)
local function UpdateMenuCounts(buttons)
    for _, btn in ipairs(buttons) do
        if btn.count and btn.counterFn then
            local ok, value, color = pcall(btn.counterFn)
            if ok and value then
                color = color or COUNT_COLOR
                btn.count:SetTextColor(color[1], color[2], color[3], 1)
                btn.count:SetText(value)
            else
                btn.count:SetText("")
            end
        end
    end
end

local MENU_COUNT_EVENTS = { "PLAYER_ENTERING_WORLD", "GUILD_ROSTER_UPDATE", "PLAYER_GUILD_UPDATE", "FRIENDLIST_UPDATE",
                            "BN_FRIEND_INFO_CHANGED", "BN_FRIEND_ACCOUNT_ONLINE", "BN_FRIEND_ACCOUNT_OFFLINE",
                            "WEEKLY_REWARDS_UPDATE", "CHALLENGE_MODE_COMPLETED", "ENCOUNTER_END", "UPDATE_INSTANCE_INFO" }

local function RequestMenuData()
    if C_GuildInfo and C_GuildInfo.GuildRoster and IsInGuild and IsInGuild() then pcall(C_GuildInfo.GuildRoster) end
    if C_FriendList and C_FriendList.ShowFriends then pcall(C_FriendList.ShowFriends) end
    if C_WeeklyRewards and C_WeeklyRewards.OnUIInteract then pcall(C_WeeklyRewards.OnUIInteract) end
end

-- The Top Dock's own bag button (the bag bar in the corner goes away with the dock). Not part of
-- the Bottom Bar's menu row, which keeps the bag bar's own place.
local BAGS_DEF = { name = "Bags", custom = "bags", letter = "B", anyButton = true,
    click = function()
        if ToggleAllBags then ToggleAllBags()
        elseif ToggleBackpack then ToggleBackpack() end
    end }

-- shared with the Top Dock (dock.lua): the same icons, buttons and numbers
ns.H3zMenu = {
    MICRO = MICRO,
    BAGS = BAGS_DEF,
    CreateButton = BuildMenuButton,
    UpdateCounts = UpdateMenuCounts,
    COUNT_EVENTS = MENU_COUNT_EVENTS,
    RequestData = RequestMenuData,
}

Register(Datatexts, "h3zmenu", {
    displayName = "Menu Icons (H3z0)",
    category = "System",
    description = "A row of icon buttons for the game menu, character, talents, achievements, quests, guild, social, group finder, adventure guide, collections, housing and the Great Vault",

    OnEnable = function(slotFrame, settings)
        local frame = CreateFrame("Frame", nil, slotFrame)
        frame:SetAllPoints()

        -- this datatext draws icons instead of text
        local text = EnsureText(slotFrame)
        text:SetText("")

        local n = #MICRO
        local w = slotFrame:GetWidth() or 200
        local h = slotFrame:GetHeight() or 22
        local fit = floor((w - 8 - (n - 1)) / n)               -- largest icon that still fits the slot
        local size = math.max(10, math.min(h - 6, floor((w - 8) / n) - 2, 22))
        local userSize = Opt(settings, "menuIconSize", nil)
        if userSize then size = math.max(8, math.min(userSize, fit, h - 2)) end
        local gap = math.max(2, floor((w - 8 - size * n) / math.max(n - 1, 1)))
        gap = math.min(gap, 10)
        local userGap = tonumber(settings and settings.menuIconSpacing)
        if userGap and userGap > 0 then gap = math.max(1, math.min(userGap, floor((w - 8 - size * n) / math.max(n - 1, 1)))) end
        -- Bottom Bar (Info Bar): the slot is as wide as the icons need
        if slotFrame._h3z0uiOnWidthDirty then
            local hh = (settings and tonumber(settings.height)) or h
            size = Opt(settings, "menuIconSize", math.max(10, math.min(hh - 6, 22)))
            gap = tonumber(settings and settings.menuIconSpacing) or 0
            if gap <= 0 then gap = 6 end
            slotFrame._h3z0uiFixedWidth = size * n + gap * (n - 1) + 8
            slotFrame._h3z0uiOnWidthDirty()
        end
        local totalW = size * n + gap * (n - 1)
        local startX = 4

        local r, g, b = GetValueColor()
        local buttons = {}

        for i, def in ipairs(MICRO) do
            local btn = BuildMenuButton(frame, def, size, { r = r, g = g, b = b, font = text:GetFont(), counterSize = Opt(settings, "menuCounterSize", 11) })
            btn:SetPoint("LEFT", frame, "LEFT", startX + (i - 1) * (size + gap), 0)
            buttons[i] = btn
        end

        local function UpdateCounts() UpdateMenuCounts(buttons) end
        frame.Update = UpdateCounts

        for _, e in ipairs(MENU_COUNT_EVENTS) do
            H3z0UI_SafeRegisterEvent(frame, e)
        end
        frame:SetScript("OnEvent", UpdateCounts)

        -- ask for fresh data once (guild roster / friends), then the events keep the numbers current
        RequestMenuData()
        UpdateCounts()

        frame.buttons = buttons
        frame._slot = slotFrame
        return frame
    end,

    OnDisable = function(frame)
        frame:UnregisterAllEvents()
        frame:SetScript("OnEvent", nil)
        if frame._slot then frame._slot._h3z0uiFixedWidth = nil end
    end,
})

---------------------------------------------------------------------------
-- 2) DIFFICULTY
---------------------------------------------------------------------------
Register(Datatexts, "difficulty", {
    displayName = "Difficulty",
    category = "Character",
    description = "Current instance difficulty (with keystone level) or your dungeon difficulty setting",

    OnEnable = function(slotFrame, settings)
        local frame = CreateFrame("Frame", nil, slotFrame)
        frame:SetAllPoints()
        local text = EnsureText(slotFrame)

        local function CurrentLabel()
            local _, instanceType, _, difficultyName = GetInstanceInfo()
            local inInstance = instanceType == "party" or instanceType == "raid" or instanceType == "scenario"
            local label
            if inInstance and difficultyName and difficultyName ~= "" and not issecretvalue(difficultyName) then
                label = difficultyName
                if C_ChallengeMode and C_ChallengeMode.GetActiveKeystoneInfo then
                    local ok, level = pcall(C_ChallengeMode.GetActiveKeystoneInfo)
                    if ok and type(level) == "number" and not issecretvalue(level) and level > 0 then
                        label = "Mythic +" .. level
                    end
                end
            else
                local id = GetDungeonDifficultyID and GetDungeonDifficultyID()
                if id and GetDifficultyInfo then label = GetDifficultyInfo(id) end
            end
            return label, inInstance
        end

        local function Update()
            local label, inInstance = CurrentLabel()
            if not label or label == "" then text:SetText("") return end
            local r, g, b = GetValueColor()
            if inInstance then
                text:SetFormattedText("|cff%02x%02x%02x%s|r", r, g, b, label:upper())
            else
                text:SetText(label:upper())
            end
        end
        frame.Update = Update

        frame:RegisterEvent("PLAYER_ENTERING_WORLD")
        frame:RegisterEvent("PLAYER_DIFFICULTY_CHANGED")
        frame:RegisterEvent("ZONE_CHANGED_NEW_AREA")
        frame:RegisterEvent("CHALLENGE_MODE_START")
        frame:RegisterEvent("CHALLENGE_MODE_COMPLETED")
        frame:RegisterEvent("CHALLENGE_MODE_RESET")
        frame:RegisterEvent("UPDATE_INSTANCE_INFO")
        frame:SetScript("OnEvent", Update)

        slotFrame:EnableMouse(true)
        slotFrame:SetScript("OnEnter", function(self)
            GameTooltip:SetOwner(self, "ANCHOR_TOP")
            GameTooltip:ClearLines()
            GameTooltip:AddLine("Difficulty", 1, 1, 1)
            GameTooltip:AddLine(" ")
            local dungeon = GetDungeonDifficultyID and GetDifficultyInfo and GetDifficultyInfo(GetDungeonDifficultyID())
            local raid = GetRaidDifficultyID and GetDifficultyInfo and GetDifficultyInfo(GetRaidDifficultyID())
            if dungeon then GameTooltip:AddDoubleLine("Dungeon:", dungeon, 0.7, 0.7, 0.7, 1, 1, 1) end
            if raid then GameTooltip:AddDoubleLine("Raid:", raid, 0.7, 0.7, 0.7, 1, 1, 1) end
            GameTooltip:Show()
        end)
        slotFrame:SetScript("OnLeave", function() GameTooltip:Hide() end)

        Update()
        return frame
    end,

    OnDisable = function(frame) frame:UnregisterAllEvents() end,
})

---------------------------------------------------------------------------
-- 3) PROFESSIONS
---------------------------------------------------------------------------
local function GetPrimaryProfessions()
    local list = {}
    if not GetProfessions or not GetProfessionInfo then return list end
    local p1, p2 = GetProfessions()
    for _, idx in ipairs({ p1 or false, p2 or false }) do
        if idx then
            local name, icon, rank, maxRank, _, _, skillLine = GetProfessionInfo(idx)
            if name then
                list[#list + 1] = { name = name, icon = icon, rank = rank, maxRank = maxRank, skillLine = skillLine }
            end
        end
    end
    return list
end

local function OpenProfession(info)
    if not info then return end
    if C_TradeSkillUI and C_TradeSkillUI.OpenTradeSkill and info.skillLine then
        local ok = pcall(C_TradeSkillUI.OpenTradeSkill, info.skillLine)
        if ok then return end
    end
    if ToggleProfessionsBook then pcall(ToggleProfessionsBook) end
end

Register(Datatexts, "professions", {
    displayName = "Professions",
    category = "Character",
    description = "Your primary professions. Left-click opens the first, right-click the second",

    OnEnable = function(slotFrame, settings)
        local frame = CreateFrame("Frame", nil, slotFrame)
        frame:SetAllPoints()
        local text = EnsureText(slotFrame)
        local cached = {}
        local DTICON = Opt(settings, "dtIconSize", 14)

        local function Update()
            cached = GetPrimaryProfessions()
            if #cached == 0 then
                text:SetText("|cff888888No Professions|r")
                return
            end
            local parts = {}
            for _, p in ipairs(cached) do
                local icon = p.icon and ("|T" .. p.icon .. ":" .. DTICON .. ":" .. DTICON .. ":0:0:64:64:5:59:5:59|t ") or ""
                parts[#parts + 1] = icon .. p.name:upper()
            end
            text:SetText(table.concat(parts, "   "))
        end
        frame.Update = Update

        frame:RegisterEvent("PLAYER_ENTERING_WORLD")
        frame:RegisterEvent("SKILL_LINES_CHANGED")
        frame:RegisterEvent("TRADE_SKILL_LIST_UPDATE")
        frame:SetScript("OnEvent", Update)

        slotFrame:EnableMouse(true)
        slotFrame:SetScript("OnEnter", function(self)
            GameTooltip:SetOwner(self, "ANCHOR_TOP")
            GameTooltip:ClearLines()
            GameTooltip:AddLine("Professions", 1, 1, 1)
            GameTooltip:AddLine(" ")
            for _, p in ipairs(cached) do
                GameTooltip:AddDoubleLine(p.name, string.format("%d / %d", p.rank or 0, p.maxRank or 0), 1, 1, 1, 0.7, 1, 0.7)
            end
            if #cached > 0 then
                GameTooltip:AddLine(" ")
                HintLine("Left Click", cached[1].name)
                if cached[2] then HintLine("Right Click", cached[2].name) end
            end
            GameTooltip:Show()
        end)
        slotFrame:SetScript("OnLeave", function() GameTooltip:Hide() end)

        slotFrame:RegisterForClicks("AnyUp")
        slotFrame:SetScript("OnClick", function(_, button)
            if button == "LeftButton" then OpenProfession(cached[1])
            elseif button == "RightButton" then OpenProfession(cached[2]) end
        end)

        Update()
        return frame
    end,

    OnDisable = function(frame) frame:UnregisterAllEvents() end,
})

---------------------------------------------------------------------------
-- 4) MOVEMENT SPEED
---------------------------------------------------------------------------
local BASE_SPEED = 7 -- yards per second at 100%

Register(Datatexts, "speed", {
    displayName = "Movement Speed",
    category = "Character",
    description = "Your current movement speed in percent",

    OnEnable = function(slotFrame, settings)
        local frame = CreateFrame("Frame", nil, slotFrame)
        frame:SetAllPoints()
        local text = EnsureText(slotFrame)
        local DTICON = Opt(settings, "dtIconSize", 14)
        local ICON = "|TInterface\\Icons\\Ability_Rogue_Sprint:" .. DTICON .. ":" .. DTICON .. ":0:0:64:64:5:59:5:59|t "

        local function Speeds()
            local cur, run, flight, swim = GetUnitSpeed("player")
            if issecretvalue(cur) or type(cur) ~= "number" then return nil end
            return cur, run, flight, swim
        end

        local function Update()
            local cur, run, flight, swim = Speeds()
            local prefix = slotFrame.noLabel and "" or ICON
            if not cur then
                text:SetText(prefix .. "-")
                return
            end
            local speed = cur
            if speed <= 0 then
                if IsFlying and IsFlying() then speed = flight or run
                elseif IsSwimming and IsSwimming() then speed = swim or run
                else speed = run end
            end
            local r, g, b = GetValueColor()
            text:SetFormattedText(prefix .. "|cff%02x%02x%02x%d%%|r", r, g, b, floor(((speed or 0) / BASE_SPEED) * 100 + 0.5))
        end
        frame.Update = Update

        local elapsed = 0
        frame:SetScript("OnUpdate", function(_, dt)
            elapsed = elapsed + dt
            if elapsed >= 0.25 then
                elapsed = 0
                Update()
            end
        end)

        slotFrame:EnableMouse(true)
        slotFrame:SetScript("OnEnter", function(self)
            GameTooltip:SetOwner(self, "ANCHOR_TOP")
            GameTooltip:ClearLines()
            GameTooltip:AddLine("Movement Speed", 1, 1, 1)
            GameTooltip:AddLine(" ")
            local cur, run, flight, swim = Speeds()
            if cur then
                local function pct(v) return string.format("%d%%", floor(((v or 0) / BASE_SPEED) * 100 + 0.5)) end
                GameTooltip:AddDoubleLine("Current:", pct(cur), 0.7, 0.7, 0.7, 1, 1, 1)
                GameTooltip:AddDoubleLine("Run:", pct(run), 0.7, 0.7, 0.7, 1, 1, 1)
                GameTooltip:AddDoubleLine("Flight:", pct(flight), 0.7, 0.7, 0.7, 1, 1, 1)
                GameTooltip:AddDoubleLine("Swim:", pct(swim), 0.7, 0.7, 0.7, 1, 1, 1)
            end
            GameTooltip:Show()
        end)
        slotFrame:SetScript("OnLeave", function() GameTooltip:Hide() end)

        Update()
        return frame
    end,

    OnDisable = function(frame) frame:SetScript("OnUpdate", nil) end,
})

---------------------------------------------------------------------------
-- 5) LOCATION
---------------------------------------------------------------------------
local PVP_COLORS = {
    sanctuary = { 0.41, 0.8, 0.94 },
    friendly  = { 0.1, 1, 0.1 },
    hostile   = { 1, 0.1, 0.1 },
    contested = { 1, 0.7, 0 },
    arena     = { 1, 0.1, 0.1 },
    combat    = { 1, 0.1, 0.1 },
}

Register(Datatexts, "location", {
    displayName = "Location",
    category = "Character",
    description = "Current sub-zone or zone name, colored by PvP status. Click opens the world map",

    OnEnable = function(slotFrame, settings)
        local frame = CreateFrame("Frame", nil, slotFrame)
        frame:SetAllPoints()
        local text = EnsureText(slotFrame)

        local function Update()
            local zone = GetZoneText() or ""
            local sub = GetSubZoneText() or ""
            local name = (sub ~= "" and sub) or zone
            if name == "" then text:SetText("") return end
            local pvpType = C_PvP.GetZonePVPInfo and C_PvP.GetZonePVPInfo()
            local c = (pvpType and PVP_COLORS[pvpType]) or { 1, 0.93, 0.76 }
            text:SetFormattedText("|cff%02x%02x%02x%s|r", floor(c[1] * 255), floor(c[2] * 255), floor(c[3] * 255), name:upper())
        end
        frame.Update = Update

        frame:RegisterEvent("PLAYER_ENTERING_WORLD")
        frame:RegisterEvent("ZONE_CHANGED")
        frame:RegisterEvent("ZONE_CHANGED_INDOORS")
        frame:RegisterEvent("ZONE_CHANGED_NEW_AREA")
        frame:SetScript("OnEvent", Update)

        slotFrame:EnableMouse(true)
        slotFrame:SetScript("OnEnter", function(self)
            GameTooltip:SetOwner(self, "ANCHOR_TOP")
            GameTooltip:ClearLines()
            local zone = GetZoneText() or ""
            local sub = GetSubZoneText() or ""
            GameTooltip:AddLine(zone, 1, 1, 1)
            if sub ~= "" and sub ~= zone then GameTooltip:AddLine(sub, 0.7, 0.7, 0.7) end
            GameTooltip:AddLine(" ")
            HintLine("Left Click", "World Map")
            GameTooltip:Show()
        end)
        slotFrame:SetScript("OnLeave", function() GameTooltip:Hide() end)

        slotFrame:RegisterForClicks("AnyUp")
        slotFrame:SetScript("OnClick", function(_, button)
            if button == "LeftButton" then Try(ToggleWorldMap) end
        end)

        Update()
        return frame
    end,

    OnDisable = function(frame) frame:UnregisterAllEvents() end,
})

---------------------------------------------------------------------------
-- 6) BLANK (empty slot that draws nothing)
---------------------------------------------------------------------------
Register(Datatexts, "blank", {
    displayName = "(Blank)",
    category = "System",
    description = "An empty slot that shows nothing",

    OnEnable = function(slotFrame, settings)
        local frame = CreateFrame("Frame", nil, slotFrame)
        frame:SetAllPoints()
        EnsureText(slotFrame):SetText("")
        frame.Update = function() end
        return frame
    end,

    OnDisable = function(frame) end,
})

---------------------------------------------------------------------------
-- 7) CLOCK (large, for the middle of the Bottom Bar)
---------------------------------------------------------------------------
Register(Datatexts, "clock", {
    displayName = "Clock (Large)",
    category = "System",
    description = "A larger, centered clock with a resting indicator. Uses the local/server and 12/24h time settings",

    OnEnable = function(slotFrame, settings)
        local frame = CreateFrame("Frame", nil, slotFrame)
        frame:SetAllPoints()
        local text = EnsureText(slotFrame)

        local path, size, flags = text:GetFont()
        local h = slotFrame:GetHeight() or 22
        local big = Opt(settings, "clockFontSize", math.max(10, math.min((size or 12) + 6, h - 4)))
        -- outlined + larger so the time stays readable on any background
        if path then pcall(text.SetFont, text, path, big, "OUTLINE") end

        local REST = " |TInterface\\CharacterFrame\\UI-StateIcon:" .. Opt(settings, "dtIconSize", 14) .. ":" .. Opt(settings, "dtIconSize", 14) .. ":0:0:64:64:0:31:0:31|t"

        local function Settings()
            local addon = ns and ns.Addon
            local dt = addon and addon.db and addon.db.profile and addon.db.profile.datatext
            local useLocal = (not dt) or (dt.timeFormat == "local")
            local use24 = (not dt) or (dt.use24Hour ~= false)
            return useLocal, use24
        end

        local function Update()
            local useLocal, use24 = Settings()
            local hour, minute
            if useLocal then hour, minute = tonumber(date("%H")), tonumber(date("%M"))
            else hour, minute = GetGameTime() end
            local r, g, b = GetValueColor()
            local rest = (IsResting and IsResting()) and REST or ""
            if use24 then
                text:SetFormattedText("|cffffffff%02d|r|cff%02x%02x%02x:|r|cffffffff%02d|r%s", hour, r, g, b, minute, rest)
            else
                local suffix = hour >= 12 and "PM" or "AM"
                local h12 = hour % 12
                if h12 == 0 then h12 = 12 end
                text:SetFormattedText("|cffffffff%d|r|cff%02x%02x%02x:|r|cffffffff%02d|r |cff%02x%02x%02x%s|r%s", h12, r, g, b, minute, r, g, b, suffix, rest)
            end
        end
        frame.Update = Update

        local elapsed = 0
        frame:SetScript("OnUpdate", function(_, dt)
            elapsed = elapsed + dt
            if elapsed >= 1 then elapsed = 0 Update() end
        end)
        frame:RegisterEvent("PLAYER_UPDATE_RESTING")
        frame:RegisterEvent("PLAYER_ENTERING_WORLD")
        frame:SetScript("OnEvent", Update)

        slotFrame:EnableMouse(true)
        slotFrame:SetScript("OnEnter", function(self)
            GameTooltip:SetOwner(self, "ANCHOR_TOP")
            GameTooltip:ClearLines()
            GameTooltip:AddLine("Time", 1, 1, 1)
            GameTooltip:AddLine(" ")
            GameTooltip:AddDoubleLine("Local:", date("%H:%M"), 0.7, 0.7, 0.7, 1, 1, 1)
            local sh, sm = GetGameTime()
            GameTooltip:AddDoubleLine("Realm:", string.format("%02d:%02d", sh, sm), 0.7, 0.7, 0.7, 1, 1, 1)
            GameTooltip:AddLine(" ")
            HintLine("Left Click", "Calendar")
            GameTooltip:Show()
        end)
        slotFrame:SetScript("OnLeave", function() GameTooltip:Hide() end)
        slotFrame:RegisterForClicks("AnyUp")
        slotFrame:SetScript("OnClick", function(_, button)
            if button == "LeftButton" then
                Try(ToggleCalendar or Calendar_Toggle)
            end
        end)

        Update()
        return frame
    end,

    OnDisable = function(frame)
        frame:UnregisterAllEvents()
        frame:SetScript("OnUpdate", nil)
    end,
})

---------------------------------------------------------------------------
-- 8) GREAT VAULT
---------------------------------------------------------------------------
Register(Datatexts, "vault", {
    displayName = "Great Vault",
    category = "Character",
    description = "Great Vault progress: unlocked slots out of 9 (Raid, Dungeons, World). Shows when rewards can be claimed. Click to open the Vault",

    OnEnable = function(slotFrame, settings)
        local frame = CreateFrame("Frame", nil, slotFrame)
        frame:SetAllPoints()
        local text = EnsureText(slotFrame)
        local DTICON = Opt(settings, "dtIconSize", 14)
        local ICON = "|T" .. MENU_ICON_PATH .. "vault:" .. DTICON .. ":" .. DTICON .. ":0:0|t "

        local function Update()
            local v = ReadVault()
            local prefix = slotFrame.noLabel and "" or ICON
            if v.claimable then
                text:SetText(prefix .. "|cff33ff33Claim!|r")
            elseif v.total == 0 then
                text:SetText(prefix .. "|cff9d9d9d-|r")
            else
                local r, g, b = GetValueColor()
                local color = v.unlocked == 0 and "ff9d9d9d" or string.format("ff%02x%02x%02x", r, g, b)
                text:SetFormattedText("%s|c%s%d/%d|r", prefix, color, v.unlocked, v.total)
            end
        end
        frame.Update = Update

        for _, e in ipairs({ "WEEKLY_REWARDS_UPDATE", "PLAYER_ENTERING_WORLD", "CHALLENGE_MODE_COMPLETED",
                             "ENCOUNTER_END", "UPDATE_INSTANCE_INFO", "PLAYER_REGEN_ENABLED" }) do
            H3z0UI_SafeRegisterEvent(frame, e)
        end
        frame:SetScript("OnEvent", Update)

        slotFrame:EnableMouse(true)
        slotFrame:SetScript("OnEnter", function(self)
            GameTooltip:SetOwner(self, "ANCHOR_TOP")
            GameTooltip:ClearLines()
            FillVaultTooltip(ReadVault())
            GameTooltip:AddLine(" ")
            HintLine("Left Click", "Open Great Vault")
            GameTooltip:Show()
        end)
        slotFrame:SetScript("OnLeave", function() GameTooltip:Hide() end)
        slotFrame:RegisterForClicks("AnyUp")
        slotFrame:SetScript("OnClick", function(_, button)
            if button == "LeftButton" then OpenVault() end
        end)

        -- ask the server for fresh vault data now and then (needed after login)
        if C_WeeklyRewards and C_WeeklyRewards.OnUIInteract then pcall(C_WeeklyRewards.OnUIInteract) end
        Update()
        return frame
    end,

    OnDisable = function(frame) frame:UnregisterAllEvents() end,
})
