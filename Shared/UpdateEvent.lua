-- Script path: game:GetService("ReplicatedStorage").Shared.UpdateEvent
-- Decompile time: 34.40 ms

local u0 = {}

local function finiteInt(a1, a2, a3) -- Line: 101; types: a2: number, a3: number
    if type(a1) == "number" and a1 == a1 and a1 ~= (1 / 0) and a1 ~= (-1 / 0) then
        local v1 = math.floor(a1)

        if v1 == a1 and not (v1 < a2) and not (a3 < v1) then
            return v1
        end

        return nil
    end

    return nil
end

function u0.toUnix(a1) -- Line: 114
    local u14, u29, u44, u59, u74, u89

    if type(a1) ~= "table" then
        return nil
    end

    local Year = a1.Year

    if type(Year) ~= "number" or Year ~= Year or Year == (1 / 0) then
        u14 = nil
    elseif Year ~= (-1 / 0) then
        local v1 = math.floor(Year)
        u14 = if v1 ~= Year then
            nil
        else
            if v1 < 1970 then nil else if not (v1 > 2200) then v1 else nil
    else
        u14 = nil
    end

    local Month = a1.Month

    if type(Month) ~= "number" or Month ~= Month or Month == (1 / 0) then
        u29 = nil
    elseif Month ~= (-1 / 0) then
        local v2 = math.floor(Month)
        u29 = if v2 ~= Month then nil else if v2 < 1 then nil else if not (v2 > 12) then v2 else nil
    else
        u29 = nil
    end

    local Day = a1.Day

    if type(Day) ~= "number" or Day ~= Day or Day == (1 / 0) then
        u44 = nil
    elseif Day ~= (-1 / 0) then
        local v3 = math.floor(Day)
        u44 = if v3 ~= Day then nil else if v3 < 1 then nil else if not (v3 > 31) then v3 else nil
    else
        u44 = nil
    end

    local Hour = a1.Hour

    if type(Hour) ~= "number" or Hour ~= Hour or Hour == (1 / 0) then
        u59 = nil
    elseif Hour ~= (-1 / 0) then
        local v4 = math.floor(Hour)
        u59 = if v4 ~= Hour then nil else if v4 < 0 then nil else if not (v4 > 23) then v4 else nil
    else
        u59 = nil
    end

    local Minute = a1.Minute

    if type(Minute) ~= "number" or Minute ~= Minute or Minute == (1 / 0) then
        u74 = nil
    elseif Minute ~= (-1 / 0) then
        local v5 = math.floor(Minute)
        u74 = if v5 ~= Minute then nil else if v5 < 0 then nil else if not (v5 > 59) then v5 else nil
    else
        u74 = nil
    end

    local Second = a1.Second

    if type(Second) ~= "number" or Second ~= Second or Second == (1 / 0) then
        u89 = nil
    elseif Second ~= (-1 / 0) then
        local v6 = math.floor(Second)
        u89 = if v6 ~= Second then nil else if v6 < 0 then nil else if not (v6 > 59) then v6 else nil
    else
        u89 = nil
    end

    if u14 and u29 and u44 and u59 and u74 and u89 then
        local Millisecond = a1.Millisecond

        if Millisecond == nil then
            Millisecond = a1.Milliseconds
        end

        local u163 = 0

        if Millisecond ~= nil then
            local v7

            if type(Millisecond) ~= "number" or Millisecond ~= Millisecond or Millisecond == (1 / 0) then
                v7 = nil
            elseif Millisecond ~= (-1 / 0) then
                local v8 = math.floor(Millisecond)
                v7 = if v8 ~= Millisecond then
                    nil
                else
                    if v8 < 0 then nil else if not (v8 > 999) then v8 else nil
            else
                v7 = nil
            end

            if not v7 then
                return nil
            end

            u163 = v7
        end

        local success, err = pcall(function()
            -- Line: 139
            -- upvalues: u14 (val), u29 (val), u44 (val), u59 (val), u74 (val), u89 (val), u163 (ref)
            return DateTime.fromUniversalTime(u14, u29, u44, u59, u74, u89, u163).UnixTimestamp
        end)

        if success and type(err) == "number" and not (err <= 0) then
            return err
        end

        return nil
    end

    return nil
end

function u0.times(a1, a2) -- Line: 150; upvalues: u0 (val); types: a2: table
    local v1 = math.max(1, a2.liveHours or 48) * 3600
    local v2 = nil
    local v3 = nil

    if type(a1) == "table" then
        v2 = u0.toUnix(a1.StartTime)
        v3 = u0.toUnix(a1.EndTime)
    end

    if v2 and v2 > 0 then
        return v2,
            if not v3 or not (v2 < v3) then
                if type(a2.fallbackEnd) ~= "number" then
                    v2 + v1
                else
                    if not (v2 < a2.fallbackEnd) then v2 + v1 else a2.fallbackEnd
            else
                v3, true
    end

    local fallbackStart_2 = if type(a2.fallbackStart) ~= "number" then
        0
    else
        if not (0 < a2.fallbackStart) then 0 else a2.fallbackStart

    return fallbackStart_2,
        if not (fallbackStart_2 > 0) then
            0
        else
            if type(a2.fallbackEnd) ~= "number" then
                fallbackStart_2 + v1
            else
                if not (fallbackStart_2 < a2.fallbackEnd) then
                    fallbackStart_2 + v1
                else
                    a2.fallbackEnd, false
end

function u0.phase(a1, a2, a3, a4) -- Line: 176; types: a1: number, a2: number, a3: number, a4: table?
    if a4 and a4.hasEnded == true then
        return "ended"
    end

    if a4 and a4.hasStarted == true then
        if a3 > 0 and a3 <= a1 then
            return "ended"
        end

        return "live"
    end

    if a2 <= 0 then
        return "ended"
    end

    if a3 > 0 and a3 <= a1 then
        return "ended"
    end

    local v1 = a2 - a1

    if v1 <= 0 then
        return "live"
    end

    if v1 <= 3600 then
        return "final"
    end

    if v1 <= 86400 then
        return "soon"
    end

    return "upcoming"
end

function u0.countdown(a1) -- Line: 204; types: a1: number
    local v1
    local v2 = (if type(a1) ~= "number" then
        0
    else
        if a1 ~= a1 then
            0
        else
            if not (a1 > 0) then 0 else if a1 == (1 / 0) then 0 else math.floor(a1))
        // 86400
    local v3 = v1 % 86400 // 3600
    local v4 = v1 % 3600 // 60
    local v5 = v1 % 60

    return if not (v2 > 0) then
        string.format("%02d:%02d:%02d", v3, v4, v5)
    else
        string.format("%dD %02d:%02d:%02d", v2, v3, v4, v5), {d = v2, h = v3, m = v4, s = v5}
end

function u0.pillCountdown(a1) -- Line: 216; upvalues: u0 (val); types: a1: number
    return "IN " .. u0.countdown(a1)
end

function u0.compactCountdown(a1) -- Line: 221; upvalues: u0 (val); types: a1: number
    local v1
    _, v1 = u0.countdown(a1)

    if 0 < v1.d then
        return string.format("%dD %02d:%02d", v1.d, v1.h, v1.m)
    end

    return string.format("%02d:%02d:%02d", v1.h, v1.m, v1.s)
end

function u0.statusName(a1) -- Line: 230
    local v1 = string.lower(if typeof(a1) ~= "EnumItem" then if type(a1) ~= "string" then "" else a1 else a1.Name)

    if v1 == "going" then
        return "going"
    end

    if v1 ~= "notgoing" and v1 ~= "not_going" then
        return "none"
    end

    return "not_going"
end

function u0.nudge(a1) -- Line: 248; types: a1: table
    if not a1.enabled then
        return "reset"
    end

    if a1.phase ~= "upcoming" and a1.phase ~= "soon" and a1.phase ~= "final" then
        return "reset"
    end

    if not (a1.games < 1)
        and a1.clear
        and a1.status ~= "going"
        and a1.status ~= "not_going"
        and not a1.claimed
        and not a1.nudgedThisSession
        and not a1.dismissedThisSession
        and not a1.unavailable
        and a1.triggerReady then
        local v1 = true

        if a1.phase ~= "soon" then
            v1 = a1.phase == "final"
        end

        local max = if not v1 then a1.max else a1.max + 1

        if max <= a1.nudges then
            return "reset"
        end

        local v2 = math.max(0, a1.gapHours) * 3600

        if 0 < a1.nudgedAt and a1.now - a1.nudgedAt < v2 then
            return "reset"
        end

        if a1.idleSeconds < a1.delay then
            return "idle"
        end

        return "open"
    end

    return "reset"
end

function u0.canClaim(a1, a2, a3, a4)
    -- Line: 284
    -- upvalues: u0 (val)
    -- types: a1: table?, a2: table, a3: number, a4: number?
    local v1

    if not a2.enabled then
        return false, "disabled"
    end

    if type(a1) == "table" and a1.claimed == true then
        return false, "claimed"
    end

    _, v1 = u0.times(nil, a2)
    local v2 = if type(a4) ~= "number" then v1 else if not (a4 > 0) then v1 else a4

    if v2 > 0 and v2 <= a3 then
        return false, "ended"
    end

    return true, nil
end

function u0.whenLine(a1) -- Line: 305; types: a1: number
    if type(a1) == "number" and not (a1 <= 0) then
        local success, err = pcall(function() -- Line: 309; upvalues: a1 (val)
            return DateTime.fromUnixTimestamp(a1):FormatLocalTime("dddd · h:mm A", "en-us")
        end)

        if success and type(err) == "string" and err ~= "" then
            return (string.upper(err)) .. " YOUR TIME"
        end

        return "COMING SOON"
    end

    return "COMING SOON"
end

function u0.hasClaimed(a1, a2) -- Line: 319; types: a2: string
    if type(a1) == "string" and a1 ~= "" and a2 ~= "" then
        if a1 == a2 then
            return true
        end

        for i in string.gmatch(a1, "[^,]+") do
            if i == a2 then
                return true
            end
        end

        return false
    end

    return false
end

function u0.encodeClaimed(a1) -- Line: 335; types: a1: table
    local v1 = {}
    local v2 = {}

    for i, j in a1 do
        if type(j) == "string" and j ~= "" and not v2[j] then
            v2[j] = true
            table.insert(v1, j)
        end
    end

    if #v1 == 0 then
        return nil
    end

    return table.concat(v1, ",")
end

function u0.findById(a1, a2) -- Line: 351; types: a1: table
    if type(a2) == "string" and a2 ~= "" then
        for i, j in a1 do
            if j.eventId == a2 then
                return j
            end
        end

        return nil
    end

    return nil
end

function u0.pickActive(a1, a2, a3) -- Line: 368; upvalues: u0 (val); types: a1: table, a2: table?, a3: number
    local finish, start_2, v1, v2, v3, v4
    local v5 = nil
    local v6 = (1 / 0)
    local v7 = nil
    local v8 = (1 / 0)
    local v9 = nil
    local v10 = (1 / 0)
    local v11 = nil
    local v12 = nil
    local v13, v14 = a2, a3

    for i, j in a1, v11, v12 do
        if j.enabled then
            v1 = if not v13 then nil else v13[j.eventId]

            if not v1 or type(v1.start) ~= "number" then
                v3, v4 = u0.times(nil, j)
                start_2 = v3
                finish = v4
            else
                start_2 = v1.start
                finish = v1.finish
            end

            v3 = u0.phase(
                v14,
                start_2,
                finish,
                if not v1 then nil else {hasStarted = v1.hasStarted, hasEnded = v1.hasEnded}
            )

            if not v1 then
                v2 = false
            else
                v2 = true

                if v1.status ~= "going" then
                    v2 = v1.claimed == true
                end
            end

            if v3 == "upcoming" or v3 == "soon" then
                if v2 then
                    if v2 and start_2 < v10 then
                        v9 = i
                        v10 = start_2
                    end
                elseif start_2 < v6 then
                    v5 = i
                    v6 = start_2
                elseif v2 and start_2 < v10 then
                    v9 = i
                    v10 = start_2
                end
            elseif v3 ~= "final" then
                if v3 == "live" and start_2 < v8 then
                    v7 = i
                    v8 = start_2
                end
            elseif v2 then
                if v2 and start_2 < v10 then
                    v9 = i
                    v10 = start_2
                end
            elseif start_2 < v6 then
                v5 = i
                v6 = start_2
            elseif v2 and start_2 < v10 then
                v9 = i
                v10 = start_2
            end
        end
    end

    return v5 or v7 or v9
end

function u0.nextUnclaimed(a1, a2, a3, a4)
    -- Line: 414
    -- upvalues: u0 (val)
    -- types: a1: table, a2: table?, a3: number, a4: string?
    local finish, start_2, v1, v2, v3, v4
    local v5 = nil
    local v6 = (1 / 0)
    local v7 = nil
    local v8 = nil
    local v9, v10, v11 = a4, a2, a3

    for i, j in a1, v7, v8 do
        if j.enabled and j.eventId ~= v9 then
            v1 = if not v10 then nil else v10[j.eventId]

            if not v1 or type(v1.start) ~= "number" then
                v3, v4 = u0.times(nil, j)
                start_2 = v3
                finish = v4
            else
                start_2 = v1.start
                finish = v1.finish
            end

            v3 = u0.phase(
                v11,
                start_2,
                finish,
                if not v1 then nil else {hasStarted = v1.hasStarted, hasEnded = v1.hasEnded}
            )

            if not v1 then
                v2 = false
            else
                v2 = true

                if v1.status ~= "going" then
                    v2 = v1.claimed == true
                end
            end

            if v3 == "upcoming" or v3 == "soon" then
                if not v2 and start_2 < v6 then
                    v5 = i
                    v6 = start_2
                end
            elseif v3 == "final" and not v2 and start_2 < v6 then
                v5 = i
                v6 = start_2
            end
        end
    end

    return v5
end

return table.freeze(u0)