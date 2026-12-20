-- Script path: game:GetService("ReplicatedStorage").Shared.ShotTrails
-- Decompile time: 3.03 ms

local fromRGB = Color3.fromRGB
local u1 = {}
u1.shot_spark = {
    id = "shot_spark",
    name = "Spark Trail",
    description = "A scatter of sparks off the shaft.",
    shape = "spark",
    size = 0.3,
    rate = 28,
    glow = true,
    colors = {fromRGB(255, 236, 130), fromRGB(255, 255, 255), (fromRGB(190, 190, 200))},
}
u1.shot_ember = {
    id = "shot_ember",
    name = "Ember Trail",
    description = "Glowing embers.",
    shape = "cube",
    size = 0.34,
    rate = 34,
    glow = true,
    colors = {
        fromRGB(255, 96, 24),
        fromRGB(255, 170, 30),
        fromRGB(255, 226, 70),
        (fromRGB(214, 44, 20)),
    },
}
u1.shot_bubble = {
    id = "shot_bubble",
    name = "Bubble Trail",
    description = "Bubbles that swell and pop behind every shot.",
    shape = "ring",
    size = 0.4,
    rate = 22,
    colors = {fromRGB(150, 214, 255), fromRGB(210, 240, 255), (fromRGB(96, 170, 240))},
}
u1.shot_snow = {
    id = "shot_snow",
    name = "Snowfall",
    description = "Soft snow drifting off your shots.",
    shape = "cube",
    size = 0.28,
    rate = 30,
    colors = {fromRGB(255, 255, 255), fromRGB(214, 236, 250), (fromRGB(170, 214, 240))},
}
u1.shot_emerald = {
    id = "shot_emerald",
    name = "Emerald Dust",
    description = "A dusting of emerald shards.",
    shape = "spark",
    size = 0.34,
    rate = 30,
    colors = {fromRGB(40, 214, 110), fromRGB(20, 160, 80), (fromRGB(150, 250, 180))},
}
u1.shot_ender = {
    id = "shot_ender",
    name = "Ender Trail",
    description = "Purple motes from somewhere else.",
    shape = "cube",
    size = 0.32,
    rate = 32,
    glow = true,
    colors = {fromRGB(170, 60, 240), fromRGB(230, 110, 250), (fromRGB(70, 20, 120))},
}
u1.shot_rainbow = {
    id = "shot_rainbow",
    name = "Rainbow Trail",
    description = "Every colour, one block after another.",
    shape = "cube",
    size = 0.36,
    rate = 40,
    glow = true,
    colors = {
        fromRGB(255, 70, 70),
        fromRGB(255, 160, 40),
        fromRGB(255, 235, 60),
        fromRGB(90, 220, 80),
        fromRGB(60, 170, 255),
        (fromRGB(160, 90, 255)),
    },
}
u1.shot_gold = {
    id = "shot_gold",
    name = "Gold Rush",
    description = "Solid gold nuggets flung off every shot.",
    shape = "cube",
    size = 0.36,
    rate = 36,
    glow = true,
    colors = {fromRGB(255, 208, 40), fromRGB(255, 240, 140), (fromRGB(214, 150, 20))},
}

return table.freeze({
    ALL = table.freeze({
        "shot_spark",
        "shot_ember",
        "shot_bubble",
        "shot_snow",
        "shot_emerald",
        "shot_ender",
        "shot_rainbow",
        "shot_gold",
    }),
    KINDS = table.freeze({arrow = true, snowball = true, egg = true}),
    get = function(a1) -- Line: 131; upvalues: u1 (val); types: a1: string
        return u1[a1]
    end,
    has = function(a1) -- Line: 135; upvalues: u1 (val); types: a1: string
        return u1[a1] ~= nil
    end,
})