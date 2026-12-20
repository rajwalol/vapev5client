-- Script path: game:GetService("ReplicatedStorage").Shared.TouchAssist
-- Decompile time: 2.41 ms

local u0 = {
    KEY = "touch_assist",
    AUTO_SWORD_RANGE = 9,
    PLACE_GRACE_SEC = 0.45,
    AUTO_SWORD_COOLDOWN = 1.5,
    BRIDGE_REPEAT_SCALE = 0.85,
}
local u6 = {
    block = true,
    pickaxe = true,
    axe = true,
    shears = true,
    resource = true,
    arrow = true,
}

function u0.shouldExpose(a1, a2) -- Line: 27; types: a1: boolean, a2: boolean
    local v1 = false

    if a1 == true then
        v1 = a2 == true
    end

    return v1
end

function u0.shouldAssist(a1, a2, a3) -- Line: 32; types: a1: string?, a2: boolean, a3: boolean
    local v1 = false

    if a1 == "test" then
        v1 = false

        if a2 == true then
            v1 = a3 == true
        end
    end

    return v1
end

function u0.shouldAutoEquipSword(a1, a2, a3, a4)
    -- Line: 37
    -- upvalues: u6 (val), u0 (val)
    -- types: a1: string?, a2: number?, a3: number, a4: number
    if a1 ~= nil and not u6[a1] then
        return false
    end

    if a2 ~= nil and not (a2 < 0) and not (u0.AUTO_SWORD_RANGE < a2) then
        if a3 < u0.PLACE_GRACE_SEC or a4 < u0.AUTO_SWORD_COOLDOWN then
            return false
        end

        return true
    end

    return false
end

return table.freeze(u0)