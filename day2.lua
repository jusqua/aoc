local problem = io.input('day2.input'):read('*a')

local function calculate_wrapping_paper(l, w, h)
  local x = l * w
  local y = w * h
  local z = l * h
  local slack = math.min(x, y, z)

  return 2 * (x + y + z) + slack
end

local function calculate_ribbon(l, w, h)
  local bow_size = l * w * h
  local smallest = math.min(l, w, h)

  local median = (smallest == l and math.min(w, h))
      or (smallest == w and math.min(l, h))
      or math.min(l, w)

  return 2 * (smallest + median) + bow_size
end

local wrapping_paper_total = 0
local ribbon_total = 0

for length, width, height in problem:gmatch('(%d+)x(%d+)x(%d+)') do
  length = tonumber(length)
  width = tonumber(width)
  height = tonumber(height)

  wrapping_paper_total = wrapping_paper_total + calculate_wrapping_paper(length, width, height)
  ribbon_total = ribbon_total + calculate_ribbon(length, width, height)
end

print("Part 1: " .. wrapping_paper_total)
print("Part 2: " .. ribbon_total)
