-- @author sunshine.cc
-- @version 1.0
-- @description caixa, nome, vida e arma dos inimigos

local enabled = ui.checkbox("enabled", true)
local show_name = ui.checkbox("name", true)
local show_weapon = ui.checkbox("weapon", true)
local show_health = ui.checkbox("health bar", true)
local box_color = ui.color("box color", color(173, 192, 255))

local white = color(255, 255, 255)
local shadow = color(0, 0, 0, 160)
local low, full = color(255, 90, 90), color(120, 230, 150)

callbacks.add("paint", function()
  if not enabled:get() or not engine.is_in_game() then return end
  local tint = box_color:get()

  for _, player in ipairs(entity.get_players(true)) do
    -- nil quando o jogador está fora da tela
    local x1, y1, x2, y2 = player:get_bbox()
    if x1 and player:is_alive() then
      local w, h = x2 - x1, y2 - y1
      render.rect(x1 - 1, y1 - 1, w + 2, h + 2, shadow)
      render.rect(x1, y1, w, h, tint)

      if show_health:get() then
        local part = math.clamp(player:get_health() / 100, 0, 1)
        render.rect_filled(x1 - 6, y1 - 1, 4, h + 2, shadow)
        render.rect_filled(x1 - 5, y2 - h * part, 2, h * part, low:lerp(full, part))
      end
      if show_name:get() then
        render.text((x1 + x2) / 2, y1 - 15, player:get_name(), white, "co-")
      end
      if show_weapon:get() then
        render.text((x1 + x2) / 2, y2 + 3, player:get_weapon() or "", tint, "co-")
      end
    end
  end
end)
