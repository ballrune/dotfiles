-- >>> station windows >>>
-- setting: split
-- 1.0 = two windows share 50/50 (0.5 meant 25/75)
hl.config({dwindle={default_split_ratio=1.0}})
-- <<< station windows <<<

-- Change the default Omarchy look'n'feel.

-- Opt another application in to Omarchy's standard transparency.
-- Find its class with: hyprctl clients
-- o.transparent_window("my-app")
-- o.transparent_window("my-app", "0.9 0.85") -- Custom active/inactive opacity.

-- https://wiki.hypr.land/Configuring/Basics/Variables/#general
-- hl.config({
--   general = {
--     -- No gaps between windows or borders.
--     gaps_in = 0,
--     gaps_out = 0,
--     border_size = 0,
--
--     -- Change to niri-like side-scrolling layout.
--     layout = "scrolling",
--   },
-- })

-- https://wiki.hypr.land/Configuring/Basics/Variables/#decoration
-- hl.config({
--   decoration = {
--     -- Use round window corners.
--     rounding = 8,
--
--     -- Dim unfocused windows (0.0 = no dim, 1.0 = fully dimmed).
--     dim_inactive = true,
--     dim_strength = 0.15,
--   },
-- })

-- https://wiki.hypr.land/Configuring/Basics/Variables/#animations
-- hl.config({
--   animations = {
--     -- Disable all animations.
--     enabled = false,
--   },
-- })

-- https://wiki.hypr.land/Configuring/Basics/Variables/#layout
-- hl.config({
--   layout = {
--     -- Avoid overly wide single-window layouts on wide screens.
--     single_window_aspect_ratio = { 1, 1 },
--   },
-- })

-- https://wiki.hypr.land/Configuring/Layouts/Scrolling-Layout/
-- hl.config({
--   scrolling = {
--     -- See only one column per screen instead of two.
--     column_width = 0.97,
--   },
-- })
-- Animated gradient window border (pink/orange, ported from the Hyper hyperBorder config).
hl.config({
  general = {
    border_size = 4,
    col = {
      active_border = { colors = { "rgba(fc1da7ff)", "rgba(fba506ff)", "rgba(fc1da7ff)", "rgba(fba506ff)" }, angle = 180 },
      inactive_border = { colors = { "rgba(fc1da7ff)", "rgba(fba506ff)" }, angle = 180 },
    },
  },
  decoration = {
    rounding = 20,
    active_opacity = 1.0,
  },
})

-- Spin the gradient continuously. speed is in tenths of a second per full
-- rotation: 1 = 0.1s (very fast), 30 = 3s, 80 = 8s.
hl.animation({ leaf = "borderangle", enabled = true, speed = 20, bezier = "linear", style = "loop" })

-- Focused windows fully opaque; unfocused keep Omarchy's 0.96 transparency.
o.transparent_window({ tag = "terminal" }, "1.0 0.96")
o.transparent_window("(omawrite|1[pP]assword|com\\.onepassword\\.OnePassword|org\\.gnome\\.Nautilus)", "1.0 0.96")
o.transparent_window({ tag = "transparent" }, "1.0 0.96")

-- >>> lacquer managed block >>>
-- Written by Lacquer. Safe to hand-edit: Lacquer re-reads this block
-- every time it opens, and only ever rewrites what's between the fences.
hl.config({
  cursor = {
    inactive_timeout = 1,
  },

  decoration = {
    active_opacity = 1,
    border_part_of_window = false,
    dim_around = 0,
    dim_special = 0,
    fullscreen_opacity = 1,
    inactive_opacity = 1,
    rounding = 0,
    rounding_power = 1,
  },

  dwindle = {
    force_split = 0,
  },

  general = {
    border_size = 0,
    float_gaps = 0,
    gaps_in = 0,
    gaps_out = 0,
    gaps_workspaces = 0,
    layout = "dwindle",
  },

  group = {
    groupbar = {
      font_size = 6,
      height = 1, -- Hyprland 0.57 minimum is 1
      indicator_height = 0,
    },
  },

  scrolling = {
    column_width = 0.5,
  },
})

hl.curve("lqEmphasis", { type = "bezier", points = { { 0.15, 0.6 }, { 0.1, 1 } } })
hl.curve("lqEnter", { type = "bezier", points = { { 0.2, 0 }, { 0, 1 } } })
hl.curve("lqExit", { type = "bezier", points = { { 0.4, 0 }, { 1, 1 } } })
hl.curve("lqMove", { type = "bezier", points = { { 0.3, 0 }, { 0.1, 1 } } })

hl.animation({ leaf = "border", enabled = true, speed = 6, bezier = "lqMove" })
hl.animation({ leaf = "fade", enabled = true, speed = 2.6, bezier = "lqExit" })
hl.animation({ leaf = "layers", enabled = true, speed = 2, bezier = "lqEnter", style = "fade" })
hl.animation({ leaf = "specialWorkspace", enabled = true, speed = 2.8, bezier = "lqMove", style = "slidevert" })
hl.animation({ leaf = "windows", enabled = true, speed = 2.4, bezier = "lqEnter", style = "popin 90%" })
hl.animation({ leaf = "workspaces", enabled = true, speed = 2.8, bezier = "lqMove", style = "slide" })

-- lacquer: the desktop follows the theme
pcall(function()
  local home = os.getenv('HOME')
  if not home then return end
  local f = io.open(home .. '/.local/state/omarchy/current/theme/colors.toml')
  if not f then return end
  local text = f:read('*a')
  f:close()
  for line in tostring(text):gmatch('[^\r\n]+') do
    local hex = line:match('^%s*background%s*=%s*"#(%x%x%x%x%x%x)"')
    if hex then
      hl.config({ misc = { background_color = '0xFF' .. hex:upper() } })
      return
    end
  end
end)
-- <<< lacquer managed block <<<
