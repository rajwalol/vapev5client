-- Script path: game:GetService("ReplicatedStorage").Shared.HudMods
-- Decompile time: 333.32 ms

local Config = require(script.Parent.Config)
local u5 = {}
u5.ELEMENTS = table.freeze({
    {id = "scoreboard", label = "Scoreboard"},
    {id = "feed", label = "Kill Feed"},
    {id = "resources", label = "Resources"},
})
u5.MODS = table.freeze({
    table.freeze({id = "keystrokes", label = "Keystrokes", hint = "W A S D and the mouse buttons", keyboard = true}),
    table.freeze({id = "cps", label = "CPS", hint = "Clicks per second", keyboard = true}),
    table.freeze({id = "fps", label = "FPS", hint = "Frames per second"}),
    table.freeze({id = "ping", label = "Ping", hint = "Your connection, in ms"}),
    table.freeze({id = "coords", label = "Coordinates", hint = "Blocks from the map centre, and facing"}),
    table.freeze({id = "armor", label = "Armor", hint = "Your armor and Protection"}),
    table.freeze({id = "potions", label = "Potion Effects", hint = "Icon and time left"}),
    table.freeze({id = "combo", label = "Combo", hint = "Hits in a row without being hit"}),
    table.freeze({id = "reach", label = "Reach", hint = "Distance of your last hit"}),
    table.freeze({
        id = "sprint",
        label = "Sprint Status",
        hint = "[Sprinting (Toggled)]",
        default = true,
        bare = true,
    }),
    table.freeze({id = "clock", label = "Clock", hint = "Your local time"}),
    (table.freeze({id = "memory", label = "Memory", hint = "Memory the game uses"})),
})
u5.SCALES = table.freeze({1, 1.5, 2})
u5.COLORS = table.freeze({
    table.freeze({id = "white", label = "White", color = Color3.fromRGB(255, 255, 255)}),
    table.freeze({id = "gray", label = "Gray", color = Color3.fromRGB(170, 170, 170)}),
    table.freeze({id = "yellow", label = "Yellow", color = Color3.fromRGB(255, 255, 85)}),
    table.freeze({id = "gold", label = "Gold", color = Color3.fromRGB(255, 170, 0)}),
    table.freeze({id = "green", label = "Green", color = Color3.fromRGB(85, 255, 85)}),
    table.freeze({id = "aqua", label = "Aqua", color = Color3.fromRGB(85, 255, 255)}),
    table.freeze({id = "pink", label = "Pink", color = Color3.fromRGB(255, 85, 255)}),
    (table.freeze({id = "red", label = "Red", color = Color3.fromRGB(255, 85, 85)})),
})

function u5.color(a1) -- Line: 107; upvalues: u5 (val); types: a1: string
    for i, j in u5.COLORS do
        if j.id == a1 then
            return j.color
        end
    end

    return u5.COLORS[1].color
end

function u5.nextColor(a1) -- Line: 117; upvalues: u5 (val); types: a1: string
    for i, j in u5.COLORS do
        if j.id == a1 then
            return u5.COLORS[i % #u5.COLORS + 1].id
        end
    end

    return u5.COLORS[1].id
end

local function defaultMod(a1) -- Line: 126; types: a1: table
    return {scale = 1, color = "white", on = a1.default == true, bg = a1.bare ~= true}
end

local v1 = (function() -- Line: 130; upvalues: u5 (val)
    local id
    local v1 = {}
    local v2 = nil
    local v3 = nil

    for i, j in u5.MODS, v2, v3 do
        id = j.id
        v1[id] = {scale = 1, color = "white", on = j.default == true, bg = j.bare ~= true}
    end

    return {space = true, mods = v1}
end)()

for i, j in v1.mods do
    v1.mods[i] = (table.freeze(j))
end

table.freeze(v1.mods)

u5.DEFAULTS = table.freeze(v1)

local function fraction(a1) -- Line: 150
    if type(a1) == "number" and a1 == a1 and a1 ~= (1 / 0) and a1 ~= (-1 / 0) then
        return math.floor((math.clamp(a1, 0, 1)) * 10000 + 0.5) / 10000
    end

    return nil
end

local function sanitizeMod(a1, a2) -- Line: 157; upvalues: u5 (val); types: a2: table
    local v1 = {scale = 1, color = "white", on = a2.default == true, bg = a2.bare ~= true}
    local v2 = if type(a1) ~= "table" then {} else a1
    local scale = if not table.find(u5.SCALES, v2.scale) then
        v1.scale
    else
        v2.scale
    local color = v1.color

    for i, j in u5.COLORS do
        if j.id == v2.color then
            color = j.id
        end
    end

    local v3 = {}
    local on_2 = if type(v2.on) ~= "boolean" then v1.on else v2.on
    v3.on = on_2
    v3.scale = scale
    v3.color = color
    local bg_2 = if type(v2.bg) ~= "boolean" then v1.bg else v2.bg
    v3.bg = bg_2
    local x = v2.x
    local v4 = if type(x) ~= "number" or x ~= x or x == (1 / 0) then
        nil
    else
        if x ~= (-1 / 0) then math.floor((math.clamp(x, 0, 1)) * 10000 + 0.5) / 10000 else nil
    local y = v2.y
    local v5 = if type(y) ~= "number" or y ~= y or y == (1 / 0) then
        nil
    else
        if y ~= (-1 / 0) then math.floor((math.clamp(y, 0, 1)) * 10000 + 0.5) / 10000 else nil

    if v4 and v5 then
        v3.x = v4
        v3.y = v5
    end

    local tx = v2.tx
    local v6 = if type(tx) ~= "number" or tx ~= tx or tx == (1 / 0) then
        nil
    else
        if tx ~= (-1 / 0) then
            math.floor((math.clamp(tx, 0, 1)) * 10000 + 0.5) / 10000
        else
            nil
    local ty = v2.ty
    local v7 = if type(ty) ~= "number" or ty ~= ty or ty == (1 / 0) then
        nil
    else
        if ty ~= (-1 / 0) then
            math.floor((math.clamp(ty, 0, 1)) * 10000 + 0.5) / 10000
        else
            nil

    if v6 and v7 then
        v3.tx = v6
        v3.ty = v7
    end

    return v3
end

function u5.sanitize(a1) -- Line: 186; upvalues: u5 (val), sanitizeMod (val)
    local v1
    local mods_2 = if type(
        (if type(a1) ~= "table" then {} else a1).mods
    ) ~= "table" then
        {}
    else
        v1.mods
    local v2 = {}
    local v3 = nil

    for i, j in u5.MODS, nil, v3 do
        v2[j.id] = (sanitizeMod(mods_2[j.id], j))
    end

    local elements_2 = if type(v1.elements) ~= "table" then nil else v1.elements
    local v4 = nil

    if elements_2 then
        local tx, ty, v5, v6, v7, v8, v9, v10, x, y
        v3 = nil
        local v11 = nil

        for k, n in u5.ELEMENTS, v3, v11 do
            v5 = elements_2[n.id]

            if type(v5) == "table" then
                v6 = {}
                x = v5.x
                v7 = if type(x) ~= "number" or x ~= x or x == (1 / 0) then
                    nil
                else
                    if x ~= (-1 / 0) then
                        math.floor((math.clamp(x, 0, 1)) * 10000 + 0.5) / 10000
                    else
                        nil
                y = v5.y
                v8 = if type(y) ~= "number" or y ~= y or y == (1 / 0) then
                    nil
                else
                    if y ~= (-1 / 0) then
                        math.floor((math.clamp(y, 0, 1)) * 10000 + 0.5) / 10000
                    else
                        nil

                if v7 and v8 then
                    v6.x = v7
                    v6.y = v8
                end

                tx = v5.tx
                v9 = if type(tx) ~= "number" or tx ~= tx or tx == (1 / 0) then
                    nil
                else
                    if tx ~= (-1 / 0) then
                        math.floor((math.clamp(tx, 0, 1)) * 10000 + 0.5) / 10000
                    else
                        nil
                ty = v5.ty
                v10 = if type(ty) ~= "number" or ty ~= ty or ty == (1 / 0) then
                    nil
                else
                    if ty ~= (-1 / 0) then
                        math.floor((math.clamp(ty, 0, 1)) * 10000 + 0.5) / 10000
                    else
                        nil

                if v9 and v10 then
                    v6.tx = v9
                    v6.ty = v10
                end

                if v6.x or v6.tx then
                    if not v4 then
                        v4 = {}
                    end

                    v4[n.id] = v6
                end
            end
        end
    end

    return {
        mods = v2,
        space = if type(v1.space) ~= "boolean" then true else v1.space,
        elements = v4,
    }
end

function u5.withElement(a1, a2, a3) -- Line: 225; types: a1: table, a2: string, a3: table
    local v1 = if not a1.elements then {} else table.clone(a1.elements)
    local v2 = if not v1[a2] then {} else table.clone(v1[a2])

    for i, j in a3 do
        v2[i] = j
    end

    if v2.x == nil then
        v2.y = nil
    end

    if v2.tx == nil then
        v2.ty = nil
    end

    if v2.x ~= nil or v2.tx ~= nil then
        v1[a2] = v2
    else
        v1[a2] = nil
    end

    v2 = table.clone(a1)
    v2.elements = if next(v1) == nil then nil else v1

    return v2
end

function u5.elementSpot(a1, a2, a3) -- Line: 248; types: a1: table?, a2: string, a3: boolean
    if a1 and a1.elements then
        local v1 = a1.elements[a2]

        if not v1 then
            return nil, nil
        end

        if a3 then
            return v1.tx, v1.ty
        end

        return v1.x, v1.y
    end

    return nil, nil
end

function u5.withMod(a1, a2, a3) -- Line: 263; types: a1: table, a2: string, a3: table
    local v1 = table.clone(a1.mods)
    local clone = table.clone
    local v2 = v1[a2]

    if not v2 then
        local v3 = {hint = "", id = a2, label = a2}
        v2 = {scale = 1, color = "white", on = v3.default == true}
        v2.bg = v3.bare ~= true
    end

    local v4 = clone(v2)

    for i, j in a3 do
        v4[i] = j
    end

    v1[a2] = v4
    v4 = table.clone(a1)
    v4.mods = v1

    return v4
end

function u5.resetPositions(a1, a2) -- Line: 276; types: a1: table, a2: boolean
    local v1
    local v2 = table.clone(a1.mods)
    local v3 = nil
    local v4 = nil
    local v5, v6 = a1, a2

    for i, j in v2, v3, v4 do
        v1 = table.clone(j)

        if not v6 then
            v1.x = nil
            v1.y = nil
        else
            v1.tx = nil
            v1.ty = nil
        end

        v2[i] = v1
    end

    local v7 = nil

    if v5.elements then
        local v8
        v3 = {}
        local v9 = nil
        local v10 = nil

        for k, n in v5.elements, v9, v10 do
            v8 = table.clone(n)

            if not v6 then
                v8.x = nil
                v8.y = nil
            else
                v8.tx = nil
                v8.ty = nil
            end

            if v8.x or v8.tx then
                v3[k] = v8
            end
        end

        if next(v3) ~= nil then
            v7 = v3
        end
    end

    v3 = table.clone(v5)
    v3.mods = v2
    v3.elements = v7

    return v3
end

function u5.saved(a1, a2) -- Line: 312; types: a1: table, a2: boolean
    if a2 then
        return a1.tx, a1.ty
    end

    return a1.x, a1.y
end

function u5.place(a1, a2, a3, a4, a5, a6)
    -- Line: 324
    -- types: a1: number, a2: number, a3: number, a4: number, a5: number, a6: number
    return (math.round((math.clamp(a1, 0, 1)) * (math.max(0, a5 - a3)))),
        (math.round((math.clamp(a2, 0, 1)) * (math.max(0, a6 - a4))))
end

function u5.fraction(a1, a2, a3, a4, a5, a6)
    -- Line: 331
    -- types: a1: number, a2: number, a3: number, a4: number, a5: number, a6: number
    local v1 = a5 - a3
    local v2 = a6 - a4

    return if not (v1 > 0) then 0.5 else math.clamp(a1 / v1, 0, 1),
        if not (v2 > 0) then 0.5 else math.clamp(a2 / v2, 0, 1)
end

function u5.snap(a1, a2, a3, a4, a5, a6, a7)
    -- Line: 347
    -- types: a1: number, a2: number, a3: number, a4: number, a5: number, a6: number, a7: number
    local function axis(a1, a2, a3) -- Line: 356; upvalues: a7 (val); types: a1: number, a2: number, a3: number
        local v1, v2
        local v3 = math.max(0, a3 - a2)
        local v4 = math.clamp(a1, 0, v3)
        local v5 = (a3 - a2) / 2
        local v6 = v4
        local v7 = a7 + 1
        local v8 = false
        local v9 = {0, v3, v5}
        local v10 = nil
        local v11 = nil

        for i, j in v9, v10, v11 do
            v1 = math.abs(v4 - j)

            if v1 <= a7 and v1 < v7 then
                v6 = j
                v7 = v1
                v2 = false

                if j == v5 then
                    v2 = false

                    if j ~= 0 then
                        v2 = j ~= v3
                    end
                end

                v8 = v2
            end
        end

        return (math.round(v6)), v8
    end

    local v1, v2 = axis(a1, a3, a5)
    local v3, v4 = axis(a2, a4, a6)

    return v1, v3, v2, v4
end

function u5.overlaps(a1, a2, a3) -- Line: 400; types: a1: table, a2: table, a3: number
    local v1 = false

    if a1.x < a2.x + a2.w + a3 then
        v1 = false

        if a2.x < a1.x + a1.w + a3 then
            v1 = false

            if a1.y < a2.y + a2.h + a3 then
                v1 = a2.y < a1.y + a1.h + a3
            end
        end
    end

    return v1
end

local function hits(a1, a2, a3) -- Line: 404; upvalues: u5 (val); types: a1: table, a2: table, a3: number
    for i, j in a2 do
        if u5.overlaps(a1, j, a3) then
            return j
        end
    end

    return nil
end

function u5.freeSpot(a1, a2, a3, a4, a5)
    -- Line: 416
    -- upvalues: u5 (val)
    -- types: a1: table, a2: table, a3: number, a4: number, a5: number
    local at, h, try, u637, u731, u735, u760, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, w, x,
        x_3, x_4, x_5, y, y_3, y_4, y_5
    local dispatch = 0

    while true do
        if dispatch < 7 then
            if not (dispatch < 5) then
                if not (dispatch < 6) then
                    return v1.x, v1.y
                end

                dispatch = if v2 then 7 else 6
            elseif dispatch < 4 then
                w = a1.w
                h = a1.h
                u731 = math.max(0, a3 - w)
                u735 = math.max(0, a4 - h)

                function at(a1, a2)
                    -- Line: 419
                    -- upvalues: u731 (val), u735 (val), w (val), h (val)
                    -- types: a1: number, a2: number
                    return {
                        x = math.clamp(math.round(a1), 0, u731),
                        y = math.clamp(math.round(a2), 0, u735),
                        w = w,
                        h = h,
                    }
                end

                x = a1.x
                y = a1.y
                v1 = {x = math.clamp(math.round(x), 0, u731)}
                v1.y = math.clamp(math.round(y), 0, u735)
                v1.w = w
                v1.h = h
                v3 = a2
                v4 = nil
                v5 = nil
                local dispatchExit = nil

                for i16, i17 in v3, v4, v5 do
                    local dispatch2 = 1

                    while true do
                        if not (dispatch2 < 2) then
                            v2 = i17
                            dispatchExit = 5
                            break
                        end

                        if not u5.overlaps(v1, i17, a5) then
                            break
                        else
                            dispatch2 = 2
                        end
                    end

                    if dispatchExit then
                        break
                    end
                end

                dispatch = if dispatchExit == 5 then 5 else 4
            else
                v2 = nil
                dispatch = 5
            end
        elseif not (dispatch < 64) then
            if not (dispatch < 77) then
                v4 = u760 or v1
                return v4.x, v4.y
            end

            v5 = math.max(4, (math.floor((math.min(w, h)) / 2)))
            v6 = u735
            v7 = v5
            local dispatchExit9 = nil

            for i32 = 0, v6, v7 do
                local dispatch10 = 65

                while true do
                    v8 = u731
                    v9 = v5
                    local dispatchExit10 = nil

                    for i33 = 0, v8, v9 do
                        local dispatch11 = 66

                        while true do
                            if dispatch11 < 72 then
                                if dispatch11 < 70 then
                                    v11 = {x = math.clamp(math.round(i33), 0, u731)}
                                    v11.y = math.clamp(math.round(i32), 0, u735)
                                    v11.w = w
                                    v11.h = h
                                    v13 = a2
                                    v14 = nil
                                    v15 = nil
                                    local dispatchExit11 = nil

                                    for i34, i35 in v13, v14, v15 do
                                        local dispatch12 = 67

                                        while true do
                                            if not (dispatch12 < 68) then
                                                v12 = i35
                                                dispatchExit11 = 71
                                                break
                                            end

                                            if not u5.overlaps(v11, i35, a5) then
                                                break
                                            else
                                                dispatch12 = 68
                                            end
                                        end

                                        if dispatchExit11 then
                                            break
                                        end
                                    end

                                    dispatch11 = if dispatchExit11 == 71 then 71 else 70
                                elseif dispatch11 < 71 then
                                    v12 = nil
                                    dispatch11 = 71
                                else
                                    dispatch11 = if not v12 then 73 else 72
                                end
                            elseif dispatch11 < 73 then
                                break
                            else
                                if not (dispatch11 < 74) then
                                    u760 = v11
                                    u637 = v12
                                    break
                                end

                                v12 = (v11.x - a1.x) ^ 2 + (v11.y - a1.y) ^ 2

                                if not (v12 < u637) then
                                    break
                                else
                                    dispatch11 = 74
                                end
                            end
                        end

                        if dispatchExit10 then
                            break
                        end
                    end

                    if not dispatchExit10 then end

                    break
                end

                if dispatchExit9 then
                    break
                end
            end

            if not dispatchExit9 then end

            dispatch = 77
        elseif dispatch < 63 then
            u760 = nil
            u637 = (1 / 0)

            function try(a1_2)
                -- Line: 428
                -- upvalues: a2 (val), a5 (val), u5 (upval), a1 (val), u637 (ref), u760 (ref)
                -- types: a1_2: table
                local v1

                for i, j in a2 do
                    if u5.overlaps(a1_2, j, a5) then
                        if j then
                            return
                        end

                        v1 = (a1_2.x - a1.x) ^ 2 + (a1_2.y - a1.y) ^ 2

                        if v1 < u637 then
                            u760 = a1_2
                            u637 = v1
                        end

                        return
                    end
                end

                if nil then
                    return
                end

                v1 = (a1_2.x - a1.x) ^ 2 + (a1_2.y - a1.y) ^ 2

                if v1 < u637 then
                    u760 = a1_2
                    u637 = v1
                end
            end

            v5 = a2
            v6 = nil
            v7 = nil
            local dispatchExit2 = nil

            for i18, i19 in v5, v6, v7 do
                local dispatch3 = 8

                while true do
                    if dispatch3 < 35 then
                        if dispatch3 < 23 then
                            if dispatch3 < 15 then
                                if not (dispatch3 < 13) then
                                    dispatch3 = if dispatch3 < 14 then if not v10 then 15 else 14 else 17
                                elseif dispatch3 < 12 then
                                    v10 = i19.x + i19.w + a5
                                    y_3 = v1.y
                                    v9 = {x = math.clamp(math.round(v10), 0, u731)}
                                    v9.y = math.clamp(math.round(y_3), 0, u735)
                                    v9.w = w
                                    v9.h = h
                                    v11 = a2
                                    v12 = nil
                                    v13 = nil
                                    local dispatchExit3 = nil

                                    for i20, i21 in v11, v12, v13 do
                                        local dispatch4 = 9

                                        while true do
                                            if not (dispatch4 < 10) then
                                                v10 = i21
                                                dispatchExit3 = 13
                                                break
                                            end

                                            if not u5.overlaps(v9, i21, a5) then
                                                break
                                            else
                                                dispatch4 = 10
                                            end
                                        end

                                        if dispatchExit3 then
                                            break
                                        end
                                    end

                                    dispatch3 = if dispatchExit3 == 13 then 13 else 12
                                else
                                    v10 = nil
                                    dispatch3 = 13
                                end
                            elseif dispatch3 < 17 then
                                if dispatch3 < 16 then
                                    v10 = (v9.x - a1.x) ^ 2 + (v9.y - a1.y) ^ 2
                                    dispatch3 = if not (v10 < u637) then 17 else 16
                                else
                                    u760 = v9
                                    u637 = v10
                                    dispatch3 = 17
                                end
                            elseif dispatch3 < 21 then
                                v10 = i19.x - w - a5
                                y_4 = v1.y
                                v9 = {x = math.clamp(math.round(v10), 0, u731)}
                                v9.y = math.clamp(math.round(y_4), 0, u735)
                                v9.w = w
                                v9.h = h
                                v11 = a2
                                v12 = nil
                                v13 = nil
                                local dispatchExit4 = nil

                                for i22, i23 in v11, v12, v13 do
                                    local dispatch5 = 18

                                    while true do
                                        if not (dispatch5 < 19) then
                                            v10 = i23
                                            dispatchExit4 = 22
                                            break
                                        end

                                        if not u5.overlaps(v9, i23, a5) then
                                            break
                                        else
                                            dispatch5 = 19
                                        end
                                    end

                                    if dispatchExit4 then
                                        break
                                    end
                                end

                                dispatch3 = if dispatchExit4 == 22 then 22 else 21
                            elseif dispatch3 < 22 then
                                v10 = nil
                                dispatch3 = 22
                            else
                                dispatch3 = if not v10 then 24 else 23
                            end
                        elseif dispatch3 < 30 then
                            if dispatch3 < 25 then
                                if dispatch3 < 24 then
                                    dispatch3 = 26
                                else
                                    v10 = (v9.x - a1.x) ^ 2 + (v9.y - a1.y) ^ 2
                                    dispatch3 = if not (v10 < u637) then 26 else 25
                                end
                            elseif dispatch3 < 26 then
                                u760 = v9
                                u637 = v10
                                dispatch3 = 26
                            else
                                x_3 = v1.x
                                v11 = i19.y + i19.h + a5
                                v9 = {x = math.clamp(math.round(x_3), 0, u731)}
                                v9.y = math.clamp(math.round(v11), 0, u735)
                                v9.w = w
                                v9.h = h
                                v11 = a2
                                v12 = nil
                                v13 = nil
                                local dispatchExit5 = nil

                                for i24, i25 in v11, v12, v13 do
                                    local dispatch6 = 27

                                    while true do
                                        if not (dispatch6 < 28) then
                                            v10 = i25
                                            dispatchExit5 = 31
                                            break
                                        end

                                        if not u5.overlaps(v9, i25, a5) then
                                            break
                                        else
                                            dispatch6 = 28
                                        end
                                    end

                                    if dispatchExit5 then
                                        break
                                    end
                                end

                                dispatch3 = if dispatchExit5 == 31 then 31 else 30
                            end
                        elseif dispatch3 < 32 then
                            if dispatch3 < 31 then
                                v10 = nil
                                dispatch3 = 31
                            else
                                dispatch3 = if not v10 then 33 else 32
                            end
                        elseif dispatch3 < 33 then
                            dispatch3 = 35
                        elseif dispatch3 < 34 then
                            v10 = (v9.x - a1.x) ^ 2 + (v9.y - a1.y) ^ 2
                            dispatch3 = if not (v10 < u637) then 35 else 34
                        else
                            u760 = v9
                            u637 = v10
                            dispatch3 = 35
                        end
                    elseif dispatch3 < 50 then
                        if dispatch3 < 42 then
                            if not (dispatch3 < 40) then
                                dispatch3 = if dispatch3 < 41 then if not v10 then 42 else 41 else 44
                            elseif dispatch3 < 39 then
                                x_4 = v1.x
                                v11 = i19.y - h - a5
                                v9 = {x = math.clamp(math.round(x_4), 0, u731)}
                                v9.y = math.clamp(math.round(v11), 0, u735)
                                v9.w = w
                                v9.h = h
                                v11 = a2
                                v12 = nil
                                v13 = nil
                                local dispatchExit6 = nil

                                for i26, i27 in v11, v12, v13 do
                                    local dispatch7 = 36

                                    while true do
                                        if not (dispatch7 < 37) then
                                            v10 = i27
                                            dispatchExit6 = 40
                                            break
                                        end

                                        if not u5.overlaps(v9, i27, a5) then
                                            break
                                        else
                                            dispatch7 = 37
                                        end
                                    end

                                    if dispatchExit6 then
                                        break
                                    end
                                end

                                dispatch3 = if dispatchExit6 == 40 then 40 else 39
                            else
                                v10 = nil
                                dispatch3 = 40
                            end
                        elseif dispatch3 < 44 then
                            if dispatch3 < 43 then
                                v10 = (v9.x - a1.x) ^ 2 + (v9.y - a1.y) ^ 2
                                dispatch3 = if not (v10 < u637) then 44 else 43
                            else
                                u760 = v9
                                u637 = v10
                                dispatch3 = 44
                            end
                        elseif dispatch3 < 48 then
                            v10 = i19.x + i19.w + a5
                            y_5 = i19.y
                            v9 = {x = math.clamp(math.round(v10), 0, u731)}
                            v9.y = math.clamp(math.round(y_5), 0, u735)
                            v9.w = w
                            v9.h = h
                            v11 = a2
                            v12 = nil
                            v13 = nil
                            local dispatchExit7 = nil

                            for i28, i29 in v11, v12, v13 do
                                local dispatch8 = 45

                                while true do
                                    if not (dispatch8 < 46) then
                                        v10 = i29
                                        dispatchExit7 = 49
                                        break
                                    end

                                    if not u5.overlaps(v9, i29, a5) then
                                        break
                                    else
                                        dispatch8 = 46
                                    end
                                end

                                if dispatchExit7 then
                                    break
                                end
                            end

                            dispatch3 = if dispatchExit7 == 49 then 49 else 48
                        elseif dispatch3 < 49 then
                            v10 = nil
                            dispatch3 = 49
                        else
                            dispatch3 = if not v10 then 51 else 50
                        end
                    elseif dispatch3 < 57 then
                        if dispatch3 < 52 then
                            if dispatch3 < 51 then
                                dispatch3 = 53
                            else
                                v10 = (v9.x - a1.x) ^ 2 + (v9.y - a1.y) ^ 2
                                dispatch3 = if not (v10 < u637) then 53 else 52
                            end
                        elseif dispatch3 < 53 then
                            u760 = v9
                            u637 = v10
                            dispatch3 = 53
                        else
                            x_5 = i19.x
                            v11 = i19.y + i19.h + a5
                            v9 = {x = math.clamp(math.round(x_5), 0, u731)}
                            v9.y = math.clamp(math.round(v11), 0, u735)
                            v9.w = w
                            v9.h = h
                            v11 = a2
                            v12 = nil
                            v13 = nil
                            local dispatchExit8 = nil

                            for i30, i31 in v11, v12, v13 do
                                local dispatch9 = 54

                                while true do
                                    if not (dispatch9 < 55) then
                                        v10 = i31
                                        dispatchExit8 = 58
                                        break
                                    end

                                    if not u5.overlaps(v9, i31, a5) then
                                        break
                                    else
                                        dispatch9 = 55
                                    end
                                end

                                if dispatchExit8 then
                                    break
                                end
                            end

                            dispatch3 = if dispatchExit8 == 58 then 58 else 57
                        end
                    elseif dispatch3 < 59 then
                        if dispatch3 < 58 then
                            v10 = nil
                            dispatch3 = 58
                        else
                            dispatch3 = if not v10 then 60 else 59
                        end
                    elseif dispatch3 < 60 then
                        break
                    else
                        if not (dispatch3 < 61) then
                            u760 = v9
                            u637 = v10
                            break
                        end

                        v10 = (v9.x - a1.x) ^ 2 + (v9.y - a1.y) ^ 2

                        if not (v10 < u637) then
                            break
                        else
                            dispatch3 = 61
                        end
                    end
                end

                if dispatchExit2 then
                    break
                end
            end

            dispatch = 63
        else
            dispatch = if u760 then 77 else 64
        end
    end
end

function u5.layout(a1, a2, a3, a4)
    -- Line: 458
    -- upvalues: u5 (val)
    -- types: a1: table, a2: number, a3: number, a4: table
    local clone, freeSpot, gap, leftBottom, leftTop, reserved, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13,
        v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26
    local dispatch = 0

    while true do
        if dispatch < 2 then
            if dispatch < 1 then
                v22 = {}
                clone = table.clone
                reserved = a4.reserved
                dispatch = if reserved then 2 else 1
            else
                reserved = {}
                dispatch = 2
            end
        elseif dispatch < 7 then
            v23 = clone(reserved)
            gap = a4.gap
            v24 = a1
            v25 = nil
            v26 = nil
            local dispatchExit = nil

            for i9, i10 in v24, v25, v26 do
                local dispatch2 = 3

                while true do
                    if not (dispatch2 < 4) then
                        if not (dispatch2 < 5) then
                            v3, v4 = u5.place(i10.fx, i10.fy, i10.w, i10.h, a2, a3)
                            v5, v6 = u5.freeSpot(
                                {x = v3, y = v4, w = i10.w, h = i10.h},
                                v23,
                                a2,
                                a3,
                                gap
                            )
                            v3 = v5
                            v4 = v6
                            v22[i10.id] = (Vector2.new(v3, v4))

                            table.insert(
                                v23,
                                {x = v3, y = v4, w = i10.w, h = i10.h}
                            )
                            break
                        end

                        if i10.fy == nil then
                            break
                        else
                            dispatch2 = 5
                        end
                    elseif i10.fx == nil then
                        break
                    else
                        dispatch2 = 4
                    end
                end

                if dispatchExit then
                    break
                end
            end

            dispatch = 7
        else
            if not (dispatch < 49) then
                return v22
            end

            v24 = {"left", "right"}
            v25 = nil
            v26 = nil
            local dispatchExit2 = nil
            v20 = a4

            for i11, i12 in v24, v25, v26 do
                local dispatch3 = 8

                while true do
                    if dispatch3 < 13 then
                        if dispatch3 < 10 then
                            if dispatch3 < 9 then
                                dispatch3 = if i12 ~= "left" then 10 else 9
                            else
                                leftTop = v20.leftTop
                                dispatch3 = 11
                            end
                        elseif dispatch3 < 11 then
                            leftTop = v20.rightTop
                            dispatch3 = 11
                        elseif dispatch3 < 12 then
                            dispatch3 = if i12 ~= "left" then 13 else 12
                        else
                            leftBottom = v20.leftBottom
                            dispatch3 = 14
                        end
                    elseif dispatch3 < 15 then
                        if dispatch3 < 14 then
                            leftBottom = v20.rightBottom
                            dispatch3 = 14
                        else
                            dispatch3 = if i12 ~= "left" then 16 else 15
                        end
                    else
                        if dispatch3 < 16 then
                            v5 = 0
                        else
                            if not (dispatch3 < 17) then
                                v6 = 0
                                v7 = leftTop
                                v8 = v1
                                v9 = nil
                                v10 = nil
                                local dispatchExit3 = nil

                                for i13, i14 in v8, v9, v10 do
                                    local dispatch4 = 18

                                    while true do
                                        if dispatch4 < 42 then
                                            if dispatch4 < 20 then
                                                if dispatch4 < 19 then
                                                    if i14.side ~= i12 then
                                                        break
                                                    else
                                                        dispatch4 = 19
                                                    end
                                                elseif v22[i14.id] then
                                                    break
                                                else
                                                    dispatch4 = 20
                                                end
                                            elseif dispatch4 < 40 then
                                                v12 = nil
                                                local dispatchExit4 = nil

                                                for i15 = 1, 64 do
                                                    local dispatch5 = 21

                                                    while true do
                                                        if dispatch5 < 28 then
                                                            if dispatch5 < 24 then
                                                                dispatch5 = if dispatch5 < 22 then
                                                                    if not (leftBottom < v7 + i14.h) then
                                                                        27
                                                                    else
                                                                        22
                                                                else
                                                                    if dispatch5 < 23 then
                                                                        if not (leftTop < v7) then 27 else 23
                                                                    else
                                                                        if i12 ~= "left" then 25 else 24
                                                            elseif dispatch5 < 26 then
                                                                v5 = if dispatch5 < 25 then
                                                                    v5 + v6 + gap
                                                                else
                                                                    v5 - v6 - gap
                                                                dispatch5 = 26
                                                            elseif dispatch5 < 27 then
                                                                v6 = 0
                                                                v7 = leftTop
                                                                dispatch5 = 27
                                                            else
                                                                dispatch5 = if i12 ~= "left" then 29 else 28
                                                            end
                                                        elseif dispatch5 < 32 then
                                                            if dispatch5 < 30 then
                                                                v16 = if dispatch5 < 29 then
                                                                    v5
                                                                else
                                                                    v5 - i14.w
                                                                dispatch5 = 30
                                                            elseif dispatch5 < 31 then
                                                                if v16 < 0 then
                                                                    dispatchExit4 = 40
                                                                    break
                                                                else
                                                                    dispatch5 = 31
                                                                end
                                                            elseif v2 < v16 + i14.w then
                                                                dispatchExit4 = 40
                                                                break
                                                            else
                                                                dispatch5 = 32
                                                            end
                                                        elseif not (dispatch5 < 37) then
                                                            if not (dispatch5 < 38) then
                                                                v12 = v17
                                                                dispatchExit4 = 40
                                                                break
                                                            end

                                                            if v16 then
                                                                break
                                                            else
                                                                dispatch5 = 38
                                                            end
                                                        elseif dispatch5 < 36 then
                                                            v17 = {x = v16, y = v7, w = i14.w, h = i14.h}
                                                            v18 = v23
                                                            v19 = nil
                                                            v21 = nil
                                                            local dispatchExit5 = nil

                                                            for i16, i17 in v18, v19, v21 do
                                                                local dispatch6 = 33

                                                                while true do
                                                                    if not (dispatch6 < 34) then
                                                                        v16 = i17
                                                                        dispatchExit5 = 37
                                                                        break
                                                                    end

                                                                    if not u5.overlaps(v17, i17, gap) then
                                                                        break
                                                                    else
                                                                        dispatch6 = 34
                                                                    end
                                                                end

                                                                if dispatchExit5 then
                                                                    break
                                                                end
                                                            end

                                                            dispatch5 = if dispatchExit5 == 37 then 37 else 36
                                                        else
                                                            v16 = nil
                                                            dispatch5 = 37
                                                        end
                                                    end

                                                    if dispatchExit4 then
                                                        break
                                                    end

                                                    v7 = v16.y + v16.h + gap
                                                end

                                                if not dispatchExit4 then end

                                                dispatch4 = 40
                                            elseif dispatch4 < 41 then
                                                v13 = v12
                                                dispatch4 = if v13 then 45 else 41
                                            else
                                                freeSpot = u5.freeSpot
                                                v15 = {}
                                                dispatch4 = if i12 ~= "left" then 43 else 42
                                            end
                                        elseif dispatch4 < 44 then
                                            v16 = if dispatch4 < 43 then 0 else v2 - i14.w
                                            dispatch4 = 44
                                        elseif dispatch4 < 45 then
                                            v15.x = v16
                                            v15.y = leftTop
                                            v15.w = i14.w
                                            v15.h = i14.h
                                            v14, v15 = freeSpot(v15, v23, v2, v11, gap)
                                            v13 = {x = v14, y = v15, w = i14.w, h = i14.h}
                                            dispatch4 = 45
                                        else
                                            if not (dispatch4 < 46) then
                                                v6 = math.max(v6, i14.w)
                                                v7 = v13.y + v13.h + gap
                                                break
                                            end

                                            v22[i14.id] = (Vector2.new(v13.x, v13.y))
                                            table.insert(v23, v13)

                                            if not v12 then
                                                break
                                            else
                                                dispatch4 = 46
                                            end
                                        end
                                    end

                                    if dispatchExit3 then
                                        break
                                    end
                                end

                                if not dispatchExit3 then end

                                break
                            end

                            v5 = v2
                        end

                        dispatch3 = 17
                    end
                end

                if dispatchExit2 then
                    break
                end
            end

            dispatch = 49
        end
    end
end

function u5.clicks() -- Line: 527
    return {times = {}}
end

function u5.click(a1, a2) -- Line: 532; types: a1: table, a2: number
    table.insert(a1.times, a2)
end

function u5.count(a1, a2, a3) -- Line: 537; upvalues: Config (val); types: a1: table, a2: number, a3: number?
    local v1
    local cpsWindow = a3 or Config.hudMods.cpsWindow
    local times = a1.times
    local v2 = a2 - cpsWindow
    local v3 = 0
    local v4 = #times

    for i = 1, v4 do
        v1 = times[i]

        if v2 < v1 then
            v3 = v3 + 1
            times[v3] = v1
        end
    end

    local v5 = v3 + 1

    for j = v4, v5, -1 do
        times[j] = nil
    end

    return v3
end

function u5.combo() -- Line: 562
    return {count = 0, last = (-1 / 0)}
end

function u5.comboHit(a1, a2, a3) -- Line: 566; upvalues: Config (val); types: a1: table, a2: number, a3: number?
    local v1 = a2 - a1.last

    if (a3 or Config.hudMods.comboTimeout) < v1 then
        a1.count = 0
    end

    a1.count = a1.count + 1
    a1.last = a2
end

function u5.comboHurt(a1) -- Line: 574; types: a1: table
    a1.count = 0
end

function u5.comboValue(a1, a2, a3) -- Line: 578; upvalues: Config (val); types: a1: table, a2: number, a3: number?
    local v1 = a2 - a1.last

    if (a3 or Config.hudMods.comboTimeout) < v1 then
        return 0
    end

    return a1.count
end

function u5.reach(a1, a2, a3, a4) -- Line: 590; types: a1: vector, a2: vector?, a3: vector, a4: vector
    if a2 and 1e-06 < a2.Magnitude then
        local v1, v2, v3, v4, v5, v6, v7
        local v8 = 0
        local v9 = (1 / 0)
        local v10 = {"X", "Y", "Z"}
        local v11 = nil
        local v12 = nil

        for i, j in v10, v11, v12 do
            v1 = a1[j]
            v2 = a2.Unit[j]
            v3 = a3[j]
            v4 = a4[j]
            v5 = math.abs(v2)

            if not (v5 < 1e-09) then
                v5 = (v3 - v1) / v2
                v6 = (v4 - v1) / v2

                if v6 < v5 then
                    v7 = v6
                    v6 = v5
                    v5 = v7
                end

                v8 = math.max(v8, v5)
                v9 = math.min(v9, v6)
            elseif v1 < v3 or v4 < v1 then
                v8 = (1 / 0)
                v9 = (-1 / 0)
            end
        end

        if v8 <= v9 then
            return v8
        end
    end

    return (a1 - Vector3.new(math.clamp(a1.X, a3.X, a4.X), math.clamp(a1.Y, a3.Y, a4.Y), (math.clamp(a1.Z, a3.Z, a4.Z)))).Magnitude
end

local u173 = {"S", "SW", "W", "NW", "N", "NE", "E", "SE"}
local u182 = {
    S = "+Z",
    SW = "-X +Z",
    W = "-X",
    NW = "-X -Z",
    N = "-Z",
    NE = "+X -Z",
    E = "+X",
    SE = "+X +Z",
}

function u5.facing(a1) -- Line: 633; upvalues: u173 (val), u182 (val); types: a1: vector
    local v1 = u173[math.floor(((math.deg((math.atan2(-a1.X, a1.Z)))) % 360 + 22.5) / 45) % 8 + 1]
    return v1, u182[v1]
end

function u5.blockCoords(a1, a2, a3) -- Line: 641; types: a1: vector, a2: vector, a3: number
    local v1 = (a1 - a2) / a3
    return (math.floor(v1.X)), (math.floor(v1.Y)), (math.floor(v1.Z))
end

return u5