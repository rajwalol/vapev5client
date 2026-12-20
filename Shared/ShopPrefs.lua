-- Script path: game:GetService("ReplicatedStorage").Shared.ShopPrefs
-- Decompile time: 39.91 ms

local Inventory = require(script.Parent.Inventory)
local Items = require(script.Parent.Items)
local Shop = require(script.Parent.Shop)
local u15 = {QUICK_BUY_SLOTS = 18, HOTBAR_SLOTS = Inventory.HOTBAR}
local u18 = {}
local v1 = table.freeze({
    id = "none",
    label = "None",
    short = "None",
    icon = "",
    color = Color3.fromRGB(130, 134, 140),
})
local v2 = table.freeze({
    id = "melee",
    label = "Melee",
    short = "Melee",
    icon = "icon_sword_iron",
    color = Color3.fromRGB(235, 92, 92),
})
local v3 = table.freeze({
    id = "blocks",
    label = "Blocks",
    short = "Blocks",
    icon = "block_wool",
    color = Color3.fromRGB(245, 200, 74),
})
local v4 = table.freeze({
    id = "tools",
    label = "Tools",
    short = "Tools",
    icon = "icon_pickaxe_iron",
    color = Color3.fromRGB(96, 198, 255),
})
local v5 = table.freeze({
    id = "ranged",
    label = "Ranged",
    short = "Ranged",
    icon = "icon_bow",
    color = Color3.fromRGB(244, 152, 72),
})
local v6 = table.freeze({
    id = "utility",
    label = "Utility",
    short = "Utility",
    icon = "icon_tnt",
    color = Color3.fromRGB(122, 224, 114),
})
local freeze_7 = table.freeze
local v7 = {
    id = "potions",
    label = "Potions",
    short = "Potions",
    icon = "icon_potion_speed",
    color = Color3.fromRGB(192, 128, 255),
}
u18[1] = v1
u18[2] = v2
u18[3] = v3
u18[4] = v4
u18[5] = v5
u18[6] = v6
u18[7] = freeze_7(v7)
u15.HOTBAR_CATEGORIES = table.freeze(u18)
local u78 = {}

for i, j in u18 do
    u78[j.id] = j
end

local u109 = table.freeze({
    "wool",
    "clay",
    "endstone",
    "planks",
    "sword_stone",
    "sword_iron",
    "armor_chain",
    "armor_iron",
    "pickaxe",
    "axe",
    "shears",
    "golden_apple",
    "fireball",
    "tnt",
    "ender_pearl",
    "potion_invisibility",
    "potion_jump",
    "potion_speed",
})
u15.DEFAULT_QUICK_BUY = u109
local u122 = table.freeze({"none", "none", "none", "none", "none", "none", "none", "none", "none"})
u15.DEFAULT_HOTBAR = u122
local u134 = table.freeze({"melee", "blocks", "tools", "tools", "utility", "utility", "ranged", "potions", "blocks"})
u15.PRESET_HOTBAR = u134
u15.DEFAULTS = table.freeze({quickBuy = u109, hotbar = u122})

function u15.categoryInfo(a1) -- Line: 148; upvalues: u78 (val), u18 (val); types: a1: string
    return u78[a1] or u18[1]
end

function u15.categoryOf(a1) -- Line: 154; upvalues: Items (val); types: a1: string
    local v1 = Items.get(a1)

    if not v1 then
        return nil
    end

    local kind = v1.kind

    if kind == "resource" then
        return nil
    end

    if kind ~= "sword" and kind ~= "stick" then
        if v1.utility == "popup_tower" then
            return "utility"
        end

        if kind == "block" then
            return "blocks"
        end

        if kind ~= "pickaxe" and kind ~= "axe" and kind ~= "shears" then
            if kind ~= "bow" and kind ~= "arrow" then
                if kind == "potion" then
                    return "potions"
                end

                return "utility"
            end

            return "ranged"
        end

        return "tools"
    end

    return "melee"
end

function u15.hasHotbarPrefs(a1) -- Line: 178; upvalues: u15 (val), u78 (val); types: a1: table?
    local v1

    if not a1 then
        return false
    end

    for i = 1, u15.HOTBAR_SLOTS do
        v1 = a1[i]

        if v1 and v1 ~= "none" and u78[v1] ~= nil then
            return true
        end
    end

    return false
end

function u15.isValidSlot(a1) -- Line: 191; upvalues: u15 (val)
    local v1 = false

    if type(a1) == "number" then
        v1 = false

        if a1 == math.floor(a1) then
            v1 = false

            if a1 >= 1 then
                v1 = a1 <= u15.HOTBAR_SLOTS
            end
        end
    end

    return v1
end

function u15.sanitize(a1) -- Line: 196; upvalues: u15 (val), Shop (val), u109 (val), u78 (val), u122 (val)
    local v1 = if type(a1) ~= "table" then {} else a1
    local v2 = table.create(u15.QUICK_BUY_SLOTS)
    local quickBuy = v1.quickBuy

    if type(quickBuy) ~= "table" then
        local QUICK_BUY_SLOTS_3 = u15.QUICK_BUY_SLOTS

        for i = 1, QUICK_BUY_SLOTS_3 do
            v2[i] = u109[i] or ""
        end
    else
        local v3
        local v4 = {}
        local QUICK_BUY_SLOTS_2 = u15.QUICK_BUY_SLOTS

        for j = 1, QUICK_BUY_SLOTS_2 do
            v3 = quickBuy[j]

            if type(v3) ~= "string" or v3 == "" or Shop.offer(v3) == nil or v4[v3] then
                v2[j] = ""
            else
                v2[j] = v3
                v4[v3] = true
            end
        end
    end

    local v5 = table.create(u15.HOTBAR_SLOTS)
    local hotbar = v1.hotbar

    if type(hotbar) ~= "table" then
        local HOTBAR_SLOTS_3 = u15.HOTBAR_SLOTS

        for k = 1, HOTBAR_SLOTS_3 do
            v5[k] = u122[k]
        end
    else
        local HOTBAR_SLOTS_2 = u15.HOTBAR_SLOTS

        for n = 1, HOTBAR_SLOTS_2 do
            v1 = hotbar[n]

            if type(v1) ~= "string" or u78[v1] == nil then
                v5[n] = "none"
            else
                v5[n] = v1
            end
        end
    end

    return {quickBuy = v2, hotbar = v5}
end

function u15.setQuickBuy(a1, a2, a3)
    -- Line: 243
    -- upvalues: u15 (val), Shop (val)
    -- types: a1: table, a2: number, a3: string
    local v1 = u15.sanitize(a1)

    if not (a2 < 1) and not (u15.QUICK_BUY_SLOTS < a2) and a2 == math.floor(a2) then
        local v2, v3

        if a3 ~= "" and not Shop.offer(a3) then
            return v1
        end

        if a3 == "" then
            v3, v2 = a3, a2
        else
            local QUICK_BUY_SLOTS = u15.QUICK_BUY_SLOTS
            v2, v3 = a2, a3

            for i = 1, QUICK_BUY_SLOTS do
                if i ~= v2 and v1.quickBuy[i] == v3 then
                    v1.quickBuy[i] = v1.quickBuy[v2]
                    break
                end
            end
        end

        v1.quickBuy[v2] = v3

        return v1
    end

    return v1
end

function u15.swapQuickBuy(a1, a2, a3) -- Line: 264; upvalues: u15 (val); types: a1: table, a2: number, a3: number
    local v1 = u15.sanitize(a1)

    if not (a2 < 1)
        and not (u15.QUICK_BUY_SLOTS < a2)
        and not (a3 < 1)
        and not (u15.QUICK_BUY_SLOTS < a3)
        and a2 ~= a3
        and a2 == math.floor(a2)
        and a3 == math.floor(a3) then
        local quickBuy_2 = v1.quickBuy
        local quickBuy_3 = v1.quickBuy
        local v2 = v1.quickBuy[a3]
        local v3 = v1.quickBuy[a2]
        quickBuy_2[a2] = v2
        quickBuy_3[a3] = v3

        return v1
    end

    return v1
end

function u15.resetQuickBuy(a1) -- Line: 281; upvalues: u15 (val), u109 (val); types: a1: table
    local v1 = u15.sanitize(a1)
    local QUICK_BUY_SLOTS = u15.QUICK_BUY_SLOTS

    for i = 1, QUICK_BUY_SLOTS do
        v1.quickBuy[i] = u109[i] or ""
    end

    return v1
end

function u15.setHotbar(a1, a2, a3)
    -- Line: 289
    -- upvalues: u15 (val), u78 (val)
    -- types: a1: table, a2: number, a3: string
    local v1 = u15.sanitize(a1)

    if u15.isValidSlot(a2) and u78[a3] then
        v1.hotbar[a2] = a3
        return v1
    end

    return v1
end

function u15.applyPreset(a1) -- Line: 298; upvalues: u15 (val), u134 (val); types: a1: table
    local v1 = u15.sanitize(a1)
    local HOTBAR_SLOTS = u15.HOTBAR_SLOTS

    for i = 1, HOTBAR_SLOTS do
        v1.hotbar[i] = u134[i]
    end

    return v1
end

function u15.resetHotbar(a1) -- Line: 306; upvalues: u15 (val), u122 (val); types: a1: table
    local v1 = u15.sanitize(a1)
    local HOTBAR_SLOTS = u15.HOTBAR_SLOTS

    for i = 1, HOTBAR_SLOTS do
        v1.hotbar[i] = u122[i]
    end

    return v1
end

local function findRelocateSlot(a1, a2, a3) -- Line: 318; upvalues: Inventory (val); types: a2: table?, a3: number?
    local v1 = Inventory.HOTBAR + 1
    local SIZE = Inventory.SIZE

    for i = v1, SIZE do
        if i ~= a3 and not a1[i] then
            return i
        end
    end

    local HOTBAR_2 = Inventory.HOTBAR

    for j = 1, HOTBAR_2 do
        if j ~= a3 and not a1[j] then
            if a2 and a2[j] ~= "none" and a2[j] ~= nil then
                continue
            end

            return j
        end
    end

    local HOTBAR_3 = Inventory.HOTBAR

    for k = 1, HOTBAR_3 do
        if k ~= a3 and not a1[k] then
            return k
        end
    end

    return nil
end

local function addFallback(a1, a2, a3, a4)
    -- Line: 339
    -- upvalues: u15 (val), Inventory (val)
    -- types: a2: string, a3: number, a4: table?
    local v1, v2

    if not u15.hasHotbarPrefs(a4) then
        return Inventory.add(a1, a2, a3)
    end

    local v3 = Inventory.stackOf(a2)
    local v4 = a3
    local SIZE = Inventory.SIZE

    for i = 1, SIZE do
        if v4 <= 0 then
            break
        end

        v2 = a1[i]

        if v2 and v2.id == a2 and v2.count < v3 then
            v1 = math.min(v3 - v2.count, v4)
            v2.count = v2.count + v1
            v4 = v4 - v1
        end
    end

    local HOTBAR = Inventory.HOTBAR

    for j = 1, HOTBAR do
        if v4 <= 0 then
            break
        end

        if not a1[j] then
            if not a4 or a4[j] == "none" or a4[j] == nil then
                v2 = math.min(v3, v4)
                a1[j] = {id = a2, count = v2}
                v4 = v4 - v2
            end
        end
    end

    local v5 = Inventory.HOTBAR + 1
    local SIZE_2 = Inventory.SIZE

    for k = v5, SIZE_2 do
        if v4 <= 0 then
            break
        end

        if not a1[k] then
            v2 = math.min(v3, v4)
            a1[k] = {id = a2, count = v2}
            v4 = v4 - v2
        end
    end

    local HOTBAR_3 = Inventory.HOTBAR

    for n = 1, HOTBAR_3 do
        if v4 <= 0 then
            break
        end

        if not a1[n] then
            v2 = math.min(v3, v4)
            a1[n] = {id = a2, count = v2}
            v4 = v4 - v2
        end
    end

    return v4
end

function u15.add(a1, a2, a3, a4, a5)
    -- Line: 395
    -- upvalues: Inventory (val), u15 (val), findRelocateSlot (val), addFallback (val)
    -- types: a2: string, a3: number, a4: table?, a5: number?
    local v1

    if a3 <= 0 then
        return 0
    end

    local v2 = Inventory.stackOf(a2)
    local v3 = a3

    if u15.isValidSlot(a5) then
        local v4
        v1 = a1[a5]

        if not v1 then
            v4 = math.min(v2, v3)
            a1[a5] = {id = a2, count = v4}
            v3 = v3 - v4
        elseif v1.id ~= a2 or not (v1.count < v2) then
            v4 = findRelocateSlot(a1, a4, a5)

            if v4 then
                a1[v4] = v1
                local v5 = math.min(v2, v3)
                a1[a5] = {id = a2, count = v5}
                v3 = v3 - v5
            end
        else
            v4 = math.min(v2 - v1.count, v3)
            v1.count = v1.count + v4
            v3 = v3 - v4
        end

        if v3 <= 0 then
            return 0
        end

        return addFallback(a1, a2, v3, a4)
    end

    v1 = u15.categoryOf(a2)

    if v1 and a4 and u15.hasHotbarPrefs(a4) then
        local v6, v7, v8
        local HOTBAR = Inventory.HOTBAR

        for i = 1, HOTBAR do
            if v3 <= 0 then
                break
            end

            if a4[i] == v1 then
                v6 = a1[i]

                if v6 and v6.id == a2 and v6.count < v2 then
                    v7 = math.min(v2 - v6.count, v3)
                    v6.count = v6.count + v7
                    v3 = v3 - v7
                end
            end
        end

        local HOTBAR_2 = Inventory.HOTBAR

        for j = 1, HOTBAR_2 do
            if v3 <= 0 then
                break
            end

            if a4[j] == v1 then
                v6 = a1[j]

                if not v6 then
                    v7 = math.min(v2, v3)
                    a1[j] = {id = a2, count = v7}
                    v3 = v3 - v7
                elseif u15.categoryOf(v6.id) ~= v1 then
                    v7 = findRelocateSlot(a1, a4, j)

                    if v7 then
                        a1[v7] = v6
                        v8 = math.min(v2, v3)
                        a1[j] = {id = a2, count = v8}
                        v3 = v3 - v8
                    end
                end
            end
        end

        if v3 <= 0 then
            return 0
        end
    end

    return addFallback(a1, a2, v3, a4)
end

function u15.placeUnique(a1, a2, a3, a4, a5)
    -- Line: 486
    -- upvalues: u15 (val), findRelocateSlot (val), Inventory (val), addFallback (val)
    -- types: a2: string, a3: number?, a4: table?, a5: number?
    local v1, v2, v3, v4, v5

    if a3 then
        a1[a3] = nil
    end

    if u15.isValidSlot(a5) then
        v5 = a1[a5]

        if not v5 then
            a1[a5] = {count = 1, id = a2}
            return a5
        end

        local v6 = if not a3 then
            findRelocateSlot(a1, a4, a5)
        else
            if a1[a3] then findRelocateSlot(a1, a4, a5) else a3

        if v6 then
            a1[v6] = v5
            a1[a5] = {count = 1, id = a2}

            return a5
        end
    end

    v5 = u15.categoryOf(a2)

    if not v5 or not a4 or not u15.hasHotbarPrefs(a4) then
        v3, v1, v2 = a3, a1, a2
    else
        local v7, v8

        if a3 and a3 <= Inventory.HOTBAR and a4[a3] == v5 and not a1[a3] then
            a1[a3] = {count = 1, id = a2}
            return a3
        end

        local HOTBAR = Inventory.HOTBAR
        v4, v1, v2, v3 = a4, a1, a2, a3

        for i = 1, HOTBAR do
            if v4[i] == v5 then
                v8 = v1[i]

                if not v8 then
                    v1[i] = {count = 1, id = v2}
                    return i
                end

                if u15.categoryOf(v8.id) ~= v5 then
                    v7 = if not v3 then
                        findRelocateSlot(v1, v4, i)
                    else
                        if v1[v3] then findRelocateSlot(v1, v4, i) else v3

                    if v7 then
                        v1[v7] = v8
                        v1[i] = {count = 1, id = v2}

                        return i
                    end
                end
            end
        end
    end

    if v3 and not v1[v3] then
        v1[v3] = {count = 1, id = v2}
        return v3
    end

    if addFallback(v1, v2, 1, v4) == 0 then
        return Inventory.find(v1, v2)
    end

    return nil
end

return table.freeze(u15)