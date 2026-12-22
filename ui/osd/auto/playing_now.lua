local last_track

local player_whitelist = {
  "Feishin"
}

local cmd = {
  "playerctl", "--follow", "metadata", "--format",
  "{{playerName}}\t{{status}}\t{{artist}}\t{{title}}",
}

awful.spawn.with_line_callback(cmd, {
  stdout = function(line)
    local player_name, status, artist, title = line:match("^(.-)\t(.-)\t(.-)\t(.*)$")

    -- if player isn't in whitelist
    for _, player in ipairs(player_whitelist) do
      if player_name ~= player then
        return
      end
    end

    -- if player is closed
    if not status or title == "" then
      return
    end

    local icon = status == "Playing" and "󰐊" or "󰏤"
    local name = artist ~= "" and (artist .. " - " .. title) or title

    local track = artist .. "\t" .. title
    if track ~= last_track then
      last_track = track
      awesome.emit_signal("osd::text", icon, name)
    end
  end
})
