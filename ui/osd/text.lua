local popup = awful.popup({
  visible = false,
  ontop = true,

  placement = function(c)
    awful.placement.bottom(c, {
      margins = {
        bottom = dpi(240)
      },
    })
  end,

  bg = beautiful.bg_normal,
  shape = gears.shape.rectangle,

  border_width = beautiful.border_width,
  border_color = beautiful.border_color_normal,

  widget = {
    widget = wibox.container.constraint,
    strategy = "min",
    width = dpi(160),
    height = dpi(24),
    {
      widget = wibox.layout.align.horizontal,
      -- Text Icon widget
      {
        widget = wibox.container.margin,
        left = dpi(8),
        right = dpi(8),
        {
          widget = wibox.widget.textbox,
          markup = "<span font_size='12pt'>󰕾</span>",
          align = "center",
          valign = "center",
          forced_width = dpi(12),
          id = "text_icon"
        }
      },
      -- Text
      {
        widget = wibox.container.margin,
        right = dpi(8),
        {
          widget = wibox.widget.textbox,
          markup =
          "Hello, world! 12908571293805719283571293085718239057132809579103287812039",
          align = "center",
          valign = "center",
          id = "text"
        }
      }
    }
  }
})

local hide_timer = gears.timer({
  timeout = 4,
  single_shot = true,
  callback = function()
    popup.visible = false
  end
})

local text_icon = popup.widget:get_children_by_id("text_icon")[1]
local osd_text = popup.widget:get_children_by_id("text")[1]

awesome.connect_signal("osd::text", function(icon, text)
  text_icon.markup = "<span font_size='12pt'>" .. icon .. "</span>"
  osd_text.markup = text

  popup.visible = true
  hide_timer:again()
end)

awesome.emit_signal("osd::text", "󰎈", "pidor - huisos")
