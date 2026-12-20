-- Script path: game:GetService("ReplicatedStorage").Shared.Inventory
-- Decompile time: 245.29 ms

local Items = require(script.Parent.Items)
local u5 = {SIZE = 36, HOTBAR = 9}

function u5.new() -- Line: 41
    return {}
end

function u5.count(a1, a2) -- Line: 51; types: a1: table, a2: string
    local v1 = 0

    for i, j in a1 do
        if j.id == a2 then
            v1 = v1 + j.count
        end
    end

    return v1
end

function u5.add(a1, a2, a3) -- Line: 63; upvalues: Items (val), u5 (val); types: a1: table, a2: string, a3: number
    local v1, v2
    local v3 = Items.get(a2)
    local stack = if not v3 then 1 else v3.stack
    v3 = a3
    local SIZE = u5.SIZE
    local v4, v5 = a1, a2

    for i = 1, SIZE do
        v1 = v4[i]

        if v3 <= 0 then
            break
        end

        if v1 and v1.id == v5 and v1.count < stack then
            v2 = math.min(stack - v1.count, v3)
            v1.count = v1.count + v2
            v3 = v3 - v2
        end
    end

    local SIZE_2 = u5.SIZE

    for j = 1, SIZE_2 do
        if v3 <= 0 then
            break
        end

        if not v4[j] then
            v1 = math.min(stack, v3)
            v4[j] = {id = v5, count = v1}
            v3 = v3 - v1
        end
    end

    return v3
end

function u5.fits(a1, a2, a3) -- Line: 91; upvalues: Items (val), u5 (val); types: a1: table, a2: string, a3: number
    local v1
    local v2 = Items.get(a2)
    local stack = if not v2 then 1 else v2.stack
    v2 = 0
    local SIZE = u5.SIZE
    local v3, v4 = a1, a2

    for i = 1, SIZE do
        v1 = v3[i]

        if not v1 then
            v2 = v2 + stack
        elseif v1.id == v4 then
            v2 = v2 + (stack - v1.count)
        end

        if v5 <= v2 then
            return true
        end
    end

    return false
end

function u5.remove(a1, a2, a3, a4)
    -- Line: 109
    -- upvalues: u5 (val)
    -- types: a1: table, a2: string, a3: number, a4: number?
    local v1, v2

    if u5.count(a1, a2) < a3 then
        return false
    end

    local v3 = a3
    local v4 = {}

    if a4 then
        table.insert(v4, a4)
    end

    for i = 1, u5.SIZE do
        if i ~= a4 then
            table.insert(v4, i)
        end
    end

    for j, k in v4 do
        v1 = v5[k]

        if v3 <= 0 then
            break
        end

        if v1 and v1.id == v6 then
            v2 = math.min(v1.count, v3)
            v1.count = v1.count - v2
            v3 = v3 - v2

            if v1.count <= 0 then
                v5[k] = nil
            end
        end
    end

    return true
end

function u5.removeWhere(a1, a2) -- Line: 141; upvalues: u5 (val); types: a1: table, a2: function
    local v1
    local v2 = {}
    local SIZE = u5.SIZE
    local v3, v4 = a1, a2

    for i = 1, SIZE do
        v1 = v3[i]

        if v1 and v4(v1) then
            v3[i] = nil
            table.insert(v2, i)
        end
    end

    return v2
end

function u5.find(a1, a2) -- Line: 154; upvalues: u5 (val); types: a1: table, a2: string
    local v1
    local SIZE = u5.SIZE
    local v2, v3 = a1, a2

    for i = 1, SIZE do
        v1 = v2[i]

        if v1 and v1.id == v3 then
            return i
        end
    end

    return nil
end

function u5.canFitQuickPerk(a1, a2, a3, a4)
    -- Line: 166
    -- upvalues: Items (val), u5 (val)
    -- types: a1: table, a2: string, a3: number, a4: number
    local v1
    local DIAMOND_TOOL_TIER = Items.DIAMOND_TOOL_TIER

    if a2 == "endlessWool" then
        return not u5.find(a1, "endless_wool") and u5.fits(a1, "endless_wool", 1)
    end

    if a2 ~= "diamondTools" then
        return false
    end

    if DIAMOND_TOOL_TIER <= a3 and DIAMOND_TOOL_TIER <= a4 then
        return false
    end

    local v2 = 0
    local v3 = a3 < DIAMOND_TOOL_TIER
    local v4 = a4 < DIAMOND_TOOL_TIER

    for i = 1, u5.SIZE do
        v1 = a1[i]

        if not v1 then
            v2 = v2 + 1
        elseif table.find(Items.PICKAXES, v1.id) then
            v3 = false
        elseif table.find(Items.AXES, v1.id) then
            v4 = false
        end
    end

    return (if not v3 then 0 else 1) + (if not v4 then 0 else 1) <= v2
end

function u5.put(a1, a2, a3, a4)
    -- Line: 190
    -- upvalues: u5 (val)
    -- types: a1: table, a2: string, a3: number, a4: number?
    if a4 and not a1[a4] then
        a1[a4] = {id = a2, count = a3}
        return true
    end

    return u5.add(a1, a2, a3) == 0
end

function u5.move(a1, a2, a3) -- Line: 199; upvalues: Items (val); types: a1: table, a2: number, a3: number
    if a2 == a3 then
        return
    end

    local v1 = a1[a2]
    local v2 = a1[a3]

    if not v1 then
        return
    end

    if v2 and v2.id == v1.id then
        local v3 = Items.get(v1.id)
        v3 = (if not v3 then 1 else v3.stack) - v2.count
        local v4 = math.min(v3, v1.count)
        v2.count = v2.count + v4
        v1.count = v1.count - v4

        if v1.count <= 0 then
            a1[a2] = nil
        end

        return
    end

    if not v2 then
        a1[a2] = nil
    else
        a1[a2] = v2
    end

    a1[a3] = v1
end

function u5.isSlot(a1) -- Line: 225; upvalues: u5 (val)
    local v1 = false

    if type(a1) == "number" then
        v1 = false

        if a1 == math.floor(a1) then
            v1 = false

            if a1 >= 1 then
                v1 = a1 <= u5.SIZE
            end
        end
    end

    return v1
end

local u20 = {sword_wood = true, shears = true, endless_wool = true}

for i, j in Items.PICKAXES do
    u20[j] = true
end

for k, n in Items.AXES do
    u20[n] = true
end

function u5.droppable(a1) -- Line: 240; upvalues: u20 (val); types: a1: string
    return not u20[a1]
end

function u5.stackOf(a1) -- Line: 45; upvalues: Items (val); types: a1: string
    local v1 = Items.get(a1)

    if v1 then
        return v1.stack
    end

    return 1
end

function u5.copy(a1) -- Line: 247; types: a1: table
    local v1
    local v2 = {}

    for i, j in a1 do
        v1 = {id = j.id, count = j.count}
        v2[i] = v1
    end

    return v2
end

local function copySlot(a1) -- Line: 255; types: a1: table?
    if a1 then
        return {id = a1.id, count = a1.count}
    end

    return nil
end

local function less(a1, a2) -- Line: 260; types: a1: table, a2: number
    a1.count = a1.count - a2

    if 0 < a1.count then
        return a1
    end

    return nil
end

function u5.canDrag(a1, a2, a3) -- Line: 266; upvalues: Items (val); types: a1: table, a2: number, a3: table
    local v1 = a1[a2]
    local v2 = true

    if v1 ~= nil then
        v2 = false

        if v1.id == a3.id then
            local count = v1.count
            local v3 = Items.get(a3.id)
            v2 = count <= (if not v3 then 1 else v3.stack)
        end
    end

    return v2
end

local function click(a1, a2, a3, a4)
    -- Line: 271
    -- upvalues: Items (val)
    -- types: a1: table, a2: table?, a3: number, a4: number
    local v1
    local v2 = a1[a3]

    if not a2 then
        if not v2 then
            return nil
        end

        if a4 == 0 then
            a1[a3] = nil
            return v2
        end

        local v3 = math.ceil(v2.count / 2)
        v2.count = v2.count - v3

        if v2.count <= 0 then
            a1[a3] = nil
        end

        return {id = v2.id, count = v3}
    end

    local v4 = Items.get(a2.id)
    local stack = if not v4 then 1 else v4.stack

    if not v2 then
        v1 = math.min(if a4 ~= 0 then 1 else a2.count, stack)
        a1[a3] = {id = a2.id, count = v1}
        a2.count = a2.count - v1

        if 0 < a2.count then
            return a2
        end

        return nil
    end

    if v2.id ~= a2.id then
        if a2.count <= stack then
            a1[a3] = a2
            return v2
        end

        return a2
    end

    v1 = math.min(if a4 ~= 0 then 1 else a2.count, stack - v2.count)

    if v1 <= 0 then
        return a2
    end

    v2.count = v2.count + v1
    a2.count = a2.count - v1

    if 0 < a2.count then
        return a2
    end

    return nil
end

local function moveInto(a1, a2, a3, a4)
    -- Line: 311
    -- upvalues: Items (val)
    -- types: a1: table, a2: number, a3: number, a4: number
    local v1, v2
    local v3 = a1[a2]

    if not v3 then
        return
    end

    local v4 = Items.get(v3.id)
    local stack = if not v4 then 1 else v4.stack
    local v5, v6, v7, v8 = a1, a2, a3, a4

    for i = a3, a4 do
        v2 = v5[i]

        if v3.count <= 0 then
            break
        end

        if v2 and i ~= v6 and v2.id == v3.id and v2.count < stack then
            v1 = math.min(stack - v2.count, v3.count)
            v2.count = v2.count + v1
            v3.count = v3.count - v1
        end
    end

    for j = v7, v8 do
        if v3.count <= 0 then
            break
        end

        if not v5[j] then
            v2 = math.min(stack, v3.count)
            v1 = {id = v3.id, count = v2}
            v5[j] = v1
            v3.count = v3.count - v2
        end
    end

    if v3.count <= 0 then
        v5[v6] = nil
    end
end

local function moveIntoList(a1, a2, a3) -- Line: 345; upvalues: Items (val); types: a1: table, a2: number, a3: table
    local v1, v2
    local v3 = a1[a2]

    if not v3 then
        return
    end

    local v4 = Items.get(v3.id)
    local stack = if not v4 then 1 else v4.stack

    for i, j in a3 do
        v1 = a1[j]

        if v3.count <= 0 then
            break
        end

        if v1 and j ~= a2 and v1.id == v3.id and v1.count < stack then
            v2 = math.min(stack - v1.count, v3.count)
            v1.count = v1.count + v2
            v3.count = v3.count - v2
        end
    end

    for k, n in a3 do
        if v3.count <= 0 then
            break
        end

        if not a1[n] then
            v1 = math.min(stack, v3.count)
            v2 = {id = v3.id, count = v1}
            a1[n] = v2
            v3.count = v3.count - v1
        end
    end

    if v3.count <= 0 then
        a1[a2] = nil
    end
end

local u54 = {}

for m = u5.HOTBAR, 1, -1 do
    table.insert(u54, m)
end

local SIZE = u5.SIZE
local v1 = u5.HOTBAR + 1

for i5 = SIZE, v1, -1 do
    table.insert(u54, i5)
end

local function containerOrder(a1) -- Line: 387; upvalues: u5 (val); types: a1: number
    local v1 = {}
    local v2 = u5.SIZE + 1
    local v3 = u5.SIZE + a1

    for i = v2, v3 do
        table.insert(v1, i)
    end

    return v1
end

function u5.quickMove(a1, a2, a3)
    -- Line: 395
    -- upvalues: u5 (val), moveIntoList (val), u54 (val), moveInto (val)
    -- types: a1: table, a2: number, a3: number?
    if a3 and a3 > 0 then
        if u5.SIZE < a2 then
            moveIntoList(a1, a2, u54)
            return
        end

        local v1 = {}
        local v2 = u5.SIZE + 1
        local v3 = u5.SIZE + a3

        for i = v2, v3 do
            table.insert(v1, i)
        end

        moveIntoList(a1, a2, v1)

        return
    end

    if a2 <= u5.HOTBAR then
        moveInto(a1, a2, u5.HOTBAR + 1, u5.SIZE)
        return
    end

    moveInto(a1, a2, 1, u5.HOTBAR)
end

local u102 = {}
local v2 = u5.HOTBAR + 1
local SIZE_2 = u5.SIZE

for i6 = v2, SIZE_2 do
    table.insert(u102, i6)
end

local HOTBAR_2 = u5.HOTBAR

for i7 = 1, HOTBAR_2 do
    table.insert(u102, i7)
end

local function collect(a1, a2, a3, a4)
    -- Line: 421
    -- upvalues: Items (val), u102 (val), u5 (val)
    -- types: a1: table, a2: table?, a3: number, a4: number?
    if a2 and not a1[a3] then
        local v1, v2, v3, v4
        local v5 = Items.get(a2.id)
        local stack = if not v5 then 1 else v5.stack
        local v6 = u102

        if a4 and a4 > 0 then
            v6 = {}
            local v7 = u5.SIZE + 1
            v5 = u5.SIZE + a4

            for i = v7, v5 do
                table.insert(v6, i)
            end

            table.move(u102, 1, #u102, #v6 + 1, v6)
        end

        local v8, v9 = a1, a2

        for j = 0, 1 do
            v1 = nil
            v2 = nil

            for k, n in v6, v1, v2 do
                if stack <= v9.count then
                    return v9
                end

                v3 = v8[n]

                if v3 and v3.id == v9.id then
                    if j == 1 or v3.count < stack then
                        v4 = math.min(stack - v9.count, v3.count)
                        v3.count = v3.count - v4
                        v9.count = v9.count + v4

                        if v3.count <= 0 then
                            v8[n] = nil
                        end
                    end
                end
            end
        end

        return v9
    end

    return a2
end

local function drag(a1, a2, a3, a4)
    -- Line: 453
    -- upvalues: u5 (val), click (val), Items (val)
    -- types: a1: table, a2: table?, a3: table, a4: number
    local count_2, v1, v2

    if not a2 then
        return nil
    end

    local v3 = {}

    for i, j in a3 do
        if u5.canDrag(a1, j, a2) and #v3 < a2.count then
            table.insert(v3, j)
        end
    end

    if #v3 == 0 then
        return a2
    end

    if #v3 == 1 then
        return (click(a1, a2, v3[1], a4))
    end

    local v4 = Items.get(a2.id)
    local stack = if not v4 then 1 else v4.stack
    local v5 = if a4 ~= 0 then 1 else a2.count // #v3
    local count = a2.count
    local v6 = nil
    local v7 = nil
    local v8, v9 = a2, a1

    for k, n in v3, v6, v7 do
        v1 = math.min((if not v9[n] then 0 else v9[n].count) + v5, stack)
        count = count - (v1 - count_2)
        v2 = {id = v8.id, count = v1}
        v9[n] = v2
    end

    v8.count = count

    if count > 0 then
        return v8
    end

    return nil
end

local function applyOne(a1, a2, a3, a4)
    -- Line: 483
    -- upvalues: click (val), u5 (val), collect (val), drag (val)
    -- types: a1: table, a2: table?, a3: table, a4: number?
    local v1, v2, v3
    local v4 = if not a2 then nil else {id = a2.id, count = a2.count}
    local kind = a3.kind
    local v5 = a3.slot or 0
    local v6 = a3.button or 0

    if kind == "click" then
        return (click(a1, v4, v5, v6)), nil
    end

    if kind == "shift" then
        u5.quickMove(a1, v5, a4)
        return v4, nil
    end

    if kind == "swap" then
        v3 = a3.hotbar or v5

        if not v4 and v3 ~= v5 then
            local v7 = a1[v3]
            local v8 = a1[v5]
            a1[v5] = v7
            a1[v3] = v8
        end

        return v4, nil
    end

    if kind == "collect" then
        return (collect(a1, v4, v5, a4)), nil
    end

    if kind == "drag" then
        local slots = a3.slots or {}
        return (drag(a1, v4, slots, v6)), nil
    end

    if kind == "throw" then
        v3 = a1[v5]

        if not v4 and v3 and u5.droppable(v3.id) then
            local count
            v3.count = v3.count - (if not a3.all then 1 else v3.count)

            if v3.count <= 0 then
                a1[v5] = nil
            end

            return nil, {id = v3.id, count = count}
        end

        return v4, nil
    end

    if kind == "outside" then
        if v4 and u5.droppable(v4.id) then
            local count_2
            v4.count = v4.count - (if v6 ~= 0 then 1 else v4.count)

            return if not (0 < v4.count) then nil else v4, {id = v4.id, count = count_2}
        end

        return v4, nil
    end

    if kind ~= "close" then
        return v4, nil
    end

    if not v4 then
        return nil, nil
    end

    v3 = u5.add(a1, v4.id, v4.count)

    if v3 <= 0 then
        return nil, nil
    end

    if u5.droppable(v4.id) then
        return nil, {id = v4.id, count = v3}
    end

    local v9 = a1

    for i = u5.SIZE, 1, -1 do
        v1 = v9[i]

        if v1 and u5.droppable(v1.id) then
            v2 = {id = v4.id, count = v3}
            v9[i] = v2

            return nil, v1
        end
    end

    return {id = v4.id, count = v3}, nil
end

function u5.apply(a1, a2, a3, a4)
    -- Line: 549
    -- upvalues: applyOne (val), u5 (val)
    -- types: a1: table, a2: table?, a3: table, a4: number?
    if a4 and not (a4 <= 0) then
        local v1
        local v2 = u5.copy(a1)
        local v3, v4 = applyOne(a1, a2, a3, a4)
        local v5 = u5.SIZE + 1
        local v6 = u5.SIZE + a4
        local v7 = a1

        for i = v5, v6 do
            v1 = v7[i]

            if v1 and not u5.droppable(v1.id) then
                table.clear(v7)

                for j, k in v2 do
                    v7[j] = k
                end

                return if not v8 then nil else {id = v8.id, count = v8.count}, nil
            end
        end

        return v3, v4
    end

    return applyOne(a1, a2, a3, nil)
end

local function isButton(a1) -- Line: 568
    local v1 = true

    if a1 ~= 0 then
        v1 = a1 == 1
    end

    return v1
end

function u5.decode(a1, a2, a3, a4) -- Line: 575; upvalues: u5 (val); types: a4: number?
    local v1, v2, v3, v4, v5
    local u180 = u5.SIZE + (a4 or 0)

    local function isSlot(a1) -- Line: 577; upvalues: u180 (val)
        local v1 = false

        if type(a1) == "number" then
            v1 = false

            if a1 == math.floor(a1) then
                v1 = false

                if a1 >= 1 then
                    v1 = a1 <= u180
                end
            end
        end

        return v1
    end

    if a1 == "click" then
        v3 = false

        if type(a2) == "number" then
            v3 = false

            if a2 == math.floor(a2) then
                v3 = false

                if a2 >= 1 then
                    v3 = a2 <= u180
                end
            end
        end

        if v3 then
            v3 = true

            if a3 ~= 0 then
                v3 = a3 == 1
            end

            if v3 then
                return {kind = a1, slot = a2, button = a3}
            end
        end
    end

    if a1 ~= "shift" and a1 ~= "collect" then
        if a1 == "swap" then
            v3 = false

            if type(a2) == "number" then
                v3 = false

                if a2 == math.floor(a2) then
                    v3 = false

                    if a2 >= 1 then
                        v3 = a2 <= u180
                    end
                end
            end

            if v3
                and type(a3) == "number"
                and a3 == math.floor(a3)
                and a3 >= 1
                and a3 <= u5.HOTBAR then
                return {kind = a1, slot = a2, hotbar = a3}
            end
        end

        if a1 == "throw" then
            v3 = false

            if type(a2) == "number" then
                v3 = false

                if a2 == math.floor(a2) then
                    v3 = false

                    if a2 >= 1 then
                        v3 = a2 <= u180
                    end
                end
            end

            if v3 and type(a3) == "boolean" then
                return {kind = a1, slot = a2, all = a3}
            end
        end

        if a1 == "outside" then
            v3 = true

            if a2 ~= 0 then
                v3 = a2 == 1
            end

            if v3 then
                return {kind = a1, button = a2}
            end
        end

        if a1 == "close" then
            return {kind = a1}
        end

        if a1 == "drag" and type(a2) == "table" then
            v3 = true

            if a3 ~= 0 then
                v3 = a3 == 1
            end

            if v3 then
                v3 = {}
                v4 = {}
                v5 = nil
                v1 = nil

                for i, j in a2, v5, v1 do
                    if i == #v3 + 1 then
                        v2 = false

                        if type(j) == "number" then
                            v2 = false

                            if j == math.floor(j) then
                                v2 = false

                                if j >= 1 then
                                    v2 = j <= u180
                                end
                            end
                        end

                        if v2 and not v4[j] and not (u180 <= #v3) then
                            v4[j] = true
                            table.insert(v3, j)
                            continue
                        end
                    end

                    return nil
                end

                if #v3 > 0 then
                    return {kind = a1, slots = v3, button = a3}
                end

                return nil
            end
        end

        return nil
    end

    v3 = false

    if type(a2) == "number" then
        v3 = false

        if a2 == math.floor(a2) then
            v3 = false

            if a2 >= 1 then
                v3 = a2 <= u180
            end
        end
    end

    if v3 then
        return {kind = a1, slot = a2}
    end

    if a1 == "swap" then
        v3 = false

        if type(a2) == "number" then
            v3 = false

            if a2 == math.floor(a2) then
                v3 = false

                if a2 >= 1 then
                    v3 = a2 <= u180
                end
            end
        end

        if v3
            and type(a3) == "number"
            and a3 == math.floor(a3)
            and a3 >= 1
            and a3 <= u5.HOTBAR then
            return {kind = a1, slot = a2, hotbar = a3}
        end
    end

    if a1 == "throw" then
        v3 = false

        if type(a2) == "number" then
            v3 = false

            if a2 == math.floor(a2) then
                v3 = false

                if a2 >= 1 then
                    v3 = a2 <= u180
                end
            end
        end

        if v3 and type(a3) == "boolean" then
            return {kind = a1, slot = a2, all = a3}
        end
    end

    if a1 == "outside" then
        v3 = true

        if a2 ~= 0 then
            v3 = a2 == 1
        end

        if v3 then
            return {kind = a1, button = a2}
        end
    end

    if a1 == "close" then
        return {kind = a1}
    end

    if a1 == "drag" and type(a2) == "table" then
        v3 = true

        if a3 ~= 0 then
            v3 = a3 == 1
        end

        if v3 then
            v3 = {}
            v4 = {}
            v5 = nil
            v1 = nil

            for k, n in a2, v5, v1 do
                if k == #v3 + 1 then
                    v2 = false

                    if type(n) == "number" then
                        v2 = false

                        if n == math.floor(n) then
                            v2 = false

                            if n >= 1 then
                                v2 = n <= u180
                            end
                        end
                    end

                    if v2 and not v4[n] and not (u180 <= #v3) then
                        v4[n] = true
                        table.insert(v3, n)
                        continue
                    end
                end

                return nil
            end

            if #v3 > 0 then
                return {kind = a1, slots = v3, button = a3}
            end

            return nil
        end
    end

    return nil
end

function u5.join(a1, a2) -- Line: 616; upvalues: u5 (val); types: a1: table, a2: table?
    local v1
    local v2 = u5.copy(a1)

    for i, j in a2 or {} do
        v1 = u5.SIZE + i
        v2[v1] = {id = j.id, count = j.count}
    end

    return v2
end

function u5.split(a1, a2) -- Line: 625; upvalues: u5 (val); types: a1: table, a2: number
    local v1 = {}
    local v2 = {}

    for i, j in a1 do
        if i <= u5.SIZE then
            v1[i] = j
        elseif i <= u5.SIZE + a2 then
            v2[i - u5.SIZE] = j
        end
    end

    return v1, v2
end

function u5.serialize(a1) -- Line: 638; types: a1: table
    local v1
    local v2 = {}

    for i, j in a1 do
        v1 = tostring(i)
        v2[v1] = {id = j.id, count = j.count}
    end

    return v2
end

function u5.deserialize(a1) -- Line: 646; types: a1: table
    local v1
    local v2 = {}

    for i, j in a1 do
        v1 = tonumber(i)

        if v1 then
            v2[v1] = j
        end
    end

    return v2
end

return table.freeze(u5)