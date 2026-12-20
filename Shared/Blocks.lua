-- Script path: game:GetService("ReplicatedStorage").Shared.Blocks
-- Decompile time: 26.79 ms

local function block(a1) -- Line: 50; types: a1: table
    return table.freeze(a1)
end

local u1 = {}
u1.wool = table.freeze({
    id = "wool",
    name = "Wool",
    texture = "wool",
    hardness = 0.8,
    tool = "shears",
    blast = 0.8,
    solid = true,
    tinted = true,
    breakable = true,
    sound = "cloth",
})
u1.clay = table.freeze({
    id = "clay",
    name = "Hardened Clay",
    texture = "clay",
    hardness = 1.25,
    tool = "pickaxe",
    blast = 4.2,
    solid = true,
    tinted = true,
    breakable = true,
    sound = "stone",
})
u1.planks = table.freeze({
    id = "planks",
    name = "Oak Planks",
    texture = "planks",
    hardness = 2,
    tool = "axe",
    blast = 3,
    solid = true,
    breakable = true,
    sound = "wood",
})
u1.endstone = table.freeze({
    id = "endstone",
    name = "Blast Stone",
    texture = "endstone",
    hardness = 3,
    tool = "pickaxe",
    blast = 9,
    solid = true,
    breakable = true,
    sound = "stone",
})
u1.glass = table.freeze({
    id = "glass",
    name = "Glass",
    texture = "glass",
    hardness = 0.3,
    tool = "none",
    blast = 0.3,
    solid = true,
    breakable = true,
    seeThrough = true,
    sound = "glass",
})
u1.blastglass = table.freeze({
    id = "blastglass",
    name = "Blast-Proof Glass",
    texture = "blastglass",
    hardness = 0.45,
    tool = "none",
    blast = 1200,
    solid = true,
    breakable = true,
    seeThrough = true,
    sound = "glass",
})
u1.obsidian = table.freeze({
    id = "obsidian",
    name = "Obsidian",
    texture = "obsidian",
    hardness = 25,
    tool = "pickaxe",
    blast = 1200,
    solid = true,
    breakable = true,
    sound = "stone",
})
u1.stonebrick = table.freeze({
    id = "stonebrick",
    name = "Stone Bricks",
    texture = "stonebrick",
    hardness = 1.5,
    tool = "pickaxe",
    blast = 6,
    solid = true,
    breakable = true,
    sound = "stone",
})
u1.ladder = table.freeze({
    id = "ladder",
    name = "Ladder",
    texture = "ladder",
    hardness = 0.4,
    tool = "axe",
    blast = 0.4,
    solid = false,
    breakable = true,
    climbable = true,
    thin = true,
    sound = "wood",
    box = {min = Vector3.new(0, 0, 0), max = Vector3.new(16, 16, 3)},
})
u1.slime = table.freeze({
    id = "slime",
    name = "Slime Block",
    texture = "slime",
    hardness = 0.1,
    tool = "none",
    blast = 0.1,
    solid = true,
    breakable = true,
    bouncy = true,
    sound = "slime",
})
u1.sponge = table.freeze({
    id = "sponge",
    name = "Sponge",
    texture = "sponge",
    hardness = 0.6,
    tool = "none",
    blast = 0.6,
    solid = true,
    breakable = true,
    sound = "grass",
})
u1.popup_tower = table.freeze({
    id = "popup_tower",
    name = "Compact Pop-up Tower",
    texture = "chest",
    model = "chest",
    hardness = 2.5,
    tool = "axe",
    blast = 2.5,
    solid = true,
    breakable = true,
    sound = "wood",
    faces = {front = "chest", side = "chest_side", top = "chest_top", bottom = "chest_bottom"},
    box = {min = Vector3.new(1, 0, 1), max = Vector3.new(15, 14, 15)},
})
u1.water = table.freeze({
    id = "water",
    name = "Water",
    texture = "water",
    hardness = 0,
    tool = "none",
    blast = 1200,
    solid = false,
    transparency = 1,
    breakable = false,
    sound = "water",
})
u1.fire = table.freeze({
    id = "fire",
    name = "Fire",
    texture = "fire_0",
    hardness = 0,
    tool = "none",
    blast = 0,
    solid = false,
    transparency = 1,
    ghost = true,
    breakable = false,
    sound = "cloth",
})
u1.grass = table.freeze({
    id = "grass",
    name = "Grass",
    texture = "grass",
    hardness = 0.6,
    tool = "none",
    blast = 1200,
    solid = true,
    breakable = false,
    sound = "grass",
    faces = {top = "grass", side = "grass_side", bottom = "dirt"},
})
u1.dirt = table.freeze({
    id = "dirt",
    name = "Dirt",
    texture = "dirt",
    hardness = 0.5,
    tool = "none",
    blast = 1200,
    solid = true,
    breakable = false,
    sound = "grass",
})
u1.stone = table.freeze({
    id = "stone",
    name = "Stone",
    texture = "stone",
    hardness = 1.5,
    tool = "pickaxe",
    blast = 1200,
    solid = true,
    breakable = false,
    sound = "stone",
})
u1.cobble = table.freeze({
    id = "cobble",
    name = "Cobblestone",
    texture = "cobble",
    hardness = 2,
    tool = "pickaxe",
    blast = 1200,
    solid = true,
    breakable = false,
    sound = "stone",
})
u1.log = table.freeze({
    id = "log",
    name = "Log",
    texture = "log",
    hardness = 2,
    tool = "axe",
    blast = 1200,
    solid = true,
    breakable = false,
    sound = "wood",
    faces = {top = "log_top", bottom = "log_top"},
})
u1.leaves = table.freeze({
    id = "leaves",
    name = "Leaves",
    texture = "leaves",
    hardness = 0.2,
    tool = "shears",
    blast = 1200,
    solid = true,
    breakable = false,
    sound = "grass",
})
u1.sand = table.freeze({
    id = "sand",
    name = "Sand",
    texture = "sand",
    hardness = 0.5,
    tool = "none",
    blast = 1200,
    solid = true,
    breakable = false,
    sound = "sand",
})
u1.mapclay = table.freeze({
    id = "mapclay",
    name = "Clay",
    texture = "clay",
    hardness = 1.25,
    tool = "pickaxe",
    blast = 1200,
    solid = true,
    tinted = true,
    breakable = false,
    sound = "stone",
})
u1.mapclaytint = table.freeze({
    id = "mapclaytint",
    name = "Clay",
    texture = "clay",
    hardness = 1.25,
    tool = "pickaxe",
    blast = 1200,
    solid = true,
    tinted = true,
    plainTint = true,
    breakable = false,
    sound = "stone",
})
u1.mapwool = table.freeze({
    id = "mapwool",
    name = "Wool",
    texture = "wool",
    hardness = 0.8,
    tool = "shears",
    blast = 1200,
    solid = true,
    tinted = true,
    breakable = false,
    sound = "cloth",
})
u1.mapglass = table.freeze({
    id = "mapglass",
    name = "Glass",
    texture = "glass",
    hardness = 0.3,
    tool = "none",
    blast = 1200,
    solid = true,
    breakable = false,
    seeThrough = true,
    sound = "glass",
})
u1.mapplanks = table.freeze({
    id = "mapplanks",
    name = "Planks",
    texture = "planks",
    hardness = 2,
    tool = "axe",
    blast = 1200,
    solid = true,
    breakable = false,
    sound = "wood",
})
u1.mapendstone = table.freeze({
    id = "mapendstone",
    name = "Blast Stone",
    texture = "endstone",
    hardness = 3,
    tool = "pickaxe",
    blast = 1200,
    solid = true,
    breakable = false,
    sound = "stone",
})
u1.mapstonebrick = table.freeze({
    id = "mapstonebrick",
    name = "Stone Bricks",
    texture = "stonebrick",
    hardness = 1.5,
    tool = "pickaxe",
    blast = 1200,
    solid = true,
    breakable = false,
    sound = "stone",
})
u1.mapquartz = table.freeze({
    id = "mapquartz",
    name = "Quartz",
    texture = "quartz",
    hardness = 2,
    tool = "pickaxe",
    blast = 1200,
    solid = true,
    breakable = false,
    sound = "stone",
})
u1.mapobsidian = table.freeze({
    id = "mapobsidian",
    name = "Obsidian",
    texture = "obsidian",
    hardness = 25,
    tool = "pickaxe",
    blast = 1200,
    solid = true,
    breakable = false,
    sound = "stone",
})
u1.mapslab = table.freeze({
    id = "mapslab",
    name = "Stone Slab",
    texture = "stone",
    hardness = 2,
    tool = "pickaxe",
    blast = 1200,
    solid = true,
    breakable = false,
    sound = "stone",
    box = {min = Vector3.new(0, 0, 0), max = Vector3.new(16, 8, 16)},
})
u1.team_chest = table.freeze({
    id = "team_chest",
    name = "Team Chest",
    texture = "chest",
    model = "chest",
    hardness = 2.5,
    tool = "axe",
    blast = 1200,
    solid = true,
    breakable = false,
    sound = "wood",
    faces = {front = "chest", side = "chest_side", top = "chest_top", bottom = "chest_bottom"},
    box = {min = Vector3.new(1, 0, 1), max = Vector3.new(15, 14, 15)},
})
u1.ender_chest = table.freeze({
    id = "ender_chest",
    name = "Personal Chest",
    texture = "obsidian",
    model = "chest",
    hardness = 22.5,
    tool = "pickaxe",
    blast = 1200,
    solid = true,
    breakable = false,
    sound = "stone",
    box = {min = Vector3.new(1, 0, 1), max = Vector3.new(15, 14, 15)},
})
u1.mapquartz_stairs = table.freeze({
    id = "mapquartz_stairs",
    name = "Quartz Stairs",
    texture = "quartz",
    hardness = 2,
    tool = "pickaxe",
    blast = 1200,
    solid = true,
    breakable = false,
    stair = true,
    sound = "stone",
})
u1.mapstonebrick_stairs = table.freeze({
    id = "mapstonebrick_stairs",
    name = "Stone Brick Stairs",
    texture = "stonebrick",
    hardness = 1.5,
    tool = "pickaxe",
    blast = 1200,
    solid = true,
    breakable = false,
    stair = true,
    sound = "stone",
})
local u186 = {}
u186.ALL = table.freeze(u1)
u186.TNT_FACES = table.freeze({top = "tnt_top", side = "tnt_side", bottom = "tnt_bottom"})

function u186.get(a1) -- Line: 495; upvalues: u1 (val); types: a1: string
    return u1[a1]
end

u186.FULL_BOX = table.freeze({min = Vector3.new(0, 0, 0), max = Vector3.new(16, 16, 16)})
u186.BED_BOX = table.freeze({min = Vector3.new(0, 0, 0), max = Vector3.new(16, 9, 16)})

function u186.stairBoxes(a1) -- Line: 508; types: a1: table
    local v1, v2, v3
    local u1 = {}

    local function key(a1, a2) -- Line: 510; types: a1: number, a2: number
        return (a1 + 1) * 3 + (a2 + 1)
    end

    for i, j in a1 do
        v3 = math.sign(j.X)
        v1 = math.sign(j.Y)
        v2 = (v3 + 1) * 3
        u1[v2 + (v1 + 1)] = true
    end

    local function has(a1, a2) -- Line: 516; upvalues: u1 (val); types: a1: number, a2: number
        return u1[(a1 + 1) * 3 + (a2 + 1)] == true
    end

    local function lo(a1) -- Line: 519; types: a1: number
        if a1 < 0 then
            return 0
        end

        return 8
    end

    local function quarters(a1) -- Line: 523; upvalues: u1 (val); types: a1: boolean
        local v1, v2, v3, v4, v5, v6, v7
        local v8 = {}
        local v9 = {-1, 1}
        local v10 = nil
        local v11 = nil
        local v12 = a1

        for i, j in v9, v10, v11 do
            v5 = if not v12 then
                u1[j + 1 + 0] == true and u1[j + 1 + 6] == true
            else
                u1[(j + 1) * 3 + 0] == true and u1[(j + 1) * 3 + 2] == true

            if not v5 then
                v6 = {-1, 1}
                v7 = nil
                v1 = nil

                for k, n in v6, v7, v1 do
                    v2 = if not v12 then j else n

                    if u1[((if not v12 then n else j) + 1) * 3 + (v2 + 1)] == true then
                        v3 = {}
                        v4 = if not (v2 < 0) then 8 else 0
                        v3.min = Vector3.new(if not (v5 < 0) then 8 else 0, 8, v4)
                        v4 = (if not (v2 < 0) then 8 else 0) + 8
                        v3.max = Vector3.new((if not (v5 < 0) then 8 else 0) + 8, 16, v4)

                        table.insert(v8, v3)
                    end
                end
            else
                if not v12 then
                    v1 = {min = Vector3.new(0, 8, if not (j < 0) then 8 else 0)}
                    v1.max = Vector3.new(16, 16, (if not (j < 0) then 8 else 0) + 8)
                else
                    v1 = {min = Vector3.new(if not (j < 0) then 8 else 0, 8, 0)}
                    v1.max = Vector3.new((if not (j < 0) then 8 else 0) + 8, 16, 16)
                end

                table.insert(v8, v1)
            end
        end

        return v8
    end

    local v4 = quarters(true)
    local v5 = quarters(false)
    local v6 = {{min = Vector3.new(0, 0, 0), max = Vector3.new(16, 8, 16)}}

    for k, n in if not (#v5 < #v4) then v4 else v5 do
        table.insert(v6, n)
    end

    return v6
end

function u186.box(a1) -- Line: 558; upvalues: u186 (val), u1 (val); types: a1: string
    if a1 == "bed" then
        return u186.BED_BOX
    end

    local v1 = u1[a1]

    if v1 and v1.box then
        return v1.box
    end

    return u186.FULL_BOX
end

u186.DYES = table.freeze({
    {name = "white", color = Color3.fromRGB(249, 255, 254)},
    {name = "orange", color = Color3.fromRGB(249, 128, 29)},
    {name = "magenta", color = Color3.fromRGB(199, 78, 189)},
    {name = "light_blue", color = Color3.fromRGB(58, 179, 218)},
    {name = "yellow", color = Color3.fromRGB(254, 216, 61)},
    {name = "lime", color = Color3.fromRGB(128, 199, 31)},
    {name = "pink", color = Color3.fromRGB(243, 139, 170)},
    {name = "gray", color = Color3.fromRGB(71, 79, 82)},
    {name = "light_gray", color = Color3.fromRGB(157, 157, 151)},
    {name = "cyan", color = Color3.fromRGB(22, 156, 156)},
    {name = "purple", color = Color3.fromRGB(137, 50, 184)},
    {name = "blue", color = Color3.fromRGB(60, 68, 170)},
    {name = "brown", color = Color3.fromRGB(131, 84, 50)},
    {name = "green", color = Color3.fromRGB(94, 124, 22)},
    {name = "red", color = Color3.fromRGB(176, 46, 38)},
    {name = "black", color = Color3.fromRGB(29, 29, 33)},
})

function u186.dye(a1) -- Line: 592; upvalues: u186 (val); types: a1: Vector2
    local color, v1
    local name = nil
    local v2 = 6400

    for i, j in u186.DYES do
        color = j.color
        v1 = ((a1.R - color.R) * 255) ^ 2 + ((a1.G - color.G) * 255) ^ 2
            + ((a1.B - color.B) * 255) ^ 2

        if v1 < v2 then
            name = j.name
            v2 = v1
        end
    end

    return name
end

u186.TOOL_SPEED = table.freeze({
    [0] = 1,
    2,
    4,
    6,
    8,
    7,
    9,
})
u186.SHEARS_SPEED = 5

function u186.breakTime(a1, a2, a3, a4, a5)
    -- Line: 618
    -- upvalues: u186 (val)
    -- types: a1: table, a2: string, a3: number, a4: number?, a5: number?
    if a1.hardness <= 0 then
        return 0.05
    end

    local SHEARS_SPEED = 1
    local v1 = false

    if a1.tool ~= "none" then
        v1 = a2 == a1.tool
    end

    if v1 then
        SHEARS_SPEED = if a2 ~= "shears" then u186.TOOL_SPEED[a3] or 1 else u186.SHEARS_SPEED
    end

    v1 = a1.hardness * (if a1.tool ~= "pickaxe" then 1.5 else if v1 then 1.5 else 5)
        / (SHEARS_SPEED * (1 + (a4 or 0)))

    return (math.max(0.05, v1 * (a5 or 1)))
end

return table.freeze(u186)