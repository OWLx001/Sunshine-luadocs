-- @author sunshine.cc
-- @version 1.0
-- @description nome e distância das granadas no ar e das armas no chão

local grenades = ui.checkbox("grenades", true)
grenades:popup(function() grenade_color = ui.color("color", color(255, 190, 110)) end)
local weapons = ui.checkbox("dropped weapons", false)
weapons:popup(function() weapon_color = ui.color("color", color(200, 210, 235)) end)
local range = ui.slider("range", 5, 100, 40, "%d m")

local units_per_meter = 39.37

local function draw(list, tint, from)
  for _, object in ipairs(list) do
    local at = object:get_origin()
    if at then
      local meters = at:dist(from) / units_per_meter
      local x, y = at:to_screen()
      if x and meters <= range:get() then
        render.text(x, y, string.format("%s  %.0f m", object:get_name(), meters), tint, "co-")
      end
    end
  end
end

callbacks.add("paint", function()
  if not engine.is_in_game() then return end
  local me = entity.get_local()
  local from = me and me:get_origin()
  if not from then return end
  if grenades:get() then draw(entity.get_projectiles(), grenade_color:get(), from) end
  if weapons:get() then draw(entity.get_items(), weapon_color:get(), from) end
end)
