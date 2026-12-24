-- @author sunshine.cc
-- @version 1.0
-- @description muda o campo de visão aos poucos, sem mexer quando a mira está aberta

local enabled = ui.checkbox("enabled", true)
local wanted = ui.slider("fov", 60, 130, 100)
local speed = ui.slider("speed", 1, 20, 8)

local current

callbacks.add("override_view", function(view)
  local me = entity.get_local()
  local zoomed = me and me:is_scoped()
  local target = (enabled:get() and not zoomed) and wanted:get() or view.fov
  current = current or view.fov
  if zoomed then
    current = view.fov
    return
  end
  current = math.lerp(current, target, math.clamp(globals.frametime() * speed:get(), 0, 1))
  view.fov = current
end)
