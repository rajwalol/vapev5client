-- Script path: game:GetService("ReplicatedStorage").Shared.SkyKits
-- Decompile time: 1.47 ms

local ModeRules = require(script.Parent.ModeRules)
local Modes = require(script.Parent.Modes)
local u10 = {}

function u10.eligible(a1) -- Line: 11; upvalues: Modes (val), ModeRules (val); types: a1: string?
    local v1 = if not a1 then nil else Modes.get(a1)
    local v2 = false

    if v1 ~= nil then
        v2 = Modes.counts(a1)
            and not v1.ranked and not v1.tournament and not ModeRules.of(v1).kit
    end

    return v2
end

function u10.timeLeft(a1, a2) -- Line: 16; types: a1: number?, a2: number
    return (math.max(0, (a1 or 0) - 3 - a2))
end

function u10.canOpen(a1, a2, a3, a4)
    -- Line: 20
    -- upvalues: u10 (val)
    -- types: a1: string?, a2: string?, a3: number?, a4: number
    local v1 = false

    if a2 == "filling" then
        v1 = false

        if 3 <= (u10.timeLeft(a3, a4)) then
            v1 = u10.eligible(a1)
        end
    end

    return v1
end

return table.freeze(u10)