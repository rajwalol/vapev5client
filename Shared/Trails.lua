-- Script path: game:GetService("ReplicatedStorage").Shared.Trails
-- Decompile time: 5.92 ms

local fromRGB = Color3.fromRGB
local v1 = {
    fromRGB(255, 70, 70),
    fromRGB(255, 160, 40),
    fromRGB(255, 235, 60),
    fromRGB(90, 220, 80),
    fromRGB(60, 170, 255),
    (fromRGB(160, 90, 255)),
}
local u58 = {
    trail_bubbles = {
        texture = "p_bubble",
        size = 0.68,
        rate = 6,
        lifetime = 1.2,
        speed = 1.2,
        spread = 35,
        rise = 2.5,
    },
    trail_snow = {
        texture = "p_snow",
        size = 0.6,
        rate = 7,
        lifetime = 1.4,
        speed = 1.5,
        spread = 60,
        rise = -2,
        spin = 90,
    },
    trail_hearts = {
        texture = "p_heart",
        size = 0.75,
        rate = 4,
        lifetime = 1.2,
        speed = 1.5,
        spread = 25,
        rise = 1.5,
    },
    trail_cherry = {
        texture = "p_cherry",
        size = 0.52,
        rate = 7,
        lifetime = 1.6,
        speed = 1.2,
        spread = 70,
        rise = -1.2,
        spin = 160,
    },
    trail_notes = {
        texture = "p_note",
        cycleEvery = 0.2,
        size = 0.75,
        rate = 4,
        lifetime = 1.2,
        speed = 1.8,
        spread = 25,
        rise = 1,
        cycle = {
            fromRGB(120, 230, 40),
            fromRGB(40, 200, 220),
            fromRGB(110, 80, 255),
            fromRGB(230, 60, 200),
            (fromRGB(255, 150, 30)),
        },
    },
}
u58.trail_happy = {
    texture = "p_glint",
    size = 0.6,
    rate = 6,
    lifetime = 1,
    speed = 1.2,
    spread = 50,
    rise = 0.5,
    glow = true,
    color = fromRGB(90, 230, 90),
}
u58.trail_angry = {
    texture = "p_angry",
    size = 0.75,
    rate = 3,
    lifetime = 1,
    speed = 1.5,
    spread = 30,
    rise = 0.5,
}
u58.trail_flames = {
    texture = "p_flame",
    size = 0.68,
    rate = 9,
    lifetime = 0.7,
    speed = 0.8,
    spread = 25,
    rise = 2,
    light = 0.6,
    glow = true,
}
u58.trail_crit = {
    texture = "p_crit",
    size = 0.6,
    rate = 8,
    lifetime = 0.8,
    speed = 2.5,
    spread = 60,
    rise = -1,
    spin = 120,
    color = fromRGB(255, 245, 200),
}
u58.trail_souls = {
    texture = "p_soul",
    size = 0.83,
    rate = 4,
    lifetime = 1.4,
    speed = 0.6,
    spread = 20,
    rise = 1.8,
    light = 0.3,
    glow = true,
}
u58.trail_enchant = {
    texture = "p_glyphs",
    flipbook = true,
    size = 0.6,
    rate = 8,
    lifetime = 1.2,
    speed = 1,
    spread = 70,
    rise = 1.2,
    light = 0.4,
    glow = true,
    color = fromRGB(200, 190, 255),
}
u58.trail_rainbow = {
    texture = "p_generic",
    cycleEvery = 0.12,
    size = 0.75,
    rate = 12,
    lifetime = 0.9,
    speed = 0.6,
    spread = 30,
    rise = 0.6,
    light = 0.5,
    glow = true,
    cycle = v1,
}
u58.trail_inferno_limited = {
    texture = "p_flame",
    size = 0.82,
    rate = 12,
    lifetime = 0.8,
    speed = 1,
    spread = 32,
    rise = 2.4,
    light = 0.8,
    glow = true,
    color = fromRGB(255, 196, 64),
}
u58.trail_eclipse_limited = {
    texture = "p_glyphs",
    flipbook = true,
    size = 0.78,
    rate = 12,
    lifetime = 1.1,
    speed = 1.2,
    spread = 65,
    rise = 1.6,
    light = 0.7,
    glow = true,
    color = fromRGB(168, 92, 255),
}
u58.trail_gold = {
    texture = "p_glitter",
    size = 0.68,
    rate = 10,
    lifetime = 1,
    speed = 1.4,
    spread = 60,
    rise = 0.8,
    spin = 90,
    light = 0.7,
    glow = true,
    color = fromRGB(255, 214, 70),
}
u58.trail_starlight = {
    texture = "p_spark",
    cycleEvery = 0.2,
    size = 0.62,
    rate = 9,
    lifetime = 1.1,
    speed = 1.1,
    spread = 55,
    rise = 1,
    spin = 120,
    light = 0.8,
    glow = true,
    cycle = {fromRGB(255, 255, 255), fromRGB(170, 220, 255), (fromRGB(200, 170, 255))},
}
u58.trail_ranked_aura = {
    texture = "p_glint",
    cycleEvery = 0.16,
    size = 0.72,
    rate = 11,
    lifetime = 1.1,
    speed = 1.2,
    spread = 45,
    rise = 1.3,
    spin = 140,
    light = 0.85,
    glow = true,
    cycle = {fromRGB(70, 196, 255), fromRGB(255, 210, 60), (fromRGB(120, 240, 255))},
}
u58.trail_grandmaster_flame = {
    texture = "p_flame",
    cycleEvery = 0.14,
    size = 0.8,
    rate = 13,
    lifetime = 0.95,
    speed = 1.1,
    spread = 35,
    rise = 2,
    spin = 90,
    light = 0.9,
    glow = true,
    cycle = {fromRGB(255, 72, 118), fromRGB(198, 98, 255), (fromRGB(255, 206, 64))},
}

for i, j in u58 do
    table.freeze(j)
end

return table.freeze({
    get = function(a1) -- Line: 264; upvalues: u58 (val); types: a1: string?
        if a1 then
            return u58[a1]
        end

        return nil
    end,
    has = function(a1) -- Line: 268; upvalues: u58 (val); types: a1: string?
        local v1 = false

        if a1 ~= nil then
            v1 = u58[a1] ~= nil
        end

        return v1
    end,
})