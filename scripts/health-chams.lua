-- @author sunshine.cc
-- @version 1.0
-- @description pinta cada inimigo pela vida, do verde ao vermelho

local enabled = ui.checkbox("enabled", true)
local names = { "flat", "wireframe", "glow", "bloom", "outlines" }
local material = ui.combo("material", names, 1)
local walls = ui.checkbox("behind walls", true)
local low, full = color(255, 70, 70), color(110, 235, 140)

local painted = false
local next_look = 0

callbacks.add("paint", function()
  if not engine.is_in_game() or client.time() < next_look then return end
  next_look = client.time() + 0.1

  if not enabled:get() then
    if painted then
      for _, player in ipairs(entity.get_players(true)) do player:set_chams(nil) end
      painted = false
    end
    return
  end

  painted = true
  for _, player in ipairs(entity.get_players(true)) do
    local tint = low:lerp(full, math.clamp(player:get_health() / 100, 0, 1))
    player:set_chams({
      visible = tint,
      walls = walls:get() and tint:alpha(150),
      material = names[material:get()],
    })
  end
end)
