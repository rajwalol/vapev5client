-- Script path: game:GetService("ReplicatedStorage").Shared.VictoryFlow
-- Decompile time: 3.19 ms

local AutoNext = require(script.Parent.AutoNext)
local Modes = require(script.Parent.Modes)
local u10 = {}

function u10.casual(a1) -- Line: 6; upvalues: Modes (val); types: a1: string
    return Modes.counts(a1)
        and not Modes.isRanked(a1)
            and not Modes.isBridge(a1) and not Modes.isTournament(a1)
end

function u10.eligible(a1) -- Line: 10; upvalues: u10 (val)
    local v1 = false

    if a1 ~= nil then
        v1 = false

        if a1.won == true then
            v1 = false

            if a1.counted ~= false then
                v1 = false

                if a1.journeyStep ~= nil then
                    v1 = not a1.ranked and u10.casual(a1.mode)
                end
            end
        end
    end

    return v1
end

function u10.arm(a1, a2) -- Line: 21; types: a1: string, a2: string?
    if a2 == "control" then
        return "spotlight"
    end

    if a2 ~= "goal" and a2 ~= "illustrated" then
        return a1
    end

    return a2
end

function u10.compact(a1) -- Line: 30; types: a1: string?
    local v1 = true

    if a1 ~= "spotlight" then
        v1 = true

        if a1 ~= "goal" then
            v1 = a1 == "illustrated"
        end
    end

    return v1
end

function u10.celebrationSeconds(a1, a2, a3) -- Line: 35; upvalues: AutoNext (val); types: a2: boolean, a3: number?
    if a2 and a1 and a1.won and a1.victoryMaps and a3 then
        return (math.clamp(a3 - AutoNext.LONG_SECONDS - 0.75, 0, 3))
    end

    return 0
end

function u10.elapsed(a1, a2, a3, a4) -- Line: 45; types: a2: string, a3: string, a4: number
    if type(a1) == "table"
        and type(a1.at) == "number"
        and type(a1.id) == "string"
        and type(a1.job) == "string" then
        if a1.job == a2 and a1.id == a3 then
            return nil
        end

        local v1 = a4 - a1.at

        if v1 >= 0 and v1 <= 120 then
            return v1
        end

        return nil
    end

    return nil
end

return u10