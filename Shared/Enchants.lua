-- Script path: game:GetService("ReplicatedStorage").Shared.Enchants
-- Decompile time: 5.64 ms

local Items = require(script.Parent.Items)
local u5 = {}
local u6 = {"I", "II", "III", "IV", "V"}

local function upgrade(a1, a2) -- Line: 18; types: a1: userdata?, a2: string
    local Attribute = if not a1 then nil else a1:GetAttribute(a2)

    if type(Attribute) == "number" then
        return Attribute
    end

    return 0
end

function u5.forItem(a1, a2) -- Line: 23; upvalues: Items (val); types: a1: string, a2: userdata?
    local v1 = Items.get(a1)
    local v2 = {}

    if not v1 then
        return v2
    end

    local Attribute = if not a2 then nil else a2:GetAttribute("sharpness")
    local v3 = if type(Attribute) ~= "number" then 0 else Attribute

    if v3 > 0 then
        if v1.kind == "sword" or v1.kind == "axe" then
            table.insert(
                v2,
                {id = "sharpness", name = "Sharpness", level = v3}
            )
        end
    end

    if v1.knockback and 0 < v1.knockback then
        table.insert(
            v2,
            {id = "knockback", name = "Knockback", level = v1.knockback}
        )
    end

    if v1.power and 0 < v1.power then
        table.insert(
            v2,
            {id = "power", name = "Power", level = v1.power}
        )
    end

    if v1.punch and 0 < v1.punch then
        table.insert(
            v2,
            {id = "punch", name = "Punch", level = v1.punch}
        )
    end

    return v2
end

function u5.forArmor(a1) -- Line: 46; types: a1: userdata?
    local Attribute = if not a1 then nil else a1:GetAttribute("protection")
    local v1 = if type(Attribute) ~= "number" then 0 else Attribute

    if v1 > 0 then
        return {{id = "protection", name = "Protection", level = v1}}
    end

    return {}
end

function u5.has(a1, a2) -- Line: 54; upvalues: u5 (val); types: a1: string, a2: userdata?
    return #u5.forItem(a1, a2) > 0
end

function u5.label(a1) -- Line: 58; upvalues: u6 (val); types: a1: table
    local name = a1.name
    local v1 = u6[a1.level] or tostring(a1.level)

    return (("%* %*"):format(name, v1))
end

return table.freeze(u5)