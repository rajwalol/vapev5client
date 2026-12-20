-- Script path: game:GetService("ReplicatedStorage").Shared.JoinPresence
-- Decompile time: 2.74 ms

local Players = game:GetService("Players")
local u5 = {}

local function connected(a1) -- Line: 8; types: a1: userdata
    return a1.Presence == Enum.PlayerPresence.Connected
end

function u5.ready(a1) -- Line: 12; upvalues: connected (val); types: a1: userdata
    local success, err = pcall(connected, a1)
    return not success or err
end

function u5.waitFor(a1) -- Line: 20; upvalues: Players (val), u5 (val); types: a1: userdata
    while a1.Parent == Players do
        if u5.ready(a1) then
            break
        end

        task.wait(0.1)
    end

    return a1.Parent == Players
end

return u5