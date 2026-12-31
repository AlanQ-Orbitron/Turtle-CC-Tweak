local args = { ... }

local delta_pos = {
    x = args[0],
    y = args[1],
    z = args[2],
}

for i = 1, math.abs(delta_pos.x) do
    turtle.dig()
    turtle.forward()
end
