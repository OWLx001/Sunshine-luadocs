-- @author sunshine.cc
-- @version 1.0
-- @description agacha sozinho enquanto você está no ar

local enabled = ui.checkbox("enabled", true)
local only_jump = ui.checkbox("only while holding space", false)

callbacks.add("create_move", function(cmd)
  if not enabled:get() then return end
  local me = entity.get_local()
  if not me or not me:is_alive() or me:is_on_ground() then return end
  if only_jump:get() and not input.is_key_down("SPACE") then return end
  cmd:set_button(IN_DUCK, true)
end)
