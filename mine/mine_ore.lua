VALID_ITEM = {
    "minecraft:coal_ore",
    "minecraft:emerald_ore",
    "minecraft:lapis_ore",
    "minecraft:redstone_ore",
    "minecraft:iron_ore",
    "minecraft:copper_ore",
    "minecraft:gold_ore",
    "minecraft:diamond_ore",
    "create:zinc_ore",
    "mekanism:tin_ore",
    "mekanism:osmium_ore",
    "mekanism:fluorite_ore",
    "mekanism:lead_ore",
    "minecraft:deepslate_coal_ore",
    "minecraft:deepslate_emerald_ore",
    "minecraft:deepslate_lapis_ore",
    "minecraft:deepslate_redstone_ore",
    "minecraft:deepslate_iron_ore",
    "minecraft:deepslate_copper_ore",
    "minecraft:deepslate_gold_ore",
    "minecraft:deepslate_diamond_ore",
    "create:deepslate_zinc_ore",
    "mekanism:deepslate_tin_ore",
    "mekanism:deepslate_osmium_ore",
    "mekanism:deepslate_fluorite_ore",
    "mekanism:deepslate_lead_ore",
}

local function check(block)
    local success, data = turtle.inspect()
    for i, block in ipairs(VALID_ITEM) do
        if data == block then
            error("Found")
        end
    end
end

local function mine()
    local success, data = turtle.inspect()
    if success then
        check(data.name)
        turtle.dig()
    end
    local success, data = turtle.inspectUp()
    if success then
        check(data.name)
        turtle.digUp()
    end
    turtle.forward()
end

while turtle.getFuelLevel() > 30 do
    mine()
end
