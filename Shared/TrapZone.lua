-- Script path: game:GetService("ReplicatedStorage").Shared.TrapZone
-- Decompile time: 2.73 ms

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Config = require(ReplicatedStorage.Shared.Config)
local Grid = require(ReplicatedStorage.Shared.Grid)

return {
    bedMiddle = function(a1) -- Line: 19; upvalues: Grid (val); types: a1: table
        local v1 = Grid.toWorld(a1[1])
        local toWorld = Grid.toWorld
        local v2 = a1[2] or a1[1]

        return (v1 + toWorld(v2)) / 2
    end,
    inside = function(a1, a2) -- Line: 23; upvalues: Config (val); types: a1: vector, a2: vector
        local upgrades = Config.upgrades
        local v1 = a2.Y - a1.Y

        if not (v1 < -upgrades.trapBelow) and not (upgrades.trapAbove < v1) then
            local Magnitude = Vector3.new(a2.X - a1.X, 0, a2.Z - a1.Z).Magnitude

            if upgrades.trapRadius < Magnitude then
                return false, (1 / 0)
            end

            return true, Magnitude
        end

        return false, (1 / 0)
    end,
}