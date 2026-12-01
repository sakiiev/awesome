awful.keyboard.append_global_keybindings({
  -- Clients
  awful.key({ config.modkey }, "h", function()
    awful.client.focus.bydirection("left")
  end, { description = "focus left", group = "client" }),
  awful.key({ config.modkey }, "j", function()
    awful.client.focus.bydirection("down")
  end, { description = "focus down", group = "client" }),
  awful.key({ config.modkey }, "k", function()
    awful.client.focus.bydirection("up")
  end, { description = "focus up", group = "client" }),
  awful.key({ config.modkey }, "l", function()
    awful.client.focus.bydirection("right")
  end, { description = "focus right", group = "client" }),

  -- By index
  awful.key({ config.modkey }, "]", function()
    awful.client.focus.byidx(1)
  end, { description = "focus next by index", group = "client" }),
  awful.key({ config.modkey }, "[", function()
    awful.client.focus.byidx(-1)
  end, { description = "focus previous by index", group = "client" }),

  awful.key({ config.modkey }, "Tab", function()
    awful.client.focus.byidx(1)
  end, { description = "focus next by index", group = "client" }),
  awful.key({ config.modkey, "Shift" }, "Tab", function()
    awful.client.focus.byidx(-1)
  end, { description = "focus previous by index", group = "client" }),

  -- To screens
  awful.key({ config.modkey }, "period", function()
    awful.screen.focus_relative(1)
  end, { description = "focus next screen", group = "client" }),
  awful.key({ config.modkey }, "comma", function()
    awful.screen.focus_relative(-1)
  end, { description = "focus previous screen", group = "client" }),
})
