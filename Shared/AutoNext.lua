-- Script path: game:GetService("ReplicatedStorage").Shared.AutoNext
-- Decompile time: 4.46 ms

local u0 = {KEY = "n1_auto_next", ARM = "test", TIMING_KEY = "requeue_7p5s", LONG_SECONDS = 7.5}

function u0.duration(a1, a2) -- Line: 25; upvalues: u0 (val); types: a1: string?, a2: number
    if a1 == "test" then
        return u0.LONG_SECONDS
    end

    return a2
end

u0.CHOICE = "auto_next"

function u0.deathMoment(a1, a2, a3) -- Line: 33; types: a1: boolean, a2: boolean, a3: boolean
    local v1 = false

    if a1 == true then
        v1 = not a2 and not a3
    end

    return v1
end

function u0.shouldExpose(a1, a2) -- Line: 39; types: a1: boolean, a2: boolean
    local v1 = false

    if a1 == true then
        v1 = a2 == true
    end

    return v1
end

function u0.runs(a1, a2, a3, a4, a5)
    -- Line: 45
    -- upvalues: u0 (val)
    -- types: a1: string?, a2: boolean, a3: boolean, a4: boolean, a5: boolean
    local v1 = false

    if a1 == u0.ARM then
        v1 = u0.shouldExpose(a2, a3) and not a4 and not a5
    end

    return v1
end

function u0.secondsLeft(a1, a2) -- Line: 50; types: a1: number, a2: number
    return (math.max(0, (math.ceil(a1 - a2))))
end

function u0.cancels(a1) -- Line: 55
    local v1 = true

    if a1 ~= Enum.KeyCode.Escape then
        v1 = a1 == Enum.KeyCode.ButtonB
    end

    return v1
end

return u0