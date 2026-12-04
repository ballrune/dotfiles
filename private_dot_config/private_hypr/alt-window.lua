-- ALT + arrows move the active window.
--   ALT + LEFT / RIGHT  tiled: swap with the window on that side
--                       floating: snap to the left / right half of the screen
--   ALT + UP            maximize
--   ALT + DOWN          leave maximized, and make a tiled window floating
--
-- Any earlier ALT + arrow binding is cleared first (o.rebind unbinds).
-- Note: these are global, so apps no longer see ALT + LEFT / RIGHT
-- (for example Back / Forward in a browser).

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

o.rebind("ALT + LEFT", "Window: swap left / snap left half", side("l", "left"))
o.rebind("ALT + RIGHT", "Window: swap right / snap right half", side("r", "right"))
o.rebind("ALT + UP", "Window: maximize", maximize)
o.rebind("ALT + DOWN", "Window: unmaximize and float", to_floating)
