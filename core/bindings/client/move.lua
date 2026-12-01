client.connect_signal("request::default_keybindings", function()
  awful.keyboard.append_client_keybindings({
    -- Move (swap) by direction
    awful.key({ config.modkey, "Shift" }, "h", function(c)
      awful.client.swap.bydirection("left", c)
    end, { description = "swap with left client", group = "client" }),
    awful.key({ config.modkey, "Shift" }, "j", function(c)
      awful.client.swap.bydirection("down", c)
    end, { description = "swap with client below", group = "client" }),
    awful.key({ config.modkey, "Shift" }, "k", function(c)
      awful.client.swap.bydirection("up", c)
    end, { description = "swap with client above", group = "client" }),
    awful.key({ config.modkey, "Shift" }, "l", function(c)
      awful.client.swap.bydirection("right", c)
    end, { description = "swap with right client", group = "client" }),

    -- Move by index
    awful.key({ config.modkey, "Shift" }, "]", function()
      awful.client.swap.byidx(1)
    end, { description = "swap with next client by index", group = "client" }),
    awful.key({ config.modkey, "Shift" }, "[", function()
      awful.client.swap.byidx(-1)
    end, { description = "swap with previous client by index", group = "client" }),

    -- Move to screen
    awful.key({ config.modkey, "Shift" }, "period", function(c)
      c:move_to_screen(c.screen.index + 1)
    end, { description = "move to next screen", group = "client" }),
    awful.key({ config.modkey, "Shift" }, "comma", function(c)
      c:move_to_screen(c.screen.index - 1)
    end, { description = "move to previous screen", group = "client" }),
  })
end)
