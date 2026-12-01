local rules = {
  require("core.rules.default"),
  require("core.rules.titlebars"),
  require("core.rules.no_titlebars"),
  require("core.rules.floating"),
}

local to_tag_rules = require("core.rules.to_tag")
local special_rules = require("core.rules.special")

ruled.client.connect_signal("request::rules", function()
  for _, rule in ipairs(rules) do
    ruled.client.append_rule(rule)
  end

  for _, rule in ipairs(to_tag_rules) do
    ruled.client.append_rule(rule)
  end

  for _, rule in ipairs(special_rules) do
    ruled.client.append_rule(rule)
  end
end)
