-- Script path: game:GetService("ReplicatedStorage").Shared.Crosshair
-- Decompile time: 79.30 ms

local v1
local u0 = {GRID = 15}
u0.CODE_LEN = math.ceil(u0.GRID * u0.GRID / 6)
u0.OPACITY = table.freeze({min = 0.1, max = 1, step = 0.05})
u0.SCALE = table.freeze({min = 0.25, max = 3, step = 0.25})
u0.GAP = table.freeze({min = 0, max = 6, step = 1})
u0.THICKNESS = table.freeze({min = 1, max = 4, step = 1})
u0.LENGTH = table.freeze({min = 1, max = 8, step = 1})
u0.PRESETS = table.freeze({
    table.freeze({id = "pixel", label = "Classic"}),
    table.freeze({id = "plus", label = "Plus"}),
    table.freeze({id = "gap", label = "Plus Gap"}),
    table.freeze({id = "cross", label = "Cross"}),
    table.freeze({id = "dot", label = "Dot"}),
    table.freeze({id = "circle", label = "Circle"}),
    table.freeze({id = "t", label = "T"}),
    table.freeze({id = "arrow", label = "Arrow"}),
    (table.freeze({id = "custom", label = "Custom"})),
})
u0.USES = table.freeze({
    pixel = table.freeze({}),
    plus = table.freeze({thickness = true, length = true}),
    gap = table.freeze({gap = true, thickness = true, length = true}),
    cross = table.freeze({gap = true, thickness = true, length = true}),
    dot = table.freeze({thickness = true}),
    circle = table.freeze({gap = true, thickness = true, length = true}),
    t = table.freeze({gap = true, thickness = true, length = true}),
    arrow = table.freeze({gap = true, thickness = true, length = true}),
    custom = table.freeze({}),
})
u0.PALETTE = table.freeze({"FFFFFF", "AAAAAA", "000000", "FF5555", "FFAA00", "FFFF55", "55FF55", "55FFFF", "5555FF", "FF55FF"})
u0.PIXEL = table.freeze({
    "....#....",
    ".##.#.##.",
    ".#..#..#.",
    ".........",
    "###...###",
    ".........",
    ".#..#..#.",
    ".##.#.##.",
    "....#....",
})
local u108 = {}

for i = 1, 64 do
    v1 = string.sub("ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789-_", i, i)
    u108[v1] = i - 1
end

function u0.encode(a1) -- Line: 111; upvalues: u0 (val); types: a1: table
    local v1, v2, v3
    local v4 = u0.GRID * u0.GRID
    local v5 = table.create(u0.CODE_LEN)
    local v6 = u0.CODE_LEN - 1

    for i = 0, v6 do
        v2 = 0

        for j = 0, 5 do
            v1 = i * 6 + j

            if v1 < v4 and a1[v1 + 1] then
                v2 = v2 + bit32.lshift(1, j)
            end
        end

        v3 = i + 1
        v5[v3] = (string.sub("ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789-_", v2 + 1, v2 + 1))
    end

    return table.concat(v5)
end

function u0.decode(a1) -- Line: 128; upvalues: u0 (val), u108 (val)
    if type(a1) == "string" and #a1 == u0.CODE_LEN then
        local v1, v2, v3
        local v4 = u0.GRID * u0.GRID
        local v5 = {}
        local v6 = u0.CODE_LEN - 1

        for i = 0, v6 do
            v3 = u108[string.sub(a1, i + 1, i + 1)]

            if v3 == nil then
                return nil
            end

            for j = 0, 5 do
                v1 = i * 6 + j

                if v1 < v4 then
                    v2 = v1 + 1
                    v5[v2] = bit32.band(v3, (bit32.lshift(1, j))) ~= 0
                end
            end
        end

        return v5
    end

    return nil
end

function u0.paint(a1, a2, a3, a4)
    -- Line: 150
    -- upvalues: u0 (val)
    -- types: a1: string, a2: number, a3: number, a4: boolean
    local v1 = u0.decode(a1) or {}
    local GRID = u0.GRID

    if not (a2 < 0) and not (a3 < 0) and not (GRID <= a2) and not (GRID <= a3) then
        v1[a3 * GRID + a2 + 1] = a4
        return u0.encode(v1)
    end

    return a1
end

local function codeOf(a1) -- Line: 161; upvalues: u0 (val); types: a1: table
    local v1, v2
    local GRID = u0.GRID
    local v3 = {}
    local v4 = (GRID - #a1) // 2
    local v5 = nil
    local v6 = nil

    for i, j in a1, v5, v6 do
        v2 = (GRID - #j) // 2
        v1 = #j

        for k = 1, v1 do
            if string.sub(j, k, k) == "#" then
                v3[(v4 + i - 1) * GRID + v2 + k] = true
            end
        end
    end

    return u0.encode(v3)
end

u0.codeOf = codeOf
u0.DEFAULTS = table.freeze({
    preset = "pixel",
    color = "FFFFFF",
    opacity = 1,
    scale = 1,
    gap = 2,
    thickness = 1,
    length = 4,
    outline = false,
    outlineColor = "000000",
    dot = false,
    highlight = false,
    highlightColor = "FF5555",
    thirdPerson = true,
    chargeBar = true,
    custom = codeOf(u0.PIXEL),
})

local function number(a1, a2, a3) -- Line: 198; types: a2: table, a3: number
    if type(a1) == "number" and a1 == a1 and a1 ~= (1 / 0) and a1 ~= (-1 / 0) then
        return (math.clamp(math.floor((a2.min + (math.floor((a1 - a2.min) / a2.step + 0.5)) * a2.step) * 100 + 0.5) / 100, a2.min, a2.max))
    end

    return a3
end

local function bool(a1, a2) -- Line: 206; types: a2: boolean
    if type(a1) == "boolean" then
        return a1
    end

    return a2
end

function u0.hexOr(a1, a2) -- Line: 214; types: a2: string
    if type(a1) ~= "string" then
        return a2
    end

    local v1 = string.match(a1, "^#?(%x%x%x%x%x%x)$")

    if v1 then
        return (string.upper(v1))
    end

    return a2
end

function u0.sanitize(a1) -- Line: 222; upvalues: u0 (val), number (val)
    local v1 = if type(a1) ~= "table" then {} else a1
    local DEFAULTS = u0.DEFAULTS
    local preset = DEFAULTS.preset

    if type(v1.preset) == "string" and u0.USES[v1.preset] then
        preset = v1.preset
    end

    local v2 = {preset = preset}
    local custom = if not u0.decode(v1.custom) then DEFAULTS.custom else v1.custom
    v2.custom = custom
    v2.color = u0.hexOr(v1.color, DEFAULTS.color)
    v2.opacity = number(v1.opacity, u0.OPACITY, DEFAULTS.opacity)
    v2.scale = number(v1.scale, u0.SCALE, DEFAULTS.scale)
    v2.gap = number(v1.gap, u0.GAP, DEFAULTS.gap)
    v2.thickness = number(v1.thickness, u0.THICKNESS, DEFAULTS.thickness)
    v2.length = number(v1.length, u0.LENGTH, DEFAULTS.length)
    local outline = v1.outline
    local outline_2 = DEFAULTS.outline
    v2.outline = if type(outline) ~= "boolean" then outline_2 else outline
    v2.outlineColor = u0.hexOr(v1.outlineColor, DEFAULTS.outlineColor)
    local dot = v1.dot
    local dot_2 = DEFAULTS.dot
    v2.dot = if type(dot) ~= "boolean" then dot_2 else dot
    local highlight = v1.highlight
    local highlight_2 = DEFAULTS.highlight
    v2.highlight = if type(highlight) ~= "boolean" then highlight_2 else highlight
    v2.highlightColor = u0.hexOr(v1.highlightColor, DEFAULTS.highlightColor)
    local thirdPerson = v1.thirdPerson
    local thirdPerson_2 = DEFAULTS.thirdPerson
    v2.thirdPerson = if type(thirdPerson) ~= "boolean" then thirdPerson_2 else thirdPerson
    local chargeBar = v1.chargeBar
    local chargeBar_2 = DEFAULTS.chargeBar
    v2.chargeBar = if type(chargeBar) ~= "boolean" then chargeBar_2 else chargeBar

    return v2
end

function u0.color(a1) -- Line: 248; upvalues: u0 (val); types: a1: string
    local v1 = u0.hexOr(a1, "FFFFFF")
    return Color3.fromRGB(tonumber(string.sub(v1, 1, 2), 16), tonumber(string.sub(v1, 3, 4), 16), (tonumber(string.sub(v1, 5, 6), 16)))
end

function u0.hex(a1) -- Line: 257; types: a1: userdata
    return string.format("%02X%02X%02X", math.round(a1.R * 255), math.round(a1.G * 255), (math.round(a1.B * 255)))
end

local function put(a1, a2, a3) -- Line: 272; types: a1: table, a2: number, a3: number
    local v1 = a1[a3]

    if not v1 then
        a1[a3] = {}
    end

    v1[a2] = true
end

local function across(a1) -- Line: 281; types: a1: number
    local v1 = -((a1 - 1) // 2)
    return v1, v1 + a1 - 1
end

local function arms(a1, a2, a3, a4, a5)
    -- Line: 287
    -- types: a1: table, a2: number, a3: number, a4: number, a5: boolean
    local v1, v2
    local v3 = -((a4 - 1) // 2)
    local v4 = v3 + a4 - 1
    local v5, v6 = a1, a5

    for i = a2, a3 do
        for j = v3, v4 do
            v1 = v5[j]

            if not v1 then
                v5[j] = {}
            end

            v1[i] = true
            v1 = -i
            v2 = v5[j]

            if not v2 then
                v5[j] = {}
            end

            v2[v1] = true
            v1 = v5[i]

            if not v1 then
                v5[i] = {}
            end

            v1[j] = true

            if v6 then
                v1 = -i
                v2 = v5[v1]

                if not v2 then
                    v5[v1] = {}
                end

                v2[j] = true
            end
        end
    end
end

local function fromRows(a1, a2) -- Line: 301; types: a1: table, a2: table
    local v1, v2, v3, v4
    local v5 = #a2
    local v6 = nil
    local v7 = nil
    local v8 = a1

    for i, j in a2, v6, v7 do
        v4 = #j

        for k = 1, v4 do
            if string.sub(j, k, k) == "#" then
                v1 = k - 1 - (v4 - 1) // 2
                v2 = i - 1 - (v5 - 1) // 2
                v3 = v8[v2]

                if not v3 then
                    v8[v2] = {}
                end

                v3[v1] = true
            end
        end
    end
end

function u0.shape(a1) -- Line: 314; upvalues: fromRows (val), u0 (val), arms (val); types: a1: table
    local v1, v2, v3, v4, v5, v6
    local v7 = {}
    local preset = a1.preset
    local gap = a1.gap
    local thickness = a1.thickness
    local length = a1.length

    if preset == "pixel" then
        fromRows(v7, u0.PIXEL)
    else
        local v8, v9, v10

        if preset == "custom" then
            local v11, v12
            v10 = u0.decode(a1.custom) or {}
            local GRID = u0.GRID
            v5 = (GRID - 1) // 2
            v6 = GRID - 1

            for i8 = 0, v6 do
                v11 = GRID - 1

                for i9 = 0, v11 do
                    if v10[i8 * GRID + i9 + 1] then
                        v8 = i9 - v5
                        v9 = i8 - v5
                        v12 = v7[v9]

                        if not v12 then
                            v7[v9] = {}
                        end

                        v12[v8] = true
                    end
                end
            end
        elseif preset == "plus" then
            arms(v7, 0, length, thickness, true)
        elseif preset == "gap" then
            arms(v7, gap + 1, gap + length, thickness, true)
        elseif preset == "t" then
            arms(v7, gap + 1, gap + length, thickness, false)
        else
            local v13

            if preset == "cross" then
                v5 = -((thickness - 1) // 2)
                v10 = v5
                v4 = v5 + thickness - 1
                v1 = gap + 1
                v5 = gap + length

                for i6 = v1, v5 do
                    for i7 = v10, v4 do
                        v13 = i6 + i7
                        v8 = v7[i6]

                        if not v8 then
                            v7[i6] = {}
                        end

                        v8[v13] = true
                        v13 = -i6 - i7
                        v8 = v7[i6]

                        if not v8 then
                            v7[i6] = {}
                        end

                        v8[v13] = true
                        v13 = i6 + i7
                        v8 = -i6
                        v9 = v7[v8]

                        if not v9 then
                            v7[v8] = {}
                        end

                        v9[v13] = true
                        v13 = -i6 - i7
                        v8 = -i6
                        v9 = v7[v8]

                        if not v9 then
                            v7[v8] = {}
                        end

                        v9[v13] = true
                    end
                end
            elseif preset == "dot" then
                v10 = thickness - 1

                for m = -v10, v10 do
                    for i5 = -v10, v10 do
                        v2 = i5 * i5 + m * m

                        if v2 <= v10 * v10 + v10 then
                            v2 = v7[m]

                            if not v2 then
                                v7[m] = {}
                            end

                            v2[i5] = true
                        end
                    end
                end
            elseif preset == "circle" then
                v10 = gap + length
                v4 = math.max(0, v10 - thickness + 1)

                for k = -v10, v10 do
                    for n = -v10, v10 do
                        v13 = math.floor((math.sqrt(n * n + k * k)) + 0.5)

                        if v4 <= v13 and v13 <= v10 then
                            v8 = v7[k]

                            if not v8 then
                                v7[k] = {}
                            end

                            v8[n] = true
                        end
                    end
                end
            elseif preset == "arrow" then
                v5 = -((thickness - 1) // 2)
                v4 = v5 + thickness - 1

                for i = 0, length do
                    for j = v5, v4 do
                        v13 = gap + i + j
                        v8 = v7[v13]

                        if not v8 then
                            v7[v13] = {}
                        end

                        v8[i] = true
                        v13 = -i
                        v8 = gap + i + j
                        v9 = v7[v8]

                        if not v9 then
                            v7[v8] = {}
                        end

                        v9[v13] = true
                    end
                end
            end
        end
    end

    if a1.dot then
        local v14 = v7[0]

        if not v14 then
            v7[0] = {}
        end

        v14[0] = true
    end

    local v15 = 0
    v4 = nil
    v5 = nil

    for i10, i11 in v7, v4, v5 do
        for i12 in i11 do
            v15 = math.max(v15, math.abs(i12), (math.abs(i10)))
        end
    end

    local v16 = table.create(v15 * 2 + 1)

    for i13 = -v15, v15 do
        v3 = table.create(v15 * 2 + 1)
        v6 = v7[i13]

        for i14 = -v15, v15 do
            v2 = i14 + v15 + 1
            v3[v2] = if not v6 then "." else if not v6[i14] then "." else "#"
        end

        v1 = i13 + v15 + 1
        v16[v1] = (table.concat(v3))
    end

    return v16
end

function u0.outline(a1) -- Line: 400; types: a1: table
    local v1, v2, v3, v4, v5, v6, v7, v8
    local v9 = #a1
    local v10 = if not (v9 > 0) then 0 else #a1[1]

    local function lit(a1_2, a2) -- Line: 403; upvalues: a1 (val); types: a1_2: number, a2: number
        local v1 = a1[a2]
        local v2 = false

        if v1 ~= nil then
            v2 = false

            if a1_2 >= 1 then
                v2 = false

                if a1_2 <= #v1 then
                    v2 = string.sub(v1, a1_2, a1_2) == "#"
                end
            end
        end

        return v2
    end

    local v11 = table.create(v9 + 2)
    local v12 = v9 + 1

    for i = 0, v12 do
        v7 = table.create(v10 + 2)
        v8 = v10 + 1

        for j = 0, v8 do
            v1 = "."
            v3 = a1[i]
            v2 = false

            if v3 ~= nil then
                v2 = false

                if j >= 1 then
                    v2 = false

                    if j <= #v3 then
                        v2 = string.sub(v3, j, j) == "#"
                    end
                end
            end

            if not v2 then
                for k = -1, 1 do
                    v5 = j + -1
                    v6 = a1[i + k]
                    v4 = false

                    if v6 ~= nil then
                        v4 = false

                        if v5 >= 1 then
                            v4 = false

                            if v5 <= #v6 then
                                v4 = string.sub(v6, v5, v5) == "#"
                            end
                        end
                    end

                    if v4 then
                        v1 = "o"
                    end

                    v5 = j + 0
                    v6 = a1[i + k]
                    v4 = false

                    if v6 ~= nil then
                        v4 = false

                        if v5 >= 1 then
                            v4 = false

                            if v5 <= #v6 then
                                v4 = string.sub(v6, v5, v5) == "#"
                            end
                        end
                    end

                    if v4 then
                        v1 = "o"
                    end

                    v5 = j + 1
                    v6 = a1[i + k]
                    v4 = false

                    if v6 ~= nil then
                        v4 = false

                        if v5 >= 1 then
                            v4 = false

                            if v5 <= #v6 then
                                v4 = string.sub(v6, v5, v5) == "#"
                            end
                        end
                    end

                    if v4 then
                        v1 = "o"
                    end
                end
            end

            v7[j + 1] = v1
        end

        v11[i + 1] = (table.concat(v7))
    end

    return v11
end

function u0.rects(a1, a2) -- Line: 430; types: a1: table, a2: string
    local v1, v2, v3, v4, v5, v6, v7
    local v8 = {}
    local v9 = {}
    local v10 = nil
    local v11 = nil
    local v12 = a2

    for i, j in a1, v10, v11 do
        v7 = {}
        v1 = 1

        while v1 <= #j do
            if string.sub(j, v1, v1) ~= v12 then
                v1 = v1 + 1
            else
                v2 = v1

                while v2 < #j do
                    v5 = v2 + 1
                    v6 = v2 + 1

                    if string.sub(j, v5, v6) ~= v12 then
                        break
                    end

                    v2 = v2 + 1
                end

                v3 = ("%*:%*"):format(v1, v2)
                v4 = v9[v3]

                if not v4 then
                    v9[v3] = {h = 1, x = v1 - 1, y = i - 1, w = v2 - v1 + 1}
                else
                    v4.h = v4.h + 1
                end

                v7[v3] = true
                v1 = v2 + 1
            end
        end

        for k, n in v9 do
            if not v7[k] then
                table.insert(v8, n)

                v9[k] = nil
            end
        end
    end

    for m, i5 in v9 do
        table.insert(v8, i5)
    end

    table.sort(
        v8,
        function(a1, a2) -- Line: 466
            if a1.y ~= a2.y then
                return a1.y < a2.y
            end

            return a1.x < a2.x
        end
    )

    return v8
end

function u0.cellPx(a1, a2) -- Line: 473; types: a1: table, a2: number
    return (math.max(1, (math.floor(a2 * a1.scale + 0.5))))
end

return u0