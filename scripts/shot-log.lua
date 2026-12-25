-- @author sunshine.cc
-- @version 1.0
-- @description acertos e erros dos seus tiros, com som

local sound = ui.checkbox("sound", true)
local volume = ui.slider("volume", 5, 100, 40, "%d%%")
local good, bad = color(120, 230, 150), color(255, 120, 120)

callbacks.add("shot", function(s)
  local name = s.target and s.target:get_name() or "?"
  if s.hit then
    client.notify(string.format("%s  -%d  %s  (%d hp)", name, s.damage, s.hitgroup, s.health), good)
    if sound:get() then client.play_sound("sounds/ui/coin_pickup_01", volume:get()) end
  else
    client.notify(string.format("%s  %s  (%.0f%%)", name, s.reason, s.hitchance), bad)
  end
end)
