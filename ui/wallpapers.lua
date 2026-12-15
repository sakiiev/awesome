screen.connect_signal("request::desktop_decoration", function(s)
  awful.wallpaper({
    screen = s,
    widget = {
      widget = wibox.widget.imagebox,
      image = gears.surface.crop_surface({
        surface = gears.surface.load_uncached(beautiful.wallpaper),
        ratio = s.geometry.width / s.geometry.height,
      }),
    }
  })
end)
