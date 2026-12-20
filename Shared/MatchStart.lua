-- Script path: game:GetService("ReplicatedStorage").Shared.MatchStart
-- Decompile time: 4.69 ms

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Config = require(ReplicatedStorage.Shared.Config)
local u9 = {GO_TIME = 0.8}

function u9.starting(a1, a2) -- Line: 20; types: a2: number
    local v1 = false

    if type(a1) == "number" then
        v1 = a2 < a1
    end

    return v1
end

function u9.shown(a1, a2) -- Line: 24; upvalues: Config (val), u9 (val); types: a2: number
    if type(a1) ~= "number" then
        return nil
    end

    local v1 = a1 - a2

    if not (v1 > 0) then
        if -u9.GO_TIME < v1 then
            return "GO!"
        end

        return nil
    end

    local v2 = math.ceil(v1)

    if v2 <= math.max(1, Config.match.startCountdown) then
        return (tostring(v2))
    end

    return nil
end

return u9