-- Keep every window in the scrolling layout, including clients whose own
-- window rules or applications ask Hyprland to float them.

hl.config({ general = { layout = "scrolling" }, scrolling = { direction = "right" } })

local function tile(window)
  if not window or window.floating ~= true then
    return
  end

  hl.dispatch(hl.dsp.window.float({ action = "off", window = window }))
end

function o.enforce_scrolling_window(address)
  tile(hl.get_window(address))
end

-- Adapt the scrolling direction to the active window's position: a window
-- near the top of the screen scrolls horizontally, one near a side scrolls
-- vertically.
local function adapt_direction()
  if type(hl.get_active_window) ~= "function" then return end
  local window = hl.get_active_window()
  if not window then return end

  local at = window.at
  local monitor = window.monitor
  if not at or not monitor then return end

  local dist_top = (at.y or 0) - (monitor.y or 0)
  local dist_left = (at.x or 0) - (monitor.x or 0)

  if dist_top <= dist_left then
    hl.config({ scrolling = { direction = "right" } })
  else
    hl.config({ scrolling = { direction = "down" } })
  end
end

hl.on("window.open", function(window)
  tile(window)
  adapt_direction()
end)

hl.on("window.active", function(window)
  adapt_direction()
end)

hl.on("window.move_to_workspace", function(window)
  hl.timer(function()
    o.enforce_scrolling_window("address:" .. window.address)
  end, { type = "oneshot", timeout = 1 })
end)

for _, window in ipairs(hl.get_windows()) do
  tile(window)
end

adapt_direction()
