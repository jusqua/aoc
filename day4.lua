-- WARNING: Ridiculously slow with vanilla lua, try luajit or change to system package md5 implementation

local md5 = require 'lib.md5'

local problem = io.input('day4.input'):read('*a'):gsub("%s+", "")

function string:startswith(str)
  return self:sub(1, str:len()) == str
end

local index = 0
local hexcode = ""

while not hexcode:startswith('00000') do
  index = index + 1
  hexcode = md5.sumhexa(problem .. tostring(index))
end

print("Part 1: " .. tostring(index))

index = 0
hexcode = ""

while not hexcode:startswith('000000') do
  index = index + 1
  hexcode = md5.sumhexa(problem .. tostring(index))
end

print("Part 2: " .. tostring(index))
