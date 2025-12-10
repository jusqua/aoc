local problem = io.input('day3.input'):read('*a')

local function part_1()
  local x = 0
  local y = 0
  local houses = { ['0,0'] = true }
  local houses_visited = 1

  for move in problem:gmatch('.') do
    if move == '^' then
      y = y + 1
    elseif move == 'v' then
      y = y - 1
    elseif move == '>' then
      x = x + 1
    elseif move == '<' then
      x = x - 1
    end

    local current_house = string.format('%d,%d', x, y)

    if not houses[current_house] then
      houses_visited = houses_visited + 1
      houses[current_house] = true
    end
  end

  return houses_visited
end

local function part_2()
  local x_santa = 0
  local y_santa = 0
  local x_robot = 0
  local y_robot = 0

  local houses = { ['0,0'] = true }
  local houses_visited = 1

  local index = 0
  for move in problem:gmatch('.') do
    local is_santa = ((index % 2) == 0 and true) or false
    local x = (is_santa and x_santa) or x_robot
    local y = (is_santa and y_santa) or y_robot
    index = index + 1

    if move == '^' then
      y = y + 1
    elseif move == 'v' then
      y = y - 1
    elseif move == '>' then
      x = x + 1
    elseif move == '<' then
      x = x - 1
    end

    if is_santa then
      x_santa = x
      y_santa = y
    else
      x_robot = x
      y_robot = y
    end

    local current_house = string.format('%d,%d', x, y)

    if not houses[current_house] then
      houses_visited = houses_visited + 1
      houses[current_house] = true
    end
  end

  return houses_visited
end

print('Part 1: ' .. part_1())
print('Part 2: ' .. part_2())
