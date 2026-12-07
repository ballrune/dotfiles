-- SUPER + arrows move the active window.
--   SUPER + LEFT / RIGHT  tiled: swap with the window on that side
--                       floating: snap to the left / right half of the screen
--   SUPER + UP          maximize
--   SUPER + DOWN         leave maximized, and make a tiled window floating
--
-- Replaces snap.lua's SUPER + arrows (o.rebind unbinds). ALT + arrows are left to apps again.

local snap = require("hypr.snap")

local function side(direction, zone)
  return function()
    local w = hl.get_active_window()
    if not w then return end
    if w.floating then
      snap.snap(w, zone)
    else
      hl.dispatch(hl.dsp.window.swap({ direction = direction }))
    end
  end
end

local function maximize()
  local w = hl.get_active_window()
  if not w then return end
  if w.floating then
    snap.snap(w, "max") -- keeps snap.lua's state in step
  else
    hl.dispatch(hl.dsp.window.fullscreen({ mode = "maximized", action = "set", window = w }))
  end
end

local function to_floating()
  local w = hl.get_active_window()
  if not w then return end
  if (w.fullscreen or 0) ~= 0 then
    hl.dispatch(hl.dsp.window.fullscreen({ mode = "maximized", action = "unset", window = w }))
  end
  if not w.floating then
    hl.dispatch(hl.dsp.window.float({ action = "on", window = w }))
  end
end

o.rebind("SUPER + LEFT", "Window: swap left / snap left half", side("l", "left"))
o.rebind("SUPER + RIGHT", "Window: swap right / snap right half", side("r", "right"))
o.rebind("SUPER + UP", "Window: maximize", maximize)
o.rebind("SUPER + DOWN", "Window: unmaximize and float", to_floating)
