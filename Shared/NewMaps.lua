-- Script path: game:GetService("ReplicatedStorage").Shared.NewMaps
-- Decompile time: 4.99 ms

local u0 = {KEY = "new_maps", FLAG = "ab-new-maps", TEST_ARM = "test"}
local v1 = {"arcade", "casita", "crypt", "pernicious", "speedway", "terraced", "tuzi", "vigilante", "zarzul"}
local u14 = {}

for i, j in v1 do
    u14[j] = true
end

u0.IDS = table.freeze(v1)
u0.SET = table.freeze(u14)

function u0.isNew(a1) -- Line: 42; upvalues: u14 (val)
    local v1 = false

    if type(a1) == "string" then
        v1 = u14[a1] == true
    end

    return v1
end

function u0.poolOf(a1) -- Line: 47; upvalues: u0 (val)
    if u0.isNew(a1) then
        return "new"
    end

    return "old"
end

function u0.isEligibleMode(a1) -- Line: 52
    local v1 = true

    if a1 ~= "solo" then
        v1 = a1 == "doubles"
    end

    return v1
end

function u0.shouldExpose(a1, a2) -- Line: 58; upvalues: u0 (val)
    return u0.isEligibleMode(a1) and a2 == nil
end

function u0.useNewPool(a1, a2) -- Line: 64; upvalues: u0 (val); types: a1: table, a2: string?
    local v1 = 0
    local v2 = 0

    for i, j in a1 do
        if j ~= u0.TEST_ARM then
            v2 = v2 + 1
        else
            v1 = v1 + 1
        end
    end

    if v1 ~= v2 then
        return v2 < v1
    end

    return a2 == u0.TEST_ARM
end

function u0.filterMaps(a1, a2, a3) -- Line: 82; upvalues: u0 (val); types: a1: table, a2: function, a3: boolean
    local v1 = {}

    for i, j in a1 do
        if u0.isNew(a2(j)) == a3 then
            table.insert(v1, j)
        end
    end

    if #v1 > 0 then
        return v1
    end

    return a1
end

return table.freeze(u0)