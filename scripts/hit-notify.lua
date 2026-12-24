-- @author sunshine.cc
-- @version 1.0
-- @description aviso na tela quando você acerta ou elimina alguém

local on_hit = ui.checkbox("hits", true)
local on_kill = ui.checkbox("kills", true)
local seconds = ui.slider("seconds", 1, 8, 3, "%d s")

local hit_color = color(173, 192, 255)
local kill_color = color(120, 230, 150)

-- hitgroup do evento -> nome
local places = { [1] = "head", [2] = "chest", [3] = "stomach", [4] = "left arm", [5] = "right arm", [6] = "left leg", [7] = "right leg", [8] = "neck" }

local function mine(e)
  local attacker, victim = e:get_player("attacker"), e:get_player("userid")
  if attacker and victim and attacker:is_local() and not victim:is_local() then return victim end
end

callbacks.add("player_hurt", function(e)
  local victim = mine(e)
  if not victim or not on_hit:get() or e:get_int("health") <= 0 then return end
  local place = places[e:get_int("hitgroup")] or "body"
  client.notify(string.format("%s  -%d  %s", victim:get_name(), e:get_int("dmg_health"), place), hit_color, seconds:get())
end)

callbacks.add("player_death", function(e)
  local victim = mine(e)
  if not victim or not on_kill:get() then return end
  client.notify("killed " .. victim:get_name() .. (e:get_bool("headshot") and "  headshot" or ""), kill_color, seconds:get())
end)
