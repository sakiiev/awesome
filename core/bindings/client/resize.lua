local tiled_step = 0.05       -- fraction of the screen for tiled clients
local floating_step = dpi(40) -- pixels for floating clients

local function resize(c, direction)
  local floating = c.floating or awful.layout.get(c.screen) == awful.layout.suit.floating

  if floating then
    -- Floating: resize the client itself.
    local dw, dh = 0, 0
    if direction == "left" then
      dw = -floating_step
    elseif direction == "right" then
      dw = floating_step
    elseif direction == "down" then
      dh = -floating_step
    elseif direction == "up" then
      dh = floating_step
    end
    c:relative_move(0, 0, dw, dh)
  else
    -- Tiled: change master width (h/l) or client height in its column (j/k).
    if direction == "left" then
      awful.tag.incmwfact(-tiled_step)
    elseif direction == "right" then
      awful.tag.incmwfact(tiled_step)
    elseif direction == "down" then
      awful.client.incwfact(-tiled_step, c)
    elseif direction == "up" then
      awful.client.incwfact(tiled_step, c)
    end
  end
end

client.connect_signal("request::default_keybindings", function()
  awful.keyboard.append_client_keybindings({
    awful.key({ config.modkey, "Control" }, "h", function(c)
      resize(c, "left")
    end, { description = "narrower master / client", group = "resize" }),
    awful.key({ config.modkey, "Control" }, "l", function(c)
      resize(c, "right")
    end, { description = "wider master / client", group = "resize" }),
    awful.key({ config.modkey, "Control" }, "j", function(c)
      resize(c, "down")
    end, { description = "shorter client", group = "resize" }),
    awful.key({ config.modkey, "Control" }, "k", function(c)
      resize(c, "up")
    end, { description = "taller client", group = "resize" }),
  })
end)
