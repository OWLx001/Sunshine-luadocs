-- @author sunshine.cc
-- @version 1.0
-- @description aviso de vida baixa, barra de munição e distância dentro do ESP

local units_per_meter = 39.37
local limit = ui.slider("low health", 5, 60, 30, "%d hp")
local show_ammo = ui.checkbox("ammo bar", true)
local show_distance = ui.checkbox("distance", true)

esp.add_flag("low", function(player)
  if player:get_health() <= limit:get() then return "LOW", color(255, 90, 90) end
end)

esp.add_bar("clip", "bottom", function(player)
  if not show_ammo:get() then return end
  local clip, most = player:get_ammo()
  if clip and most and most > 0 then return clip / most, color(120, 170, 255) end
end)

esp.add_text("distance", "top", function(player)
  if not show_distance:get() then return end
  local me = entity.get_local()
  local from, to = me and me:get_origin(), player:get_origin()
  if from and to then return string.format("%.0f m", from:dist(to) / units_per_meter), color(200, 210, 235) end
end)
