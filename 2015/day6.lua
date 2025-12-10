-- Operates over matrix and return sum of matrices values
local function calculate(matrix, operator, sum)
    for line in io.input('day6.input'):lines() do
        local operation = line:match("(%a+)%s%d")

        local positions = {}
        for x, y in line:gmatch('(%d+),(%d+)') do
            -- Lua start table list with 1, therefore add plus 1 to the points to match list indexes
            table.insert(positions, { tonumber(x) + 1, tonumber(y) + 1 })
        end

        for x = positions[1][1], positions[2][1] do
            for y = positions[1][2], positions[2][2] do
                matrix[x][y] = operator[operation](matrix[x][y])
            end
        end
    end

    return sum(matrix)
end

-- Sum matrix values
local sum = function(m)
    local count = 0
    for i = 1, 1000 do
        for j = 1, 1000 do
            count = count + (m[i][j] and 1 or 0)
        end
    end
    return count
end

-- Mount operators table
local operator = {
    on = function(_)
        return true
    end,
    off = function(_)
        return false
    end,
    toggle = function(v)
        return not v
    end
}

-- Build matrix
local matrix = {}
for i = 1, 1000 do
    table.insert(matrix, {})
    for _ = 1, 1000 do
        table.insert(matrix[i], false)
    end
end

print("Part 1: " .. calculate(matrix, operator, sum))

sum = function(m)
    local count = 0
    for i = 1, 1000 do
        for j = 1, 1000 do
            count = count + m[i][j]
        end
    end
    return count
end

operator = {
    on = function(v)
        return v + 1
    end,
    off = function(v)
        return v - 1 > 0 and v - 1 or 0
    end,
    toggle = function(v)
        return v + 2
    end
}

matrix = {}
for i = 1, 1000 do
    table.insert(matrix, {})
    for _ = 1, 1000 do
        table.insert(matrix[i], 0)
    end
end

print("Part 2: " .. calculate(matrix, operator, sum))
