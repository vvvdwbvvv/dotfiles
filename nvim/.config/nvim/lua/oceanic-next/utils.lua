local M = {}

local function blend(color, target, amount)
  local hex = color:gsub("#", "")
  local ratio = math.max(0, math.min(100, amount)) / 100
  local channels = {}
  for index = 1, 6, 2 do
    local value = tonumber(hex:sub(index, index + 1), 16)
    channels[#channels + 1] = math.floor(value + (target - value) * ratio + 0.5)
  end
  return string.format("#%02x%02x%02x", channels[1], channels[2], channels[3])
end

function M.darken(color, amount)
  return blend(color, 0, amount)
end

function M.lighten(color, amount)
  return blend(color, 255, amount)
end

return M
