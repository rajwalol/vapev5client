-- Script path: game:GetService("ReplicatedStorage").Shared.RankedRelease
-- Decompile time: 4.36 ms

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local Config = require(script.Parent.Config)
local u15 = {AT_ATTRIBUTE = "RankedReleaseAt", LIVE_ATTRIBUTE = "RankedLive"}

function u15.configured() -- Line: 22; upvalues: Config (val)
    local rankedRelease = Config.rankedRelease

    if 0 < rankedRelease.at then
        return rankedRelease.at
    end

    return Config.updateEvent.fallbackStart
end

function u15.at() -- Line: 31; upvalues: ReplicatedStorage (val), u15 (val)
    local Attribute = ReplicatedStorage:GetAttribute(u15.AT_ATTRIBUTE)

    if type(Attribute) == "number" and Attribute > 0 then
        return Attribute
    end

    return (u15.configured())
end

function u15.live(a1)
    -- Line: 37
    -- upvalues: Config (val), RunService (val), ReplicatedStorage (val), u15 (val)
    -- types: a1: number?
    if not Config.rankedRelease.enabled then
        return true
    end

    if RunService:IsStudio() and Config.rankedRelease.studioLive then
        return true
    end

    local Attribute = ReplicatedStorage:GetAttribute(u15.LIVE_ATTRIBUTE)

    if type(Attribute) == "boolean" then
        return Attribute
    end

    local v1 = a1 or os.time()

    return u15.at() <= v1
end

function u15.whenLive(a1) -- Line: 53; upvalues: u15 (val); types: a1: function
    if u15.live() then
        a1()
        return
    end

    task.spawn(function() -- Line: 58; upvalues: u15 (upval), a1 (val)
        while not u15.live() do
            task.wait(1)
        end

        a1()
    end)
end

return u15