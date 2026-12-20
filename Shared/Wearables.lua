-- Script path: game:GetService("ReplicatedStorage").Shared.Wearables
-- Decompile time: 286.40 ms

local Avatar = require(script.Parent.Avatar)
local LuckyBlock = require(script.Parent.PixelArt.LuckyBlock)
local SeasonTop = require(script.Parent.SeasonTop)
local PIXEL = Avatar.PIXEL
local u17 = {}
u17.CAPE_SIZE = Vector2.new(10, 16)
local fromRGB = Color3.fromRGB

local function hash(a1, a2, a3) -- Line: 45; types: a1: number, a2: number, a3: number
    local v1 = bit32.bxor(a1 * 73856093, a2 * 19349663, a3 * 83492791)
    return (bit32.bxor(v1, (bit32.rshift(v1, 13))) % 1000003 * 7919 + 104729) % 1000003
        % 1000
        / 1000
end

local function fromRows(a1, a2) -- Line: 53; types: a1: table, a2: table
    local v1, v2
    local v3 = {}
    local v4 = nil
    local v5 = nil

    for i, j in a1, v4, v5 do
        v1 = {}
        v2 = #j

        for k = 1, v2 do
            v1[k] = a2[string.sub(j, k, k)] or false
        end

        v3[i] = v1
    end

    return v3
end

local function capeOf(a1) -- Line: 65; types: a1: function
    local v1
    local v2 = {}

    for i = 1, 16 do
        v1 = {}

        for j = 1, 10 do
            v1[j] = (a1(j, i))
        end

        v2[i] = v1
    end

    return v2
end

local function stamp(a1, a2, a3, a4, a5) -- Line: 78; types: a1: table, a2: table, a3: table, a4: number, a5: number
    local v1, v2, v3
    local v4 = nil
    local v5 = nil
    local v6, v7, v8, v9 = a1, a3, a4, a5

    for i, j in a2, v4, v5 do
        v1 = #j

        for k = 1, v1 do
            v2 = v7[string.sub(j, k, k)]
            v3 = v6[v9 + i - 1]

            if v2 and v3 and v3[v8 + k - 1] ~= nil then
                v3[v8 + k - 1] = v2
            end
        end
    end
end

local u27 = {}

function u27.cape_scarlet() -- Line: 94; upvalues: fromRGB (val), capeOf (val)
    local u5 = fromRGB(186, 36, 36)
    local u11 = fromRGB(112, 16, 18)
    local u16 = fromRGB(214, 62, 56)

    return (capeOf(function(a1, a2) -- Line: 96; upvalues: u11 (val), u16 (val), u5 (val)
        if a1 ~= 1 and a1 ~= 10 and a2 ~= 1 and a2 ~= 16 then
            local v1 = bit32.bxor(a1 * 73856093, a2 * 19349663, 83492791)

            if 0.82
                < (bit32.bxor(v1, (bit32.rshift(v1, 13))) % 1000003 * 7919 + 104729) % 1000003
                    % 1000
                    / 1000 then
                return u16
            end

            return u5
        end

        return u11
    end))
end

function u27.cape_ocean() -- Line: 104; upvalues: fromRGB (val), capeOf (val)
    local u5 = fromRGB(40, 96, 206)
    local u10 = fromRGB(236, 242, 252)

    return (capeOf(function(a1, a2) -- Line: 106; upvalues: u5 (val), u10 (val)
        if (a2 - 1) // 2 % 2 == 0 then
            return u5
        end

        return u10
    end))
end

function u27.cape_forest() -- Line: 111; upvalues: fromRGB (val), capeOf (val)
    local u0 = {}
    local v1 = fromRGB(46, 110, 38)
    local v2 = fromRGB(62, 140, 48)
    local v3 = fromRGB(86, 170, 60)
    u0[1] = v1
    u0[2] = v2
    u0[3] = v3
    u0[4] = fromRGB(34, 84, 30)

    return (capeOf(function(a1, a2) -- Line: 113; upvalues: u0 (val)
        local v1 = bit32.bxor(a1 * 73856093, a2 * 19349663, 250478373)
        local v2 = (bit32.bxor(v1, (bit32.rshift(v1, 13))) % 1000003 * 7919 + 104729)
            % 1000003
            % 1000
            / 1000
            + a2 / 16 * 0.35

        if v2 > 1.05 then
            return u0[4]
        end

        if v2 > 0.75 then
            return u0[1]
        end

        if v2 > 0.35 then
            return u0[2]
        end

        return u0[3]
    end))
end

function u27.cape_creeper() -- Line: 120; upvalues: fromRGB (val), capeOf (val), stamp (val)
    local v1, v2
    local u0 = {}
    local v3 = fromRGB(20, 46, 26)
    local v4 = fromRGB(26, 58, 32)
    local v5 = fromRGB(16, 36, 22)
    u0[1] = v3
    u0[2] = v4
    u0[3] = v5
    u0[4] = fromRGB(34, 72, 38)
    v3 = fromRGB(124, 232, 64)
    v4 = fromRGB(196, 255, 120)
    v5 = capeOf(function(a1, a2) -- Line: 123; upvalues: u0 (val)
        local v1 = bit32.bxor(a1 * 73856093, a2 * 19349663, 333971164)
        v1 = ((bit32.bxor(v1, (bit32.rshift(v1, 13)))) % 1000003 * 7919 + 104729) % 1000003

        return u0[math.floor(v1 % 1000 / 1000 * 4) + 1]
    end)

    for i = 1, 10 do
        v1 = bit32.bxor(i * 73856093, 0, 3423204431)
        v1 = ((bit32.bxor(v1, (bit32.rshift(v1, 13)))) % 1000003 * 7919 + 104729) % 1000003
        v2 = math.floor(v1 % 1000 / 1000 * 4) + 1

        for j = 1, v2 do
            v5[j][i] = v3
        end

        if v2 >= 3 then
            v5[v2 + 1][i] = v4
        end
    end

    stamp(
        v5,
        {"..LL..", ".LAAL.", ".LAAL.", "LAAAAL", "LWAAAL", "LWAAAL", "LAAAAL", ".LLLL."},
        {L = v3, A = fromRGB(70, 170, 44), W = fromRGB(240, 255, 220)},
        3,
        7
    )

    return v5
end

function u27.cape_flame() -- Line: 149; upvalues: fromRGB (val), capeOf (val)
    local u5 = fromRGB(46, 22, 20)
    local u11 = fromRGB(200, 40, 20)
    local u17 = fromRGB(246, 128, 26)
    local u22 = fromRGB(255, 220, 70)

    return (capeOf(function(a1, a2) -- Line: 151; upvalues: u11 (val), u5 (val), u17 (val), u22 (val)
        local v1 = 16 - a2
        local v2 = bit32.bxor(a1 * 73856093, 0, 417463955)
        v2 = ((bit32.bxor(v2, (bit32.rshift(v2, 13)))) % 1000003 * 7919 + 104729) % 1000003
        local v3 = math.floor(v2 % 1000 / 1000 * 6) + 8

        if v3 < v1 then
            local v4 = bit32.bxor(a1 * 73856093, a2 * 19349663, 500956746)

            if 0.85
                < (bit32.bxor(v4, (bit32.rshift(v4, 13))) % 1000003 * 7919 + 104729) % 1000003
                    % 1000
                    / 1000 then
                return u11
            end

            return u5
        end

        if v3 - 2 < v1 then
            return u11
        end

        if v3 - 6 < v1 then
            return u17
        end

        return u22
    end))
end

function u27.cape_rainbow() -- Line: 165; upvalues: fromRGB (val), capeOf (val)
    local u0 = {}
    local v1 = fromRGB(230, 50, 50)
    local v2 = fromRGB(250, 150, 40)
    local v3 = fromRGB(250, 230, 60)
    local v4 = fromRGB(80, 200, 70)
    local v5 = fromRGB(60, 140, 240)
    u0[1] = v1
    u0[2] = v2
    u0[3] = v3
    u0[4] = v4
    u0[5] = v5
    u0[6] = fromRGB(150, 80, 220)

    return (capeOf(function(a1, a2) -- Line: 174; upvalues: u0 (val)
        return u0[(a1 + a2) // 2 % #u0 + 1]
    end))
end

function u27.cape_galaxy() -- Line: 179; upvalues: fromRGB (val), capeOf (val)
    local u5 = fromRGB(18, 12, 46)
    local u10 = fromRGB(70, 24, 104)
    local u11 = {}
    local v1 = fromRGB(255, 255, 255)
    local v2 = fromRGB(190, 230, 255)
    u11[1] = v1
    u11[2] = v2
    u11[3] = fromRGB(255, 170, 240)

    return (capeOf(function(a1, a2) -- Line: 182; upvalues: u11 (val), u5 (val), u10 (val), fromRGB (upval)
        local v1 = bit32.bxor(a1 * 73856093, a2 * 19349663, 584449537)

        if 0.93
            < (bit32.bxor(v1, (bit32.rshift(v1, 13))) % 1000003 * 7919 + 104729) % 1000003
                % 1000
                / 1000 then
            local v2 = bit32.bxor(a1 * 73856093, a2 * 19349663, 667942328)
            v2 = ((bit32.bxor(v2, (bit32.rshift(v2, 13)))) % 1000003 * 7919 + 104729) % 1000003

            return u11[math.floor(v2 % 1000 / 1000 * 3) + 1]
        end

        local v3 = u5:Lerp(u10, (a2 - 1) / 15)
        v1 = math.max(0, 1 - (math.abs(a2 - 9 + (a1 - 5) * 0.4)) / 3)
        local v4 = fromRGB(150, 60, 170)
        local v5 = v1 * 0.45
        local v6 = bit32.bxor(a1 * 73856093, a2 * 19349663, 751435119)
        v6 = ((bit32.bxor(v6, (bit32.rshift(v6, 13)))) % 1000003 * 7919 + 104729) % 1000003

        return v3:Lerp(v4, v5 * (v6 % 1000 / 1000))
    end))
end

function u27.cape_royal() -- Line: 194; upvalues: fromRGB (val), capeOf (val), stamp (val)
    local u5 = fromRGB(98, 34, 150)
    local u11 = fromRGB(70, 20, 110)
    local u16 = fromRGB(250, 196, 40)
    local v1 = capeOf(function(a1, a2) -- Line: 196; upvalues: u16 (val), u5 (val), u11 (val)
        if a1 ~= 1 and a1 ~= 10 and a2 ~= 1 and a2 ~= 16 then
            if (a1 + a2) % 2 == 0 then
                return u5
            end

            return u11
        end

        return u16
    end)

    stamp(
        v1,
        {"G.GG.G", "GGGGGG", "GRGGRG", "GGGGGG"},
        {G = u16, R = fromRGB(220, 30, 50)},
        3,
        4
    )

    return v1
end

function u27.cape_inferno_limited() -- Line: 211; upvalues: fromRGB (val), capeOf (val), stamp (val)
    local u5 = fromRGB(30, 12, 14)
    local u11 = fromRGB(208, 36, 28)
    local u17 = fromRGB(255, 134, 24)
    local u23 = fromRGB(255, 218, 66)
    local u28 = fromRGB(255, 248, 210)
    local v1 = capeOf(function(a1, a2) -- Line: 214; upvalues: u23 (val), u28 (val), u17 (val), u11 (val), u5 (val)
        if a1 ~= 1 and a1 ~= 10 and a2 ~= 1 and a2 ~= 16 then
            local v1 = 16 - a2

            if v1 <= 3 then
                if (a1 + a2) % 2 == 0 then
                    return u28
                end

                return u23
            end

            if v1 <= 6 then
                return u17
            end

            if v1 <= 9 then
                return u11
            end

            v1 = bit32.bxor(a1 * 73856093, a2 * 19349663, 1753348611)

            if 0.86
                < (bit32.bxor(v1, (bit32.rshift(v1, 13))) % 1000003 * 7919 + 104729) % 1000003
                    % 1000
                    / 1000 then
                return u17
            end

            return u5
        end

        return u23
    end)

    stamp(
        v1,
        {"..GG..", ".GWWG.", "GWOOWG", ".GOGG.", "..GG.."},
        {G = u23, W = u28, O = u17},
        3,
        4
    )

    return v1
end

function u27.cape_eclipse_limited() -- Line: 238; upvalues: fromRGB (val), capeOf (val), stamp (val)
    local u5 = fromRGB(14, 10, 24)
    local u11 = fromRGB(44, 20, 86)
    local u17 = fromRGB(164, 72, 255)
    local u23 = fromRGB(92, 232, 255)
    local u28 = fromRGB(240, 244, 255)
    local v1 = capeOf(function(a1, a2) -- Line: 241; upvalues: u17 (val), u23 (val), u28 (val), u5 (val), u11 (val)
        if a1 ~= 1 and a1 ~= 10 and a2 ~= 1 and a2 ~= 16 then
            local v1 = bit32.bxor(a1 * 73856093, a2 * 19349663, 2588276521)

            if not (0.92
                < (bit32.bxor(v1, (bit32.rshift(v1, 13))) % 1000003 * 7919 + 104729) % 1000003
                    % 1000
                    / 1000) then
                if (a1 + a2) % 2 == 0 then
                    return u5
                end

                return u11
            end

            local v2 = bit32.bxor(a1 * 73856093, a2 * 19349663, 2671769312)

            if 0.5
                < (bit32.bxor(v2, (bit32.rshift(v2, 13))) % 1000003 * 7919 + 104729) % 1000003
                    % 1000
                    / 1000 then
                return u23
            end

            return u28
        end

        return u17
    end)

    stamp(
        v1,
        {".VVVV.", "VCCCCV", "VC..CV", "VC..CV", "VCCCCV", ".VVVV."},
        {V = u17, C = u23},
        3,
        5
    )

    return v1
end

function u27.cape_ranked_champion() -- Line: 261; upvalues: fromRGB (val), capeOf (val)
    local u5 = fromRGB(22, 42, 98)
    local u11 = fromRGB(36, 86, 186)
    local u17 = fromRGB(78, 224, 255)
    local u22 = fromRGB(255, 208, 52)

    return (capeOf(function(a1, a2) -- Line: 263; upvalues: u22 (val), u17 (val), u11 (val), u5 (val)
        if a1 ~= 1 and a1 ~= 10 and a2 ~= 1 and a2 ~= 16 then
            local v1 = (math.abs(a1 - 5.5)) + math.abs(a2 - 7.5)

            if v1 < 2.6 then
                return u17
            end

            if v1 < 4.1 then
                return u22
            end

            if a2 % 2 == 0 then
                return u11
            end

            return u5
        end

        return u22
    end))
end

function u27.cape_grandmaster() -- Line: 278; upvalues: fromRGB (val), capeOf (val), stamp (val)
    local u5 = fromRGB(26, 12, 42)
    local u11 = fromRGB(138, 42, 224)
    local u17 = fromRGB(255, 68, 108)
    local u22 = fromRGB(255, 212, 60)
    local v1 = capeOf(function(a1, a2) -- Line: 280; upvalues: u22 (val), u17 (val), u11 (val), u5 (val)
        if a1 ~= 1 and a1 ~= 10 and a2 ~= 1 and a2 ~= 16 then
            if a2 >= 13 then
                if (a1 + a2) % 2 == 0 then
                    return u17
                end

                return u11
            end

            if (a1 + a2) % 3 == 0 then
                return u11
            end

            return u5
        end

        return u22
    end)

    stamp(
        v1,
        {"G..GG..G", "G.GCRG.G", ".GGCRGG.", "..GCRG..", "...GG..."},
        {G = u22, C = u17, R = fromRGB(255, 240, 160)},
        2,
        4
    )

    return v1
end

function u27.cape_checker() -- Line: 299; upvalues: fromRGB (val), capeOf (val)
    local u5 = fromRGB(30, 30, 34)
    local u10 = fromRGB(238, 238, 238)

    return (capeOf(function(a1, a2) -- Line: 301; upvalues: u5 (val), u10 (val)
        if ((a1 - 1) // 2 + (a2 - 1) // 2) % 2 == 0 then
            return u5
        end

        return u10
    end))
end

function u27.cape_honey() -- Line: 306; upvalues: fromRGB (val), capeOf (val)
    local v1
    local u5 = fromRGB(176, 108, 18)
    local u11 = fromRGB(236, 164, 34)
    local u17 = fromRGB(252, 204, 70)
    local v2 = fromRGB(255, 170, 20)
    local v3 = capeOf(function(a1, a2) -- Line: 308; upvalues: u5 (val), u17 (val), u11 (val)
        local v1 = if (a2 - 1) // 3 % 2 ~= 0 then 2 else 0

        if (a2 - 1) % 3 ~= 0 and (a1 - 1 + v1) % 4 ~= 0 then
            v1 = bit32.bxor(a1 * 73856093, a2 * 19349663, 918420701)

            if 0.75
                < (bit32.bxor(v1, (bit32.rshift(v1, 13))) % 1000003 * 7919 + 104729) % 1000003
                    % 1000
                    / 1000 then
                return u17
            end

            return u11
        end

        return u5
    end)

    for i = 1, 10 do
        v1 = bit32.bxor(i * 73856093, 0, 1001913492)
        v1 = ((bit32.bxor(v1, (bit32.rshift(v1, 13)))) % 1000003 * 7919 + 104729) % 1000003

        for j = 1, math.floor(v1 % 1000 / 1000 * 4) + 1 do
            v3[j][i] = v2
        end
    end

    return v3
end

function u27.cape_ender() -- Line: 327; upvalues: fromRGB (val), capeOf (val), stamp (val)
    local u5 = fromRGB(40, 14, 70)
    local u10 = fromRGB(8, 54, 64)
    local u11 = {}
    local v1 = fromRGB(170, 140, 255)
    local v2 = fromRGB(120, 230, 230)
    u11[1] = v1
    u11[2] = v2
    u11[3] = fromRGB(255, 255, 255)
    v1 = capeOf(function(a1, a2) -- Line: 330; upvalues: u11 (val), u5 (val), u10 (val), fromRGB (upval)
        local v1 = bit32.bxor(a1 * 73856093, a2 * 19349663, 1085406283)
        local v2 = (bit32.bxor(v1, (bit32.rshift(v1, 13))) % 1000003 * 7919 + 104729)
            % 1000003
            % 1000
            / 1000

        if v2 > 0.94 then
            local v3 = bit32.bxor(a1 * 73856093, a2 * 19349663, 1168899074)
            v3 = ((bit32.bxor(v3, (bit32.rshift(v3, 13)))) % 1000003 * 7919 + 104729) % 1000003

            return u11[math.floor(v3 % 1000 / 1000 * 3) + 1]
        end

        v1 = u5:Lerp(u10, (a2 - 1) / 15)

        if v2 < 0.25 then
            return (v1:Lerp(fromRGB(0, 0, 0), 0.25))
        end

        return v1
    end)

    stamp(
        v1,
        {"...W...", "..VWV..", ".VVWVV.", "WWWWWWW", ".VVWVV.", "..VWV..", "...W..."},
        {W = fromRGB(255, 255, 255), V = fromRGB(170, 110, 255)},
        2,
        2
    )

    stamp(
        v1,
        {"C.......", ".c......", "..c.....", "...C....", "....c...", ".....cC."},
        {C = fromRGB(150, 250, 240), c = fromRGB(46, 120, 130)},
        2,
        10
    )

    return v1
end

function u27.cape_frost() -- Line: 358; upvalues: fromRGB (val), capeOf (val)
    local u5 = fromRGB(244, 250, 255)
    local u11 = fromRGB(180, 214, 252)
    local u17 = fromRGB(132, 176, 240)
    local u22 = fromRGB(90, 136, 214)

    return (capeOf(function(a1, a2) -- Line: 360; upvalues: u5 (val), u11 (val), u22 (val), u17 (val)
        local v1 = bit32.bxor(a1 * 73856093, 0, 1168899074)
        v1 = ((bit32.bxor(v1, (bit32.rshift(v1, 13)))) % 1000003 * 7919 + 104729) % 1000003
        local v2 = math.floor(v1 % 1000 / 1000 * 4) + 3

        if a2 <= v2 then
            return u5
        end

        if a2 <= v2 + 2 then
            local v3 = bit32.bxor(a1 * 73856093, a2 * 19349663, 1252391865)

            if 0.5
                < (bit32.bxor(v3, (bit32.rshift(v3, 13))) % 1000003 * 7919 + 104729) % 1000003
                    % 1000
                    / 1000 then
                return u5
            end

            return u11
        end

        local v4 = bit32.bxor(a1 * 73856093, a2 * 19349663, 1335884656)
        v2 = (bit32.bxor(v4, (bit32.rshift(v4, 13))) % 1000003 * 7919 + 104729) % 1000003
            % 1000
            / 1000
            + a2 / 16 * 0.4

        if v2 > 1.05 then
            return u22
        end

        if v2 > 0.6 then
            return u17
        end

        return u11
    end))
end

function u27.cape_giftwrap() -- Line: 373; upvalues: fromRGB (val), capeOf (val), stamp (val)
    local u5 = fromRGB(190, 30, 44)
    local u11 = fromRGB(150, 20, 34)
    local u16 = fromRGB(214, 52, 62)
    local u22 = fromRGB(255, 204, 48)
    local v1 = fromRGB(255, 236, 140)
    local u33 = fromRGB(206, 142, 20)
    local v2 = capeOf(function(a1, a2) -- Line: 376; upvalues: u22 (val), u33 (val), u11 (val), u16 (val), u5 (val)
        if a1 ~= 5 and a1 ~= 6 then
            if a2 ~= 8 and a2 ~= 9 then
                if a1 ~= 1 and a1 ~= 10 and a2 ~= 16 then
                    local v1 = bit32.bxor(a1 * 73856093, a2 * 19349663, 2588276521)

                    if 0.84
                        < (bit32.bxor(v1, (bit32.rshift(v1, 13))) % 1000003 * 7919 + 104729)
                            % 1000003
                            % 1000
                            / 1000 then
                        return u16
                    end

                    return u5
                end

                return u11
            end

            if a2 == 8 then
                return u22
            end

            return u33
        end

        if a1 == 5 then
            return u22
        end

        return u33
    end)

    stamp(
        v2,
        {".GG..GG.", "GSSGGSSG", "GSGKKGSG", ".GGKKGG.", "..GKKG..", ".GK..KG.", ".G....G."},
        {G = u22, S = v1, K = u33},
        2,
        5
    )

    return v2
end

function u27.cape_storm() -- Line: 399; upvalues: fromRGB (val), capeOf (val), stamp (val)
    local u5 = fromRGB(34, 38, 56)
    local u11 = fromRGB(52, 58, 82)
    local u16 = fromRGB(132, 128, 158)
    local u22 = fromRGB(70, 150, 255)
    local v1 = fromRGB(255, 200, 30)
    local v2 = fromRGB(255, 240, 150)
    local v3 = capeOf(function(a1, a2) -- Line: 402; upvalues: u16 (val), u22 (val), u11 (val), u5 (val)
        local v1 = bit32.bxor(a1 * 73856093, 0, 1753348611)
        v1 = ((bit32.bxor(v1, (bit32.rshift(v1, 13)))) % 1000003 * 7919 + 104729) % 1000003
        local v2 = math.floor(v1 % 1000 / 1000 * 2) + 1

        if not (a2 <= v2) and not (16 - v2 < a2) then
            local v3 = bit32.bxor(a1 * 73856093, a2 * 19349663, 1836841402)

            if 0.9
                < (bit32.bxor(v3, (bit32.rshift(v3, 13))) % 1000003 * 7919 + 104729) % 1000003
                    % 1000
                    / 1000 then
                return u22
            end

            v2 = bit32.bxor(a1 * 73856093, a2 * 19349663, 1920334193)

            if 0.55
                < (bit32.bxor(v2, (bit32.rshift(v2, 13))) % 1000003 * 7919 + 104729) % 1000003
                    % 1000
                    / 1000 then
                return u11
            end

            return u5
        end

        return u16
    end)

    stamp(
        v3,
        {"...GG.", "..GGH.", ".GGH..", "GGGGG.", ".HGGG.", "..GG..", ".GG...", ".G...."},
        {G = v1, H = v2},
        3,
        4
    )

    return v3
end

function u27.cape_member() -- Line: 424; upvalues: fromRGB (val), capeOf (val), stamp (val)
    local u5 = fromRGB(84, 172, 236)
    local u11 = fromRGB(124, 196, 246)
    local u16 = fromRGB(28, 70, 150)
    local v1 = capeOf(function(a1, a2) -- Line: 426; upvalues: u16 (val), u11 (val), u5 (val)
        if a1 ~= 1 and a1 ~= 10 and a2 ~= 1 and a2 ~= 16 then
            local v1 = bit32.bxor(a1 * 73856093, a2 * 19349663, 1419377447)

            if 0.8
                < (bit32.bxor(v1, (bit32.rshift(v1, 13))) % 1000003 * 7919 + 104729) % 1000003
                    % 1000
                    / 1000 then
                return u11
            end

            return u5
        end

        return u16
    end)

    stamp(
        v1,
        {
            "GGGGGG",
            ".DDDD.",
            ".GLGG.",
            ".GLGG.",
            ".GLGG.",
            ".GLGG.",
            ".GLGG.",
            ".GLGG.",
            ".DDDD.",
            "GGGGGG",
        },
        {G = fromRGB(250, 196, 40), L = fromRGB(255, 238, 150), D = fromRGB(196, 140, 20)},
        3,
        4
    )

    return v1
end

function u27.cape_legend() -- Line: 448; upvalues: fromRGB (val), capeOf (val), stamp (val)
    local u5 = fromRGB(20, 16, 32)
    local u11 = fromRGB(34, 24, 58)
    local u17 = fromRGB(250, 196, 40)
    local u22 = fromRGB(176, 120, 18)
    local u23 = {}
    local v1 = fromRGB(190, 150, 255)
    local v2 = fromRGB(170, 230, 255)
    u23[1] = v1
    u23[2] = v2
    u23[3] = fromRGB(255, 255, 255)
    v1 = capeOf(function(a1, a2) -- Line: 451; upvalues: u17 (val), u22 (val), u23 (val), u5 (val), u11 (val)
        if a1 ~= 1 and a1 ~= 10 and a2 ~= 1 and a2 ~= 16 then
            if a1 ~= 2 and a1 ~= 9 and a2 ~= 2 and a2 ~= 15 then
                local v1 = bit32.bxor(a1 * 73856093, a2 * 19349663, 2588276521)

                if 0.9
                    < (bit32.bxor(v1, (bit32.rshift(v1, 13))) % 1000003 * 7919 + 104729)
                        % 1000003
                        % 1000
                        / 1000 then
                    local v2 = bit32.bxor(a1 * 73856093, a2 * 19349663, 2671769312)
                    v2 = ((bit32.bxor(v2, (bit32.rshift(v2, 13)))) % 1000003 * 7919 + 104729)
                        % 1000003

                    return u23[math.floor(v2 % 1000 / 1000 * 3) + 1]
                end

                if (a1 + a2) % 2 == 0 then
                    return u5
                end

                return u11
            end

            return u22
        end

        return u17
    end)

    stamp(
        v1,
        {"..GG..", "..GG..", "GGGGGG", ".GWWG.", ".GGGG.", "GG..GG"},
        {G = u17, W = fromRGB(255, 255, 255)},
        3,
        4
    )

    stamp(
        v1,
        {"DDDDDD", "GLGLGG", "DDDDDD"},
        {G = u17, L = fromRGB(255, 238, 150), D = u22},
        3,
        12
    )

    return v1
end

local u48 = {}

function u17.capePixels(a1) -- Line: 482; upvalues: u48 (val), u27 (val); types: a1: string
    local v1 = u48[a1]

    if v1 then
        return v1
    end

    v1 = u27[a1]

    if not v1 then
        return nil
    end

    local v2 = v1()
    u48[a1] = v2

    return v2
end

function u17.rects(a1) -- Line: 497; types: a1: table
    local v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12
    local v13 = {}
    local v14 = #a1
    local v15 = 0

    for i, j in a1 do
        v15 = math.max(v15, #j)
    end

    local function key(a1, a2) -- Line: 504; types: a1: number, a2: number
        return a2 * 1000 + a1
    end

    local function at(a1_2, a2) -- Line: 507; upvalues: a1 (val); types: a1_2: number, a2: number
        local v1 = a1[a2]

        if not v1 then
            return nil
        end

        local v2 = v1[a1_2]

        if typeof(v2) == "Color3" then
            return v2
        end

        return nil
    end

    local v16 = {}

    for k = 1, v14 do
        for n = 1, v15 do
            v2 = a1[k]

            if v2 then
                v3 = v2[n]
                v1 = if typeof(v3) ~= "Color3" then nil else v3
            else
                v1 = nil
            end

            if v1 and not v13[k * 1000 + n] then
                v2 = 1

                while n + v2 <= v15 do
                    v5 = n + v2

                    if v13[k * 1000 + v5] then
                        break
                    end

                    v4 = n + v2
                    v5 = a1[k]

                    if v5 then
                        v6 = v5[v4]
                        v3 = if typeof(v6) ~= "Color3" then nil else v6
                    else
                        v3 = nil
                    end

                    if v3 ~= v1 then
                        break
                    end

                    v2 = v2 + 1
                end

                v3 = 1

                while k + v3 <= v14 do
                    v4 = true
                    v5 = v2 - 1

                    for m = 0, v5 do
                        v10 = n + m

                        if not v13[(k + v3) * 1000 + v10] then
                            v9 = n + m
                            v11 = a1[k + v3]

                            if v11 then
                                v12 = v11[v9]
                                v8 = if typeof(v12) ~= "Color3" then nil else v12
                            else
                                v8 = nil
                            end

                            if v8 == v1 then
                                continue
                            end
                        end

                        v4 = false
                        break
                    end

                    if not v4 then
                        break
                    end

                    v3 = v3 + 1
                end

                v4 = v3 - 1

                for i5 = 0, v4 do
                    v7 = v2 - 1

                    for i6 = 0, v7 do
                        v11 = n + i6
                        v13[(k + i5) * 1000 + v11] = true
                    end
                end

                table.insert(
                    v16,
                    {
                        x = n,
                        y = k,
                        w = v2,
                        h = v3,
                        color = v1,
                    }
                )
            end
        end
    end

    return v16
end

local function newPart(a1, a2, a3) -- Line: 556; types: a1: string, a2: vector, a3: userdata
    local Part = Instance.new("Part")
    Part.Name = a1
    Part.Size = a2
    Part.Color = a3
    Part.Material = Enum.Material.SmoothPlastic
    Part.TopSurface = Enum.SurfaceType.Smooth
    Part.BottomSurface = Enum.SurfaceType.Smooth
    Part.CanCollide = false
    Part.CanQuery = false
    Part.CanTouch = false
    Part.CastShadow = false
    Part.Massless = true

    return Part
end

local function newRoot(a1, a2) -- Line: 572; upvalues: PIXEL (val); types: a1: userdata, a2: string
    local v1 = Vector3.new(1, 1, 1) * PIXEL * 0.5
    local v2 = Color3.new(1, 1, 1)
    local v3 = Instance.new("Part")
    v3.Name = a2
    v3.Size = v1
    v3.Color = v2
    v3.Material = Enum.Material.SmoothPlastic
    v3.TopSurface = Enum.SurfaceType.Smooth
    v3.BottomSurface = Enum.SurfaceType.Smooth
    v3.CanCollide = false
    v3.CanQuery = false
    v3.CanTouch = false
    v3.CastShadow = false
    v3.Massless = true
    v3.Transparency = 1
    v3.Parent = a1
    a1.PrimaryPart = v3

    return v3
end

local function box(a1, a2, a3, a4, a5, a6)
    -- Line: 581
    -- upvalues: PIXEL (val)
    -- types: a1: userdata, a2: vector, a3: vector, a4: userdata, a6: string?
    local v1 = a2 * PIXEL
    local v2 = Instance.new("Part")
    v2.Name = a6 or "Piece"
    v2.Size = v1
    v2.Color = a4
    v2.Material = Enum.Material.SmoothPlastic
    v2.TopSurface = Enum.SurfaceType.Smooth
    v2.BottomSurface = Enum.SurfaceType.Smooth
    v2.CanCollide = false
    v2.CanQuery = false
    v2.CanTouch = false
    v2.CastShadow = false
    v2.Massless = true

    if a5 then
        v2.Material = a5
    end

    local v3 = CFrame.new(a3 * PIXEL)
    v2.CFrame = a1.CFrame * v3
    local Weld = Instance.new("Weld")
    Weld.Name = "WearWeld"
    Weld.Part0 = a1
    Weld.Part1 = v2
    Weld.C0 = v3
    Weld.Parent = v2
    v2.Parent = a1.Parent

    return v2
end

local function shape(a1, a2, a3, a4, a5)
    -- Line: 606
    -- upvalues: u17 (val), PIXEL (val)
    -- types: a1: userdata, a2: table, a3: number, a4: number, a5: number
    local Weld, color, v1, v2, v3, v4, v5, v6
    local v7 = #a2
    local v8 = 0

    for i, j in a2 do
        v8 = math.max(v8, #j)
    end

    for k, n in u17.rects(a2) do
        v1 = (n.x - 1 + n.w / 2 - v8 / 2) * a3
        v2 = a5 + (v7 - (n.y - 1 + n.h / 2)) * a3
        v3 = Vector3.new(n.w * a3, n.h * a3, a4)
        v4 = Vector3.new(v1, v2, 0)
        color = n.color
        v6 = v3 * PIXEL
        v5 = Instance.new("Part")
        v5.Name = "Piece"
        v5.Size = v6
        v5.Color = color
        v5.Material = Enum.Material.SmoothPlastic
        v5.TopSurface = Enum.SurfaceType.Smooth
        v5.BottomSurface = Enum.SurfaceType.Smooth
        v5.CanCollide = false
        v5.CanQuery = false
        v5.CanTouch = false
        v5.CastShadow = false
        v5.Massless = true
        v6 = CFrame.new(v4 * PIXEL)
        v5.CFrame = a1.CFrame * v6
        Weld = Instance.new("Weld")
        Weld.Name = "WearWeld"
        Weld.Part0 = a1
        Weld.Part1 = v5
        Weld.C0 = v6
        Weld.Parent = v5
        v5.Parent = a1.Parent
    end
end

local function buildCape(a1) -- Line: 619; upvalues: u17 (val), PIXEL (val); types: a1: string
    local Weld, color, v1, v2, v3, v4, v5, v6
    local v7 = u17.capePixels(a1)

    if not v7 then
        return nil
    end

    local Model = Instance.new("Model")
    Model.Name = "Cape"
    local v8 = Vector3.new(1, 1, 1) * PIXEL * 0.5
    local v9 = Color3.new(1, 1, 1)
    local v10 = Instance.new("Part")
    v10.Name = "CapeRoot"
    v10.Size = v8
    v10.Color = v9
    v10.Material = Enum.Material.SmoothPlastic
    v10.TopSurface = Enum.SurfaceType.Smooth
    v10.BottomSurface = Enum.SurfaceType.Smooth
    v10.CanCollide = false
    v10.CanQuery = false
    v10.CanTouch = false
    v10.CastShadow = false
    v10.Massless = true
    v10.Transparency = 1
    v10.Parent = Model
    Model.PrimaryPart = v10

    for i, j in u17.rects(v7) do
        v6 = j.x - 1 + j.w / 2 - 5
        v1 = -(j.y - 1 + j.h / 2)
        v2 = Vector3.new(j.w, j.h, 1)
        v3 = Vector3.new(v6, v1, 0)
        color = j.color
        v5 = v2 * PIXEL
        v4 = Instance.new("Part")
        v4.Name = "Piece"
        v4.Size = v5
        v4.Color = color
        v4.Material = Enum.Material.SmoothPlastic
        v4.TopSurface = Enum.SurfaceType.Smooth
        v4.BottomSurface = Enum.SurfaceType.Smooth
        v4.CanCollide = false
        v4.CanQuery = false
        v4.CanTouch = false
        v4.CastShadow = false
        v4.Massless = true
        v5 = CFrame.new(v3 * PIXEL)
        v4.CFrame = v10.CFrame * v5
        Weld = Instance.new("Weld")
        Weld.Name = "WearWeld"
        Weld.Part0 = v10
        Weld.Part1 = v4
        Weld.C0 = v5
        Weld.Parent = v4
        v4.Parent = v10.Parent
    end

    return {kind = "cape", model = Model, root = v10}
end

local u56 = {}

function u56.hat_top(a1) -- Line: 641; upvalues: fromRGB (val), PIXEL (val)
    local v1 = fromRGB(28, 28, 32)
    local v2 = fromRGB(170, 30, 36)
    local v3 = Vector3.new(12, 1, 12) * PIXEL
    local v4 = Instance.new("Part")
    v4.Name = "Piece"
    v4.Size = v3
    v4.Color = v1
    v4.Material = Enum.Material.SmoothPlastic
    v4.TopSurface = Enum.SurfaceType.Smooth
    v4.BottomSurface = Enum.SurfaceType.Smooth
    v4.CanCollide = false
    v4.CanQuery = false
    v4.CanTouch = false
    v4.CastShadow = false
    v4.Massless = true
    v3 = CFrame.new(Vector3.new(0, 0.5, 0) * PIXEL)
    v4.CFrame = a1.CFrame * v3
    local Weld = Instance.new("Weld")
    Weld.Name = "WearWeld"
    Weld.Part0 = a1
    Weld.Part1 = v4
    Weld.C0 = v3
    Weld.Parent = v4
    v4.Parent = a1.Parent
    v3 = Vector3.new(8, 8, 8) * PIXEL
    v4 = Instance.new("Part")
    v4.Name = "Piece"
    v4.Size = v3
    v4.Color = v1
    v4.Material = Enum.Material.SmoothPlastic
    v4.TopSurface = Enum.SurfaceType.Smooth
    v4.BottomSurface = Enum.SurfaceType.Smooth
    v4.CanCollide = false
    v4.CanQuery = false
    v4.CanTouch = false
    v4.CastShadow = false
    v4.Massless = true
    v3 = CFrame.new(Vector3.new(0, 5, 0) * PIXEL)
    v4.CFrame = a1.CFrame * v3
    local Weld_2 = Instance.new("Weld")
    Weld_2.Name = "WearWeld"
    Weld_2.Part0 = a1
    Weld_2.Part1 = v4
    Weld_2.C0 = v3
    Weld_2.Parent = v4
    v4.Parent = a1.Parent
    v4 = Vector3.new(8.300000190734863, 1.5, 8.300000190734863) * PIXEL
    v1 = Instance.new("Part")
    v1.Name = "Piece"
    v1.Size = v4
    v1.Color = v2
    v1.Material = Enum.Material.SmoothPlastic
    v1.TopSurface = Enum.SurfaceType.Smooth
    v1.BottomSurface = Enum.SurfaceType.Smooth
    v1.CanCollide = false
    v1.CanQuery = false
    v1.CanTouch = false
    v1.CastShadow = false
    v1.Massless = true
    v4 = CFrame.new(Vector3.new(0, 1.75, 0) * PIXEL)
    v1.CFrame = a1.CFrame * v4
    local Weld_3 = Instance.new("Weld")
    Weld_3.Name = "WearWeld"
    Weld_3.Part0 = a1
    Weld_3.Part1 = v1
    Weld_3.C0 = v4
    Weld_3.Parent = v1
    v1.Parent = a1.Parent
end

function u56.hat_propeller(a1) -- Line: 647; upvalues: fromRGB (val), PIXEL (val), box (val)
    local Weld_4, Weld_5, v1, v2, v3, v4
    local v5 = {
        fromRGB(220, 50, 50),
        fromRGB(250, 210, 50),
        fromRGB(50, 110, 230),
        (fromRGB(70, 190, 70)),
    }

    for i, j in {{-1, -1}, {1, -1}, {1, 1}, {-1, 1}} do
        v2 = Vector3.new(j[1] * 2.25, 0.5, j[2] * 2.25)
        v3 = v5[i]
        v1 = Vector3.new(4.5, 3, 4.5) * PIXEL
        v4 = Instance.new("Part")
        v4.Name = "Piece"
        v4.Size = v1
        v4.Color = v3
        v4.Material = Enum.Material.SmoothPlastic
        v4.TopSurface = Enum.SurfaceType.Smooth
        v4.BottomSurface = Enum.SurfaceType.Smooth
        v4.CanCollide = false
        v4.CanQuery = false
        v4.CanTouch = false
        v4.CastShadow = false
        v4.Massless = true
        v1 = CFrame.new(v2 * PIXEL)
        v4.CFrame = a1.CFrame * v1
        Weld_5 = Instance.new("Weld")
        Weld_5.Name = "WearWeld"
        Weld_5.Part0 = a1
        Weld_5.Part1 = v4
        Weld_5.C0 = v1
        Weld_5.Parent = v4
        v4.Parent = a1.Parent
    end

    local v6 = v5[1]
    local v7 = Vector3.new(6, 1.5, 6) * PIXEL
    local v8 = Instance.new("Part")
    v8.Name = "Piece"
    v8.Size = v7
    v8.Color = v6
    v8.Material = Enum.Material.SmoothPlastic
    v8.TopSurface = Enum.SurfaceType.Smooth
    v8.BottomSurface = Enum.SurfaceType.Smooth
    v8.CanCollide = false
    v8.CanQuery = false
    v8.CanTouch = false
    v8.CastShadow = false
    v8.Massless = true
    v7 = CFrame.new(Vector3.new(0, 2.75, 0) * PIXEL)
    v8.CFrame = a1.CFrame * v7
    local Weld = Instance.new("Weld")
    Weld.Name = "WearWeld"
    Weld.Part0 = a1
    Weld.Part1 = v8
    Weld.C0 = v7
    Weld.Parent = v8
    v8.Parent = a1.Parent
    v6 = v5[3]
    v7 = Vector3.new(8, 0.6000000238418579, 3) * PIXEL
    v8 = Instance.new("Part")
    v8.Name = "Piece"
    v8.Size = v7
    v8.Color = v6
    v8.Material = Enum.Material.SmoothPlastic
    v8.TopSurface = Enum.SurfaceType.Smooth
    v8.BottomSurface = Enum.SurfaceType.Smooth
    v8.CanCollide = false
    v8.CanQuery = false
    v8.CanTouch = false
    v8.CastShadow = false
    v8.Massless = true
    v7 = CFrame.new(Vector3.new(0, -0.699999988079071, -5.5) * PIXEL)
    v8.CFrame = a1.CFrame * v7
    local Weld_2 = Instance.new("Weld")
    Weld_2.Name = "WearWeld"
    Weld_2.Part0 = a1
    Weld_2.Part1 = v8
    Weld_2.C0 = v7
    Weld_2.Parent = v8
    v8.Parent = a1.Parent
    local v9 = fromRGB(200, 200, 205)

    box(a1, Vector3.new(1, 2, 1), Vector3.new(0, 4.5, 0), v9, Enum.Material.Metal)

    v8 = fromRGB(250, 210, 50)
    v7 = Vector3.new(1.399999976158142, 0.6000000238418579, 1.399999976158142) * PIXEL
    v6 = Instance.new("Part")
    v6.Name = "Spin"
    v6.Size = v7
    v6.Color = v8
    v6.Material = Enum.Material.SmoothPlastic
    v6.TopSurface = Enum.SurfaceType.Smooth
    v6.BottomSurface = Enum.SurfaceType.Smooth
    v6.CanCollide = false
    v6.CanQuery = false
    v6.CanTouch = false
    v6.CastShadow = false
    v6.Massless = true
    v7 = CFrame.new(Vector3.new(0, 5.800000190734863, 0) * PIXEL)
    v6.CFrame = a1.CFrame * v7
    local Weld_3 = Instance.new("Weld")
    Weld_3.Name = "WearWeld"
    Weld_3.Part0 = a1
    Weld_3.Part1 = v6
    Weld_3.C0 = v7
    Weld_3.Parent = v6
    v6.Parent = a1.Parent
    v8 = {-1, 1}
    v7 = nil
    local v10 = nil

    for k, n in v8, v7, v10 do
        v4 = Vector3.new(4.5, 0.4000000059604645, 1.399999976158142) * PIXEL
        v1 = v5[if not (n < 0) then 3 else 1]
        v3 = Instance.new("Part")
        v3.Name = "Blade"
        v3.Size = v4
        v3.Color = v1
        v3.Material = Enum.Material.SmoothPlastic
        v3.TopSurface = Enum.SurfaceType.Smooth
        v3.BottomSurface = Enum.SurfaceType.Smooth
        v3.CanCollide = false
        v3.CanQuery = false
        v3.CanTouch = false
        v3.CastShadow = false
        v3.Massless = true
        v4 = (CFrame.new(n * 2.6 * PIXEL, 0, 0)) * CFrame.Angles(n * 0.25, 0, 0)
        v3.CFrame = v6.CFrame * v4
        Weld_4 = Instance.new("Weld")
        Weld_4.Name = "WearWeld"
        Weld_4.Part0 = v6
        Weld_4.Part1 = v3
        Weld_4.C0 = v4
        Weld_4.Parent = v3
        v3.Parent = v11.Parent
    end
end

function u56.hat_pumpkin(a1) -- Line: 671; upvalues: fromRGB (val), PIXEL (val), box (val)
    local Weld_2, v1, v2, v3
    local v4 = fromRGB(226, 120, 22)
    local v5 = fromRGB(190, 92, 14)
    local v6 = fromRGB(255, 210, 70)
    local v7 = Vector3.new(10, 10, 10) * PIXEL
    local v8 = Instance.new("Part")
    v8.Name = "Piece"
    v8.Size = v7
    v8.Color = v4
    v8.Material = Enum.Material.SmoothPlastic
    v8.TopSurface = Enum.SurfaceType.Smooth
    v8.BottomSurface = Enum.SurfaceType.Smooth
    v8.CanCollide = false
    v8.CanQuery = false
    v8.CanTouch = false
    v8.CastShadow = false
    v8.Massless = true
    v7 = CFrame.new(Vector3.new(0, -3.5, 0) * PIXEL)
    v8.CFrame = a1.CFrame * v7
    local Weld = Instance.new("Weld")
    Weld.Name = "WearWeld"
    Weld.Part0 = a1
    Weld.Part1 = v8
    Weld.C0 = v7
    Weld.Parent = v8
    v8.Parent = a1.Parent

    for i, j in {-2.75, 2.75} do
        v3 = Vector3.new(j, -3.5, 0)
        v1 = Vector3.new(1, 10.199999809265137, 10.199999809265137) * PIXEL
        v4 = Instance.new("Part")
        v4.Name = "Piece"
        v4.Size = v1
        v4.Color = v5
        v4.Material = Enum.Material.SmoothPlastic
        v4.TopSurface = Enum.SurfaceType.Smooth
        v4.BottomSurface = Enum.SurfaceType.Smooth
        v4.CanCollide = false
        v4.CanQuery = false
        v4.CanTouch = false
        v4.CastShadow = false
        v4.Massless = true
        v1 = CFrame.new(v3 * PIXEL)
        v4.CFrame = a1.CFrame * v1
        Weld_2 = Instance.new("Weld")
        Weld_2.Name = "WearWeld"
        Weld_2.Part0 = a1
        Weld_2.Part1 = v4
        Weld_2.C0 = v1
        Weld_2.Parent = v4
        v4.Parent = a1.Parent
    end

    for k, n in {-2.5, 2.5} do
        v2 = Vector3.new(n, -2.5, -5.1)
        box(a1, Vector3.new(2, 2, 0.4000000059604645), v2, v6, Enum.Material.Neon)
    end

    box(a1, Vector3.new(6, 1, 0.4000000059604645), Vector3.new(0, -6.5, -5.099999904632568), v6, Enum.Material.Neon)

    for m, i5 in {-2, 0, 2} do
        v2 = Vector3.new(i5, -5.5, -5.1)
        box(a1, Vector3.new(1, 1, 0.4000000059604645), v2, v6, Enum.Material.Neon)
    end

    box(a1, Vector3.new(1.5, 2, 1.5), Vector3.new(0, 2.5, 0), fromRGB(80, 110, 40))
end

function u56.hat_viking(a1) -- Line: 689; upvalues: fromRGB (val), box (val), PIXEL (val)
    local Weld_3, Weld_4, Weld_5, v1, v2, v3
    local v4 = fromRGB(150, 154, 162)
    local v5 = fromRGB(120, 80, 40)
    local v6 = fromRGB(236, 226, 196)
    local v7 = fromRGB(200, 186, 150)

    box(a1, Vector3.new(9.600000381469727, 4, 9.600000381469727), Vector3.new(0, 0, 0), v4, Enum.Material.Metal)
    box(a1, Vector3.new(7, 1.5, 7), Vector3.new(0, 2.75, 0), v4, Enum.Material.Metal)

    local v8 = Vector3.new(10, 1, 10) * PIXEL
    v4 = Instance.new("Part")
    v4.Name = "Piece"
    v4.Size = v8
    v4.Color = v5
    v4.Material = Enum.Material.SmoothPlastic
    v4.TopSurface = Enum.SurfaceType.Smooth
    v4.BottomSurface = Enum.SurfaceType.Smooth
    v4.CanCollide = false
    v4.CanQuery = false
    v4.CanTouch = false
    v4.CastShadow = false
    v4.Massless = true
    v8 = CFrame.new(Vector3.new(0, -1.5, 0) * PIXEL)
    v4.CFrame = a1.CFrame * v8
    local Weld = Instance.new("Weld")
    Weld.Name = "WearWeld"
    Weld.Part0 = a1
    Weld.Part1 = v4
    Weld.C0 = v8
    Weld.Parent = v4
    v4.Parent = a1.Parent
    local v9 = Vector3.new(1, 3.5, 10) * PIXEL
    v8 = Instance.new("Part")
    v8.Name = "Piece"
    v8.Size = v9
    v8.Color = v5
    v8.Material = Enum.Material.SmoothPlastic
    v8.TopSurface = Enum.SurfaceType.Smooth
    v8.BottomSurface = Enum.SurfaceType.Smooth
    v8.CanCollide = false
    v8.CanQuery = false
    v8.CanTouch = false
    v8.CastShadow = false
    v8.Massless = true
    v9 = CFrame.new(Vector3.new(0, 1, 0) * PIXEL)
    v8.CFrame = a1.CFrame * v9
    local Weld_2 = Instance.new("Weld")
    Weld_2.Name = "WearWeld"
    Weld_2.Part0 = a1
    Weld_2.Part1 = v8
    Weld_2.C0 = v9
    Weld_2.Parent = v8
    v8.Parent = a1.Parent

    for i, j in {-1, 1} do
        v1 = Vector3.new(j * 5.5, 0, 0)
        v2 = Vector3.new(2, 2, 2) * PIXEL
        v5 = Instance.new("Part")
        v5.Name = "Piece"
        v5.Size = v2
        v5.Color = v6
        v5.Material = Enum.Material.SmoothPlastic
        v5.TopSurface = Enum.SurfaceType.Smooth
        v5.BottomSurface = Enum.SurfaceType.Smooth
        v5.CanCollide = false
        v5.CanQuery = false
        v5.CanTouch = false
        v5.CastShadow = false
        v5.Massless = true
        v2 = CFrame.new(v1 * PIXEL)
        v5.CFrame = a1.CFrame * v2
        Weld_3 = Instance.new("Weld")
        Weld_3.Name = "WearWeld"
        Weld_3.Part0 = a1
        Weld_3.Part1 = v5
        Weld_3.C0 = v2
        Weld_3.Parent = v5
        v5.Parent = a1.Parent
        v1 = Vector3.new(j * 7, 2, 0)
        v3 = Vector3.new(2, 3, 2) * PIXEL
        v2 = Instance.new("Part")
        v2.Name = "Piece"
        v2.Size = v3
        v2.Color = v6
        v2.Material = Enum.Material.SmoothPlastic
        v2.TopSurface = Enum.SurfaceType.Smooth
        v2.BottomSurface = Enum.SurfaceType.Smooth
        v2.CanCollide = false
        v2.CanQuery = false
        v2.CanTouch = false
        v2.CastShadow = false
        v2.Massless = true
        v3 = CFrame.new(v1 * PIXEL)
        v2.CFrame = a1.CFrame * v3
        Weld_4 = Instance.new("Weld")
        Weld_4.Name = "WearWeld"
        Weld_4.Part0 = a1
        Weld_4.Part1 = v2
        Weld_4.C0 = v3
        Weld_4.Parent = v2
        v2.Parent = a1.Parent
        v1 = Vector3.new(j * 7.5, 4.5, 0)
        v3 = Vector3.new(1, 2, 1) * PIXEL
        v2 = Instance.new("Part")
        v2.Name = "Piece"
        v2.Size = v3
        v2.Color = v7
        v2.Material = Enum.Material.SmoothPlastic
        v2.TopSurface = Enum.SurfaceType.Smooth
        v2.BottomSurface = Enum.SurfaceType.Smooth
        v2.CanCollide = false
        v2.CanQuery = false
        v2.CanTouch = false
        v2.CastShadow = false
        v2.Massless = true
        v3 = CFrame.new(v1 * PIXEL)
        v2.CFrame = a1.CFrame * v3
        Weld_5 = Instance.new("Weld")
        Weld_5.Name = "WearWeld"
        Weld_5.Part0 = a1
        Weld_5.Part1 = v2
        Weld_5.C0 = v3
        Weld_5.Parent = v2
        v2.Parent = a1.Parent
    end
end

function u56.hat_crown(a1) -- Line: 702; upvalues: fromRGB (val), box (val), PIXEL (val)
    local v1
    local v2 = fromRGB(250, 196, 40)
    local v3 = fromRGB(220, 30, 50)
    local v4 = fromRGB(40, 90, 230)

    box(a1, Vector3.new(10, 2.5, 1), Vector3.new(0, 0, -4.5), v2, Enum.Material.Metal)
    box(a1, Vector3.new(10, 2.5, 1), Vector3.new(0, 0, 4.5), v2, Enum.Material.Metal)
    box(a1, Vector3.new(1, 2.5, 8), Vector3.new(-4.5, 0, 0), v2, Enum.Material.Metal)
    box(a1, Vector3.new(1, 2.5, 8), Vector3.new(4.5, 0, 0), v2, Enum.Material.Metal)

    for i, j in {{-4.5, -4.5}, {4.5, -4.5}, {-4.5, 4.5}, {4.5, 4.5}, {0, -4.5}, {0, 4.5}, {-4.5, 0}, {4.5, 0}} do
        v1 = Vector3.new(j[1], 2.25, j[2])
        box(a1, Vector3.new(1, 2, 1), v1, v2, Enum.Material.Metal)
    end

    box(a1, Vector3.new(1.600000023841858, 1.600000023841858, 0.4000000059604645), Vector3.new(0, 0, -5.099999904632568), v3, Enum.Material.Neon)

    local v5 = Vector3.new(1.2000000476837158, 1.2000000476837158, 0.4000000059604645) * PIXEL
    v3 = Instance.new("Part")
    v3.Name = "Piece"
    v3.Size = v5
    v3.Color = v4
    v3.Material = Enum.Material.SmoothPlastic
    v3.TopSurface = Enum.SurfaceType.Smooth
    v3.BottomSurface = Enum.SurfaceType.Smooth
    v3.CanCollide = false
    v3.CanQuery = false
    v3.CanTouch = false
    v3.CastShadow = false
    v3.Massless = true
    v2 = CFrame.new(Vector3.new(-2.5, 0, -5.099999904632568) * PIXEL)
    v3.CFrame = a1.CFrame * v2
    local Weld = Instance.new("Weld")
    Weld.Name = "WearWeld"
    Weld.Part0 = a1
    Weld.Part1 = v3
    Weld.C0 = v2
    Weld.Parent = v3
    v3.Parent = a1.Parent
    local v6 = Vector3.new(1.2000000476837158, 1.2000000476837158, 0.4000000059604645) * PIXEL
    v5 = Instance.new("Part")
    v5.Name = "Piece"
    v5.Size = v6
    v5.Color = v4
    v5.Material = Enum.Material.SmoothPlastic
    v5.TopSurface = Enum.SurfaceType.Smooth
    v5.BottomSurface = Enum.SurfaceType.Smooth
    v5.CanCollide = false
    v5.CanQuery = false
    v5.CanTouch = false
    v5.CastShadow = false
    v5.Massless = true
    v6 = CFrame.new(Vector3.new(2.5, 0, -5.099999904632568) * PIXEL)
    v5.CFrame = a1.CFrame * v6
    local Weld_2 = Instance.new("Weld")
    Weld_2.Name = "WearWeld"
    Weld_2.Part0 = a1
    Weld_2.Part1 = v5
    Weld_2.C0 = v6
    Weld_2.Parent = v5
    v5.Parent = a1.Parent
end

function u56.hat_grandmaster_crown(a1) -- Line: 730; upvalues: fromRGB (val), box (val)
    local v1 = fromRGB(36, 20, 56)
    local v2 = fromRGB(255, 206, 54)
    local v3 = fromRGB(255, 62, 108)
    local v4 = fromRGB(90, 232, 255)

    box(a1, Vector3.new(10.199999809265137, 2.799999952316284, 1.2000000476837158), Vector3.new(0, 0, -4.599999904632568), v1, Enum.Material.Metal)
    box(a1, Vector3.new(10.199999809265137, 2.799999952316284, 1.2000000476837158), Vector3.new(0, 0, 4.599999904632568), v1, Enum.Material.Metal)
    box(a1, Vector3.new(1.2000000476837158, 2.799999952316284, 8.199999809265137), Vector3.new(-4.599999904632568, 0, 0), v1, Enum.Material.Metal)
    box(a1, Vector3.new(1.2000000476837158, 2.799999952316284, 8.199999809265137), Vector3.new(4.599999904632568, 0, 0), v1, Enum.Material.Metal)
    box(a1, Vector3.new(10.399999618530273, 0.699999988079071, 10.399999618530273), Vector3.new(0, -1.2000000476837158, 0), v2, Enum.Material.Neon)

    for i, j in {
        {-4.6, -4.6, 2.6},
        {4.6, -4.6, 2.6},
        {-4.6, 4.6, 2.4},
        {4.6, 4.6, 2.4},
        {0, -4.6, 3.8},
        {0, 4.6, 2.6},
        {-4.6, 0, 2.8},
        {4.6, 0, 2.8},
    } do
        box(a1, Vector3.new(1.2, j[3], 1.2), Vector3.new(j[1], 1.4 + j[3] / 2, j[2]), v2, Enum.Material.Metal)
    end

    box(a1, Vector3.new(2, 2, 0.5), Vector3.new(0, 0.4000000059604645, -5.300000190734863), v3, Enum.Material.Neon)
    box(a1, Vector3.new(1.2000000476837158, 1.2000000476837158, 0.5), Vector3.new(-2.799999952316284, 0.20000000298023224, -5.300000190734863), v4, Enum.Material.Neon)
    box(a1, Vector3.new(1.2000000476837158, 1.2000000476837158, 0.5), Vector3.new(2.799999952316284, 0.20000000298023224, -5.300000190734863), v4, Enum.Material.Neon)
    box(a1, Vector3.new(1.399999976158142, 2.200000047683716, 1.399999976158142), Vector3.new(0, 5.800000190734863, -4.400000095367432), v3, Enum.Material.Neon)
end

function u56.hat_beanie(a1) -- Line: 764; upvalues: fromRGB (val), PIXEL (val)
    local v1 = fromRGB(196, 40, 44)
    local v2 = fromRGB(150, 26, 30)
    local v3 = fromRGB(236, 236, 236)
    local v4 = Vector3.new(9, 1.5, 9) * PIXEL
    local v5 = Instance.new("Part")
    v5.Name = "Piece"
    v5.Size = v4
    v5.Color = v2
    v5.Material = Enum.Material.SmoothPlastic
    v5.TopSurface = Enum.SurfaceType.Smooth
    v5.BottomSurface = Enum.SurfaceType.Smooth
    v5.CanCollide = false
    v5.CanQuery = false
    v5.CanTouch = false
    v5.CastShadow = false
    v5.Massless = true
    v4 = CFrame.new(Vector3.new(0, -1.25, 0) * PIXEL)
    v5.CFrame = a1.CFrame * v4
    local Weld = Instance.new("Weld")
    Weld.Name = "WearWeld"
    Weld.Part0 = a1
    Weld.Part1 = v5
    Weld.C0 = v4
    Weld.Parent = v5
    v5.Parent = a1.Parent
    v5 = Vector3.new(8.600000381469727, 2, 8.600000381469727) * PIXEL
    v2 = Instance.new("Part")
    v2.Name = "Piece"
    v2.Size = v5
    v2.Color = v1
    v2.Material = Enum.Material.SmoothPlastic
    v2.TopSurface = Enum.SurfaceType.Smooth
    v2.BottomSurface = Enum.SurfaceType.Smooth
    v2.CanCollide = false
    v2.CanQuery = false
    v2.CanTouch = false
    v2.CastShadow = false
    v2.Massless = true
    v5 = CFrame.new(Vector3.new(0, 0.5, 0) * PIXEL)
    v2.CFrame = a1.CFrame * v5
    local Weld_2 = Instance.new("Weld")
    Weld_2.Name = "WearWeld"
    Weld_2.Part0 = a1
    Weld_2.Part1 = v2
    Weld_2.C0 = v5
    Weld_2.Parent = v2
    v2.Parent = a1.Parent
    v4 = Vector3.new(8.699999809265137, 0.800000011920929, 8.699999809265137) * PIXEL
    v5 = Instance.new("Part")
    v5.Name = "Piece"
    v5.Size = v4
    v5.Color = v3
    v5.Material = Enum.Material.SmoothPlastic
    v5.TopSurface = Enum.SurfaceType.Smooth
    v5.BottomSurface = Enum.SurfaceType.Smooth
    v5.CanCollide = false
    v5.CanQuery = false
    v5.CanTouch = false
    v5.CastShadow = false
    v5.Massless = true
    v4 = CFrame.new(Vector3.new(0, 1.899999976158142, 0) * PIXEL)
    v5.CFrame = a1.CFrame * v4
    local Weld_3 = Instance.new("Weld")
    Weld_3.Name = "WearWeld"
    Weld_3.Part0 = a1
    Weld_3.Part1 = v5
    Weld_3.C0 = v4
    Weld_3.Parent = v5
    v5.Parent = a1.Parent
    v4 = Vector3.new(7.599999904632568, 1.2000000476837158, 7.599999904632568) * PIXEL
    v5 = Instance.new("Part")
    v5.Name = "Piece"
    v5.Size = v4
    v5.Color = v1
    v5.Material = Enum.Material.SmoothPlastic
    v5.TopSurface = Enum.SurfaceType.Smooth
    v5.BottomSurface = Enum.SurfaceType.Smooth
    v5.CanCollide = false
    v5.CanQuery = false
    v5.CanTouch = false
    v5.CastShadow = false
    v5.Massless = true
    v4 = CFrame.new(Vector3.new(0, 2.9000000953674316, 0) * PIXEL)
    v5.CFrame = a1.CFrame * v4
    local Weld_4 = Instance.new("Weld")
    Weld_4.Name = "WearWeld"
    Weld_4.Part0 = a1
    Weld_4.Part1 = v5
    Weld_4.C0 = v4
    Weld_4.Parent = v5
    v5.Parent = a1.Parent
    v4 = Vector3.new(5, 0.800000011920929, 5) * PIXEL
    v5 = Instance.new("Part")
    v5.Name = "Piece"
    v5.Size = v4
    v5.Color = v1
    v5.Material = Enum.Material.SmoothPlastic
    v5.TopSurface = Enum.SurfaceType.Smooth
    v5.BottomSurface = Enum.SurfaceType.Smooth
    v5.CanCollide = false
    v5.CanQuery = false
    v5.CanTouch = false
    v5.CastShadow = false
    v5.Massless = true
    v4 = CFrame.new(Vector3.new(0, 3.9000000953674316, 0) * PIXEL)
    v5.CFrame = a1.CFrame * v4
    local Weld_5 = Instance.new("Weld")
    Weld_5.Name = "WearWeld"
    Weld_5.Part0 = a1
    Weld_5.Part1 = v5
    Weld_5.C0 = v4
    Weld_5.Parent = v5
    v5.Parent = a1.Parent
    v5 = Vector3.new(2.4000000953674316, 2.4000000953674316, 2.4000000953674316) * PIXEL
    v1 = Instance.new("Part")
    v1.Name = "Piece"
    v1.Size = v5
    v1.Color = v3
    v1.Material = Enum.Material.SmoothPlastic
    v1.TopSurface = Enum.SurfaceType.Smooth
    v1.BottomSurface = Enum.SurfaceType.Smooth
    v1.CanCollide = false
    v1.CanQuery = false
    v1.CanTouch = false
    v1.CastShadow = false
    v1.Massless = true
    v5 = CFrame.new(Vector3.new(0, 5.400000095367432, 0) * PIXEL)
    v1.CFrame = a1.CFrame * v5
    local Weld_6 = Instance.new("Weld")
    Weld_6.Name = "WearWeld"
    Weld_6.Part0 = a1
    Weld_6.Part1 = v1
    Weld_6.C0 = v5
    Weld_6.Parent = v1
    v1.Parent = a1.Parent
end

function u56.hat_cap(a1) -- Line: 774; upvalues: fromRGB (val), PIXEL (val)
    local v1 = fromRGB(40, 84, 196)
    local v2 = fromRGB(28, 58, 140)
    local v3 = fromRGB(240, 240, 240)
    local v4 = Vector3.new(8.800000190734863, 2.5, 8.800000190734863) * PIXEL
    local v5 = Instance.new("Part")
    v5.Name = "Piece"
    v5.Size = v4
    v5.Color = v1
    v5.Material = Enum.Material.SmoothPlastic
    v5.TopSurface = Enum.SurfaceType.Smooth
    v5.BottomSurface = Enum.SurfaceType.Smooth
    v5.CanCollide = false
    v5.CanQuery = false
    v5.CanTouch = false
    v5.CastShadow = false
    v5.Massless = true
    v4 = CFrame.new(Vector3.new(0, 0.25, 0) * PIXEL)
    v5.CFrame = a1.CFrame * v4
    local Weld = Instance.new("Weld")
    Weld.Name = "WearWeld"
    Weld.Part0 = a1
    Weld.Part1 = v5
    Weld.C0 = v4
    Weld.Parent = v5
    v5.Parent = a1.Parent
    v4 = Vector3.new(7, 1, 7) * PIXEL
    v5 = Instance.new("Part")
    v5.Name = "Piece"
    v5.Size = v4
    v5.Color = v1
    v5.Material = Enum.Material.SmoothPlastic
    v5.TopSurface = Enum.SurfaceType.Smooth
    v5.BottomSurface = Enum.SurfaceType.Smooth
    v5.CanCollide = false
    v5.CanQuery = false
    v5.CanTouch = false
    v5.CastShadow = false
    v5.Massless = true
    v4 = CFrame.new(Vector3.new(0, 2, 0) * PIXEL)
    v5.CFrame = a1.CFrame * v4
    local Weld_2 = Instance.new("Weld")
    Weld_2.Name = "WearWeld"
    Weld_2.Part0 = a1
    Weld_2.Part1 = v5
    Weld_2.C0 = v4
    Weld_2.Parent = v5
    v5.Parent = a1.Parent
    v5 = Vector3.new(9, 0.6000000238418579, 4) * PIXEL
    v1 = Instance.new("Part")
    v1.Name = "Piece"
    v1.Size = v5
    v1.Color = v2
    v1.Material = Enum.Material.SmoothPlastic
    v1.TopSurface = Enum.SurfaceType.Smooth
    v1.BottomSurface = Enum.SurfaceType.Smooth
    v1.CanCollide = false
    v1.CanQuery = false
    v1.CanTouch = false
    v1.CastShadow = false
    v1.Massless = true
    v5 = CFrame.new(Vector3.new(0, -0.699999988079071, -6) * PIXEL)
    v1.CFrame = a1.CFrame * v5
    local Weld_3 = Instance.new("Weld")
    Weld_3.Name = "WearWeld"
    Weld_3.Part0 = a1
    Weld_3.Part1 = v1
    Weld_3.C0 = v5
    Weld_3.Parent = v1
    v1.Parent = a1.Parent
    v4 = Vector3.new(3, 1.600000023841858, 0.4000000059604645) * PIXEL
    v5 = Instance.new("Part")
    v5.Name = "Piece"
    v5.Size = v4
    v5.Color = v3
    v5.Material = Enum.Material.SmoothPlastic
    v5.TopSurface = Enum.SurfaceType.Smooth
    v5.BottomSurface = Enum.SurfaceType.Smooth
    v5.CanCollide = false
    v5.CanQuery = false
    v5.CanTouch = false
    v5.CastShadow = false
    v5.Massless = true
    v4 = CFrame.new(Vector3.new(0, 0.5, -4.5) * PIXEL)
    v5.CFrame = a1.CFrame * v4
    local Weld_4 = Instance.new("Weld")
    Weld_4.Name = "WearWeld"
    Weld_4.Part0 = a1
    Weld_4.Part1 = v5
    Weld_4.C0 = v4
    Weld_4.Parent = v5
    v5.Parent = a1.Parent
    v5 = Vector3.new(1.2000000476837158, 0.6000000238418579, 1.2000000476837158) * PIXEL
    v3 = Instance.new("Part")
    v3.Name = "Piece"
    v3.Size = v5
    v3.Color = v2
    v3.Material = Enum.Material.SmoothPlastic
    v3.TopSurface = Enum.SurfaceType.Smooth
    v3.BottomSurface = Enum.SurfaceType.Smooth
    v3.CanCollide = false
    v3.CanQuery = false
    v3.CanTouch = false
    v3.CastShadow = false
    v3.Massless = true
    v5 = CFrame.new(Vector3.new(0, 2.799999952316284, 0) * PIXEL)
    v3.CFrame = a1.CFrame * v5
    local Weld_5 = Instance.new("Weld")
    Weld_5.Name = "WearWeld"
    Weld_5.Part0 = a1
    Weld_5.Part1 = v3
    Weld_5.C0 = v5
    Weld_5.Parent = v3
    v3.Parent = a1.Parent
end

function u56.hat_party(a1) -- Line: 783; upvalues: fromRGB (val), PIXEL (val), box (val)
    local Weld, v1, v2, v3, v4, v5
    local v6 = {fromRGB(240, 70, 150), fromRGB(250, 220, 60), (fromRGB(70, 170, 240))}
    local v7 = -0.5

    for i, j in {8.4, 7, 5.6, 4.2, 2.8, 1.6} do
        v4 = Vector3.new(j, 1.8, j)
        v5 = Vector3.new(0, v7 + 0.9, 0)
        v1 = v6[(i - 1) % #v6 + 1]
        v3 = v4 * PIXEL
        v2 = Instance.new("Part")
        v2.Name = "Piece"
        v2.Size = v3
        v2.Color = v1
        v2.Material = Enum.Material.SmoothPlastic
        v2.TopSurface = Enum.SurfaceType.Smooth
        v2.BottomSurface = Enum.SurfaceType.Smooth
        v2.CanCollide = false
        v2.CanQuery = false
        v2.CanTouch = false
        v2.CastShadow = false
        v2.Massless = true
        v3 = CFrame.new(v5 * PIXEL)
        v2.CFrame = a1.CFrame * v3
        Weld = Instance.new("Weld")
        Weld.Name = "WearWeld"
        Weld.Part0 = a1
        Weld.Part1 = v2
        Weld.C0 = v3
        Weld.Parent = v2
        v2.Parent = a1.Parent
        v7 = v7 + 1.8
    end

    local v8 = Vector3.new(0, v7 + 1, 0)
    box(a1, Vector3.new(2.4000000953674316, 2.4000000953674316, 2.4000000953674316), v8, fromRGB(255, 255, 255))
end

function u56.hat_cowboy(a1) -- Line: 793; upvalues: fromRGB (val), PIXEL (val)
    local Weld_4, Weld_5, v1, v2, v3
    local v4 = fromRGB(140, 92, 50)
    local v5 = fromRGB(104, 66, 34)
    local v6 = fromRGB(60, 40, 24)
    local v7 = Vector3.new(14, 0.800000011920929, 12) * PIXEL
    local v8 = Instance.new("Part")
    v8.Name = "Piece"
    v8.Size = v7
    v8.Color = v4
    v8.Material = Enum.Material.SmoothPlastic
    v8.TopSurface = Enum.SurfaceType.Smooth
    v8.BottomSurface = Enum.SurfaceType.Smooth
    v8.CanCollide = false
    v8.CanQuery = false
    v8.CanTouch = false
    v8.CastShadow = false
    v8.Massless = true
    v7 = CFrame.new(Vector3.new(0, 0, 0) * PIXEL)
    v8.CFrame = a1.CFrame * v7
    local Weld = Instance.new("Weld")
    Weld.Name = "WearWeld"
    Weld.Part0 = a1
    Weld.Part1 = v8
    Weld.C0 = v7
    Weld.Parent = v8
    v8.Parent = a1.Parent

    for i, j in {-1, 1} do
        v3 = Vector3.new(j * 7.2, 0.8, 0)
        v2 = Vector3.new(1, 1.600000023841858, 12) * PIXEL
        v1 = Instance.new("Part")
        v1.Name = "Piece"
        v1.Size = v2
        v1.Color = v5
        v1.Material = Enum.Material.SmoothPlastic
        v1.TopSurface = Enum.SurfaceType.Smooth
        v1.BottomSurface = Enum.SurfaceType.Smooth
        v1.CanCollide = false
        v1.CanQuery = false
        v1.CanTouch = false
        v1.CastShadow = false
        v1.Massless = true
        v2 = CFrame.new(v3 * PIXEL)
        v1.CFrame = a1.CFrame * v2
        Weld_5 = Instance.new("Weld")
        Weld_5.Name = "WearWeld"
        Weld_5.Part0 = a1
        Weld_5.Part1 = v1
        Weld_5.C0 = v2
        Weld_5.Parent = v1
        v1.Parent = a1.Parent
    end

    v8 = Vector3.new(8.399999618530273, 3.5, 8.399999618530273) * PIXEL
    v5 = Instance.new("Part")
    v5.Name = "Piece"
    v5.Size = v8
    v5.Color = v4
    v5.Material = Enum.Material.SmoothPlastic
    v5.TopSurface = Enum.SurfaceType.Smooth
    v5.BottomSurface = Enum.SurfaceType.Smooth
    v5.CanCollide = false
    v5.CanQuery = false
    v5.CanTouch = false
    v5.CastShadow = false
    v5.Massless = true
    v8 = CFrame.new(Vector3.new(0, 2.1500000953674316, 0) * PIXEL)
    v5.CFrame = a1.CFrame * v8
    local Weld_2 = Instance.new("Weld")
    Weld_2.Name = "WearWeld"
    Weld_2.Part0 = a1
    Weld_2.Part1 = v5
    Weld_2.C0 = v8
    Weld_2.Parent = v5
    v5.Parent = a1.Parent
    v7 = Vector3.new(8.600000381469727, 1, 8.600000381469727) * PIXEL
    v8 = Instance.new("Part")
    v8.Name = "Piece"
    v8.Size = v7
    v8.Color = v6
    v8.Material = Enum.Material.SmoothPlastic
    v8.TopSurface = Enum.SurfaceType.Smooth
    v8.BottomSurface = Enum.SurfaceType.Smooth
    v8.CanCollide = false
    v8.CanQuery = false
    v8.CanTouch = false
    v8.CastShadow = false
    v8.Massless = true
    v7 = CFrame.new(Vector3.new(0, 0.8999999761581421, 0) * PIXEL)
    v8.CFrame = a1.CFrame * v7
    local Weld_3 = Instance.new("Weld")
    Weld_3.Name = "WearWeld"
    Weld_3.Part0 = a1
    Weld_3.Part1 = v8
    Weld_3.C0 = v7
    Weld_3.Parent = v8
    v8.Parent = a1.Parent

    for k, n in {-1, 1} do
        v3 = Vector3.new(n * 2.4, 4.4, 0)
        v1 = Vector3.new(3.4000000953674316, 1, 8) * PIXEL
        v6 = Instance.new("Part")
        v6.Name = "Piece"
        v6.Size = v1
        v6.Color = v4
        v6.Material = Enum.Material.SmoothPlastic
        v6.TopSurface = Enum.SurfaceType.Smooth
        v6.BottomSurface = Enum.SurfaceType.Smooth
        v6.CanCollide = false
        v6.CanQuery = false
        v6.CanTouch = false
        v6.CastShadow = false
        v6.Massless = true
        v1 = CFrame.new(v3 * PIXEL)
        v6.CFrame = a1.CFrame * v1
        Weld_4 = Instance.new("Weld")
        Weld_4.Name = "WearWeld"
        Weld_4.Part0 = a1
        Weld_4.Part1 = v6
        Weld_4.C0 = v1
        Weld_4.Parent = v6
        v6.Parent = a1.Parent
    end
end

function u56.hat_wizard(a1) -- Line: 806; upvalues: fromRGB (val), PIXEL (val), box (val)
    local Weld_2, v1, v2, v3, v4, v5
    local v6 = fromRGB(84, 46, 168)
    local v7 = fromRGB(58, 30, 120)
    local v8 = fromRGB(255, 220, 70)
    local v9 = Vector3.new(12, 1, 12) * PIXEL
    local v10 = Instance.new("Part")
    v10.Name = "Piece"
    v10.Size = v9
    v10.Color = v7
    v10.Material = Enum.Material.SmoothPlastic
    v10.TopSurface = Enum.SurfaceType.Smooth
    v10.BottomSurface = Enum.SurfaceType.Smooth
    v10.CanCollide = false
    v10.CanQuery = false
    v10.CanTouch = false
    v10.CastShadow = false
    v10.Massless = true
    v9 = CFrame.new(Vector3.new(0, 0, 0) * PIXEL)
    v10.CFrame = a1.CFrame * v9
    local Weld = Instance.new("Weld")
    Weld.Name = "WearWeld"
    Weld.Part0 = a1
    Weld.Part1 = v10
    Weld.C0 = v9
    Weld.Parent = v10
    v10.Parent = a1.Parent
    v9 = 0.5
    local v11 = {{9, 0}, {7.4, 0.3}, {6, 0.9}, {4.6, 1.8}, {3.2, 3}, {2, 4.4}}
    local v12 = nil
    local v13 = nil

    for i, j in v11, v12, v13 do
        v1 = Vector3.new(j[1], 2.4, j[1])
        v2 = Vector3.new(0, v9 + 1.2, j[2])
        v3 = if i % 2 ~= 0 then v6 else v7
        v5 = v1 * PIXEL
        v4 = Instance.new("Part")
        v4.Name = "Piece"
        v4.Size = v5
        v4.Color = v3
        v4.Material = Enum.Material.SmoothPlastic
        v4.TopSurface = Enum.SurfaceType.Smooth
        v4.BottomSurface = Enum.SurfaceType.Smooth
        v4.CanCollide = false
        v4.CanQuery = false
        v4.CanTouch = false
        v4.CastShadow = false
        v4.Massless = true
        v5 = CFrame.new(v2 * PIXEL)
        v4.CFrame = v14.CFrame * v5
        Weld_2 = Instance.new("Weld")
        Weld_2.Name = "WearWeld"
        Weld_2.Part0 = v14
        Weld_2.Part1 = v4
        Weld_2.C0 = v5
        Weld_2.Parent = v4
        v4.Parent = v14.Parent
        v9 = v9 + 2.4
    end

    for k, n in {{-2.5, 2, -4.6}, {2, 4.5, -3.8}, {-1.2, 7, -3}, {3.2, 1.8, 1}} do
        v4 = Vector3.new(n[1], n[2], n[3])
        box(v14, Vector3.new(1, 1, 0.4000000059604645), v4, v8, Enum.Material.Neon)
    end
end

function u56.hat_halo(a1) -- Line: 825; upvalues: fromRGB (val), box (val)
    local v1
    local v2 = fromRGB(255, 214, 80)

    for i, j in {-4, 4} do
        v1 = Vector3.new(0, 2.5, j)
        box(a1, Vector3.new(9, 1, 1), v1, v2, Enum.Material.Neon)
    end

    for k, n in {-4, 4} do
        v1 = Vector3.new(n, 2.5, 0)
        box(a1, Vector3.new(1, 1, 7), v1, v2, Enum.Material.Neon)
    end
end

local function buildHat(a1) -- Line: 838; upvalues: u56 (val), PIXEL (val); types: a1: string
    local v1 = u56[a1]

    if not v1 then
        return nil
    end

    local Model = Instance.new("Model")
    Model.Name = "Hat"
    local v2 = Vector3.new(1, 1, 1) * PIXEL * 0.5
    local v3 = Color3.new(1, 1, 1)
    local v4 = Instance.new("Part")
    v4.Name = "HatRoot"
    v4.Size = v2
    v4.Color = v3
    v4.Material = Enum.Material.SmoothPlastic
    v4.TopSurface = Enum.SurfaceType.Smooth
    v4.BottomSurface = Enum.SurfaceType.Smooth
    v4.CanCollide = false
    v4.CanQuery = false
    v4.CanTouch = false
    v4.CastShadow = false
    v4.Massless = true
    v4.Transparency = 1
    v4.Parent = Model
    Model.PrimaryPart = v4

    v1(v4)

    return {kind = "hat", model = Model, root = v4}
end

u17.STRING_LENGTH = 30 * PIXEL
local u72 = {"front", "back", "left", "right", "top"}

local function face(a1, a2, a3, a4, a5)
    -- Line: 861
    -- upvalues: u17 (val), PIXEL (val)
    -- types: a1: userdata, a2: table, a3: string, a4: vector, a5: vector
    local color, v1, v2, v3, v4, v5, v6
    local v7 = #a2
    local v8 = 0
    local v9 = a2
    local v10 = nil

    for i, j in v9, v10 do
        v8 = math.max(v8, #j)
    end

    local X = if a3 == "left" then a5.Z else if a3 ~= "right" then a5.X else a5.Z
    local Z_2 = if a3 ~= "top" then a5.Y else a5.Z
    local v11 = X / v8
    local v12 = Z_2 / v7
    local v13, v14 = a3, a5

    for k, n in u17.rects(a2) do
        v10 = (n.x - 1 + n.w / 2 - v8 / 2) * v11
        v9 = (v7 / 2 - (n.y - 1 + n.h / 2)) * v12
        v1 = n.w * v11
        v2 = n.h * v12

        if v13 == "front" then
            v3 = Vector3.new(-v10, v9, -v14.Z / 2 - 0.15)
            v4 = Vector3.new(v1, v2, 0.3)
        elseif v13 == "back" then
            v3 = Vector3.new(v10, v9, v14.Z / 2 + 0.15)
            v4 = Vector3.new(v1, v2, 0.3)
        elseif v13 == "left" then
            v3 = Vector3.new(-v14.X / 2 - 0.15, v9, v10)
            v4 = Vector3.new(0.3, v2, v1)
        elseif v13 ~= "right" then
            v3 = Vector3.new(v10, v14.Y / 2 + 0.15, -v9)
            v4 = Vector3.new(v1, 0.3, v2)
        else
            v3 = Vector3.new(v14.X / 2 + 0.15, v9, -v10)
            v4 = Vector3.new(0.3, v2, v1)
        end

        v5 = v15 + v3
        color = n.color
        v6 = v4 * PIXEL
        v2 = Instance.new("Part")
        v2.Name = "Piece"
        v2.Size = v6
        v2.Color = color
        v2.Material = Enum.Material.SmoothPlastic
        v2.TopSurface = Enum.SurfaceType.Smooth
        v2.BottomSurface = Enum.SurfaceType.Smooth
        v2.CanCollide = false
        v2.CanQuery = false
        v2.CanTouch = false
        v2.CastShadow = false
        v2.Massless = true
        v1 = CFrame.new(v5 * PIXEL)
        v2.CFrame = v16.CFrame * v1
        v10 = Instance.new("Weld")
        v10.Name = "WearWeld"
        v10.Part0 = v16
        v10.Part1 = v2
        v10.C0 = v1
        v10.Parent = v2
        v2.Parent = v16.Parent
    end
end

local function cube(a1, a2, a3, a4, a5)
    -- Line: 893
    -- upvalues: PIXEL (val), u72 (val), face (val)
    -- types: a1: userdata, a2: vector, a3: vector, a4: userdata, a5: table
    local sides
    local v1 = a2 * PIXEL
    local v2 = Instance.new("Part")
    v2.Name = "Piece"
    v2.Size = v1
    v2.Color = a4
    v2.Material = Enum.Material.SmoothPlastic
    v2.TopSurface = Enum.SurfaceType.Smooth
    v2.BottomSurface = Enum.SurfaceType.Smooth
    v2.CanCollide = false
    v2.CanQuery = false
    v2.CanTouch = false
    v2.CastShadow = false
    v2.Massless = true
    v1 = CFrame.new(a3 * PIXEL)
    v2.CFrame = a1.CFrame * v1
    local Weld = Instance.new("Weld")
    Weld.Name = "WearWeld"
    Weld.Part0 = a1
    Weld.Part1 = v2
    Weld.C0 = v1
    Weld.Parent = v2
    v2.Parent = a1.Parent
    local v3 = nil
    local v4 = nil
    local v5 = a5

    for i, j in u72, v3, v4 do
        sides = v5[j] or (if j == "top" then nil else v5.sides)

        if sides then
            face(v6, sides, j, v7, v8)
        end
    end

    return v2
end

local function luckyFace(a1) -- Line: 911; types: a1: table
    local v1, v2, v3, v4
    local v5 = {}
    local v6 = nil
    local v7 = nil

    for i, j in a1.rows, v6, v7 do
        v3 = {}
        v4 = nil
        v1 = nil

        for k, n in j, v4, v1 do
            v2 = if n == "" then
                false
            else
                if n ~= a1.main then Color3.fromHex(n) else false
            v3[k] = v2
        end

        v5[i] = v3
    end

    return v5
end

function u56.hat_lucky(a1) -- Line: 924; upvalues: luckyFace (val), LuckyBlock (val), cube (val)
    local v1 = luckyFace(LuckyBlock.side)
    local v2 = luckyFace(LuckyBlock.top)
    local v3 = Color3.fromHex(LuckyBlock.side.main)
    local v4 = {sides = v1, top = v2}

    cube(a1, Vector3.new(10, 10, 10), Vector3.new(0, -3.5, 0), v3, v4)
end

local function mottled(a1, a2, a3, a4, a5)
    -- Line: 934
    -- upvalues: stamp (val)
    -- types: a1: number, a2: table, a3: number, a4: table?, a5: table?
    local v1, v2, v3, v4
    local v5 = {}
    local v6, v7, v8 = a1, a2, a3

    for i = 1, a1 do
        v4 = {}

        for j = 1, v6 do
            v3 = bit32.bxor(j * 73856093, i * 19349663, v8 * 83492791)
            v3 = ((bit32.bxor(v3, (bit32.rshift(v3, 13)))) % 1000003 * 7919 + 104729) % 1000003
            v1 = math.floor(v3 % 1000 / 1000 * #v7) + 1
            v2 = if v1 ~= 1 then v7[v1] else false
            v4[j] = v2
        end

        v5[i] = v4
    end

    if a4 and a5 then
        stamp(v5, a4, a5, 1, 1)
    end

    return v5
end

local function round(a1, a2, a3)
    -- Line: 956
    -- upvalues: PIXEL (val), box (val)
    -- types: a1: userdata, a2: number, a3: userdata
    local v1 = a2 + 5
    local v2 = Vector3.new(0, v1, 0)
    local v3 = Vector3.new(8, 8, 8) * PIXEL
    local v4 = Instance.new("Part")
    v4.Name = "Piece"
    v4.Size = v3
    v4.Color = a3
    v4.Material = Enum.Material.SmoothPlastic
    v4.TopSurface = Enum.SurfaceType.Smooth
    v4.BottomSurface = Enum.SurfaceType.Smooth
    v4.CanCollide = false
    v4.CanQuery = false
    v4.CanTouch = false
    v4.CastShadow = false
    v4.Massless = true
    v3 = CFrame.new(v2 * PIXEL)
    v4.CFrame = a1.CFrame * v3
    local Weld = Instance.new("Weld")
    Weld.Name = "WearWeld"
    Weld.Part0 = a1
    Weld.Part1 = v4
    Weld.C0 = v3
    Weld.Parent = v4
    v4.Parent = a1.Parent
    v2 = Vector3.new(0, v1, 0)
    v3 = Vector3.new(10, 6, 6) * PIXEL
    v4 = Instance.new("Part")
    v4.Name = "Piece"
    v4.Size = v3
    v4.Color = a3
    v4.Material = Enum.Material.SmoothPlastic
    v4.TopSurface = Enum.SurfaceType.Smooth
    v4.BottomSurface = Enum.SurfaceType.Smooth
    v4.CanCollide = false
    v4.CanQuery = false
    v4.CanTouch = false
    v4.CastShadow = false
    v4.Massless = true
    v3 = CFrame.new(v2 * PIXEL)
    v4.CFrame = a1.CFrame * v3
    local Weld_2 = Instance.new("Weld")
    Weld_2.Name = "WearWeld"
    Weld_2.Part0 = a1
    Weld_2.Part1 = v4
    Weld_2.C0 = v3
    Weld_2.Parent = v4
    v4.Parent = a1.Parent
    v2 = Vector3.new(0, v1, 0)
    v3 = Vector3.new(6, 10, 6) * PIXEL
    v4 = Instance.new("Part")
    v4.Name = "Piece"
    v4.Size = v3
    v4.Color = a3
    v4.Material = Enum.Material.SmoothPlastic
    v4.TopSurface = Enum.SurfaceType.Smooth
    v4.BottomSurface = Enum.SurfaceType.Smooth
    v4.CanCollide = false
    v4.CanQuery = false
    v4.CanTouch = false
    v4.CastShadow = false
    v4.Massless = true
    v3 = CFrame.new(v2 * PIXEL)
    v4.CFrame = a1.CFrame * v3
    local Weld_3 = Instance.new("Weld")
    Weld_3.Name = "WearWeld"
    Weld_3.Part0 = a1
    Weld_3.Part1 = v4
    Weld_3.C0 = v3
    Weld_3.Parent = v4
    v4.Parent = a1.Parent
    v2 = Vector3.new(0, v1, 0)
    v3 = Vector3.new(6, 6, 10) * PIXEL
    v4 = Instance.new("Part")
    v4.Name = "Piece"
    v4.Size = v3
    v4.Color = a3
    v4.Material = Enum.Material.SmoothPlastic
    v4.TopSurface = Enum.SurfaceType.Smooth
    v4.BottomSurface = Enum.SurfaceType.Smooth
    v4.CanCollide = false
    v4.CanQuery = false
    v4.CanTouch = false
    v4.CastShadow = false
    v4.Massless = true
    v3 = CFrame.new(v2 * PIXEL)
    v4.CFrame = a1.CFrame * v3
    local Weld_4 = Instance.new("Weld")
    Weld_4.Name = "WearWeld"
    Weld_4.Part0 = a1
    Weld_4.Part1 = v4
    Weld_4.C0 = v3
    Weld_4.Parent = v4
    v4.Parent = a1.Parent
    local v5 = Vector3.new(2, v1 + 2, -5.1)
    local v6 = Color3.new(1, 1, 1)

    box(a1, Vector3.new(1.5, 2, 0.4000000059604645), v5, a3:Lerp(v6, 0.6))
end

local u84 = {".XX.XX.", "XXXXXXX", "XXXXXXX", ".XXXXX.", "..XXX..", "...X..."}
local u91 = {"....X....", "...XXX...", "XXXXXXXXX", ".XXXXXXX.", "..XXXXX..", "..XX.XX..", ".XX...XX."}
local u99 = {"........", "..WWWW..", ".WW..WW.", ".....WW.", "....WW..", "...WW...", "........", "...WW..."}
local u108 = {}
u108.balloon_red = {
    color = fromRGB(222, 44, 44),
    build = function(a1, a2) -- Line: 1000; upvalues: round (val), fromRGB (val)
        round(a1, a2, fromRGB(222, 44, 44))
    end,
}
u108.balloon_sky = {
    color = fromRGB(90, 190, 250),
    build = function(a1, a2) -- Line: 1006; upvalues: round (val), fromRGB (val)
        round(a1, a2, fromRGB(90, 190, 250))
    end,
}
u108.balloon_heart = {
    color = fromRGB(246, 90, 160),
    build = function(a1, a2) -- Line: 1012; upvalues: fromRGB (val), shape (val), fromRows (val), u84 (val), box (val)
        local v1 = fromRGB(246, 90, 160)
        shape(
            a1,
            fromRows(
                u84,
                {X = v1}
            ),
            1.5,
            4,
            a2
        )

        local v2 = Vector3.new(2.25, a2 + 6.75, -2.2)
        local v3 = fromRGB(255, 255, 255)

        box(a1, Vector3.new(1.5, 1.5, 0.4000000059604645), v2, v1:Lerp(v3, 0.6))
    end,
}
u108.balloon_gold_heart = {
    color = fromRGB(255, 196, 36),
    build = function(a1, a2) -- Line: 1027; upvalues: fromRGB (val), shape (val), fromRows (val), u84 (val), box (val)
        local v1 = fromRGB(255, 196, 36)
        shape(
            a1,
            fromRows(
                u84,
                {X = v1}
            ),
            1.5,
            4,
            a2
        )

        local v2 = Vector3.new(2.25, a2 + 6.75, -2.2)
        local v3 = fromRGB(255, 255, 255)

        box(a1, Vector3.new(1.5, 1.5, 0.4000000059604645), v2, v1:Lerp(v3, 0.6))

        v2 = Vector3.new(1.875, a2 + 7.125, -2.5)
        box(a1, Vector3.new(0.75, 0.75, 0.20000000298023224), v2, fromRGB(255, 255, 255))
    end,
}
u108.balloon_star = {
    color = fromRGB(255, 206, 40),
    build = function(a1, a2) -- Line: 1042; upvalues: fromRGB (val), shape (val), fromRows (val), u91 (val)
        shape(
            a1,
            fromRows(
                u91,
                {X = fromRGB(255, 206, 40)}
            ),
            1.5,
            4,
            a2
        )

        shape(
            a1,
            fromRows(
                {"XXX", ".X."},
                {X = fromRGB(255, 236, 140)}
            ),
            1.5,
            4.4,
            a2 + 6
        )
    end,
}
u108.balloon_creeper = {
    color = fromRGB(176, 184, 198),
    build = function(a1, a2)
        -- Line: 1052
        -- upvalues: fromRGB (val), cube (val), fromRows (val), mottled (val), PIXEL (val), box (val)
        local v1 = fromRGB(176, 184, 198)
        local v2 = fromRGB(214, 220, 230)
        local v3 = fromRGB(112, 120, 136)
        local v4 = fromRGB(242, 190, 50)
        local v5 = fromRGB(22, 24, 30)
        local v6 = fromRGB(206, 40, 44)
        local v7 = Vector3.new(0, a2 + 5, 0)
        local v8 = {L = v2, D = v3, G = v4, K = v5}
        local v9 = {
            front = fromRows(
                {
                    "GGGGGGGG",
                    "...LD...",
                    "...LD...",
                    "KKKLDKKK",
                    "...LD...",
                    ".K.LD.K.",
                    ".K.LD.K.",
                    "GGGGGGGG",
                },
                v8
            ),
            sides = fromRows(
                {
                    "GGGGGGGG",
                    "........",
                    ".D....D.",
                    "........",
                    "........",
                    ".D....D.",
                    "........",
                    "GGGGGGGG",
                },
                v8
            ),
            back = mottled(
                8,
                {v1, v1, v2, v3},
                43
            ),
            top = fromRows(
                {
                    "GGGGGGGG",
                    "G..LD..G",
                    "G..LD..G",
                    "G..LD..G",
                    "G..LD..G",
                    "G..LD..G",
                    "G..LD..G",
                    "GGGGGGGG",
                },
                v8
            ),
        }

        cube(a1, Vector3.new(10, 10, 10), v7, v1, v9)

        local v10 = Vector3.new(0, a2 + 10 + 1.5, -1)
        local v11 = Vector3.new(2, 3, 2) * PIXEL
        v8 = Instance.new("Part")
        v8.Name = "Piece"
        v8.Size = v11
        v8.Color = v6
        v8.Material = Enum.Material.SmoothPlastic
        v8.TopSurface = Enum.SurfaceType.Smooth
        v8.BottomSurface = Enum.SurfaceType.Smooth
        v8.CanCollide = false
        v8.CanQuery = false
        v8.CanTouch = false
        v8.CastShadow = false
        v8.Massless = true
        v7 = CFrame.new(v10 * PIXEL)
        v8.CFrame = a1.CFrame * v7
        v5 = Instance.new("Weld")
        v5.Name = "WearWeld"
        v5.Part0 = a1
        v5.Part1 = v8
        v5.C0 = v7
        v5.Parent = v8
        v8.Parent = a1.Parent
        v10 = Vector3.new(0, a2 + 10 + 3, 1)
        v11 = Vector3.new(2, 2, 4) * PIXEL
        v3 = Instance.new("Part")
        v3.Name = "Piece"
        v3.Size = v11
        v3.Color = v6
        v3.Material = Enum.Material.SmoothPlastic
        v3.TopSurface = Enum.SurfaceType.Smooth
        v3.BottomSurface = Enum.SurfaceType.Smooth
        v3.CanCollide = false
        v3.CanQuery = false
        v3.CanTouch = false
        v3.CastShadow = false
        v3.Massless = true
        v2 = CFrame.new(v10 * PIXEL)
        v3.CFrame = a1.CFrame * v2
        v1 = Instance.new("Weld")
        v1.Name = "WearWeld"
        v1.Part0 = a1
        v1.Part1 = v3
        v1.C0 = v2
        v1.Parent = v3
        v3.Parent = a1.Parent
        local v12 = Vector3.new(0, a2 + 10 + 2, 4)
        local v13 = fromRGB(0, 0, 0)

        box(a1, Vector3.new(2, 2, 2), v12, v6:Lerp(v13, 0.2))

        v10 = Vector3.new(0, a2 + 10 + 0.5, -1)
        v11 = Vector3.new(2.5, 1, 2.5) * PIXEL
        v6 = Instance.new("Part")
        v6.Name = "Piece"
        v6.Size = v11
        v6.Color = v4
        v6.Material = Enum.Material.SmoothPlastic
        v6.TopSurface = Enum.SurfaceType.Smooth
        v6.BottomSurface = Enum.SurfaceType.Smooth
        v6.CanCollide = false
        v6.CanQuery = false
        v6.CanTouch = false
        v6.CastShadow = false
        v6.Massless = true
        v11 = CFrame.new(v10 * PIXEL)
        v6.CFrame = a1.CFrame * v11
        local Weld = Instance.new("Weld")
        Weld.Name = "WearWeld"
        Weld.Part0 = a1
        Weld.Part1 = v6
        Weld.C0 = v11
        Weld.Parent = v6
        v6.Parent = a1.Parent
    end,
}
u108.balloon_pig = {
    color = fromRGB(240, 160, 160),
    build = function(a1, a2) -- Line: 1100; upvalues: fromRGB (val), cube (val), mottled (val), PIXEL (val), box (val)
        local v1 = fromRGB(240, 160, 160)
        local v2 = fromRGB(206, 120, 124)
        local v3 = fromRGB(244, 186, 186)
        local v4 = Vector3.new(0, a2 + 5, 0)
        local v5 = {
            front = mottled(
                8,
                {v1, v1, v2},
                21,
                {"........", "........", "........", "WK....KW"},
                {W = fromRGB(250, 250, 250), K = fromRGB(30, 22, 30)}
            ),
            sides = mottled(
                8,
                {v1, v1, v1, v2},
                22
            ),
        }
        local v6 = {v1, v1, v2}
        v5.top = mottled(8, v6, 23)

        cube(a1, Vector3.new(10, 10, 10), v4, v1, v5)

        local v7 = Vector3.new(0, v4.Y - 1.5, -5.75)
        local v8 = Vector3.new(5, 3.5, 1.5) * PIXEL
        v4 = Instance.new("Part")
        v4.Name = "Piece"
        v4.Size = v8
        v4.Color = v3
        v4.Material = Enum.Material.SmoothPlastic
        v4.TopSurface = Enum.SurfaceType.Smooth
        v4.BottomSurface = Enum.SurfaceType.Smooth
        v4.CanCollide = false
        v4.CanQuery = false
        v4.CanTouch = false
        v4.CastShadow = false
        v4.Massless = true
        v2 = CFrame.new(v7 * PIXEL)
        v4.CFrame = a1.CFrame * v2
        v1 = Instance.new("Weld")
        v1.Name = "WearWeld"
        v1.Part0 = a1
        v1.Part1 = v4
        v1.C0 = v2
        v1.Parent = v4
        v4.Parent = a1.Parent

        for i, j in {-1.25, 1.25} do
            v6 = v7 + Vector3.new(j, 0, -0.85)
            box(a1, Vector3.new(1.25, 1.75, 0.30000001192092896), v6, fromRGB(150, 76, 84))
        end
    end,
}
u108.balloon_slime = {
    color = fromRGB(110, 200, 90),
    build = function(a1, a2) -- Line: 1125; upvalues: cube (val), fromRGB (val), fromRows (val), box (val)
        local v1 = Vector3.new(0, a2 + 5, 0)
        local v2 = fromRGB(80, 170, 64)
        local v3 = {
            front = fromRows(
                {"......", ".KK.KK", ".KK.KK", "......", "...K..", "......"},
                {K = fromRGB(24, 60, 20)}
            ),
        }

        cube(a1, Vector3.new(6, 6, 6), v1, v2, v3)

        local v4 = box(a1, Vector3.new(10, 10, 10), v1, fromRGB(130, 220, 110))
        v4.Transparency = 0.45

        v4:SetAttribute("BaseTransparency", 0.45)
    end,
}
u108.balloon_cake = {
    color = fromRGB(250, 246, 240),
    build = function(a1, a2) -- Line: 1145; upvalues: fromRGB (val), fromRows (val), cube (val), PIXEL (val)
        local Weld, v1
        local v2 = fromRGB(250, 246, 240)
        local v3 = fromRGB(196, 130, 72)
        local v4 = fromRGB(200, 40, 50)
        local v5 = Vector3.new(0, a2 + 3.5, 0)
        local v6 = {
            sides = fromRows(
                {
                    "WWWWWWWWWWWW",
                    "WWSWWWWSWWWW",
                    "SSSSWSSSSSWS",
                    "SSSSSSSSSSSS",
                    "RRRRRRRRRRRR",
                    "SSSSSSSSSSSS",
                    "SSSSSSSSSSSS",
                },
                {W = v2, R = v4}
            ),
        }

        cube(a1, Vector3.new(12, 7, 12), v5, v3, v6)

        local v7 = Vector3.new(0, a2 + 7 - 0.2, 0)
        local v8 = Vector3.new(12.199999809265137, 0.6000000238418579, 12.199999809265137) * PIXEL
        local v9 = Instance.new("Part")
        v9.Name = "Piece"
        v9.Size = v8
        v9.Color = v2
        v9.Material = Enum.Material.SmoothPlastic
        v9.TopSurface = Enum.SurfaceType.Smooth
        v9.BottomSurface = Enum.SurfaceType.Smooth
        v9.CanCollide = false
        v9.CanQuery = false
        v9.CanTouch = false
        v9.CastShadow = false
        v9.Massless = true
        v5 = CFrame.new(v7 * PIXEL)
        v9.CFrame = a1.CFrame * v5
        v3 = Instance.new("Weld")
        v3.Name = "WearWeld"
        v3.Part0 = a1
        v3.Part1 = v9
        v3.C0 = v5
        v3.Parent = v9
        v9.Parent = a1.Parent

        for i, j in {
            Vector3.new(-3, 0, -2),
            Vector3.new(2.5, 0, -2.5),
            (Vector3.new(0, 0, 3)),
        } do
            v6 = Vector3.new(j.X, a2 + 7 + 1.05, j.Z)
            v1 = Vector3.new(1.5, 1.5, 1.5) * PIXEL
            v2 = Instance.new("Part")
            v2.Name = "Piece"
            v2.Size = v1
            v2.Color = v4
            v2.Material = Enum.Material.SmoothPlastic
            v2.TopSurface = Enum.SurfaceType.Smooth
            v2.BottomSurface = Enum.SurfaceType.Smooth
            v2.CanCollide = false
            v2.CanQuery = false
            v2.CanTouch = false
            v2.CastShadow = false
            v2.Massless = true
            v1 = CFrame.new(v6 * PIXEL)
            v2.CFrame = a1.CFrame * v1
            Weld = Instance.new("Weld")
            Weld.Name = "WearWeld"
            Weld.Part0 = a1
            Weld.Part1 = v2
            Weld.C0 = v1
            Weld.Parent = v2
            v2.Parent = a1.Parent
        end
    end,
}
u108.balloon_tnt = {
    color = fromRGB(206, 50, 36),
    build = function(a1, a2) -- Line: 1169; upvalues: fromRGB (val), fromRows (val), cube (val), box (val)
        local v1 = fromRGB(206, 50, 36)
        local v2 = fromRGB(160, 32, 24)
        local v3 = fromRGB(240, 240, 236)
        local v4 = fromRGB(30, 30, 30)
        local v5 = Vector3.new(0, a2 + 5, 0)
        local v6 = {
            sides = fromRows(
                {
                    "RDRRDRRDRRDR",
                    "RDRRDRRDRRDR",
                    "WWWWWWWWWWWW",
                    "KKKWKWWKWKKK",
                    "WKWWKKWKWWKW",
                    "WKWWKWKKWWKW",
                    "WKWWKWWKWWKW",
                    "WWWWWWWWWWWW",
                    "RDRRDRRDRRDR",
                    "RDRRDRRDRRDR",
                },
                {D = v2, W = v3, K = v4}
            ),
            top = fromRows(
                {
                    "RRRRRRRR",
                    "RDDDDDDR",
                    "RDRRRRDR",
                    "RDRKKRDR",
                    "RDRKKRDR",
                    "RDRRRRDR",
                    "RDDDDDDR",
                    "RRRRRRRR",
                },
                {D = v2, K = v4}
            ),
        }

        cube(a1, Vector3.new(10, 10, 10), v5, v1, v6)

        local v7 = Vector3.new(0, a2 + 10 + 1, 0)
        box(a1, Vector3.new(1, 2, 1), v7, fromRGB(90, 80, 70))
    end,
}
u108.balloon_lucky = {
    color = fromRGB(252, 205, 38),
    build = function(a1, a2) -- Line: 1204; upvalues: fromRGB (val), fromRows (val), u99 (val), cube (val)
        local v1 = fromRGB(252, 205, 38)
        local v2 = fromRGB(173, 94, 10)
        local v3 = fromRGB(255, 250, 230)
        local v4 = Vector3.new(0, a2 + 5, 0)
        local v5 = fromRows(
            u99,
            {W = v3}
        )

        for i = 1, 8 do
            for j = 1, 8 do
                if j == 1 or i == 1 or j == 8 or i == 8 then
                    v5[i][j] = v2
                end
            end
        end

        local v6 = {sides = v5, top = v5}
        cube(a1, Vector3.new(10, 10, 10), v4, v1, v6)
    end,
}
u108.balloon_diamond = {
    color = fromRGB(90, 230, 230),
    build = function(a1, a2) -- Line: 1222; upvalues: fromRGB (val), PIXEL (val), box (val)
        local Weld, v1, v2, v3, v4, v5, v6, v7
        local v8 = {
            fromRGB(30, 160, 170),
            fromRGB(60, 210, 210),
            fromRGB(120, 240, 236),
            (fromRGB(200, 255, 250)),
        }
        local v9 = a2

        for i, j in {{2, 1}, {4, 1}, {6, 1}, {8, 1}, {10, 1.5}, {12, 1.5}, {10, 1.5}, {7, 1}} do
            v1 = j[1]
            v2 = j[2]
            v3 = v8[math.clamp(math.ceil(i / 2), 1, #v8)]
            v5 = Vector3.new(v1, v2, v1)
            v6 = Vector3.new(0, v9 + v2 / 2, 0)
            v7 = v5 * PIXEL
            v4 = Instance.new("Part")
            v4.Name = "Piece"
            v4.Size = v7
            v4.Color = v3
            v4.Material = Enum.Material.SmoothPlastic
            v4.TopSurface = Enum.SurfaceType.Smooth
            v4.BottomSurface = Enum.SurfaceType.Smooth
            v4.CanCollide = false
            v4.CanQuery = false
            v4.CanTouch = false
            v4.CastShadow = false
            v4.Massless = true
            v7 = CFrame.new(v6 * PIXEL)
            v4.CFrame = a1.CFrame * v7
            Weld = Instance.new("Weld")
            Weld.Name = "WearWeld"
            Weld.Part0 = a1
            Weld.Part1 = v4
            Weld.C0 = v7
            Weld.Parent = v4
            v4.Parent = a1.Parent
            v4.Material = Enum.Material.Glass
            v9 = v9 + v2
        end

        local v10 = Vector3.new(2.5, a2 + 7.5, -5.2)
        local v11 = fromRGB(255, 255, 255)

        box(a1, Vector3.new(2, 2, 0.4000000059604645), v10, v11, Enum.Material.Neon)
    end,
}
u108.balloon_ghast = {
    color = fromRGB(240, 242, 255),
    build = function(a1, a2) -- Line: 1247; upvalues: fromRGB (val), cube (val), fromRows (val), PIXEL (val)
        local Weld_3, v1, v2, v3, v4, v5
        local v6 = fromRGB(240, 242, 255)
        local v7 = Vector3.new(0, a2 + 2 + 5, 0)
        local v8 = {}
        local v9 = {
            "..........",
            "..........",
            "..WK..WK..",
            "..KK..KK..",
            "..KK..KK..",
            "..........",
            ".PP....PP.",
            "...K..K...",
            "....KK....",
            "..........",
        }
        v8.front = fromRows(
            v9,
            {
                K = fromRGB(36, 30, 54),
                W = fromRGB(255, 255, 255),
                P = fromRGB(255, 150, 190),
            }
        )

        cube(a1, Vector3.new(10, 10, 10), v7, v6, v8)

        local v10 = Vector3.new(0, v7.Y + 5 + 0.75, 0)
        local v11 = Vector3.new(8, 1.5, 8) * PIXEL
        local v12 = Instance.new("Part")
        v12.Name = "Piece"
        v12.Size = v11
        v12.Color = v6
        v12.Material = Enum.Material.SmoothPlastic
        v12.TopSurface = Enum.SurfaceType.Smooth
        v12.BottomSurface = Enum.SurfaceType.Smooth
        v12.CanCollide = false
        v12.CanQuery = false
        v12.CanTouch = false
        v12.CastShadow = false
        v12.Massless = true
        v11 = CFrame.new(v10 * PIXEL)
        v12.CFrame = a1.CFrame * v11
        local Weld = Instance.new("Weld")
        Weld.Name = "WearWeld"
        Weld.Part0 = a1
        Weld.Part1 = v12
        Weld.C0 = v11
        Weld.Parent = v12
        v12.Parent = a1.Parent
        v10 = Vector3.new(0, v7.Y + 5 + 2, 0)
        v11 = Vector3.new(5, 1, 5) * PIXEL
        v12 = Instance.new("Part")
        v12.Name = "Piece"
        v12.Size = v11
        v12.Color = v6
        v12.Material = Enum.Material.SmoothPlastic
        v12.TopSurface = Enum.SurfaceType.Smooth
        v12.BottomSurface = Enum.SurfaceType.Smooth
        v12.CanCollide = false
        v12.CanQuery = false
        v12.CanTouch = false
        v12.CastShadow = false
        v12.Massless = true
        v11 = CFrame.new(v10 * PIXEL)
        v12.CFrame = a1.CFrame * v11
        local Weld_2 = Instance.new("Weld")
        Weld_2.Name = "WearWeld"
        Weld_2.Part0 = a1
        Weld_2.Part1 = v12
        Weld_2.C0 = v11
        Weld_2.Parent = v12
        v12.Parent = a1.Parent
        v10 = {-4, -1.5, 1.5, 4}
        v12 = nil
        v11 = nil
        local v13, v14 = a1, a2

        for i, j in v10, v12, v11 do
            v8 = {-4, -1.5, 1.5, 4}
            v1 = nil
            v9 = nil

            for k, n in v8, v1, v9 do
                v2 = Vector3.new(2, if (i + k) % 2 ~= 0 then 1 else 2, 2)
                v5 = v14 + 2 - v7 / 2
                v3 = Vector3.new(j, v5, n)
                v5 = v2 * PIXEL
                v4 = Instance.new("Part")
                v4.Name = "Piece"
                v4.Size = v5
                v4.Color = v6
                v4.Material = Enum.Material.SmoothPlastic
                v4.TopSurface = Enum.SurfaceType.Smooth
                v4.BottomSurface = Enum.SurfaceType.Smooth
                v4.CanCollide = false
                v4.CanQuery = false
                v4.CanTouch = false
                v4.CastShadow = false
                v4.Massless = true
                v5 = CFrame.new(v3 * PIXEL)
                v4.CFrame = v13.CFrame * v5
                Weld_3 = Instance.new("Weld")
                Weld_3.Name = "WearWeld"
                Weld_3.Part0 = v13
                Weld_3.Part1 = v4
                Weld_3.C0 = v5
                Weld_3.Parent = v4
                v4.Parent = v13.Parent
            end
        end
    end,
}
u108.balloon_house = {
    color = fromRGB(190, 140, 80),
    build = function(a1, a2) -- Line: 1279; upvalues: fromRGB (val), cube (val), fromRows (val), PIXEL (val), box (val)
        local v1
        local v2 = fromRGB(190, 140, 80)
        local v3 = fromRGB(110, 80, 46)
        local v4 = fromRGB(170, 56, 44)
        local v5 = fromRGB(160, 210, 240)
        local v6 = Vector3.new(0, a2 + 4, 0)
        local v7 = {L = v3, G = v5, D = fromRGB(90, 60, 34), K = fromRGB(60, 40, 22)}
        local v8 = {
            front = fromRows(
                {
                    "LPPPPPPPPPPL",
                    "LPGGPPPPGGPL",
                    "LPGGPDDPGGPL",
                    "LPPPPDDPPPPL",
                    "LPPPPDKPPPPL",
                    "LPPPPDDPPPPL",
                    "LPPPPDDPPPPL",
                    "LLLLLDDLLLLL",
                },
                v7
            ),
            back = fromRows(
                {
                    "LPPPPPPPPPPL",
                    "LPPPGGGGPPPL",
                    "LPPPGGGGPPPL",
                    "LPPPPPPPPPPL",
                    "LPPPPPPPPPPL",
                    "LPPPPPPPPPPL",
                    "LPPPPPPPPPPL",
                    "LLLLLLLLLLLL",
                },
                v7
            ),
        }
        local v9 = {
            "LPPPPPPPPL",
            "LPPGGGGPPL",
            "LPPGGGGPPL",
            "LPPPPPPPPL",
            "LPPPPPPPPL",
            "LPPPPPPPPL",
            "LPPPPPPPPL",
            "LLLLLLLLLL",
        }
        v8.sides = fromRows(v9, v7)

        cube(a1, Vector3.new(12, 8, 10), v6, v2, v8)

        v7 = a2 + 8
        local v10 = {12, 9, 6, 3}
        local v11 = nil
        local v12 = nil
        local v13, v14 = a1, a2

        for i, j in v10, v11, v12 do
            v6 = if i % 2 ~= 0 then v4 else v4:Lerp(fromRGB(0, 0, 0), 0.15)
            v8 = Vector3.new(13, 1.5, j)
            v1 = Vector3.new(0, v7 + 0.75, 0)
            v9 = v8 * PIXEL
            v5 = Instance.new("Part")
            v5.Name = "Piece"
            v5.Size = v9
            v5.Color = v6
            v5.Material = Enum.Material.SmoothPlastic
            v5.TopSurface = Enum.SurfaceType.Smooth
            v5.BottomSurface = Enum.SurfaceType.Smooth
            v5.CanCollide = false
            v5.CanQuery = false
            v5.CanTouch = false
            v5.CastShadow = false
            v5.Massless = true
            v3 = CFrame.new(v1 * PIXEL)
            v5.CFrame = v13.CFrame * v3
            v2 = Instance.new("Weld")
            v2.Name = "WearWeld"
            v2.Part0 = v13
            v2.Part1 = v5
            v2.C0 = v3
            v2.Parent = v5
            v5.Parent = v13.Parent
            v7 = v7 + 1.5
        end

        local v15 = Vector3.new(3.5, v14 + 8 + 3, 2)
        box(v13, Vector3.new(2, 4, 2), v15, fromRGB(130, 130, 136))
    end,
}
local u207 = {
    ["0"] = {"XXX", "X.X", "X.X", "X.X", "XXX"},
    ["1"] = {".X.", "XX.", ".X.", ".X.", "XXX"},
    ["2"] = {"XX.", "..X", ".X.", "X..", "XXX"},
    ["3"] = {"XX.", "..X", ".X.", "..X", "XX."},
    ["4"] = {"X.X", "X.X", "XXX", "..X", "..X"},
    ["5"] = {"XXX", "X..", "XX.", "..X", "XX."},
    ["6"] = {".XX", "X..", "XXX", "X.X", "XXX"},
    ["7"] = {"XXX", "..X", ".X.", ".X.", ".X."},
    ["8"] = {"XXX", "X.X", "XXX", "X.X", "XXX"},
    ["9"] = {"XXX", "X.X", "XXX", "..X", "XX."},
}
local u268 = {
    "................",
    ".L............L.",
    "LL............LL",
    ".lL..........Ll.",
    "LL............LL",
    ".lL..........Ll.",
    "LL............LL",
    ".lL..........Ll.",
    "LL............LL",
    ".lL..........Ll.",
    ".LL..........LL.",
    "..lL........Ll..",
    "...LL......LL...",
    "....lLL..LLl....",
    "......RRRR......",
    "................",
}
local u285 = {
    "...........",
    "...........",
    ".....X.....",
    ".....X.....",
    "..XXXXXXX..",
    "...XXXXX...",
    "....XXX....",
    "...XX.XX...",
    "..XX...XX..",
    "...........",
    "...........",
}

local function seasonFace(a1, a2)
    -- Line: 1378
    -- upvalues: fromRows (val), u268 (val), fromRGB (val), u207 (val)
    -- types: a1: number, a2: userdata
    local v1, v2, v3, v4, v5, v6, v7, v8, v9
    local v10 = fromRows(
        u268,
        {L = fromRGB(84, 178, 72), l = fromRGB(46, 122, 50), R = a2}
    )
    local v11 = tostring(a1)
    local v12 = if #v11 ~= 1 then 1 else 2
    local v13 = 9 - (#v11 * 3 * v12 + (#v11 - 1)) // 2
    local v14 = if v12 ~= 2 then 6 else 3
    local v15 = #v11

    for i = 1, v15 do
        v1 = u207[string.sub(v11, i, i)]
        v2 = v13 + (i - 1) * (v12 * 3 + 1)
        v3 = nil
        v4 = nil

        for j, k in v1, v3, v4 do
            v5 = #k

            for n = 1, v5 do
                if string.sub(k, n, n) == "X" then
                    v6 = v12 - 1

                    for m = 0, v6 do
                        v7 = v12 - 1

                        for i5 = 0, v7 do
                            v8 = v10[v14 + (j - 1) * v12 + m]
                            v9 = v2 + (n - 1) * v12 + i5

                            if v8 and v8[v9] ~= nil then
                                v8[v9] = a2
                            end
                        end
                    end
                end
            end
        end
    end

    return v10
end

local function seasonBalloon(a1)
    -- Line: 1407
    -- upvalues: fromRGB (val), seasonFace (val), fromRows (val), u285 (val), PIXEL (val), cube (val), box (val)
    return function(a1_2, a2)
        -- Line: 1408
        -- upvalues: a1 (val), fromRGB (upval), seasonFace (upval), fromRows (upval), u285 (upval), PIXEL (upval)
        -- upvalues: cube (upval), box (upval)
        local Weld_6, v1, v2, v3, v4, v5, v6
        local main = a1.main
        local accent = a1.accent
        local gem = a1.gem
        local v7 = main:Lerp(fromRGB(0, 0, 0), 0.22)
        local v8 = a2 + 7
        local v9 = seasonFace(a1.season, accent)
        local v10 = fromRows(
            u285,
            {X = accent}
        )
        local v11 = Vector3.new(0, v8, 0)
        local v12 = Vector3.new(12, 12, 12) * PIXEL
        local v13 = Instance.new("Part")
        v13.Name = "Piece"
        v13.Size = v12
        v13.Color = main
        v13.Material = Enum.Material.SmoothPlastic
        v13.TopSurface = Enum.SurfaceType.Smooth
        v13.BottomSurface = Enum.SurfaceType.Smooth
        v13.CanCollide = false
        v13.CanQuery = false
        v13.CanTouch = false
        v13.CastShadow = false
        v13.Massless = true
        v12 = CFrame.new(v11 * PIXEL)
        v13.CFrame = a1_2.CFrame * v12
        local Weld = Instance.new("Weld")
        Weld.Name = "WearWeld"
        Weld.Part0 = a1_2
        Weld.Part1 = v13
        Weld.C0 = v12
        Weld.Parent = v13
        v13.Parent = a1_2.Parent
        v11 = cube
        local v14 = Vector3.new(0, v8, 0)
        local v15 = {front = v9, back = v9}

        v11(a1_2, Vector3.new(10, 10, 14), v14, main, v15)

        v11 = cube
        v14 = Vector3.new(0, v8, 0)
        v15 = {left = v10, right = v10}

        v11(a1_2, Vector3.new(14, 10, 10), v14, main, v15)

        v11 = Vector3.new(0, v8, 0)
        v13 = Vector3.new(10, 14, 10) * PIXEL
        v10 = Instance.new("Part")
        v10.Name = "Piece"
        v10.Size = v13
        v10.Color = main
        v10.Material = Enum.Material.SmoothPlastic
        v10.TopSurface = Enum.SurfaceType.Smooth
        v10.BottomSurface = Enum.SurfaceType.Smooth
        v10.CanCollide = false
        v10.CanQuery = false
        v10.CanTouch = false
        v10.CastShadow = false
        v10.Massless = true
        v9 = CFrame.new(v11 * PIXEL)
        v10.CFrame = a1_2.CFrame * v9
        local Weld_2 = Instance.new("Weld")
        Weld_2.Name = "WearWeld"
        Weld_2.Part0 = a1_2
        Weld_2.Part1 = v10
        Weld_2.C0 = v9
        Weld_2.Parent = v10
        v10.Parent = a1_2.Parent
        v11 = Vector3.new(0, a2 - 0.25, 0)
        v12 = Vector3.new(6, 1, 6) * PIXEL
        v13 = Instance.new("Part")
        v13.Name = "Piece"
        v13.Size = v12
        v13.Color = v7
        v13.Material = Enum.Material.SmoothPlastic
        v13.TopSurface = Enum.SurfaceType.Smooth
        v13.BottomSurface = Enum.SurfaceType.Smooth
        v13.CanCollide = false
        v13.CanQuery = false
        v13.CanTouch = false
        v13.CastShadow = false
        v13.Massless = true
        v12 = CFrame.new(v11 * PIXEL)
        v13.CFrame = a1_2.CFrame * v12
        local Weld_3 = Instance.new("Weld")
        Weld_3.Name = "WearWeld"
        Weld_3.Part0 = a1_2
        Weld_3.Part1 = v13
        Weld_3.C0 = v12
        Weld_3.Parent = v13
        v13.Parent = a1_2.Parent
        v7 = v8 + 7
        v11 = box
        v14 = Vector3.new(0, v7 + 1.25, 0)
        local v16 = fromRGB(255, 255, 255)

        v11(a1_2, Vector3.new(9, 2.5, 9), v14, main:Lerp(v16, 0.12))

        v11 = Vector3.new(0, v7 + 1, 0)
        v12 = Vector3.new(9.300000190734863, 1, 9.300000190734863) * PIXEL
        v13 = Instance.new("Part")
        v13.Name = "Piece"
        v13.Size = v12
        v13.Color = accent
        v13.Material = Enum.Material.SmoothPlastic
        v13.TopSurface = Enum.SurfaceType.Smooth
        v13.BottomSurface = Enum.SurfaceType.Smooth
        v13.CanCollide = false
        v13.CanQuery = false
        v13.CanTouch = false
        v13.CastShadow = false
        v13.Massless = true
        v12 = CFrame.new(v11 * PIXEL)
        v13.CFrame = a1_2.CFrame * v12
        local Weld_4 = Instance.new("Weld")
        Weld_4.Name = "WearWeld"
        Weld_4.Part0 = a1_2
        Weld_4.Part1 = v13
        Weld_4.C0 = v12
        Weld_4.Parent = v13
        v13.Parent = a1_2.Parent
        v11 = {
            Vector3.new(0, 0, -4.75),
            Vector3.new(0, 0, 4.75),
            Vector3.new(-4.75, 0, 0),
            (Vector3.new(4.75, 0, 0)),
        }
        v13 = nil
        v12 = nil
        local v17, v18 = a1_2, a2

        for i, j in v11, v13, v12 do
            v15 = if j.X ~= 0 then
                Vector3.new(0.5, 1.5, 1.5)
            else
                Vector3.new(1.5, 1.5, 0.5)
            v16 = box
            v4 = v7 + 1

            v16(v17, v15, j + Vector3.new(0, v4, 0), gem, Enum.Material.Neon)
        end

        v11 = {-3.75, 0, 3.75}
        v13 = nil
        v12 = nil

        for k, n in v11, v13, v12 do
            v15 = {-3.75, 0, 3.75}
            v16 = nil
            v1 = nil

            for m, i5 in v15, v16, v1 do
                if n ~= 0 or i5 ~= 0 then
                    v3 = Vector3.new(1.5, if n == 0 then 1.75 else if i5 == 0 then 1.75 else 2.5, 1.5)
                    v6 = v7 + 2.5 + v2 / 2
                    v4 = Vector3.new(n, v6, i5)
                    v6 = v3 * PIXEL
                    v5 = Instance.new("Part")
                    v5.Name = "Piece"
                    v5.Size = v6
                    v5.Color = main
                    v5.Material = Enum.Material.SmoothPlastic
                    v5.TopSurface = Enum.SurfaceType.Smooth
                    v5.BottomSurface = Enum.SurfaceType.Smooth
                    v5.CanCollide = false
                    v5.CanQuery = false
                    v5.CanTouch = false
                    v5.CastShadow = false
                    v5.Massless = true
                    v6 = CFrame.new(v4 * PIXEL)
                    v5.CFrame = v17.CFrame * v6
                    Weld_6 = Instance.new("Weld")
                    Weld_6.Name = "WearWeld"
                    Weld_6.Part0 = v17
                    Weld_6.Part1 = v5
                    Weld_6.C0 = v6
                    Weld_6.Parent = v5
                    v5.Parent = v17.Parent
                end
            end
        end

        v11 = box
        v14 = Vector3.new(0, v7 + 3.25, 0)

        v11(v17, Vector3.new(1.5, 1.5, 1.5), v14, gem, Enum.Material.Neon)

        v11 = Vector3.new(-1.1, v18 - 2, -1)
        v13 = Vector3.new(1.25, 3, 0.4000000059604645) * PIXEL
        v7 = Instance.new("Part")
        v7.Name = "Piece"
        v7.Size = v13
        v7.Color = accent
        v7.Material = Enum.Material.SmoothPlastic
        v7.TopSurface = Enum.SurfaceType.Smooth
        v7.BottomSurface = Enum.SurfaceType.Smooth
        v7.CanCollide = false
        v7.CanQuery = false
        v7.CanTouch = false
        v7.CastShadow = false
        v7.Massless = true
        local v19 = CFrame.new(v11 * PIXEL)
        v7.CFrame = v17.CFrame * v19
        local Weld_5 = Instance.new("Weld")
        Weld_5.Name = "WearWeld"
        Weld_5.Part0 = v17
        Weld_5.Part1 = v7
        Weld_5.C0 = v19
        Weld_5.Parent = v7
        v7.Parent = v17.Parent
        v11 = box
        v14 = Vector3.new(1.1, v18 - 1.6, -1)
        v16 = fromRGB(0, 0, 0)

        v11(v17, Vector3.new(1.25, 2.25, 0.4000000059604645), v14, accent:Lerp(v16, 0.2))

        v11 = box
        v14 = Vector3.new(-5.5, v8 + 3.5, -6.2)
        v16 = fromRGB(255, 255, 255)

        v11(v17, Vector3.new(1, 2, 0.4000000059604645), v14, main:Lerp(v16, 0.6))
    end
end

for i, j in SeasonTop.SEASONS do
    u108[j.item] = {
        color = j.main,
        build = function(a1, a2)
            -- Line: 1408
            -- upvalues: j (val), fromRGB (val), seasonFace (val), fromRows (val), u285 (val), PIXEL (val), cube (val)
            -- upvalues: box (val)
            local Weld_6, v1, v2, v3, v4, v5, v6
            local main = j.main
            local accent = j.accent
            local gem = j.gem
            local v7 = main:Lerp(fromRGB(0, 0, 0), 0.22)
            local v8 = a2 + 7
            local v9 = seasonFace(j.season, accent)
            local v10 = fromRows(
                u285,
                {X = accent}
            )
            local v11 = Vector3.new(0, v8, 0)
            local v12 = Vector3.new(12, 12, 12) * PIXEL
            local v13 = Instance.new("Part")
            v13.Name = "Piece"
            v13.Size = v12
            v13.Color = main
            v13.Material = Enum.Material.SmoothPlastic
            v13.TopSurface = Enum.SurfaceType.Smooth
            v13.BottomSurface = Enum.SurfaceType.Smooth
            v13.CanCollide = false
            v13.CanQuery = false
            v13.CanTouch = false
            v13.CastShadow = false
            v13.Massless = true
            v12 = CFrame.new(v11 * PIXEL)
            v13.CFrame = a1.CFrame * v12
            local Weld = Instance.new("Weld")
            Weld.Name = "WearWeld"
            Weld.Part0 = a1
            Weld.Part1 = v13
            Weld.C0 = v12
            Weld.Parent = v13
            v13.Parent = a1.Parent
            local v14 = Vector3.new(0, v8, 0)
            local v15 = {front = v9, back = v9}

            cube(a1, Vector3.new(10, 10, 14), v14, main, v15)

            v14 = Vector3.new(0, v8, 0)
            v15 = {left = v10, right = v10}

            cube(a1, Vector3.new(14, 10, 10), v14, main, v15)

            v11 = Vector3.new(0, v8, 0)
            v13 = Vector3.new(10, 14, 10) * PIXEL
            v10 = Instance.new("Part")
            v10.Name = "Piece"
            v10.Size = v13
            v10.Color = main
            v10.Material = Enum.Material.SmoothPlastic
            v10.TopSurface = Enum.SurfaceType.Smooth
            v10.BottomSurface = Enum.SurfaceType.Smooth
            v10.CanCollide = false
            v10.CanQuery = false
            v10.CanTouch = false
            v10.CastShadow = false
            v10.Massless = true
            v9 = CFrame.new(v11 * PIXEL)
            v10.CFrame = a1.CFrame * v9
            local Weld_2 = Instance.new("Weld")
            Weld_2.Name = "WearWeld"
            Weld_2.Part0 = a1
            Weld_2.Part1 = v10
            Weld_2.C0 = v9
            Weld_2.Parent = v10
            v10.Parent = a1.Parent
            v11 = Vector3.new(0, a2 - 0.25, 0)
            v12 = Vector3.new(6, 1, 6) * PIXEL
            v13 = Instance.new("Part")
            v13.Name = "Piece"
            v13.Size = v12
            v13.Color = v7
            v13.Material = Enum.Material.SmoothPlastic
            v13.TopSurface = Enum.SurfaceType.Smooth
            v13.BottomSurface = Enum.SurfaceType.Smooth
            v13.CanCollide = false
            v13.CanQuery = false
            v13.CanTouch = false
            v13.CastShadow = false
            v13.Massless = true
            v12 = CFrame.new(v11 * PIXEL)
            v13.CFrame = a1.CFrame * v12
            local Weld_3 = Instance.new("Weld")
            Weld_3.Name = "WearWeld"
            Weld_3.Part0 = a1
            Weld_3.Part1 = v13
            Weld_3.C0 = v12
            Weld_3.Parent = v13
            v13.Parent = a1.Parent
            v7 = v8 + 7
            v14 = Vector3.new(0, v7 + 1.25, 0)
            local v16 = fromRGB(255, 255, 255)

            box(a1, Vector3.new(9, 2.5, 9), v14, main:Lerp(v16, 0.12))

            v11 = Vector3.new(0, v7 + 1, 0)
            v12 = Vector3.new(9.300000190734863, 1, 9.300000190734863) * PIXEL
            v13 = Instance.new("Part")
            v13.Name = "Piece"
            v13.Size = v12
            v13.Color = accent
            v13.Material = Enum.Material.SmoothPlastic
            v13.TopSurface = Enum.SurfaceType.Smooth
            v13.BottomSurface = Enum.SurfaceType.Smooth
            v13.CanCollide = false
            v13.CanQuery = false
            v13.CanTouch = false
            v13.CastShadow = false
            v13.Massless = true
            v12 = CFrame.new(v11 * PIXEL)
            v13.CFrame = a1.CFrame * v12
            local Weld_4 = Instance.new("Weld")
            Weld_4.Name = "WearWeld"
            Weld_4.Part0 = a1
            Weld_4.Part1 = v13
            Weld_4.C0 = v12
            Weld_4.Parent = v13
            v13.Parent = a1.Parent
            v11 = {
                Vector3.new(0, 0, -4.75),
                Vector3.new(0, 0, 4.75),
                Vector3.new(-4.75, 0, 0),
                (Vector3.new(4.75, 0, 0)),
            }
            v13 = nil
            v12 = nil
            local v17, v18 = a1, a2

            for i, j2 in v11, v13, v12 do
                v15 = if j2.X ~= 0 then
                    Vector3.new(0.5, 1.5, 1.5)
                else
                    Vector3.new(1.5, 1.5, 0.5)
                v4 = v7 + 1

                box(v17, v15, j2 + Vector3.new(0, v4, 0), gem, Enum.Material.Neon)
            end

            v11 = {-3.75, 0, 3.75}
            v13 = nil
            v12 = nil

            for k, n in v11, v13, v12 do
                v15 = {-3.75, 0, 3.75}
                v16 = nil
                v1 = nil

                for m, i5 in v15, v16, v1 do
                    if n ~= 0 or i5 ~= 0 then
                        v3 = Vector3.new(1.5, if n == 0 then 1.75 else if i5 == 0 then 1.75 else 2.5, 1.5)
                        v6 = v7 + 2.5 + v2 / 2
                        v4 = Vector3.new(n, v6, i5)
                        v6 = v3 * PIXEL
                        v5 = Instance.new("Part")
                        v5.Name = "Piece"
                        v5.Size = v6
                        v5.Color = main
                        v5.Material = Enum.Material.SmoothPlastic
                        v5.TopSurface = Enum.SurfaceType.Smooth
                        v5.BottomSurface = Enum.SurfaceType.Smooth
                        v5.CanCollide = false
                        v5.CanQuery = false
                        v5.CanTouch = false
                        v5.CastShadow = false
                        v5.Massless = true
                        v6 = CFrame.new(v4 * PIXEL)
                        v5.CFrame = v17.CFrame * v6
                        Weld_6 = Instance.new("Weld")
                        Weld_6.Name = "WearWeld"
                        Weld_6.Part0 = v17
                        Weld_6.Part1 = v5
                        Weld_6.C0 = v6
                        Weld_6.Parent = v5
                        v5.Parent = v17.Parent
                    end
                end
            end

            v14 = Vector3.new(0, v7 + 3.25, 0)
            box(v17, Vector3.new(1.5, 1.5, 1.5), v14, gem, Enum.Material.Neon)

            v11 = Vector3.new(-1.1, v18 - 2, -1)
            v13 = Vector3.new(1.25, 3, 0.4000000059604645) * PIXEL
            v7 = Instance.new("Part")
            v7.Name = "Piece"
            v7.Size = v13
            v7.Color = accent
            v7.Material = Enum.Material.SmoothPlastic
            v7.TopSurface = Enum.SurfaceType.Smooth
            v7.BottomSurface = Enum.SurfaceType.Smooth
            v7.CanCollide = false
            v7.CanQuery = false
            v7.CanTouch = false
            v7.CastShadow = false
            v7.Massless = true
            local v19 = CFrame.new(v11 * PIXEL)
            v7.CFrame = v17.CFrame * v19
            local Weld_5 = Instance.new("Weld")
            Weld_5.Name = "WearWeld"
            Weld_5.Part0 = v17
            Weld_5.Part1 = v7
            Weld_5.C0 = v19
            Weld_5.Parent = v7
            v7.Parent = v17.Parent
            v14 = Vector3.new(1.1, v18 - 1.6, -1)
            v16 = fromRGB(0, 0, 0)

            box(v17, Vector3.new(1.25, 2.25, 0.4000000059604645), v14, accent:Lerp(v16, 0.2))

            v14 = Vector3.new(-5.5, v8 + 3.5, -6.2)
            v16 = fromRGB(255, 255, 255)

            box(v17, Vector3.new(1, 2, 0.4000000059604645), v14, main:Lerp(v16, 0.6))
        end,
    }
end

local function buildBalloon(a1) -- Line: 1453; upvalues: u108 (val), PIXEL (val), fromRGB (val); types: a1: string
    local v1 = u108[a1]

    if not v1 then
        return nil
    end

    local Model = Instance.new("Model")
    Model.Name = "Balloon"
    local v2 = Vector3.new(1, 1, 1) * PIXEL * 0.5
    local v3 = Color3.new(1, 1, 1)
    local v4 = Instance.new("Part")
    v4.Name = "BalloonRoot"
    v4.Size = v2
    v4.Color = v3
    v4.Material = Enum.Material.SmoothPlastic
    v4.TopSurface = Enum.SurfaceType.Smooth
    v4.BottomSurface = Enum.SurfaceType.Smooth
    v4.CanCollide = false
    v4.CanQuery = false
    v4.CanTouch = false
    v4.CastShadow = false
    v4.Massless = true
    v4.Transparency = 1
    v4.Parent = Model
    Model.PrimaryPart = v4
    v2 = v1.color:Lerp(Color3.new(0, 0, 0), 0.25)
    v3 = fromRGB(235, 235, 235)
    local v5 = Vector3.new(0.30000001192092896, 30, 0.30000001192092896) * PIXEL
    local v6 = Instance.new("Part")
    v6.Name = "String"
    v6.Size = v5
    v6.Color = v3
    v6.Material = Enum.Material.SmoothPlastic
    v6.TopSurface = Enum.SurfaceType.Smooth
    v6.BottomSurface = Enum.SurfaceType.Smooth
    v6.CanCollide = false
    v6.CanQuery = false
    v6.CanTouch = false
    v6.CastShadow = false
    v6.Massless = true
    v5 = CFrame.new(Vector3.new(0, 15, 0) * PIXEL)
    v6.CFrame = v4.CFrame * v5
    local Weld = Instance.new("Weld")
    Weld.Name = "WearWeld"
    Weld.Part0 = v4
    Weld.Part1 = v6
    Weld.C0 = v5
    Weld.Parent = v6
    v6.Parent = v4.Parent
    v6 = Vector3.new(1.5, 1, 1.5) * PIXEL
    v3 = Instance.new("Part")
    v3.Name = "Piece"
    v3.Size = v6
    v3.Color = v2
    v3.Material = Enum.Material.SmoothPlastic
    v3.TopSurface = Enum.SurfaceType.Smooth
    v3.BottomSurface = Enum.SurfaceType.Smooth
    v3.CanCollide = false
    v3.CanQuery = false
    v3.CanTouch = false
    v3.CastShadow = false
    v3.Massless = true
    v6 = CFrame.new(Vector3.new(0, 30.5, 0) * PIXEL)
    v3.CFrame = v4.CFrame * v6
    local Weld_2 = Instance.new("Weld")
    Weld_2.Name = "WearWeld"
    Weld_2.Part0 = v4
    Weld_2.Part1 = v3
    Weld_2.C0 = v6
    Weld_2.Parent = v3
    v3.Parent = v4.Parent

    v1.build(v4, 31)

    return {kind = "balloon", model = Model, root = v4}
end

function u17.kind(a1) -- Line: 1468; upvalues: u27 (val), u56 (val), u108 (val); types: a1: string?
    if not a1 then
        return nil
    end

    if u27[a1] then
        return "cape"
    end

    if u56[a1] then
        return "hat"
    end

    if u108[a1] then
        return "balloon"
    end

    return nil
end

function u17.build(a1)
    -- Line: 1481
    -- upvalues: u17 (val), buildCape (val), buildHat (val), buildBalloon (val)
    -- types: a1: string?
    local v1 = u17.kind(a1)

    if a1 and v1 then
        if v1 == "cape" then
            return (buildCape(a1))
        end

        if v1 == "hat" then
            return (buildHat(a1))
        end

        return (buildBalloon(a1))
    end

    return nil
end

function u17.balloonColor(a1) -- Line: 1494; upvalues: u108 (val); types: a1: string
    local v1 = u108[a1]

    if v1 then
        return v1.color
    end

    return nil
end

local u321 = {
    hat_top = 2.1,
    hat_wizard = 2.2,
    hat_party = 1.9,
    hat_viking = 1.5,
    hat_propeller = 1.6,
    hat_beanie = 1.5,
    hat_halo = 1.6,
    hat_cowboy = 1.3,
    hat_cap = 1.1,
    hat_pumpkin = 1.2,
    hat_lucky = 1.2,
    hat_crown = 1.2,
    hat_grandmaster_crown = 1.8,
}

function u17.hatLift(a1) -- Line: 1516; upvalues: u321 (val), u56 (val)
    if type(a1) == "string" and a1 ~= "" and a1 ~= "hat_none" then
        if u321[a1] then
            return u321[a1]
        end

        if u56[a1] then
            return 1.3
        end

        return 0
    end

    return 0
end

return u17