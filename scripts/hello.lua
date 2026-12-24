-- @author sunshine.cc
-- @version 1.0
-- @description primeiro script: opções no menu e um texto na tela

local enabled = ui.checkbox("enabled", true)
enabled:popup(function()
  text_color = ui.color("text color", color(255, 214, 140))
end)
local size = ui.combo("size", { "small", "normal", "big" }, 2)
local height = ui.slider("height", 0, 100, 12, "%d%%")

local flag = { "-", "", "+" }

callbacks.add("paint", function()
  if not enabled:get() then return end
  local w, h = render.screen_size()
  local index = size:get()
  -- "c" centraliza, "o" faz o contorno
  render.text(w / 2, h * height:get() / 100, "hello, " .. client.username(), text_color:get(), "co" .. flag[index])
end)
