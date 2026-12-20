-- Script path: game:GetService("ReplicatedStorage").Shared.RewardsGate
-- Decompile time: 3.79 ms

local Config = require(script.Parent.Config)
local u5 = {}

function u5.allowed(a1) -- Line: 15; upvalues: Config (val)
    local v1 = false

    if type(a1) == "number" then
        v1 = Config.rewardsModal.minGames <= a1
    end

    return v1
end

u5.ATTRIBUTES = table.freeze({"Match", "Staging", "Queue", "Searching", "Joining", "Teleporting"})

function u5.inLobby(a1) -- Line: 37; types: a1: table
    local v1 = false

    if a1.matchServer ~= true then
        v1 = false

        if a1.match == nil then
            v1 = false

            if a1.staging == nil then
                v1 = false

                if a1.queue == nil then
                    v1 = false

                    if a1.searching ~= true then
                        v1 = false

                        if a1.joining ~= true then
                            v1 = a1.teleporting ~= true
                        end
                    end
                end
            end
        end
    end

    return v1
end

function u5.where(a1) -- Line: 48; types: a1: userdata
    return {
        matchServer = workspace:GetAttribute("MatchServer"),
        match = a1:GetAttribute("Match"),
        staging = a1:GetAttribute("Staging"),
        queue = a1:GetAttribute("Queue"),
        searching = a1:GetAttribute("Searching"),
        joining = a1:GetAttribute("Joining"),
        teleporting = a1:GetAttribute("Teleporting"),
    }
end

function u5.step(a1) -- Line: 70; upvalues: u5 (val), Config (val); types: a1: table
    if u5.allowed(a1.games) and a1.clear and not (a1.waiting <= 0) then
        if a1.known and Config.rewardsModal.delay <= a1.idle then
            return "ask"
        end

        return "idle"
    end

    return "reset"
end

return table.freeze(u5)