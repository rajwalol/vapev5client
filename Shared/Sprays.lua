-- Script path: game:GetService("ReplicatedStorage").Shared.Sprays
-- Decompile time: 5.64 ms

local fromRGB = Color3.fromRGB
local u1 = {}
u1.spray_gg = {
    id = "spray_gg",
    name = "GG",
    description = "Good game. Everyone starts with it.",
    canColor = fromRGB(52, 214, 160),
    accentColor = fromRGB(40, 150, 120),
    pixelRows = {
        "............",
        "............",
        "okkkkookkkko",
        "kyyyykkyyyyk",
        "kyykkkkyykkk",
        "kyykkkkyykkk",
        "kyykyykyykyy",
        "kyykkykyykky",
        "kyyyykkyyyyk",
        "okkkkookkkko",
        "............",
        "............",
    },
    palette = {o = fromRGB(120, 70, 10), k = fromRGB(60, 36, 8), y = fromRGB(255, 214, 40)},
}
u1.spray_heart = {
    id = "spray_heart",
    name = "Heart",
    description = "Spread the love, one wall at a time.",
    canColor = fromRGB(214, 52, 62),
    accentColor = fromRGB(140, 28, 40),
    pixelRows = {
        "............",
        "..kkk..kkk..",
        ".krrrkkrrrk.",
        "krwwrrrrrrrk",
        "krwrrrrrrrrk",
        "krrrrrrrrrrk",
        "krrrrrrrrrdk",
        ".krrrrrrrdk.",
        "..krrrrrdk..",
        "...krrrdk...",
        "....krdk....",
        ".....kk.....",
    },
    palette = {
        k = fromRGB(80, 12, 24),
        r = fromRGB(236, 50, 64),
        d = fromRGB(170, 26, 48),
        w = fromRGB(255, 190, 196),
    },
}
u1.spray_skull = {
    id = "spray_skull",
    name = "Skull",
    description = "Mark the spot where they fell.",
    canColor = fromRGB(58, 60, 70),
    accentColor = fromRGB(28, 28, 34),
    pixelRows = {
        "..kkkkkkkk..",
        ".kwwwwwwwwk.",
        "kwwwwwwwwwwk",
        "kwwwwwwwwwwk",
        "kwkkkwwkkkwk",
        "kwkkkwwkkkwk",
        "kwwwwkkwwwwk",
        ".kwwwkkwwwk.",
        "..kwwwwwwk..",
        "..kwkwwkwk..",
        "..kwkwwkwk..",
        "...kkkkkk...",
    },
    palette = {k = fromRGB(30, 30, 38), w = fromRGB(232, 232, 224)},
}
u1.spray_flame = {
    id = "spray_flame",
    name = "Flame",
    description = "This spot is on fire. So are you.",
    canColor = fromRGB(236, 120, 36),
    accentColor = fromRGB(150, 60, 20),
    pixelRows = {
        ".....r......",
        "....rr......",
        "....rrr..r..",
        "...rroor.r..",
        "..rrooorrr..",
        ".rroooooorr.",
        ".rooyyooorr.",
        "rrooyyyooorr",
        "rrooywyyoorr",
        "rrooywwyoorr",
        ".rrooyyoorr.",
        "..rrrrrrrr..",
    },
    palette = {
        r = fromRGB(214, 40, 28),
        o = fromRGB(255, 140, 24),
        y = fromRGB(255, 220, 60),
        w = fromRGB(255, 250, 200),
    },
}
u1.spray_crown = {
    id = "spray_crown",
    name = "Crown",
    description = "Royalty was here.",
    canColor = fromRGB(240, 190, 40),
    accentColor = fromRGB(160, 110, 20),
    pixelRows = {
        "............",
        "............",
        "k....kk....k",
        "yk..kyyk..ky",
        "yyk.kyyk.kyy",
        "yyykyyyykyyy",
        "yyyyyyyyyyyy",
        "yryyybbyyyry",
        "yyyyybbyyyyy",
        "dddddddddddd",
        "kkkkkkkkkkkk",
        "............",
    },
    palette = {
        k = fromRGB(110, 66, 8),
        y = fromRGB(255, 210, 44),
        d = fromRGB(210, 150, 20),
        r = fromRGB(230, 50, 60),
        b = fromRGB(60, 150, 250),
    },
}
u1.spray_sword = {
    id = "spray_sword",
    name = "Sword",
    description = "En garde.",
    canColor = fromRGB(50, 120, 230),
    accentColor = fromRGB(28, 70, 150),
    pixelRows = {
        ".........kkk",
        "........kcwk",
        ".......kcwck",
        "......kcwck.",
        ".....kcwck..",
        ".kk.kcwck...",
        ".kgkcwck....",
        "..kgkck.....",
        "..kbgk......",
        ".kbkkgk.....",
        "kbk..kk.....",
        "kk..........",
    },
    palette = {
        k = fromRGB(16, 40, 60),
        c = fromRGB(60, 210, 220),
        w = fromRGB(200, 250, 250),
        g = fromRGB(240, 190, 50),
        b = fromRGB(130, 84, 40),
    },
}
u1.spray_bolt = {
    id = "spray_bolt",
    name = "Bolt",
    description = "Struck by lightning. Twice.",
    canColor = fromRGB(140, 70, 220),
    accentColor = fromRGB(80, 36, 140),
    pixelRows = {
        "......kkkkk.",
        ".....kyyyk..",
        "....kyyyk...",
        "...kyyyk....",
        "..kyyykkkk..",
        ".kyyyyyyyk..",
        ".kkkkyyyk...",
        "....kyyk....",
        "...kyyk.....",
        "...kyk......",
        "..kyk.......",
        "..kk........",
    },
    palette = {k = fromRGB(70, 30, 110), y = fromRGB(255, 226, 60)},
}
u1.spray_cool = {
    id = "spray_cool",
    name = "Cool Face",
    description = "Deal with it.",
    canColor = fromRGB(250, 150, 30),
    accentColor = fromRGB(110, 40, 150),
    pixelRows = {
        "...kkkkkk...",
        "..kyyyyyyk..",
        ".kyyyyyyyyk.",
        "kyyyyyyyyyyk",
        "kkkkkkkkkkkk",
        "kykwkkykwkkk",
        "kyykkyyykkyk",
        "kyyyyyyyyyyk",
        "kyykyyyykyyk",
        ".kyykkkkyyk.",
        "..kyyyyyyk..",
        "...kkkkkk...",
    },
    palette = {k = fromRGB(40, 30, 20), y = fromRGB(255, 214, 50), w = fromRGB(240, 240, 250)},
}
u1.spray_gingerbread = {
    id = "spray_gingerbread",
    name = "Gingerbread GG",
    description = "A cookie with a sword. 25 Days of Christmas.",
    canColor = fromRGB(196, 40, 48),
    accentColor = fromRGB(36, 130, 70),
    pixelRows = {
        "..bbbbb...s.",
        ".bbbbbbb..s.",
        ".bbkbkbb..s.",
        ".bwbbbwb..s.",
        ".dbwwwbd.ggg",
        "...ddd....h.",
        "bwbbbbbbbwb.",
        "..bbrbb.....",
        "..bbbbb.....",
        "..dbrbd.....",
        ".bwb.bwb....",
        ".ddd.ddd....",
    },
    palette = {
        b = fromRGB(200, 128, 62),
        d = fromRGB(156, 92, 40),
        k = fromRGB(60, 32, 14),
        w = fromRGB(255, 250, 240),
        r = fromRGB(226, 48, 56),
        s = fromRGB(190, 228, 244),
        g = fromRGB(244, 192, 50),
        h = fromRGB(120, 76, 36),
    },
}

return table.freeze({
    ALL = table.freeze({
        "spray_gg",
        "spray_heart",
        "spray_skull",
        "spray_flame",
        "spray_crown",
        "spray_sword",
        "spray_bolt",
        "spray_cool",
        "spray_gingerbread",
    }),
    get = function(a1) -- Line: 263; upvalues: u1 (val); types: a1: string
        return u1[a1]
    end,
    has = function(a1) -- Line: 267; upvalues: u1 (val); types: a1: string
        return u1[a1] ~= nil
    end,
    pixels = function(a1) -- Line: 271; types: a1: table
        local v1, v2
        local v3 = {}
        local v4 = nil
        local v5 = nil

        for i, j in a1.pixelRows, v4, v5 do
            v2 = #j

            for k = 1, v2 do
                v1 = a1.palette[string.sub(j, k, k)]

                if v1 then
                    table.insert(
                        v3,
                        {x = k - 1, y = i - 1, color = v1}
                    )
                end
            end
        end

        return v3
    end,
})