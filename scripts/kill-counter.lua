-- @author sunshine.cc
-- @version 1.0
-- @description conta suas kills e guarda o total entre as partidas

local enabled = ui.checkbox("enabled", true)
local x = ui.slider("x", 0, 100, 2, "%d%%")
local y = ui.slider("y", 0, 100, 45, "%d%%")

-- db: um arquivo pequeno só deste script, continua lá depois de fechar o jogo
local total = db.get("total", { kills = 0, headshots = 0 })
local match = 0

ui.button("reset", function()
  total = { kills = 0, headshots = 0 }
  match = 0
  db.set("total", total)
end)

callbacks.add("player_death", function(e)
  local attacker, victim = e:get_player("attacker"), e:get_player("userid")
  if not attacker or not victim or not attacker:is_local() or victim:is_local() then return end
  match = match + 1
  total.kills = total.kills + 1
  if e:get_bool("headshot") then total.headshots = total.headshots + 1 end
  db.set("total", total)
end)

callbacks.add("level_init", function() match = 0 end)

callbacks.add("paint", function()
  if not enabled:get() or not engine.is_in_game() then return end
  local w, h = render.screen_size()
  local px, py = w * x:get() / 100, h * y:get() / 100
  local rate = total.kills > 0 and total.headshots / total.kills * 100 or 0
  local lines = {
    "match  " .. match,
    "total  " .. total.kills,
    string.format("hs  %.0f%%", rate),
  }
  render.blur(px, py, 110, 62, 8)
  render.rect_filled(px, py, 110, 62, color(12, 13, 17, 170), 8)
  for i, line in ipairs(lines) do
    render.text(px + 10, py + 6 + (i - 1) * 17, line, color(235, 238, 250), "")
  end
end)
