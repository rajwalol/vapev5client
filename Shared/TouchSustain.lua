-- Script path: game:GetService("ReplicatedStorage").Shared.TouchSustain
-- Decompile time: 7.95 ms

local Inventory = require(script.Parent.Inventory)
local Items = require(script.Parent.Items)
local Shop = require(script.Parent.Shop)
local TouchWool = require(script.Parent.TouchWool)
local u20 = {KEY = "t3_touch_sustain"}
u20.ARMS = table.freeze({"control", "wool_32", "auto_restock"})
u20.WOOL_32 = 32
local sword_stone = Shop.offer("sword_stone")
u20.SWORD_OFFER = sword_stone.id
u20.SWORD_ITEM = sword_stone.item
u20.SWORD_COST = sword_stone.cost
u20.SWORD_CURRENCY = sword_stone.currency
u20.SWORD_TIER = Items.get(sword_stone.item).tier or 2

function u20.spawnGrant(a1, a2, a3) -- Line: 30; upvalues: TouchWool (val), u20 (val); types: a1: string?
    if TouchWool.woolHeld(a2, a3) ~= 0 then
        return 0
    end

    if a1 == "wool_32" then
        return u20.WOOL_32
    end

    return TouchWool.WOOL
end

function u20.canAutoRestockWool(a1, a2, a3) -- Line: 41; upvalues: TouchWool (val); types: a1: string?
    local v1 = false

    if a1 == "auto_restock" then
        v1 = TouchWool.canBuy(a2, a3)
    end

    return v1
end

function u20.hasStoneOrBetterSword(a1, a2) -- Line: 46; upvalues: Items (val), u20 (val), Inventory (val)
    local v1, v2

    if a2 then
        local v3 = Items.get(a2.id)

        if v3 and v3.kind == "sword" and u20.SWORD_TIER <= (v3.tier or 0) then
            return true
        end
    end

    for i = 1, Inventory.SIZE do
        v1 = a1[i]

        if v1 then
            v2 = Items.get(v1.id)

            if v2 and v2.kind == "sword" and u20.SWORD_TIER <= (v2.tier or 0) then
                return true
            end
        end
    end

    return false
end

function u20.replaceableSwordSlot(a1) -- Line: 66; upvalues: Inventory (val), Items (val), u20 (val)
    local v1, v2
    local v3 = nil
    local v4 = (1 / 0)

    for i = 1, Inventory.SIZE do
        v1 = a1[i]
        v2 = v1 and Items.get(v1.id)

        if v2
            and v2.kind == "sword"
            and (v2.tier or 0) < u20.SWORD_TIER
            and (v2.tier or 0) < v4 then
            v3 = i
            v4 = v2.tier or 0
        end
    end

    return v3
end

function u20.canAutoUpgradeSword(a1, a2, a3) -- Line: 85; upvalues: u20 (val), Inventory (val); types: a1: string?
    if a1 ~= "auto_restock" or u20.hasStoneOrBetterSword(a2, a3) then
        return false
    end

    if (Inventory.count(a2, u20.SWORD_CURRENCY)) < u20.SWORD_COST then
        return false
    end

    if u20.replaceableSwordSlot(a2) ~= nil then
        return true
    end

    local v1 = Inventory.copy(a2)
    Inventory.remove(v1, u20.SWORD_CURRENCY, u20.SWORD_COST)

    return Inventory.fits(v1, u20.SWORD_ITEM, 1)
end

return table.freeze(u20)