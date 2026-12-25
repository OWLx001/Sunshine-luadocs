-- @author sunshine.cc
-- @version 1.0
-- @description anel que pulsa no chão embaixo de cada inimigo

local tint = ui.color("color", color(255, 190, 110))
local size = ui.slider("size", 16, 80, 34, "%d u")
local glow = ui.checkbox("glow", true)

callbacks.add("paint", function()
  if not engine.is_in_game() then return end
  local wave = globals.realtime() % 1.6 / 1.6
  local c = tint:get()

  for _, player in ipairs(entity.get_players(true)) do
    local feet = player:get_origin()
    if feet then
      feet.z = feet.z + 1
      local radius = size:get()
      render.world_circle(feet, radius, c, 2, c:alpha_mul(0.15))
      render.world_circle(feet, radius * (1 + wave * 0.7), c:alpha_mul(1 - wave), 1.5)
      if glow:get() then
        render.glow(function() render.world_circle(feet, radius, c, 3) end)
      end
    end
  end
end)
