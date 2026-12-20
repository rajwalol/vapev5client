-- Script path: game:GetService("ReplicatedStorage").Shared.KitWheel
-- Decompile time: 8.14 ms

local KitRotation = require(script.Parent.KitRotation)
require(script.Parent.Progress)

local u10 = {TAG = "KitWheelPrompt"}
u10.SLICES = table.freeze({
    {id = "kit_archer", color = Color3.fromHex("1AB597")},
    {id = "kit_pyro", color = Color3.fromHex("F45335")},
    {id = "kit_frostblade", color = Color3.fromHex("10ADEF")},
    {id = "kit_volt", color = Color3.fromHex("F3A52A")},
    {id = "kit_reaper", color = Color3.fromHex("9151EA")},
    {id = "kit_medic", color = Color3.fromHex("E74782")},
    {id = "kit_miner", color = Color3.fromHex("3573DA")},
    {id = "kit_barbarian", color = Color3.fromHex("E78624")},
})
u10.STEP = 360 / #u10.SLICES

local function slices(a1, a2, a3, a4)
    -- Line: 23
    -- upvalues: u10 (val), KitRotation (val)
    -- types: a1: table, a2: table?, a3: table, a4: string?
    local id
    local v1 = {}
    local SLICES = u10.SLICES
    local v2 = nil
    local v3 = nil
    local v4, v5, v6, v7 = a4, a1, a3, a2

    for i, j in SLICES, v2, v3 do
        id = j.id

        if id == v4
            or not v5[id]
                and not table.find(v6, id) and KitRotation.rentalLeft(id, v7) == 0 then
            table.insert(v1, id)
        end
    end

    return v1
end

function u10.eligible(a1, a2, a3) -- Line: 41; upvalues: slices (val); types: a1: table, a2: table?, a3: table
    return (slices(a1, a2, a3, nil))
end

function u10.prize(a1, a2) -- Line: 45; types: a2: number
    local kitWheel = a1 and a1.kitWheel

    if kitWheel and kitWheel.day == a2 then
        return kitWheel.prize
    end

    return ""
end

function u10.display(a1, a2) -- Line: 52; upvalues: KitRotation (val), slices (val), u10 (val); types: a2: number
    local kits
    local kitRotation = a1.kitRotation

    if not kitRotation then
        kits = KitRotation.weeklyKits((a2 - 4) // 7)
    else
        local resets = kitRotation.resets
        kits = if not (a2 * 86400 < resets) then
            KitRotation.weeklyKits((a2 - 4) // 7)
        else
            kitRotation.kits
    end

    return (slices(a1.owned, a1.kitRentals, kits, u10.prize(a1, a2)))
end

function u10.angle(a1) -- Line: 60; upvalues: u10 (val); types: a1: string
    for i, j in u10.SLICES do
        if j.id == a1 then
            return -(i - 1) * u10.STEP % 360
        end
    end

    return 0
end

function u10.spin(a1, a2, a3, a4)
    -- Line: 78
    -- upvalues: u10 (val)
    -- types: a1: table, a2: number, a3: table, a4: userdata
    if a2 <= a1.KitWheelDay then
        return nil
    end

    local v1 = u10.eligible(a1.Owned, a1.KitRentals, a3)

    if #v1 == 0 then
        return nil
    end

    local v2 = v1[a4:NextInteger(1, #v1)]
    a1.KitWheelDay = a2
    a1.KitWheelPrize = v2
    a1.KitRentals[v2] = 1

    return v2
end

return table.freeze(u10)