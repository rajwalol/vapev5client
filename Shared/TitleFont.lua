-- Script path: game:GetService("ReplicatedStorage").Shared.TitleFont
-- Decompile time: 137.08 ms

local HEIGHT_2, v1, v2, v3, v4, v5
local u916 = {HEIGHT = 10, SLANT = 2, SPACE = 4, SPACING = 1}
local v6 = {
    A = {
        "..#####..",
        ".#######.",
        "###...###",
        "###...###",
        "#########",
        "#########",
        "###...###",
        "###...###",
        "###...###",
        "###...###",
    },
    B = {
        "#######..",
        "########.",
        "###..###.",
        "###..###.",
        "#######..",
        "########.",
        "###...###",
        "###...###",
        "#########",
        "########.",
    },
    C = {
        ".########",
        "#########",
        "###......",
        "###......",
        "###......",
        "###......",
        "###......",
        "###......",
        "#########",
        ".########",
    },
    D = {
        "######...",
        "########.",
        "###..####",
        "###...###",
        "###...###",
        "###...###",
        "###...###",
        "###..####",
        "########.",
        "######...",
    },
    E = {
        "#########",
        "#########",
        "###......",
        "###......",
        "#######..",
        "#######..",
        "###......",
        "###......",
        "#########",
        "#########",
    },
    F = {
        "#########",
        "#########",
        "###......",
        "###......",
        "#######..",
        "#######..",
        "###......",
        "###......",
        "###......",
        "###......",
    },
    G = {
        ".########",
        "#########",
        "###......",
        "###......",
        "###..####",
        "###..####",
        "###...###",
        "###...###",
        "#########",
        ".########",
    },
    H = {
        "###...###",
        "###...###",
        "###...###",
        "###...###",
        "#########",
        "#########",
        "###...###",
        "###...###",
        "###...###",
        "###...###",
    },
    I = {
        "#######",
        "#######",
        "..###..",
        "..###..",
        "..###..",
        "..###..",
        "..###..",
        "..###..",
        "#######",
        "#######",
    },
    J = {
        "...######",
        "...######",
        "......###",
        "......###",
        "......###",
        "......###",
        "###...###",
        "###...###",
        "#########",
        ".#######.",
    },
    K = {
        "###...###",
        "###...###",
        "###..###.",
        "###..###.",
        "#######..",
        "#######..",
        "###..###.",
        "###..###.",
        "###...###",
        "###...###",
    },
    L = {
        "###......",
        "###......",
        "###......",
        "###......",
        "###......",
        "###......",
        "###......",
        "###......",
        "#########",
        "#########",
    },
    M = {
        "##########.",
        "###########",
        "###.###.###",
        "###.###.###",
        "###.###.###",
        "###.###.###",
        "###.###.###",
        "###.###.###",
        "###.###.###",
        "###.###.###",
    },
    N = {
        "###...###",
        "####..###",
        "#####.###",
        "#########",
        "#########",
        "###.#####",
        "###..####",
        "###...###",
        "###...###",
        "###...###",
    },
    O = {
        "..#####..",
        ".#######.",
        "###...###",
        "###...###",
        "###...###",
        "###...###",
        "###...###",
        "###...###",
        ".#######.",
        "..#####..",
    },
    P = {
        "########.",
        "#########",
        "###...###",
        "###...###",
        "#########",
        "########.",
        "###......",
        "###......",
        "###......",
        "###......",
    },
    Q = {
        ".#######..",
        "#########.",
        "###...###.",
        "###...###.",
        "###...###.",
        "###...###.",
        "###..####.",
        "###..####.",
        "##########",
        ".#########",
    },
    R = {
        "########.",
        "#########",
        "###...###",
        "###...###",
        "########.",
        "#######..",
        "###..###.",
        "###..###.",
        "###...###",
        "###...###",
    },
    S = {
        ".########",
        "#########",
        "###......",
        "###......",
        "########.",
        ".########",
        "......###",
        "......###",
        "#########",
        "########.",
    },
    T = {
        "#########",
        "#########",
        "...###...",
        "...###...",
        "...###...",
        "...###...",
        "...###...",
        "...###...",
        "...###...",
        "...###...",
    },
    U = {
        "###...###",
        "###...###",
        "###...###",
        "###...###",
        "###...###",
        "###...###",
        "###...###",
        "###...###",
        "#########",
        ".#######.",
    },
    V = {
        "###...###",
        "###...###",
        "###...###",
        "###...###",
        "###...###",
        "###...###",
        ".###.###.",
        ".###.###.",
        "..#####..",
        "..#####..",
    },
    W = {
        "###.....###",
        "###.....###",
        "###.###.###",
        "###.###.###",
        "###.###.###",
        "###.###.###",
        "###.###.###",
        "###.###.###",
        "###########",
        ".##########",
    },
    X = {
        "###...###",
        "###...###",
        ".###.###.",
        ".###.###.",
        "..#####..",
        "..#####..",
        ".###.###.",
        ".###.###.",
        "###...###",
        "###...###",
    },
    Y = {
        "###...###",
        "###...###",
        "###...###",
        "###...###",
        "#########",
        ".#######.",
        "...###...",
        "...###...",
        "...###...",
        "...###...",
    },
    Z = {
        "#########",
        "#########",
        ".....####",
        ".....####",
        "...####..",
        "...####..",
        ".####....",
        ".####....",
        "#########",
        "#########",
    },
    ["0"] = {
        "#########",
        "#########",
        "###...###",
        "###..####",
        "###.#.###",
        "###.#.###",
        "####..###",
        "###...###",
        "#########",
        "#########",
    },
    ["1"] = {
        ".####..",
        "#####..",
        "..###..",
        "..###..",
        "..###..",
        "..###..",
        "..###..",
        "..###..",
        "#######",
        "#######",
    },
    ["2"] = {
        "########.",
        "#########",
        "......###",
        "......###",
        ".########",
        "########.",
        "###......",
        "###......",
        "#########",
        "#########",
    },
    ["3"] = {
        "########.",
        "#########",
        "......###",
        "......###",
        "..#######",
        "..#######",
        "......###",
        "......###",
        "#########",
        "########.",
    },
    ["4"] = {
        "###...###",
        "###...###",
        "###...###",
        "###...###",
        "#########",
        "#########",
        "......###",
        "......###",
        "......###",
        "......###",
    },
    ["5"] = {
        "#########",
        "#########",
        "###......",
        "###......",
        "########.",
        "#########",
        "......###",
        "......###",
        "#########",
        "########.",
    },
    ["6"] = {
        ".########",
        "#########",
        "###......",
        "###......",
        "########.",
        "#########",
        "###...###",
        "###...###",
        "#########",
        ".#######.",
    },
    ["7"] = {
        "#########",
        "#########",
        "......###",
        "......###",
        ".....###.",
        ".....###.",
        "....###..",
        "....###..",
        "....###..",
        "....###..",
    },
    ["8"] = {
        ".#######.",
        "#########",
        "###...###",
        "###...###",
        ".#######.",
        "#########",
        "###...###",
        "###...###",
        "#########",
        ".#######.",
    },
    ["9"] = {
        ".#######.",
        "#########",
        "###...###",
        "###...###",
        "#########",
        ".########",
        "......###",
        "......###",
        "#########",
        "########.",
    },
    ["!"] = {"###", "###", "###", "###", "###", "###", "...", "...", "###", "###"},
    ["?"] = {
        "########.",
        "#########",
        "......###",
        "......###",
        "..#######",
        "..######.",
        "..###....",
        ".........",
        "..###....",
        "..###....",
    },
    ["."] = {"...", "...", "...", "...", "...", "...", "...", "...", "###", "###"},
    [","] = {"...", "...", "...", "...", "...", "...", "...", ".##", "###", "##."},
    [":"] = {"...", "...", "###", "###", "...", "...", "###", "###", "...", "..."},
    ["'"] = {"###", "###", "##.", "...", "...", "...", "...", "...", "...", "..."},
    ["-"] = {"......", "......", "......", "......", "######", "######", "......", "......", "......", "......"},
    ["+"] = {
        ".......",
        ".......",
        "..###..",
        "..###..",
        "#######",
        "#######",
        "..###..",
        "..###..",
        ".......",
        ".......",
    },
    ["/"] = {
        "....###",
        "....###",
        "...###.",
        "...###.",
        "..###..",
        "..###..",
        ".###...",
        ".###...",
        "###....",
        "###....",
    },
    ["#"] = {
        "..##..##..",
        "..##..##..",
        "##########",
        "##########",
        "..##..##..",
        "..##..##..",
        "##########",
        "##########",
        "..##..##..",
        "..##..##..",
    },
    ["%"] = {
        "###....##",
        "###...###",
        "###..###.",
        ".....###.",
        "....###..",
        "...###...",
        "..###....",
        ".###..###",
        "###...###",
        "##....###",
    },
}
u916.GLYPHS = v6
local u919 = {}
local v7 = nil
local v8 = nil

for i, j in v6, v7, v8 do
    v4 = #j[1]
    v5 = {}
    v1 = nil
    v2 = nil

    for k, n in j, v1, v2 do
        v3 = false

        if #n == v4 then
            v3 = #j == u916.HEIGHT
        end

        HEIGHT_2 = u916.HEIGHT
        assert(v3, (("TitleFont: glyph %* isn't %* rows of %*"):format(i, HEIGHT_2, v4)))

        for m = 1, v4 do
            if string.sub(n, m, m) == "#" then
                v5[(k - 1) * v4 + (m - 1)] = true
            end
        end
    end

    u919[i] = {w = v4, on = v5}
end

local function glyphOf(a1) -- Line: 669; upvalues: u919 (val); types: a1: string
    return u919[string.upper(a1)]
end

function u916.supports(a1) -- Line: 674; upvalues: u919 (val); types: a1: string
    local v1

    for i, j in utf8.codes(a1) do
        v1 = utf8.char(j)

        if v1 ~= " " and not u919[string.upper(v1)] then
            return false
        end
    end

    return true
end

local HEIGHT = u916.HEIGHT

local function stops(a1) -- Line: 688; types: a1: table
    local v1 = {}

    for i, j in a1 do
        table.insert(
            v1,
            {at = j[1], color = j[2]}
        )
    end

    return v1
end

u916.PRESETS = {
    gold = {
        shadowAlpha = 0.55,
        face = stops({{0, {255, 246, 140}}, {3, {255, 222, 52}}, {7, {255, 186, 24}}, {HEIGHT, {247, 146, 14}}}),
        band = {from = 0, to = 1, color = {255, 252, 205}},
        extrudeTop = {236, 116, 18},
        extrudeBottom = {206, 78, 10},
        outline = {76, 22, 10},
        shadow = {36, 8, 4},
    },
    silver = {
        shadowAlpha = 0.5,
        face = stops({{0, {252, 253, 255}}, {4, {226, 232, 242}}, {HEIGHT, {178, 190, 212}}}),
        band = {from = 0, to = 1, color = {255, 255, 255}},
        extrudeTop = {86, 112, 206},
        extrudeBottom = {52, 70, 164},
        outline = {16, 22, 52},
        shadow = {6, 8, 24},
    },
    red = {
        shadowAlpha = 0.55,
        face = stops({{0, {255, 180, 160}}, {3, {255, 108, 92}}, {HEIGHT, {222, 34, 38}}}),
        band = {from = 0, to = 1, color = {255, 214, 200}},
        extrudeTop = {160, 18, 34},
        extrudeBottom = {122, 8, 28},
        outline = {48, 4, 10},
        shadow = {22, 0, 4},
    },
    green = {
        shadowAlpha = 0.55,
        face = stops({{0, {226, 255, 160}}, {3, {156, 246, 80}}, {HEIGHT, {62, 196, 40}}}),
        band = {from = 0, to = 1, color = {244, 255, 214}},
        extrudeTop = {30, 140, 48},
        extrudeBottom = {18, 104, 42},
        outline = {10, 40, 14},
        shadow = {4, 18, 6},
    },
    purple = {
        shadowAlpha = 0.55,
        face = stops({{0, {250, 206, 255}}, {3, {230, 140, 255}}, {HEIGHT, {170, 70, 236}}}),
        band = {from = 0, to = 1, color = {255, 232, 255}},
        extrudeTop = {110, 36, 178},
        extrudeBottom = {80, 22, 142},
        outline = {34, 8, 56},
        shadow = {14, 2, 26},
    },
    aqua = {
        shadowAlpha = 0.5,
        face = stops({{0, {214, 255, 255}}, {3, {120, 240, 255}}, {HEIGHT, {40, 192, 232}}}),
        band = {from = 0, to = 1, color = {236, 255, 255}},
        extrudeTop = {20, 120, 186},
        extrudeBottom = {12, 84, 150},
        outline = {4, 34, 60},
        shadow = {0, 14, 28},
    },
}

local function lerp(a1, a2, a3) -- Line: 781; types: a1: table, a2: table, a3: number
    return {
        math.floor(a1[1] + (a2[1] - a1[1]) * a3 + 0.5),
        math.floor(a1[2] + (a2[2] - a1[2]) * a3 + 0.5),
        (math.floor(a1[3] + (a2[3] - a1[3]) * a3 + 0.5)),
    }
end

local function gradientAt(a1, a2) -- Line: 790; upvalues: lerp (val); types: a1: table, a2: number
    local v1, v2
    local face = a1.face

    if a2 <= face[1].at then
        return face[1].color
    end

    local v3 = #face

    for i = 2, v3 do
        v1 = face[i - 1]
        v2 = face[i]

        if a2 <= v2.at then
            return (lerp(v1.color, v2.color, (a2 - v1.at) / math.max(v2.at - v1.at, 1e-06)))
        end
    end

    return face[#face].color
end

function u916.faceAt(a1, a2, a3)
    -- Line: 805
    -- upvalues: gradientAt (val)
    -- types: a1: table, a2: number, a3: boolean?
    local band = a1.band

    if band and a3 ~= false and band.from <= a2 and a2 < band.to then
        return band.color
    end

    return (gradientAt(a1, a2))
end

function u916.extrudeAt(a1, a2) -- Line: 814; upvalues: lerp (val), HEIGHT (val); types: a1: table, a2: number
    return (lerp(a1.extrudeTop, a1.extrudeBottom, (math.clamp(a2 / (HEIGHT - 1), 0, 1))))
end

function u916.keypoints(a1, a2, a3, a4, a5)
    -- Line: 821
    -- upvalues: u916 (val)
    -- types: a1: table, a2: number, a3: number, a4: number?, a5: boolean?
    local u8 = math.max(a3 - a2, 1e-06)
    local v1 = if not a4 then a3 else math.clamp(a4, a2, a3)
    local u15 = {}

    local function add(a1, a2_2)
        -- Line: 826
        -- upvalues: a2 (val), u8 (val), u15 (val)
        -- types: a1: number, a2_2: table
        local v1 = math.clamp((a1 - a2) / u8, 0, 1)
        local v2 = u15[#u15]

        if v2 and v1 <= v2[1] then
            v1 = math.min(1, v2[1] + 0.001)
        end

        table.insert(
            u15,
            {v1, a2_2}
        )
    end

    local v2 = {a2}

    for i, j in a1.face do
        if a2 < j.at and j.at < v1 then
            table.insert(v2, j.at)
        end
    end

    local band = if a5 == false then nil else a1.band
    table.sort(v2)

    local v3 = {}

    if band then
        for k, n in {band.from, band.to} do
            if a2 < n and n < v1 then
                table.insert(v3, n)
            end
        end
    end

    local v4 = {}

    for m, i5 in v2 do
        table.insert(
            v4,
            {i5, false}
        )
    end

    for i6, i7 in v3 do
        table.insert(
            v4,
            {i7, true}
        )
    end

    table.sort(
        v4,
        function(a1, a2) -- Line: 858
            return a1[1] < a2[1]
        end
    )

    for i8, i9 in v4 do
        v3 = i9[1]

        if i9[2] then
            add(v3 - u8 * 0.002, u916.faceAt(a1, v3 - 0.0001, a5))
        end

        add(v3, u916.faceAt(a1, v3, a5))
    end

    if not a4 or not (a4 < a3) then
        add(a3, u916.faceAt(a1, a3 - 0.0001, a5))
    else
        v4 = math.floor(a4 + 0.5) - 1
        add(v1 - u8 * 0.002, u916.faceAt(a1, v1 - 0.0001, a5))

        v2 = u916.extrudeAt(a1, v4)
        add(v1, v2)
        add(a3, v2)
    end

    u15[1][1] = 0
    local v5 = u15[#u15]
    v5[1] = 1

    return u15
end

u916.STEPS = {[0] = {}, {4}, {3, 6}, {2, 4, 6}}

local function shiftOf(a1, a2) -- Line: 899; upvalues: u916 (val); types: a1: number, a2: number
    local v1 = 0

    for i, j in u916.STEPS[a2] or u916.STEPS[0] do
        if a1 < j then
            v1 = v1 + 1
        end
    end

    return v1
end

local function cover(a1, a2, a3, a4, a5, a6)
    -- Line: 912
    -- types: a1: table, a2: table, a3: number, a4: number, a5: boolean, a6: number
    local v1, v2, v3, v4
    local v5 = a3 * a4
    local u10 = table.create(v5, false)

    local function idx(a1, a2) -- Line: 922; upvalues: a3 (val); types: a1: number, a2: number
        return a2 * a3 + a1 + 1
    end

    local function free(a1, a2_2)
        -- Line: 925
        -- upvalues: a3 (val), a2 (val), a5 (val), u10 (val)
        -- types: a1: number, a2_2: number
        local v1 = a2_2 * a3 + a1 + 1
        return a2[v1] and (a5 or not u10[v1])
    end

    local u14 = false

    if a1 == a2 then
        u14 = not a5
    end

    local u16 = a3 + 1
    local u23 = if not u14 then table.create(u16 * a4, 0) else {}

    local function recount(a1_2, a2)
        -- Line: 934
        -- upvalues: u16 (val), a3 (val), a1 (val), u10 (val), u23 (val)
        -- types: a1_2: number, a2: number
        local v1, v2, v3, v4

        for i = a1_2, a2 do
            v2 = 0
            v3 = i * u16 + 1
            v4 = a3 - 1

            for j = 0, v4 do
                v1 = i * a3 + j + 1

                if a1[v1] and not u10[v1] then
                    v2 = v2 + 1
                end

                u23[v3 + j + 1] = v2
            end
        end
    end

    local function gain(a1, a2, a3, a4)
        -- Line: 947
        -- upvalues: u14 (val), u16 (val), u23 (val)
        -- types: a1: number, a2: number, a3: number, a4: number
        local v1

        if u14 then
            return (a3 - a1 + 1) * (a4 - a2 + 1)
        end

        local v2 = 0

        for i = a2, a4 do
            v1 = i * u16 + 1
            v2 = v2 + (u23[v1 + a3 + 1] - u23[v1 + a1])
        end

        return v2
    end

    if not u14 then
        recount(0, a4 - 1)
    end

    local u45 = table.create(v5, 0)
    local u49 = table.create(v5, 0)

    local function reRun(a1, a2_2)
        -- Line: 965
        -- upvalues: a3 (val), a2 (val), a5 (val), u10 (val), u45 (val), u49 (val)
        -- types: a1: number, a2_2: number
        local v1, v2, v3, v4, v5, v6

        for i = a1, a2_2 do
            v2 = 0

            while v2 < a3 do
                v5 = i * a3 + v2 + 1
                v3 = a2[v5] and (a5 or not u10[v5])

                if v3 then
                    v3 = v2

                    while v2 + 1 < a3 do
                        v5 = v2 + 1
                        v6 = i * a3 + v5 + 1
                        v4 = a2[v6] and (a5 or not u10[v6])

                        if not v4 then
                            break
                        end

                        v2 = v2 + 1
                    end

                    for j = v3, v2 do
                        v1 = i * a3 + j + 1
                        u45[v1] = v3
                        u49[v1] = v2
                    end
                end

                v2 = v2 + 1
            end
        end
    end

    reRun(0, a4 - 1)

    local u67 = table.create(a4, 0)
    local u71 = table.create(a4, 0)
    local u238 = {}

    local function visit(a1_2, a2_2)
        -- Line: 987
        -- upvalues: a3 (val), a1 (val), u10 (val), a2 (val), a5 (val), a4 (val), u67 (val), u71 (val), u45 (val)
        -- upvalues: u49 (val), gain (val), u14 (val), recount (val), reRun (val), u238 (val)
        -- types: a1_2: number, a2_2: number
        local v1 = a2_2 * a3 + a1_2 + 1

        if a1[v1] and not u10[v1] then
            local v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12
            local v13 = a2_2
            local v14 = a2_2
            local v15, v16 = a1_2, a2_2

            while v13 > 0 do
                v1 = (v13 - 1) * a3 + v15 + 1
                v10 = a2[v1] and (a5 or not u10[v1])

                if not v10 then
                    break
                end

                v13 = v13 - 1
            end

            while v14 < a4 - 1 do
                v11 = (v14 + 1) * a3 + v15 + 1
                v10 = a2[v11] and (a5 or not u10[v11])

                if not v10 then
                    break
                end

                v14 = v14 + 1
            end

            for i = v13, v14 do
                v12 = i * a3 + v15 + 1
                v2 = i + 1
                v3 = i + 1
                v4 = u45[v12]
                v5 = u49[v12]
                u67[v2] = v4
                u71[v3] = v5
            end

            v10 = v15
            local v17 = v16
            v11 = v15
            v12 = v16
            local v18 = -1
            v2 = 0
            local v19 = u67[v16 + 1]
            v3 = u71[v16 + 1]

            for j = v16, v13, -1 do
                v19 = math.max(v19, u67[j + 1])
                v3 = math.min(v3, u71[j + 1])
                v6 = v19
                v7 = v3

                for k = v16, v14 do
                    v6 = math.max(v6, u67[k + 1])
                    v7 = math.min(v7, u71[k + 1])
                    v8 = gain(v6, j, v7, k)
                    v9 = (v7 - v6 + 1) * (k - j + 1)

                    if v18 < v8 or v8 == v18 and v2 < v9 then
                        v10 = v6
                        v17 = j
                        v11 = v7
                        v12 = k
                        v18 = v8
                        v2 = v9
                    end
                end
            end

            for n = v17, v12 do
                for m = v10, v11 do
                    u10[n * a3 + m + 1] = true
                end
            end

            if not u14 then
                recount(v17, v12)
            end

            if not a5 then
                reRun(v17, v12)
            end

            table.insert(
                u238,
                {
                    growR = false,
                    growB = false,
                    extrude = false,
                    x = v10,
                    y = v17,
                    w = v11 - v10 + 1,
                    h = v12 - v17 + 1,
                }
            )
        end
    end

    local v6 = a6 >= 3
    local v7 = true

    if a6 ~= 2 then
        v7 = a6 == 4
    end

    local v8 = if not v7 then a4 else a3
    local v9 = if not v7 then a3 else a4
    local v10 = v8 - 1

    for i = 0, v10 do
        v1 = v9 - 1

        for j = 0, v1 do
            v2 = if not v7 then j else i
            v3 = if not v7 then i else j
            v4 = if not v6 then v3 else a4 - 1 - v3

            visit(if not v6 then v2 else a3 - 1 - v2, v4)
        end
    end

    return u238
end

local function bestCover(a1, a2, a3, a4, a5, a6, a7)
    -- Line: 1051
    -- upvalues: cover (val)
    -- types: a1: table, a2: table, a3: number, a4: number, a5: function?, a6: table?, a7: number?
    local v1, v2, v3
    local v4 = nil
    local v5 = (1 / 0)
    local v6 = nil
    local v7 = nil
    local v8, v9, v10, v11, v12, v13 = a7, a1, a2, a3, a4, a5

    for i, j in a6 or {true, false}, v6, v7 do
        v1 = v8 or 4

        for k = 1, v1 do
            v2 = cover(v9, v10, v11, v12, j, k)
            v3 = if not v13 then #v2 else v13(v2)

            if v3 < v5 then
                v4 = v2
                v5 = v3
            end
        end
    end

    return v4
end

local function markEdges(a1, a2, a3, a4, a5)
    -- Line: 1078
    -- types: a1: table, a2: table, a3: table?, a4: number, a5: number
    local h, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, x, y
    local v12 = nil
    local v13 = nil

    for i, j in a1, v12, v13 do
        h = j.h
        v2 = h + (if not j.extrude then 0 else 1)
        v3 = j.x + j.w
        v4 = v3 < v10

        if v4 then
            y = j.y
            v5 = j.y + v2 - 1

            for k = y, v5 do
                v7 = k * v10 + v3 + 1
                v8 = if not v9 then
                    v1[v7]
                else
                    if not j.extrude then
                        v1[v7]
                    else
                        if k ~= j.y + j.h then v1[v7] else v9[v7]

                if not v8 then
                    v4 = false
                    break
                end
            end
        end

        v5 = j.y + v2
        v2 = not j.extrude and v5 < v11

        if v2 then
            x = j.x
            v6 = v3 - 1

            for n = x, v6 do
                if not v1[v5 * v10 + n + 1] then
                    v2 = false
                    break
                end
            end
        end

        j.growR = v4
        j.growB = v2
    end
end

local u826 = {}

local function sheared(a1, a2, a3, a4)
    -- Line: 1116
    -- upvalues: u826 (val), u916 (val), HEIGHT (val)
    -- types: a1: string, a2: table, a3: number, a4: number
    local v1, v2, v3, v4, v5, v6, v7
    local v8 = ("%*|%*|%*"):format(a3, a4, a1)
    local v9 = u826[v8]

    if v9 then
        return v9
    end

    local w = a2.w
    local v10 = 0

    for i, j in u916.STEPS[a3] or u916.STEPS[0] do
        if j > 0 then
            v10 = v10 + 1
        end
    end

    v9 = w + v10
    local v11 = table.create(v9 * HEIGHT, false)
    v10 = table.create(v9 * HEIGHT, false)
    local v12 = HEIGHT - 1
    local v13 = a3

    for k = 0, v12 do
        v2 = 0

        for n, m in u916.STEPS[v13] or u916.STEPS[0] do
            if k < m then
                v2 = v2 + 1
            end
        end

        v3 = v1.w - 1

        for i5 = 0, v3 do
            if v1.on[k * v1.w + i5] then
                v11[k * v9 + i5 + v2 + 1] = true
            end
        end
    end

    v12 = u916.STEPS[v13] or u916.STEPS[0]
    local v14 = nil
    local v15 = nil

    for i6, i7 in v12, v14, v15 do
        v6 = i6 - 1

        if bit32.btest(v7, (bit32.lshift(1, v6))) then
            v4 = i7 - 1

            for i8 = v9 - 1, 0, -1 do
                v6 = v4 * v9 + i8 + 1

                if v11[v6] then
                    v11[v6] = false
                    v10[v6] = true
                    break
                end

                if v4 > 0 and v11[v6 - v9] then
                    v11[v6] = false
                    v10[v6] = true
                    break
                end
            end
        end
    end

    v12 = {}
    v14 = {}

    for i9 = 0, HEIGHT do
        v4 = v9 - 1

        for i10 = 0, v4 do
            if not (i9 < HEIGHT) then
                v5 = false

                if i9 == HEIGHT then
                    v5 = v11[(i9 - 1) * v9 + i10 + 1]
                end
            else
                v5 = v11[i9 * v9 + i10 + 1]

                if not v5 then
                    if i9 <= 0 or not v11[(i9 - 1) * v9 + i10 + 1] then
                        v5 = false

                        if i9 == HEIGHT then
                            v5 = v11[(i9 - 1) * v9 + i10 + 1]
                        end
                    else
                        v5 = not v10[i9 * v9 + i10 + 1]

                        if not v5 then
                            v5 = false

                            if i9 == HEIGHT then
                                v5 = v11[(i9 - 1) * v9 + i10 + 1]
                            end
                        end
                    end
                end
            end

            if v5 then
                v14[i9] = v14[i9] or i10
                v12[i9] = i10
            end
        end
    end

    v15 = {
        cols = v9,
        face = v11,
        cut = v10,
        right = v12,
        left = v14,
    }
    u826[v8] = v15

    return v15
end

local function lastRun(a1, a2) -- Line: 1168; types: a1: table, a2: number
    local v1 = a1.cols - 1

    while v1 >= 0 do
        if a1.face[a2 * a1.cols + v1 + 1] then
            break
        end

        v1 = v1 - 1
    end

    local v2 = 0

    while v1 >= 0 do
        if not a1.face[a2 * a1.cols + v1 + 1] then
            break
        end

        v2 = v2 + 1
        v1 = v1 - 1
    end

    return v2
end

local function apart(a1, a2, a3, a4)
    -- Line: 1183
    -- upvalues: HEIGHT (val)
    -- types: a1: table, a2: table, a3: number, a4: number
    local v1, v2
    local v3, v4, v5, v6 = a1, a4, a2, a3

    for i = 0, HEIGHT do
        v2 = v3.right[i]

        if v2 then
            for j = (math.max(i - v4, 0)), (math.min(i + v4, HEIGHT)) do
                v1 = v5.left[j]

                if v1 and v1 + v6 - v2 <= v4 then
                    return false
                end
            end
        end
    end

    return true
end

local u830 = {}

local function kern(a1, a2, a3, a4, a5, a6)
    -- Line: 1206
    -- upvalues: u830 (val), u916 (val), sheared (val), apart (val), lastRun (val)
    -- types: a1: string, a2: table, a3: string, a4: table, a5: number, a6: number
    local v1, v2, v3, v4, v5, v6, v7, v8, v9
    local v10 = ("%*|%*|%*%*"):format(a5, a6, a1, a3)
    local v11 = u830[v10]

    if v11 then
        return v11.d, v11.notch
    end

    v11 = u916.STEPS[a5] or u916.STEPS[0]
    local v12 = sheared(a1, a2, a5, 0)
    local v13 = sheared(a3, a4, a5, 0)
    local v14 = nil
    local w = a2.w
    local w_2 = a2.w
    local v15 = 0
    local v16 = u916.STEPS[a5] or u916.STEPS[0]
    local v17 = nil
    local v18 = nil

    for i, j in v16, v17, v18 do
        if j > 0 then
            v15 = v15 + 1
        end
    end

    local v19 = w_2 + v15 + a6 + 1
    local v20, v21, v22, v23 = a6, a1, a2, a5

    for k = w, v19 do
        if apart(v12, v13, k, v20) then
            v14 = {notch = 0, d = k}
            break
        end

        v1 = nil
        v2 = (1 / 0)
        v3 = bit32.lshift(1, #v11) - 1

        for n = 1, v3 do
            v17 = 0
            v18 = true
            v4 = nil
            v5 = nil

            for m, i5 in v11, v4, v5 do
                v8 = bit32.lshift(1, m - 1)

                if bit32.btest(n, v8) then
                    v17 = v17 + 1
                    v6 = i5 - 1
                    v7 = v12.right[v6]
                    v8 = v13.left[v6]
                    v9 = v13.left[v6 - 1]

                    if not v7 then
                        v18 = false
                    elseif not v12.face[v6 * v12.cols + v7 + 1] then
                        if not v8 then
                            if v9 and v9 + k - v7 <= v20 then
                                v18 = false
                            end
                        elseif v8 + k - v7 <= v20 or v9 and v9 + k - v7 <= v20 then
                            v18 = false
                        end
                    elseif (lastRun(v12, v6)) < 3 then
                        v18 = false
                    elseif not v8 then
                        if v9 and v9 + k - v7 <= v20 then
                            v18 = false
                        end
                    elseif v8 + k - v7 <= v20 or v9 and v9 + k - v7 <= v20 then
                        v18 = false
                    end
                end
            end

            if v18 and v17 < v2 and apart(sheared(v21, v22, v23, n), v13, k, v20) then
                v1 = n
                v2 = v17
            end
        end

        if v1 then
            v14 = {d = k, notch = v1}
            break
        end
    end

    v13 = v14

    if not v13 then
        v13 = {notch = 0}
        local w_3 = v22.w
        v2 = 0

        for i6, i7 in u916.STEPS[v23] or u916.STEPS[0] do
            if i7 > 0 then
                v2 = v2 + 1
            end
        end

        v13.d = w_3 + v2 + v20 + 1
    end

    u830[v10] = v13

    return v13.d, v13.notch
end

function u916.kerning(a1, a2, a3, a4)
    -- Line: 1261
    -- upvalues: u916 (val), u919 (val), kern (val)
    -- types: a1: string, a2: string, a3: number?, a4: number?
    local SLANT = a3 or u916.SLANT
    local SPACING = a4 or u916.SPACING
    local v1 = u919[string.upper(a1)]
    local v2 = u919[string.upper(a2)]

    if v1 and v2 then
        return (kern(string.upper(a1), v1, string.upper(a2), v2, SLANT, SPACING))
    end

    local w = if not v1 then u916.SPACE else v1.w

    return w + SPACING
end

local u833 = {}

local function faceOf(a1, a2, a3, a4)
    -- Line: 1277
    -- upvalues: u833 (val), sheared (val), HEIGHT (val), bestCover (val), markEdges (val)
    -- types: a1: string, a2: table, a3: number, a4: number
    local v1 = ("%*|%*|%*"):format(a3, a4, a1)
    local v2 = u833[v1]

    if v2 then
        return v2
    end

    local u69 = sheared(a1, a2, a3, a4)
    local cols = u69.cols
    local v3 = HEIGHT + 1
    local v4 = cols * v3
    local v5 = table.create(v4, false)

    table.move(u69.face, 1, cols * HEIGHT, 1, v5)

    local u72 = table.create(v4, false)
    local v6 = table.create(v4, false)

    for i = 1, v4 do
        if v5[i] then
            v6[i] = true
        elseif cols < i and v5[i - cols] and not u69.cut[i] then
            u72[i] = true
            v6[i] = true
        end
    end

    local function extrudes(a1) -- Line: 1300; upvalues: cols (val), u69 (val), u72 (val); types: a1: table
        local v1
        local v2 = a1.y + a1.h
        local v3 = false
        local x = a1.x
        local v4 = a1.x + a1.w - 1

        for i = x, v4 do
            v1 = v2 * cols + i + 1

            if u69.cut[v1] then
                return false
            end

            v3 = v3 or u72[v1]
        end

        return v3
    end

    local v7 = bestCover(
        v5,
        v5,
        cols,
        v3,
        function(a1) -- Line: 1312; upvalues: extrudes (val); types: a1: table
            local v1 = 0
            local v2 = nil
            local v3 = nil

            for i, j in a1, v2, v3 do
                v1 = v1 + (if 1 < j.h then 2 else if not extrudes(j) then 1 else 2)
            end

            return v1
        end
    )

    for j, k in v7 do
        k.extrude = extrudes(k)
    end

    markEdges(v7, v5, v6, cols, v3)

    u833[v1] = v7

    return v7
end

local u835 = {}
local u836 = 0

function u916.layout(a1, a2)
    -- Line: 1331
    -- upvalues: u916 (val), u835 (val), u919 (val), kern (val), HEIGHT (val), sheared (val), faceOf (val)
    -- upvalues: bestCover (val), markEdges (val), u836 (ref)
    -- types: a1: string, a2: table?
    local glyph, glyph_2, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, w_2, x_2, x_3
    local v16 = a2 or {}
    local slant = v16.slant or u916.SLANT
    local v17 = v16.shadow ~= false
    local spacing = v16.spacing or u916.SPACING
    v16 = ("%*|%*|%*|%*"):format(slant, v17, spacing, a1)
    local v18 = u835[v16]

    if v18 then
        return v18
    end

    v18 = {}
    local v19 = 0

    for i, j in utf8.codes(a1) do
        v1 = string.upper(utf8.char(j))
        v2 = u919[string.upper(v1)]
        v3 = v18[#v18]

        if v3 then
            glyph_2 = v3.glyph

            if not glyph_2 or not v2 then
                x_3 = v3.x
                w_2 = if not glyph_2 then u916.SPACE else glyph_2.w
                v19 = x_3 + w_2 + spacing
            else
                v4, v5 = kern(v3.char, glyph_2, v1, v2, slant, spacing)
                v19 = v3.x + v4
                v3.notch = v5
            end
        end

        table.insert(
            v18,
            {notch = 0, char = v1, glyph = v2, x = v19}
        )
    end

    v19 = v18[#v18]

    if not v19 then
        v15 = 0
    else
        local x = v19.x
        local w = if not v19.glyph then u916.SPACE else v19.glyph.w
        v15 = x + w
    end

    local v20 = math.max(v15, 1)
    v19 = 0

    for k, n in u916.STEPS[slant] or u916.STEPS[0] do
        if n > 0 then
            v19 = v19 + 1
        end
    end

    local v21 = if not v17 then 0 else 1
    v15 = if not v17 then 0 else 1
    local u1550 = v20 + 1 + v19 + 1 + v21
    local u1539 = 1 + HEIGHT + 1 + 1 + v15
    v20 = u1550 * u1539

    local function idx(a1, a2) -- Line: 1371; upvalues: u1550 (val); types: a1: number, a2: number
        return a2 * u1550 + a1 + 1
    end

    local function inside(a1, a2) -- Line: 1374; upvalues: u1550 (val), u1539 (val); types: a1: number, a2: number
        local v1 = false

        if a1 >= 0 then
            v1 = false

            if a2 >= 0 then
                v1 = false

                if a1 < u1550 then
                    v1 = a2 < u1539
                end
            end
        end

        return v1
    end

    v1 = table.create(v20, false)
    v2 = table.create(v20, false)
    v3 = table.create(v20, 0)
    local v22 = {}
    v5 = nil
    local v23 = nil

    for m, i5 in v18, v5, v23 do
        glyph = i5.glyph

        if glyph then
            v9 = sheared(i5.char, glyph, slant, i5.notch)
            v10 = HEIGHT - 1

            for i6 = 0, v10 do
                v11 = v9.cols - 1

                for i7 = 0, v11 do
                    if v9.face[i6 * v9.cols + i7 + 1] then
                        v13 = i5.x + 1 + i7
                        v1[(i6 + 1) * u1550 + v13 + 1] = true
                        v13 = i5.x + 1 + i7
                        v3[(i6 + 1) * u1550 + v13 + 1] = m
                    elseif v9.cut[i6 * v9.cols + i7 + 1] then
                        v13 = i5.x + 1 + i7
                        v2[(i6 + 1) * u1550 + v13 + 1] = true
                    end
                end
            end

            for i8, i9 in faceOf(i5.char, glyph, slant, i5.notch) do
                v9 = table.clone(i9)
                v9.x = v9.x + (i5.x + 1)
                v9.y = v9.y + 1

                table.insert(v22, v9)
            end
        end
    end

    table.sort(
        v22,
        function(a1, a2) -- Line: 1405
            if a1.y + a1.h ~= a2.y + a2.h then
                return a1.y + a1.h < a2.y + a2.h
            end

            return a1.x < a2.x
        end
    )

    v18 = table.create(v20, false)
    local v24 = table.create(v20, false)
    v4 = u1539 - 1

    for i10 = 0, v4 do
        v6 = u1550 - 1

        for i11 = 0, v6 do
            v9 = i10 * u1550 + i11 + 1

            if v1[v9] then
                v24[v9] = true
            elseif i10 > 0 and v1[(i10 - 1) * u1550 + i11 + 1] and not v2[v9] then
                v18[v9] = true
                v24[v9] = true
                v3[v9] = v3[(i10 - 1) * u1550 + i11 + 1]
            end
        end
    end

    v2 = table.create(v20, false)
    v5 = nil
    v23 = nil

    for i12, i13 in v22, v5, v23 do
        if i13.extrude then
            x_2 = i13.x
            v8 = i13.x + i13.w - 1

            for i14 = x_2, v8 do
                v2[(i13.y + i13.h) * u1550 + i14 + 1] = true
            end
        end
    end

    v1 = {}
    v4 = u1539 - 1

    for i15 = 0, v4 do
        v6 = 0

        while v6 < u1550 do
            if not v18[i15 * u1550 + v6 + 1] or v2[i15 * u1550 + v6 + 1] then
                v6 = v6 + 1
            else
                v7 = v6

                while v6 < u1550 do
                    if not v18[i15 * u1550 + v6 + 1] or v2[i15 * u1550 + v6 + 1] then
                        break
                    end

                    v6 = v6 + 1
                end

                table.insert(
                    v1,
                    {
                        h = 1,
                        growR = false,
                        growB = false,
                        extrude = false,
                        x = v7,
                        y = i15,
                        w = v6 - v7,
                    }
                )
            end
        end
    end

    v2 = table.create(v20, false)
    v18 = table.create(v20, 0)
    v4 = u1539 - 1

    for i16 = 0, v4 do
        v6 = u1550 - 1

        for i17 = 0, v6 do
            if v24[i16 * u1550 + i17 + 1] then
                v9 = v3[i16 * u1550 + i17 + 1]

                for i18 = -1, 1 do
                    for i19 = -1, 1 do
                        v13 = i17 + i19
                        v14 = i16 + i18
                        v12 = false

                        if v13 >= 0 then
                            v12 = false

                            if v14 >= 0 then
                                v12 = false

                                if v13 < u1550 then
                                    v12 = v14 < u1539
                                end
                            end
                        end

                        if v12 then
                            v13 = i17 + i19
                            v12 = (i16 + i18) * u1550 + v13 + 1
                            v2[v12] = true
                            v18[v12] = if v18[v12] == 0 then
                                v9
                            else
                                if v18[v12] ~= v9 then -1 else v9
                        end
                    end
                end
            end
        end
    end

    v4 = u1539 - 1

    for i20 = 0, v4 do
        v6 = u1550 - 2

        for i21 = 1, v6 do
            v3 = i20 * u1550 + i21 + 1

            if not v2[v3]
                and v2[v3 - 1]
                and v2[v3 + 1]
                and not v24[v3 - 1]
                and not v24[v3 + 1] then
                v2[v3] = true
            end
        end
    end

    v4 = u1539 - 2

    for i22 = 1, v4 do
        v6 = u1550 - 3

        for i23 = 1, v6 do
            v9 = i22 * u1550 + i23 + 1

            if v2[v9 - u1550]
                and v2[v9 + 1 - u1550]
                and v2[v9 + u1550]
                and v2[v9 + 1 + u1550]
                and not v2[v9]
                and not v2[v9 + 1]
                and v2[v9 - 1]
                and v2[v9 + 2]
                and not v24[v9 - 1]
                and not v24[v9 + 2] then
                if v18[v9 - 1] ~= v18[v9 + 2] or v18[v9 - 1] == -1 then
                    v2[v9] = true
                    v2[v9 + 1] = true
                end
            end
        end
    end

    v18 = bestCover(
        v2,
        v2,
        u1550,
        u1539,
        nil,
        {true},
        4
    )
    markEdges(v18, v2, nil, u1550, u1539)

    v24 = {}

    if v17 then
        local v25, v26, v27
        v4 = table.create(v20, false)
        v5 = table.create(v20, false)
        v23 = u1539 - 1

        for i24 = 0, v23 do
            v8 = u1550 - 1

            for i25 = 0, v8 do
                v25 = i24 * u1550 + i25 + 1
                v11 = i25 - v21
                v27 = i24 - v15
                v26 = false

                if v11 >= 0 then
                    v26 = false

                    if v27 >= 0 then
                        v26 = false

                        if v11 < u1550 then
                            v26 = v27 < u1539
                        end
                    end
                end

                if v26 then
                    v27 = i25 - v21
                    v26 = v2[(i24 - v15) * u1550 + v27 + 1]
                end

                v4[v25] = v26 and not v2[v25]
                v5[v25] = v26 or v2[v25]
            end
        end

        v24 = bestCover(
            v4,
            v5,
            u1550,
            u1539,
            nil,
            {false},
            4
        )
    end

    v2 = {
        top = 1,
        left = 1,
        text = a1,
        cols = u1550,
        rows = u1539,
        shadowX = v21,
        shadowY = v15,
        face = v22,
        extrude = v1,
        outline = v18,
        shadow = v24,
    }

    if u836 >= 128 then
        table.clear(u835)

        u836 = 0
    end

    u835[v16] = v2
    u836 = u836 + 1

    return v2
end

function u916.instances(a1) -- Line: 1553; types: a1: table
    local v1 = (if not (#a1.extrude > 0) then 0 else #a1.extrude + 1) + 4
        + #a1.outline
        + #a1.shadow
    local v2 = nil
    local v3 = nil

    for i, j in a1.face, v2, v3 do
        v1 = v1 + (if 1 < j.h then 2 else if not j.extrude then 1 else 2)
    end

    return v1
end

return u916