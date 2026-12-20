-- Script path: game:GetService("ReplicatedStorage").Shared.DeathRequeue
-- Decompile time: 1.66 ms

local u0 = {KEY = "r1_death_requeue"}

function u0.shouldExpose(a1, a2, a3) -- Line: 13; types: a1: boolean, a2: boolean, a3: boolean
    local v1 = false

    if a1 == true then
        v1 = not a2 and not a3
    end

    return v1
end

function u0.shouldShow(a1, a2, a3, a4)
    -- Line: 19
    -- upvalues: u0 (val)
    -- types: a1: string?, a2: boolean, a3: boolean, a4: boolean
    local v1 = false

    if a1 == "test" then
        v1 = u0.shouldExpose(a2, a3, a4)
    end

    return v1
end

return u0