-- @author sunshine.cc
-- @version 1.0
-- @description ponto no centro com as snipers quando a mira está fechada

local enabled = ui.checkbox("enabled", true)
local radius = ui.slider("size", 1, 6, 2)
local dot = ui.color("dot", color(120, 255, 170))
local rainbow = ui.checkbox("rainbow", false)

local snipers = { "awp", "ssg08", "scar20", "g3sg1" }

local function holding_sniper(player)
  local weapon = (player:get_weapon() or ""):lower()
  for _, name in ipairs(snipers) do
    if weapon:find(name, 1, true) then return true end
  end
end

callbacks.add("paint", function()
  if not enabled:get() then return end
  local me = entity.get_local()
  if not me or not me:is_alive() or me:is_scoped() or not holding_sniper(me) then return end
  local w, h = render.screen_size()
  local tint = rainbow:get() and color.hsv(client.time() * 0.2, 0.7, 1) or dot:get()
  render.circle_filled(w / 2, h / 2, radius:get() + 1, color(0, 0, 0, 140))
  render.circle_filled(w / 2, h / 2, radius:get(), tint)
end)
