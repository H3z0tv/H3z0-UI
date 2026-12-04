if H3z0UI_SB.libs["Design"] then return end
H3z0UI_SB.libs["Design"] = true
-- Stormcall design tokens (M7): the one place a module reads a type size, a gap, a text tier, a meaning colour, a control height or a
-- state treatment from. Colours stay in Kit's K.c (this file names them by role); sizes and spacing live here.
--
--   local D = H3z0UI_SB.Design
--   local fs = D.Text(parent, "body", "secondary")        -- a FontString in the body style and the second text tier
--   D.type.body.size, D.space.md, D.control.md, D.icon.sm  -- numbers
--   D.Tier(width) -> "compact" | "regular" | "wide"        -- from the width of the frame that holds the content
--
-- Measuring (used by Flow.lua): D.Measure(text, role, size, width) -> lines, height, widest. Real GetStringWidth on a scratch
-- FontString, wrapped greedily at width * D.safety (a margin for client font differences), never below one line.
-- Everything here is offline-tested with stand-in fonts only; real-client metrics are unverified (see docs/v7/LAYOUT_API.md).

local SC = H3z0UI_SB
local K = SC.Kit
local D = {}
SC.Design = D

-- Type scale. Nothing below `min` is readable in a main window; "caption" is the floor.
-- V11 refinement (docs/v11/REFINEMENT.md R1): FOUR sizes in windows: display 30 / title 17 / body 13.5 / meta 12, plus the figure value 20
-- (SL.Figure). "heading" is the title size; "small" and "caption" are the meta size. Labels are sentence case Barlow SemiBold 12 in tx3.
D.type = {
  display = { role = "title", size = 30 },    -- page hero, window title (Marcellus)
  title   = { role = "semi",  size = 17 },    -- section titles, card titles where a card exists (Barlow SemiBold)
  heading = { role = "semi",  size = 17 },    -- (the title size; kept as a name)
  body    = { role = "text",  size = 13.5 },  -- paragraphs, values, list rows
  small   = { role = "text",  size = 12 },    -- secondary lines (meta)
  caption = { role = "text",  size = 12 },    -- meta, units, footnotes (the floor)
  label   = { role = "semi",  size = 12 },    -- section labels, column heads: sentence case, tx3 (SL.Label)
  figure  = { role = "semi",  size = 20 },    -- the value of a number-with-label (SL.Figure)
}
D.min = 12
D.lineExtra = 2             -- line box = size + 2, as the offline harness and the live gate measure it
D.safety = 0.97             -- wrap lane: text wraps at 97% of the width, so a slightly wider client font still fits

-- The window type scale as a rule (R1): every string a main window draws is snapped to the nearest step, so a page that asked for 11.5,
-- 12.5 (meta), 13, 14, 15 or 16 lands on one of meta 12 / body 13.5 / title 17 / figure 20 (heroes and display sizes above 21 keep their size,
-- they are composed per page). Weight: Barlow Bold reads as a fourth weight beside Medium and SemiBold; in a window it is SemiBold.
-- Applied by K.Text / UI.Text / K.SetFont to strings under a frame marked scTypeScale (the main window), and by D.Measure / D.Width, so
-- what Flow measures is what the client draws. HUD, nameplates, bars and tooltips are never snapped (they have their own scale, R8).
D.steps = { 12, 13.5, 17, 20 }
function D.Snap(size)
  size = tonumber(size) or 12
  if size >= 21 then return size end
  if size < 13 then return 12 end         -- 12.5, the old secondary size, is meta
  if size < 15 then return 13.5 end
  if size < 18.5 then return 17 end
  return 20
end
function D.SnapRole(role) if role == "bold" then return "semi" end return role end
-- Is `frame` (or one of its parents) a main window that uses the type scale?
function D.InScale(frame)
  local f, n = frame, 0
  while f and n < 24 do
    if type(f) == "table" and rawget(f, "scTypeScale") == true then return true end
    f = f.GetParent and f:GetParent() or nil
    n = n + 1
  end
  return false
end

-- Spacing (R2): one 4-unit grid, steps 8 / 12 / 16 / 24 / 32 / 48. Pages and shared components read these names, never a literal.
D.space = { xs = 4, sm = 8, md = 12, lg = 16, xl = 24, xxl = 32, xxxl = 48 }
D.grid = {
  gutter = 32,        -- page gutter (the field's left and right margin)
  column = 32,        -- gap between columns
  row = 36,           -- a list row
  rowDense = 30,      -- a dense list row
  focal = 24,         -- padding inside the one focal plate
  above = 28,         -- space above a section label
  below = 10,         -- space between a section label and its content
}

-- Motion (R3): one rule. hover 80 ms, press 60 ms, open 140 ms, the segmented underline 120 ms, the switch knob 100 ms; ease-out.
-- Reduce motion (Kit.motion = false) and combat settle at once (K.Motion).
D.motion = { hover = 0.08, press = 0.06, release = 0.10, open = 0.14, slide = 0.12, knob = 0.10 }

-- Text tiers (K.c names). Brass is NOT a text tier: it marks selection, the primary action and section markers only.
D.tier = { primary = "tx", secondary = "tx2", tertiary = "tx3" }
D.semantic = { positive = "pos", caution = "cau", negative = "neg", info = "blue" }
D.brass = { selected = "brass", action = "brass", marker = "brass", heading = "heading" }

-- Surfaces and edges (K.c names / Kit slices).
D.surface = { window = "night", page = "win", raised = "raised", raised2 = "raised2", well = "field", card = "card", inset = "inset" }
D.edge = { hairline = "edge", strong = "edge2" }
D.radius = { sm = 5, md = 8, lg = 10 }          -- baked into the Round/Panel slices (margins 10/16); documented, not drawn

-- Control and icon sizes.
D.control = { sm = 22, md = 26, lg = 32 }   -- (lg is the shared button height on pages; SL.Button is 34)
D.icon = { sm = 14, md = 18, lg = 24, xl = 32 }

-- Interaction states: one alpha / tint rule everywhere.
D.state = {
  hover    = { lift = 0.06, rim = 0.45 },        -- fill one step lighter, rim brass at .45
  pressed  = { dim = 0.10 },                      -- one tone darker
  focus    = { rim = 0.80 },                      -- keyboard / field focus rim
  disabled = { alpha = 0.45 },
  selected = { wash = 0.16 },
}

-- Width tiers of a content area (the frame holding it, not the screen).
D.breakpoints = { compact = 560, wide = 900 }
function D.Tier(width)
  width = tonumber(width) or 0
  if width < D.breakpoints.compact then return "compact" end
  if width < D.breakpoints.wide then return "regular" end
  return "wide"
end

-- A colour by role name: "primary"/"secondary"/"tertiary", "positive"/"caution"/"negative"/"info", or any K.c name / {r,g,b}.
function D.Color(name)
  if type(name) == "table" then return name end
  local key = D.tier[name] or D.semantic[name] or name
  local c = K.c[key]
  if key == "blue" and not c then c = K.c.heading or K.c.tx end
  return K.Color(c or key, K.c.tx)
end

-- UTF-8 safe cutting: never split a multibyte sequence (middle dot, accented letters).
function D.Utf8Cut(s, n)   -- the longest prefix of at most n bytes that ends on a character boundary
  if n >= #s then return s end
  if n <= 0 then return "" end
  while n > 0 do
    local b = s:byte(n + 1)
    if b and b >= 0x80 and b < 0xC0 then n = n - 1 else break end
  end
  return s:sub(1, n)
end
function D.DropLast(s)     -- s without its last character
  local n = #s - 1
  while n > 0 do
    local b = s:byte(n + 1)
    if b and b >= 0x80 and b < 0xC0 then n = n - 1 else break end
  end
  return s:sub(1, math.max(0, n))
end

function D.LineHeight(size) return math.max((tonumber(size) or 12) + D.lineExtra, (tonumber(size) or 12) * 1.2) end

-- A FontString in a type style. style: a D.type key (or { role, size }); colour: a tier / semantic / K.c name or table.
-- Word wrap is off (Flow's TextBlock turns it on and gives it a width); size is never below D.min.
function D.Text(parent, style, color, justify)
  local st = type(style) == "table" and style or D.type[style or "body"] or D.type.body
  local fs = K.Text(parent, st.role, math.max(st.size, D.min), D.Color(color or "primary"), justify)
  fs.dStyle = st
  return fs
end

---------------------------------------------------------------------------
-- Measuring
---------------------------------------------------------------------------
local scratch
local function scratchFS()
  if not scratch then
    local host = CreateFrame("Frame", nil, UIParent)
    host:SetSize(10, 10); host:Hide()
    scratch = host:CreateFontString(nil, "OVERLAY")
    scratch:SetWordWrap(false)
    scratch.scSnap = true   -- measures in the window type scale (D.Snap), as the strings it measures are drawn
  end
  return scratch
end

-- Width of one line of text in the given role and size (real GetStringWidth).
function D.Width(text, role, size)
  local fs = scratchFS()
  K.SetFont(fs, role or "text", size or 13)
  fs:SetText(text or "")
  return tonumber(fs:GetStringWidth()) or 0
end

local cache, cacheN = {}, 0
-- Greedy wrap. Returns lines (count), height, widest line, and the lines themselves. Paragraphs break at "\n". An overlong word breaks
-- by characters. width <= 0 means "unwrapped" (one line per paragraph).
function D.Measure(text, role, size, width)
  text = text == nil and "" or tostring(text)
  role, size = role or "text", size or 13
  width = tonumber(width) or 0
  local key = role .. "|" .. size .. "|" .. width .. "|" .. text
  local hit = cache[key]
  if hit then return hit[1], hit[2], hit[3], hit[4] end
  local lane = width > 0 and width * D.safety or math.huge
  local out, widest = {}, 0
  local fs = scratchFS()
  K.SetFont(fs, role, size)
  local function w(s) fs:SetText(s); return tonumber(fs:GetStringWidth()) or 0 end
  for para in (text .. "\n"):gmatch("(.-)\n") do
    local line = ""
    local function push(s) out[#out + 1] = s; local lw = w(s); if lw > widest then widest = lw end end
    if para == "" then push("") end
    for word in para:gmatch("%S+") do
      local try = line == "" and word or (line .. " " .. word)
      if line ~= "" and w(try) > lane then
        push(line); line = word
      else line = try end
      -- one word wider than the lane: break it by characters
      while line ~= "" and w(line) > lane and #line > 1 do
        local cut = #line - 1
        while cut > 1 and w(D.Utf8Cut(line, cut)) > lane do cut = cut - 1 end
        local head = D.Utf8Cut(line, cut)
        if head == "" then   -- the first character alone is wider than the lane: take it whole
          local n = 1
          while true do local b = line:byte(n + 1) if b and b >= 0x80 and b < 0xC0 then n = n + 1 else break end end
          head = line:sub(1, n)
        end
        push(head); line = line:sub(#head + 1)
      end
    end
    if line ~= "" then push(line) end
  end
  local n = math.max(1, #out)
  local h = n * D.LineHeight(size)
  if cacheN > 400 then cache, cacheN = {}, 0 end
  cache[key] = { n, h, widest, out }; cacheN = cacheN + 1
  return n, h, widest, out
end
function D.ClearMeasureCache() cache, cacheN = {}, 0 end
