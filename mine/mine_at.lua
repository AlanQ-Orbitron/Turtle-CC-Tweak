local args = { ... }

local delta_pos = {
    x = args[1],
    y = args[2],
    z = args[3],
}

for i = 1, delta_pos.x do
    turtle.dig()
    turtle.forward()
end
