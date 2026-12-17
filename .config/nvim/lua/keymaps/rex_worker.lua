-- Rex focus worker script
-- This script runs inside a Rex session and handles pane focus changes
local directions = {
  left = true,
  right = true,
  up = true,
  down = true,
}

local _, err = rex.session.view({})
if err ~= nil then
  error(err, 0)
end

io.write("READY\n")
io.flush()

while true do
  local direction = io.read("*l")
  if direction == nil or direction == "quit" then
    break
  end
  if not directions[direction] then
    error("Unknown pane direction: " .. direction, 0)
  end

  local _, focus_err = rex.session.focus_direction{
    direction = direction,
  }
  if focus_err ~= nil then
    error(focus_err, 0)
  end
end
