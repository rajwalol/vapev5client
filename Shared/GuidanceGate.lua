-- Script path: game:GetService("ReplicatedStorage").Shared.GuidanceGate
-- Decompile time: 3.56 ms

local u0 = {FIRST_GAME_LIMIT = 1, MOBILE_HELP_GAMES = 3, MOBILE_SKILL_THRESHOLD = 0.35}

function u0.shouldShow(a1) -- Line: 21; upvalues: u0 (val); types: a1: table
    local gamesPlayed_2

    if (if type(a1.gamesPlayed) ~= "number" then 0 else a1.gamesPlayed) < u0.FIRST_GAME_LIMIT then
        return true
    end

    if a1.touch ~= true then
        return false
    end

    if a1.needsHelp == true then
        return true
    end

    if a1.needsHelp == false then
        return false
    end

    if type(a1.skillRating) == "number" then
        return a1.skillRating < u0.MOBILE_SKILL_THRESHOLD
    end

    return gamesPlayed_2 < u0.MOBILE_HELP_GAMES
end

function u0.forPlayer(a1, a2) -- Line: 42; upvalues: u0 (val); types: a1: userdata?, a2: boolean
    if not a1 then
        return true
    end

    local Attribute = a1:GetAttribute("GamesPlayed")
    local Attribute_2 = a1:GetAttribute("NeedsHelp")
    local Attribute_3 = a1:GetAttribute("SkillRating")

    return u0.shouldShow({
        gamesPlayed = if type(Attribute) ~= "number" then nil else Attribute,
        touch = a2,
        needsHelp = if type(Attribute_2) ~= "boolean" then nil else Attribute_2,
        skillRating = if type(Attribute_3) ~= "number" then nil else Attribute_3,
    })
end

return u0