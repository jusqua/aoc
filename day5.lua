local problem = {}
for line in io.input('day5.input'):lines() do
  table.insert(problem, line)
end

-- Part 1

local function finddisallowed(str)
  return str:find("ab") or str:find("cd") or str:find("pq") or str:find("xy")
end

local function findsame(str)
  for i = 0, #str do
    if (str:sub(i, i) == str:sub(i + 1, i + 1)) then
      return true
    end
  end

  return false
end

local function findthreevowels(str)
  local count = 0
  local lastindex = 0

  while count < 3 do
    lastindex = str:find("[aeiou]", lastindex)

    if lastindex == nil then
      return false
    end

    lastindex = lastindex + 1
    count = count + 1
  end

  return true
end

local count = 0
for _, str in ipairs(problem) do
  if findthreevowels(str) and findsame(str) and not finddisallowed(str) then
    count = count + 1
  end
end

print("Part 1: " .. count)

-- Part 2

local function findtwoleasttwice(str)
  local len = #str

  for i = 0, len - 1 do
    local pair = str:sub(i, i + 1)
    for j = i + 2, len - 1 do
      if pair == str:sub(j, j + 1) then
        return true
      end
    end
  end

  return false
end

local function findsamewithonebetween(str)
  local len = #str

  for i = 0, len - 2 do
    if str:sub(i, i) == str:sub(i + 2, i + 2) then
      return true
    end
  end

  return false
end

count = 0
for _, str in ipairs(problem) do
  if findsamewithonebetween(str) and findtwoleasttwice(str) then
    count = count + 1
  end
end

print("Part 2: " .. count)
