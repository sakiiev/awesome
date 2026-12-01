awful.keyboard.append_global_keybindings({
  -- Master clients
  awful.key({ config.modkey }, "equal", function()
    awful.tag.incnmaster(1, nil, true)
  end, { description = "more master clients", group = "layout" }),
  awful.key({ config.modkey }, "minus", function()
    awful.tag.incnmaster(-1, nil, true)
  end, { description = "fewer master clients", group = "layout" }),

  -- Columns
  awful.key({ config.modkey, "Shift" }, "equal", function()
    awful.tag.incncol(1, nil, true)
  end, { description = "more columns", group = "layout" }),
  awful.key({ config.modkey, "Shift" }, "minus", function()
    awful.tag.incncol(-1, nil, true)
  end, { description = "fewer columns", group = "layout" }),

  -- Switch layout
  awful.key({ config.modkey }, "n", function()
    awful.layout.inc(1)
  end, { description = "next layout", group = "layout" }),
  awful.key({ config.modkey, "Shift" }, "n", function()
    awful.layout.inc(-1)
  end, { description = "previous layout", group = "layout" }),
})
