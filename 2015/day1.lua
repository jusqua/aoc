local problem = io.input('day1.input'):read('*a')

local current_floor = 0
local first_basement_entry = 0

for i = 0, #problem do
  local char = problem:sub(i, i)

  if char == '(' then
    current_floor = current_floor + 1
  elseif char == ')' then
    current_floor = current_floor - 1
  end

  if first_basement_entry == 0 and current_floor == -1 then
    first_basement_entry = i
  end
end

print("Part 1: " .. current_floor)
print("Part 2: " .. first_basement_entry)
