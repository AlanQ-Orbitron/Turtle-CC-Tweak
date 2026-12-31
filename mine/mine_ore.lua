local valid_item = { "minecraft:stone" }

local success, data = turtle.inspect()

if success and data == valid_item then
    print("yes")
end
