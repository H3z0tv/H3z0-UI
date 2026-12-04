-- Stormcall GearSense: the visual system. Same language as Plates and
-- Encounters: one dark body, a 1px edge, condensed type with a soft
-- shadow, colour only where it means something (the verdict).

local SC = H3z0UI_SB
local G = {}
SC.GearSense = G

-- The colours are Kit.c tokens (warm graphite, brass, the status colours), so the compare panel, the tooltip lines and the hub page
-- read as the same family as the rest of Stormcall. Literal values are only the fallback when the Kit is not loaded.
local K = SC.Kit
local c = K and K.c or {}
local function tok(name, fallback) return c[name] or fallback end
local function mix(a, b, k) return K and K.Mix and K.Mix(a, b, k) or a end
local POS, NEG, CAU = tok("pos", { 0.518, 0.839, 0.620 }), tok("neg", { 0.925, 0.541, 0.463 }), tok("cau", { 0.937, 0.722, 0.384 })
local TX, TX2, TX3 = tok("tx", { 0.937, 0.914, 0.863 }), tok("tx2", { 0.725, 0.698, 0.635 }), tok("tx3", { 0.553, 0.529, 0.482 })

G.style = {
  width = 236,          -- strip: matches a typical item tooltip; widens with it
  cardWidth = 248,
  pad = 9,
  rowGap = 5,
  border = 1,
  body      = tok("win", { 0.078, 0.082, 0.094 }),
  bodyAlpha = 0.94,
  edge      = tok("edge2", { 0.94, 0.88, 0.76, 0.16 }),
  track     = tok("field", { 0.055, 0.059, 0.071 }),
  text      = TX,
  textDim   = TX2,
  textFaint = TX3,
  accent    = tok("steel", { 0.498, 0.714, 0.902 }),   -- storm-blue: hover, focus and the label only
  gain      = POS,
  caution   = CAU,                                     -- something GearSense can't value
  status    = tok("gold", { 0.902, 0.745, 0.353 }),    -- wishlist, saved sets, BiS claims
  loss      = NEG,
  -- verdict colours: strong for proven, muted for leaning, grey for unknown
  verdict = {
    upgrade            = POS,
    ["likely-upgrade"] = mix(POS, TX2, 0.38),
    tradeoff           = CAU,
    uncertain          = CAU,
    same               = TX2,
    ["likely-downgrade"] = mix(NEG, TX2, 0.38),
    downgrade          = NEG,
    ["no-data"]        = TX3,
  },
  fonts = { display = "Fonts\\ARIALN.TTF" },
  sizes = { head = 12, body = 11, small = 9, tag = 8 },
}
