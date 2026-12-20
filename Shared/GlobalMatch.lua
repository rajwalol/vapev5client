-- Script path: game:GetService("ReplicatedStorage").Shared.GlobalMatch
-- Decompile time: 138.65 ms

local PlayerQueues = require(script.Parent.PlayerQueues)
local Ranked = require(script.Parent.Ranked)
local u10 = {VERSION = 1}
u10.POOLS = table.freeze({"global", "rookie", "ranked", "tournament", PlayerQueues.DUELS, PlayerQueues.CASUAL})
u10.FULL_SUFFIX = "_full"
u10.HUMAN_COUNT = table.freeze({
    KEY = "mm_human_count",
    MODES = table.freeze({solo = true, doubles = true, squads = true}),
    SHARES = table.freeze({h75 = 0.75, h38 = 0.375}),
})

function u10.humanTarget(a1, a2, a3) -- Line: 46; upvalues: u10 (val); types: a1: string, a2: number, a3: number
    local v1 = math.ceil(a2 * 3 / 8)

    if u10.HUMAN_COUNT.MODES[a1] and v1 <= a3 then
        return v1
    end

    return nil
end

function u10.countPool(a1, a2) -- Line: 52; upvalues: u10 (val); types: a1: string, a2: string
    if u10.HUMAN_COUNT.SHARES[a2] then
        return (("%*_%*"):format(a1, a2))
    end

    return a1
end

u10.COUNTDOWN = table.freeze({
    KEY = "mm_countdown",
    MODES = u10.HUMAN_COUNT.MODES,
    SECONDS = table.freeze({c25 = 25}),
})

local function countdownArmOf(a1) -- Line: 67; upvalues: u10 (val); types: a1: string
    local v1, v2

    for i in u10.COUNTDOWN.SECONDS do
        v1 = "_" .. i
        v2 = #a1

        if #v1 < v2 and string.sub(a1, -#v1) == v1 then
            return i
        end
    end

    return nil
end

local function withoutCountdown(a1) -- Line: 78; upvalues: countdownArmOf (val); types: a1: string
    local v1 = countdownArmOf(a1)

    if v1 then
        return (string.sub(a1, 1, -#v1 - 2))
    end

    return a1
end

function u10.countdownPool(a1, a2) -- Line: 84; upvalues: u10 (val); types: a1: string, a2: string
    if u10.COUNTDOWN.SECONDS[a2] then
        return (("%*_%*"):format(a1, a2))
    end

    return a1
end

function u10.countdownOf(a1, a2)
    -- Line: 89
    -- upvalues: countdownArmOf (val), u10 (val)
    -- types: a1: string, a2: number
    local v1 = countdownArmOf(a1)

    if v1 then
        return u10.COUNTDOWN.SECONDS[v1]
    end

    return a2
end

local function countArmOf(a1) -- Line: 95; upvalues: countdownArmOf (val), u10 (val); types: a1: string
    local v1, v2
    local v3 = a1
    local v4 = countdownArmOf(v3)
    local v5 = if not v4 then v3 else string.sub(v3, 1, -#v4 - 2)

    for i in u10.HUMAN_COUNT.SHARES do
        v1 = "_" .. i
        v2 = #v5

        if #v1 < v2 and string.sub(v5, -#v1) == v1 then
            return i
        end
    end

    return nil
end

function u10.shareOf(a1, a2)
    -- Line: 108
    -- upvalues: PlayerQueues (val), countArmOf (val), u10 (val), countdownArmOf (val)
    -- types: a1: string, a2: number
    if PlayerQueues.roster(a1) == "control" then
        return 0.5
    end

    if a1 ~= "tournament"
        and not PlayerQueues.managed(a1)
        and not PlayerQueues.instant(a1) then
        local v1 = countArmOf(a1)

        if v1 then
            return u10.HUMAN_COUNT.SHARES[v1]
        end

        local v2 = a1
        v1 = countdownArmOf(v2)

        if (string.sub(if not v1 then v2 else string.sub(v2, 1, -#v1 - 2), -#u10.FULL_SUFFIX))
            == u10.FULL_SUFFIX then
            return 1
        end

        return a2
    end

    return 1
end

function u10.trialPool(a1, a2, a3)
    -- Line: 126
    -- upvalues: PlayerQueues (val), u10 (val)
    -- types: a1: string, a2: string?, a3: string
    if a2 == PlayerQueues.KEY then
        return PlayerQueues.pool(a1, a3)
    end

    if a2 == PlayerQueues.INSTANT_KEY then
        return a1 .. (if a3 ~= "instant" then "_wait" else "_instant")
    end

    if a2 == u10.HUMAN_COUNT.KEY then
        if a3 == "control" then
            return a1 .. "_cap0"
        end

        return (u10.countPool(a1, a3))
    end

    if a2 == u10.COUNTDOWN.KEY then
        if a3 == "control" then
            return a1 .. "_clock0"
        end

        return (u10.countdownPool(a1, a3))
    end

    if a2 == "mm_human_target" then
        return a1 .. "_target"
    end

    return a1
end

function u10.targetPool(a1) -- Line: 141; types: a1: string
    return string.sub(a1, -7) == "_target"
end

function u10.basePool(a1)
    -- Line: 146
    -- upvalues: PlayerQueues (val), countdownArmOf (val), countArmOf (val), u10 (val)
    -- types: a1: string
    local v1

    if PlayerQueues.roster(a1) then
        if string.sub(a1, 1, 7) == "rookie_" then
            return "rookie"
        end

        return "global"
    end

    local v2 = a1
    local v3 = countdownArmOf(v2)
    v2 = countArmOf(if not v3 then v2 else string.sub(v2, 1, -#v3 - 2))

    if v2 then
        return (string.sub(v1, 1, -#v2 - 2))
    end

    for i, j in {u10.FULL_SUFFIX, "_mixed", "_cap0", "_clock0", "_target", "_instant", "_wait"} do
        v2 = #j

        if v2 <= #v1 and string.sub(v1, -v2) == j then
            return (string.sub(v1, 1, -v2 - 1))
        end
    end

    return v1
end

function u10.mapName(a1, a2) -- Line: 233; types: a1: string, a2: string
    return (("OpenMatches_%*_%*"):format(a1, a2))
end

function u10.humanCap(a1, a2) -- Line: 238; types: a1: number, a2: number
    return (math.max(1, (math.floor(a1 * a2 + 1e-09))))
end

local u52 = {}

local function region(a1, a2) -- Line: 246; upvalues: u52 (val); types: a1: string, a2: string
    for i in string.gmatch(a2, "%u%u") do
        u52[i] = a1
    end
end

for i in string.gmatch("US CA MX PR GT HN SV NI CR PA BZ CU DO HT JM BS BB TT AG DM GD KN LC VC BM GL PM KY TC VG VI AW CW", "%u%u") do
    u52[i] = "NA"
end

for j in string.gmatch("BR AR CL CO PE VE EC BO PY UY GY SR GF FK", "%u%u") do
    u52[j] = "SA"
end

for k in string.gmatch("GB IE FR DE NL BE LU CH AT IT ES PT DK NO SE FI IS EE LV LT PL CZ SK HU SI HR BA RS ME MK AL GR BG RO MD UA BY RU MT CY AD MC SM VA LI GI FO JE GG IM XK", "%u%u") do
    u52[k] = "EU"
end

for n in string.gmatch("TR IL PS JO LB SY IQ IR SA AE QA KW BH OM YE EG LY TN DZ MA EH MR SN GM GW GN SL LR CI GH TG BJ NG NE ML BF CV TD SD SS ER DJ ET SO KE UG RW BI TZ CD CG GA GQ CM CF AO ZM ZW MW MZ MG MU SC KM RE YT NA BW ZA LS SZ ST GE AM AZ", "%u%u") do
    u52[n] = "MEA"
end

for m in string.gmatch("CN JP KR KP TW HK MO MN IN PK BD LK NP BT MV AF KZ UZ TM KG TJ TH VN LA KH MM MY SG ID PH BN TL", "%u%u") do
    u52[m] = "APAC"
end

for i5 in string.gmatch("AU NZ PG FJ SB VU NC PF WS TO KI TV NR FM MH PW GU MP AS CK NU", "%u%u") do
    u52[i5] = "OCE"
end

local u126 = {
    NA = {SA = true, EU = true},
    SA = {NA = true},
    EU = {NA = true, MEA = true},
    MEA = {EU = true, APAC = true},
    APAC = {OCE = true, MEA = true},
    OCE = {APAC = true},
}

function u10.regionOf(a1) -- Line: 277; upvalues: u52 (val)
    if type(a1) ~= "string" then
        return "unknown"
    end

    return u52[string.upper(a1)] or "unknown"
end

u10.REGION_LOCK = table.freeze({near = 1, same = 0})

function u10.regionTier(a1, a2) -- Line: 290; upvalues: u126 (val); types: a1: string, a2: string
    if a1 ~= "unknown" and a2 ~= "unknown" then
        if a1 == a2 then
            return 0
        end

        local v1 = u126[a1]

        if v1 and v1[a2] then
            return 1
        end

        return 2
    end

    return 1
end

local function eligibleTier(a1, a2, a3)
    -- Line: 301
    -- upvalues: u10 (val)
    -- types: a1: string, a2: string, a3: number?
    local v1 = u10.regionTier(a1, a2)

    if a3 and a3 < v1 and a1 ~= "unknown" and a2 ~= "unknown" then
        return nil
    end

    return v1
end

local function live(a1, a2) -- Line: 312; types: a1: table, a2: number
    local v1 = true

    if not (#a1.arrived > 0) then
        v1 = a2 < a1.expires
    end

    return v1
end

function u10.liveGroups(a1, a2) -- Line: 317; types: a1: table, a2: number
    local v1
    local v2 = {}
    local v3 = nil
    local v4 = nil

    for i, j in a1.groups, v3, v4 do
        v1 = true

        if not (#j.arrived > 0) then
            v1 = a2 < j.expires
        end

        if v1 then
            table.insert(v2, j)
        end
    end

    return v2
end

function u10.humans(a1, a2) -- Line: 328; types: a1: table, a2: number
    local v1
    local v2 = 0
    local v3 = nil
    local v4 = nil

    for i, j in a1.groups, v3, v4 do
        v1 = true

        if not (#j.arrived > 0) then
            v1 = a2 < j.expires
        end

        if v1 then
            v2 = v2 + #j.users
        end
    end

    return v2
end

function u10.arrivedCount(a1) -- Line: 339; types: a1: table
    local v1 = 0

    for i, j in a1.groups do
        v1 = v1 + #j.arrived
    end

    return v1
end

local function sizes(a1, a2, a3) -- Line: 348; types: a1: table, a2: number, a3: number?
    local v1
    local v2 = {}
    local groups = a1.groups
    local v3 = nil
    local v4 = nil
    local v5, v6 = a3, a2

    for i, j in groups, v3, v4 do
        v1 = true

        if not (#j.arrived > 0) then
            v1 = v6 < j.expires
        end

        if v1 then
            table.insert(v2, #j.users)
        end
    end

    if v5 then
        table.insert(v2, v5)
    end

    return v2
end

u10.sizes = sizes
u10.STAGING_BOOT_TIMEOUT = 20
u10.STAGING_BEAT_TIMEOUT = 35

local function staleStaging(a1, a2) -- Line: 369; upvalues: u10 (val); types: a1: table, a2: number
    if a2 - a1.created < u10.STAGING_BOOT_TIMEOUT then
        return false
    end

    local v1 = true

    if a1.stagingBeat ~= nil then
        v1 = true

        if not (u10.STAGING_BEAT_TIMEOUT <= a2 - a1.stagingBeat) then
            v1 = u10.arrivedCount(a1) == 0
        end
    end

    return v1
end

function u10.cantClaim(a1, a2, a3, a4)
    -- Line: 380
    -- upvalues: u10 (val), sizes (val)
    -- types: a1: table, a2: number, a3: number, a4: function
    local v1

    if a1.closed then
        return "closed"
    end

    if a1.closesAt and a1.closesAt <= a3 then
        return "closing"
    end

    if not (a3 - a1.created < u10.STAGING_BOOT_TIMEOUT) then
        v1 = true

        if a1.stagingBeat ~= nil then
            v1 = true

            if not (u10.STAGING_BEAT_TIMEOUT <= a3 - a1.stagingBeat) then
                v1 = u10.arrivedCount(a1) == 0
            end
        end
    else
        v1 = false
    end

    if v1 then
        return "stale"
    end

    if a1.perTeam < a2 then
        return "party_too_big"
    end

    if a1.cap < u10.humans(a1, a3) + a2 then
        return "full"
    end

    if not a4(sizes(a1, a3, a2), a1.teams, a1.perTeam) then
        return "no_team"
    end

    return nil
end

local function copy(a1) -- Line: 402; types: a1: table
    local v1
    local v2 = table.clone(a1)
    v2.groups = {}

    for i, j in a1.groups do
        v1 = table.clone(j)
        v1.users = table.clone(j.users)
        v1.arrived = table.clone(j.arrived)

        table.insert(v2.groups, v1)
    end

    return v2
end

local function prune(a1, a2) -- Line: 415; types: a1: table, a2: number
    local v1, v2
    local v3, v4 = a1, a2

    for i = #a1.groups, 1, -1 do
        v2 = v3.groups[i]
        v1 = true

        if not (#v2.arrived > 0) then
            v1 = v4 < v2.expires
        end

        if not v1 then
            table.remove(v3.groups, i)
        end
    end
end

local function recomputeAvgSkill(a1) -- Line: 424; types: a1: table
    local v1 = 0
    local v2 = 0

    for i, j in a1.groups do
        if type(j.skill) == "number" and #j.users > 0 then
            v1 = v1 + j.skill * #j.users
            v2 = v2 + #j.users
        end
    end

    a1.avgSkill = if not (v2 > 0) then nil else v1 / v2
end

function u10.claim(a1, a2, a3, a4, a5)
    -- Line: 437
    -- upvalues: copy (val), u10 (val), prune (val), recomputeAvgSkill (val)
    -- types: a1: table?, a2: table, a3: number, a4: number, a5: function
    if a1 == nil then
        return nil, "gone"
    end

    for i, j in a1.groups do
        if j.claim == a2.claim then
            return (copy(a1)), nil
        end
    end

    local v1 = u10.cantClaim(a1, #a2.users, a3, a5)

    if v1 then
        return nil, v1
    end

    v1 = copy(a1)
    prune(v1, a3)

    table.insert(
        v1.groups,
        {
            claim = a2.claim,
            users = table.clone(a2.users),
            leader = a2.leader,
            region = a2.region,
            arrived = {},
            expires = a3 + a4,
            rookie = a2.rookie,
            skill = a2.skill,
        }
    )

    recomputeAvgSkill(v1)

    return v1, nil
end

function u10.arrive(a1, a2, a3)
    -- Line: 478
    -- upvalues: copy (val), u10 (val)
    -- types: a1: table?, a2: number, a3: number
    if a1 == nil then
        return nil, nil
    end

    local v1 = copy(a1)

    for i, j in v1.groups do
        if table.find(j.users, a2) then
            if not table.find(j.arrived, a2) then
                if #j.arrived == 0 and j.expires <= a3 then
                    if v1.cap < (u10.humans(v1, a3)) + #j.users then
                        return nil, nil
                    end

                    j.expires = a3 + 1
                end

                table.insert(j.arrived, a2)
            end

            v1.stagingBeat = a3

            return v1, i
        end
    end

    return nil, nil
end

function u10.drop(a1, a2) -- Line: 504; upvalues: copy (val), recomputeAvgSkill (val); types: a1: table?, a2: number
    local v1, v2, v3

    if a1 == nil then
        return nil
    end

    local v4 = copy(a1)
    local v5 = a2

    for i = #v4.groups, 1, -1 do
        v1 = v4.groups[i]
        v2 = table.find(v1.users, v5)

        if v2 then
            table.remove(v1.users, v2)

            v3 = table.find(v1.arrived, v5)

            if v3 then
                table.remove(v1.arrived, v3)
            end

            if #v1.users == 0 then
                table.remove(v4.groups, i)
            elseif v1.leader == v5 then
                v1.leader = v1.users[1]
            end
        end
    end

    recomputeAvgSkill(v4)

    return v4
end

function u10.release(a1, a2)
    -- Line: 530
    -- upvalues: copy (val), recomputeAvgSkill (val)
    -- types: a1: table?, a2: string
    if a1 == nil then
        return nil
    end

    local v1 = copy(a1)

    for i = #v1.groups, 1, -1 do
        if v1.groups[i].claim == a2 then
            table.remove(v1.groups, i)
        end
    end

    recomputeAvgSkill(v1)

    return v1
end

function u10.refresh(a1, a2, a3, a4)
    -- Line: 546
    -- upvalues: copy (val), PlayerQueues (val), prune (val), recomputeAvgSkill (val)
    -- types: a1: table?, a2: number, a3: number?, a4: table?
    if a1 == nil then
        return nil
    end

    local v1 = copy(a1)

    if a4 then
        local v2, v3, v4
        local v5 = a4

        for i = #v1.groups, 1, -1 do
            v4 = v1.groups[i]

            for j = #v4.arrived, 1, -1 do
                v2 = v4.arrived[j]

                if not v5[v2] then
                    table.remove(v4.arrived, j)

                    v3 = table.find(v4.users, v2)

                    if v3 then
                        table.remove(v4.users, v3)
                    end
                end
            end

            if PlayerQueues.managed(v1.pool)
                and v4.expires <= a2
                and #v4.arrived > 0 then
                for k = #v4.users, 1, -1 do
                    if not v5[v4.users[k]] then
                        table.remove(v4.users, k)
                    end
                end
            end

            if #v4.users == 0 then
                table.remove(v1.groups, i)
            elseif not table.find(v4.users, v4.leader) then
                v4.leader = v4.users[1]
            end
        end
    end

    prune(v1, a2)
    recomputeAvgSkill(v1)

    v1.stagingBeat = a2
    v1.closesAt = a3

    return v1
end

function u10.duelListing(a1, a2)
    -- Line: 595
    -- upvalues: copy (val), PlayerQueues (val)
    -- types: a1: table, a2: number
    local v1 = copy(a1)
    v1.pool = PlayerQueues.DUELS
    v1.cap = v1.teams * v1.perTeam
    v1.closed = nil
    v1.closesAt = nil
    v1.build = a2

    return v1
end

function u10.close(a1) -- Line: 606; upvalues: copy (val); types: a1: table?
    if a1 == nil then
        return nil
    end

    local v1 = copy(a1)
    v1.closed = true

    return v1
end

function u10.limitEmptyListing(a1) -- Line: 617; upvalues: u10 (val); types: a1: table
    if not a1.running and u10.arrivedCount(a1) == 0 then
        local v1 = a1.created + u10.STAGING_BOOT_TIMEOUT
        a1.closesAt = math.min(a1.closesAt or v1, v1)
    end
end

function u10.sortKey(a1, a2) -- Line: 627; upvalues: u10 (val); types: a1: table, a2: number
    if a1.running then
        if u10.cantJoin(a1, 1, a2) == nil then
            return (u10.runningHumans(a1, a2))
        end

        return -1
    end

    local v1 = u10.humans(a1, a2)

    if not a1.closed and not (a1.cap <= v1) then
        local v2

        if a1.closesAt ~= nil and a1.closesAt <= a2 then
            return -1
        end

        if not (a2 - a1.created < u10.STAGING_BOOT_TIMEOUT) then
            v2 = true

            if a1.stagingBeat ~= nil then
                v2 = true

                if not (u10.STAGING_BEAT_TIMEOUT <= a2 - a1.stagingBeat) then
                    v2 = u10.arrivedCount(a1) == 0
                end
            end
        else
            v2 = false
        end

        if not v2 then
            return v1
        end
    end

    return -1
end

u10.RUNNING_SUFFIX = "_running"
u10.RUNNING_STALE = 45

function u10.runningPool(a1) -- Line: 665; upvalues: u10 (val); types: a1: string
    return a1 .. u10.RUNNING_SUFFIX
end

function u10.pendingSeats(a1, a2) -- Line: 670; types: a1: table, a2: number
    local v1 = {}
    local v2 = 0

    for i, j in a1.groups do
        if a2 < j.expires and #j.users > 0 then
            v2 = v2 + #j.users

            if j.team then
                v1[j.team] = (v1[j.team] or 0) + #j.users
            end
        end
    end

    return v1, v2
end

function u10.runningHumans(a1, a2) -- Line: 685; upvalues: u10 (val); types: a1: table, a2: number
    local v1
    _, v1 = u10.pendingSeats(a1, a2)

    if a1.running then
        for i, j in a1.running.teams do
            v1 = v1 + (j.humans + j.held)
        end
    end

    return v1
end

function u10.teamSeats(a1, a2, a3) -- Line: 697; types: a1: table, a2: number, a3: number
    return (math.max(0, (math.min(a1.bots + a1.open, a2 - a1.humans - a1.held)) - a3))
end

function u10.pickTeam(a1, a2, a3) -- Line: 706; upvalues: u10 (val); types: a1: table, a2: number, a3: number
    local v1, v2
    local running = a1.running

    if not running then
        return nil, "not_running"
    end

    if a1.perTeam < a2 then
        return nil, "party_too_big"
    end

    if a1.cap < u10.runningHumans(a1, a3) + a2 then
        return nil, "full"
    end

    local v3 = u10.pendingSeats(a1, a3)
    local v4 = nil
    local v5 = 0
    local v6 = false
    local teams = running.teams
    local v7 = nil
    local v8 = nil
    local v9, v10 = a1, a2

    for i, j in teams, v7, v8 do
        if j.bed then
            v6 = true
            v1 = v3[j.id] or 0

            if v10 <= u10.teamSeats(j, v9.perTeam, v1) then
                v2 = j.humans + j.held + v1

                if v4 == nil or v2 < v5 or v2 == v5 and j.alive < v4.alive then
                    v4 = j
                    v5 = v2
                end
            end
        end
    end

    if v4 then
        return v4.id, nil
    end

    local v11 = nil

    if v6 then
        return v11, "no_team"
    end

    return v11, "no_bed"
end

function u10.arrivalTeam(a1, a2, a3) -- Line: 743; upvalues: u10 (val); types: a1: table, a2: table, a3: number
    local v1 = u10.release(a1, a2.claim)

    if v1 and v1.running then
        local v2
        local v3 = u10.pendingSeats(v1, a3)

        for i, j in v1.running.teams do
            if j.id == a2.team and j.bed then
                v2 = u10.teamSeats(j, a1.perTeam, v3[j.id] or 0)

                if #a2.users <= v2 then
                    return j.id
                end
            end
        end

        return (u10.pickTeam(v1, #a2.users, a3))
    end

    return nil
end

function u10.cantJoin(a1, a2, a3) -- Line: 762; upvalues: u10 (val); types: a1: table, a2: number, a3: number
    local running = a1.running

    if not running then
        return "not_running"
    end

    if not a1.closed and running.phase == "running" then
        local v1

        if a1.closesAt and a1.closesAt <= a3 then
            return "closing"
        end

        if u10.RUNNING_STALE < a3 - running.beat then
            return "stale"
        end

        _, v1 = u10.pickTeam(a1, a2, a3)

        return v1
    end

    return "closed"
end

function u10.trialCompatible(a1, a2) -- Line: 778; types: a1: table?, a2: boolean
    if not a2 then
        return true
    end

    local running = if not a1 then nil else a1.running
    local v1 = false

    if running ~= nil then
        v1 = running.unrandomized == true
    end

    return v1
end

function u10.claimRunning(a1, a2, a3, a4)
    -- Line: 788
    -- upvalues: copy (val), u10 (val), prune (val)
    -- types: a1: table?, a2: table, a3: number, a4: number
    if a1 == nil then
        return nil, "gone"
    end

    for i, j in a1.groups do
        if j.claim == a2.claim then
            return (copy(a1)), nil
        end
    end

    local v1 = u10.cantJoin(a1, #a2.users, a3)

    if v1 then
        return nil, v1
    end

    v1 = u10.pickTeam(a1, #a2.users, a3)
    local v2 = copy(a1)

    prune(v2, a3)

    table.insert(
        v2.groups,
        {
            claim = a2.claim,
            users = table.clone(a2.users),
            leader = a2.leader,
            region = a2.region,
            arrived = {},
            expires = a3 + a4,
            rookie = a2.rookie,
            team = v1,
        }
    )

    return v2, nil
end

function u10.claimOf(a1, a2) -- Line: 824; types: a1: table, a2: number
    for i, j in a1.groups do
        if table.find(j.users, a2) then
            return j
        end
    end

    return nil
end

function u10.reconcileRunning(a1, a2, a3) -- Line: 836; upvalues: copy (val); types: a1: table, a2: table, a3: table
    local team, v1, v2
    local v3 = copy(a1)

    for i = #v3.groups, 1, -1 do
        v2 = v3.groups[i]
        team = a3[v2.claim] or v2.team
        v2.team = team

        for j = #v2.users, 1, -1 do
            if v1[v2.users[j]] == v2.claim then
                table.remove(v2.users, j)
            end
        end

        if #v2.users == 0 then
            table.remove(v3.groups, i)
        elseif not table.find(v2.users, v2.leader) then
            v2.leader = v2.users[1]
        end
    end

    return v3
end

function u10.arriveRunning(a1, a2) -- Line: 862; upvalues: u10 (val); types: a1: table?, a2: number
    if a1 == nil then
        return nil, nil, nil
    end

    local v1 = u10.claimOf(a1, a2)

    if not v1 then
        return nil, nil, nil
    end

    local reconcileRunning = u10.reconcileRunning
    local v2 = {}
    v2[a2] = v1.claim

    return (reconcileRunning(
        a1,
        v2,
        {}
    )), v1.team, v1.claim
end

function u10.refreshRunning(a1, a2, a3, a4)
    -- Line: 875
    -- upvalues: copy (val)
    -- types: a1: table?, a2: number, a3: table, a4: number?
    if a1 ~= nil and a1.running ~= nil then
        local v1
        local v2 = copy(a1)

        for i = #v2.groups, 1, -1 do
            v1 = v2.groups[i]

            if v1.expires <= a2 or #v1.users == 0 then
                table.remove(v2.groups, i)
            end
        end

        local v3 = table.clone(v2.running)
        v3.teams = a3
        v3.beat = a2
        v2.running = v3

        if a4 then
            v2.closesAt = a4
        end

        return v2
    end

    return nil
end

function u10.rankRunning(a1, a2, a3, a4, a5)
    -- Line: 906
    -- upvalues: u10 (val)
    -- types: a1: table, a2: number, a3: string, a4: number, a5: number?
    local region, running, v1, v2
    local v3 = {}
    local v4 = nil
    local v5 = nil
    local v6, v7, v8, v9 = a3, a5, a2, a4

    for i, j in a1, v4, v5 do
        running = j.running
        region = j.region
        v2 = u10.regionTier(v6, region)
        v1 = if not v7 then
            v2
        else
            if not (v7 < v2) then
                v2
            else
                if v6 == "unknown" then v2 else if region == "unknown" then v2 else nil

        if running and v1 and u10.cantJoin(j, v8, v9) == nil then
            table.insert(
                v3,
                {
                    entry = j,
                    humans = u10.runningHumans(j, v9),
                    age = math.max(0, v9 - running.startedAt),
                    tier = v1,
                }
            )
        end
    end

    table.sort(
        v3,
        function(a1, a2) -- Line: 926
            if a1.humans ~= a2.humans then
                return a2.humans < a1.humans
            end

            if a1.age ~= a2.age then
                return a1.age < a2.age
            end

            if a1.tier ~= a2.tier then
                return a1.tier < a2.tier
            end

            return a1.entry.privateId < a2.entry.privateId
        end
    )

    return v3
end

function u10.botToReplace(a1, a2, a3, a4) -- Line: 951; types: a1: table, a2: number, a3: number, a4: boolean?
    local v1, v2
    local v3 = nil
    local v4 = (1 / 0)
    local v5 = nil
    local v6 = nil
    local v7, v8, v9 = a2, a3, a4

    for i, j in a1, v5, v6 do
        v1 = if not j.dead then
            if not (v7 <= j.hurtAgo) then
                if not (v7 <= j.hurtAgo) then if not v9 then (1 / 0) else 4 else 3
            else
                if not (v8 <= j.humanDist) then
                    if not (v7 <= j.hurtAgo) then if not v9 then (1 / 0) else 4 else 3
                else
                    2
        else
            1

        if v1 ~= (1 / 0) then
            v2 = true

            if v3 ~= nil then
                v2 = v1 < v4
            end

            if not v2 and v1 == v4 and v3 then
                if v1 == 4 then
                    v2 = v3.hurtAgo < j.hurtAgo
                elseif v1 ~= 1 then
                    v2 = v3.humanDist < j.humanDist
                end
            end

            if v2 then
                v3 = j
                v4 = v1
            end
        end
    end

    if v3 then
        return v3.id
    end

    return nil
end

function u10.valid(a1) -- Line: 980; upvalues: u10 (val)
    local v1 = false

    if type(a1) == "table" then
        v1 = false

        if a1.v == u10.VERSION then
            v1 = false

            if type(a1.privateId) == "string" then
                v1 = false

                if type(a1.access) == "string" then
                    v1 = false

                    if type(a1.place) == "number" then
                        v1 = false

                        if type(a1.mode) == "string" then
                            v1 = false

                            if type(a1.cap) == "number" then
                                v1 = false

                                if type(a1.teams) == "number" then
                                    v1 = false

                                    if type(a1.perTeam) == "number" then
                                        v1 = false

                                        if type(a1.groups) == "table" then
                                            v1 = false

                                            if type(a1.created) == "number" then
                                                v1 = true

                                                if a1.stagingBeat ~= nil then
                                                    v1 = type(a1.stagingBeat) == "number"
                                                end
                                            end
                                        end
                                    end
                                end
                            end
                        end
                    end
                end
            end
        end
    end

    return v1
end

function u10.skillWindow(a1) -- Line: 997; types: a1: number
    if a1 < 10 then
        return 0.15
    end

    if a1 < 20 then
        return 0.3
    end

    if a1 < 28 then
        return 0.5
    end

    return (1 / 0)
end

function u10.rank(a1, a2, a3, a4, a5, a6, a7, a8)
    -- Line: 1014
    -- upvalues: u10 (val), Ranked (val)
    -- types: a1: table, a2: number, a3: string, a4: number, a5: function, a6: number?, a7: number?, a8: number?
    local region, v1, v2, v3, v4, v5, v6, v7, v8, v9
    local v10 = {}
    local v11 = nil
    local v12 = nil
    local v13, v14, v15, v16, v17, v18, v19 = a3, a7, a2, a4, a5, a6, a8

    for i, j in a1, v11, v12 do
        region = j.region
        v3 = u10.regionTier(v13, region)
        v1 = if not v14 then
            v3
        else
            if not (v14 < v3) then
                v3
            else
                if v13 == "unknown" then v3 else if region == "unknown" then v3 else nil

        if v1 and u10.cantClaim(j, v15, v16, v17) == nil then
            v2 = math.max(0, v16 - j.created)
            v3 = nil
            v4 = false

            if type(v18) == "number" and type(j.avgRp) == "number" then
                v5 = math.abs(v18 - j.avgRp)
                v3 = v5
                v4 = Ranked.rpWindow(v2) < v5
            end

            v5 = nil
            v6 = false

            if type(v19) == "number" and type(j.avgSkill) == "number" then
                v7 = math.abs(v19 - j.avgSkill)
                v5 = v7
                v6 = u10.skillWindow(v2) < v7
            end

            v8 = {entry = j}
            v9 = v1 + (if not v4 then 0 else 10)
            v8.tier = v9 + (if not v6 then 0 else 10)
            v8.humans = u10.humans(j, v16)
            v8.rpGap = v3
            v8.skillGap = v5

            table.insert(v10, v8)
        end
    end

    table.sort(
        v10,
        function(a1, a2) -- Line: 1052
            if a1.tier ~= a2.tier then
                return a1.tier < a2.tier
            end

            if a1.humans ~= a2.humans then
                return a2.humans < a1.humans
            end

            if a1.rpGap ~= nil and a2.rpGap ~= nil and a1.rpGap ~= a2.rpGap then
                return a1.rpGap < a2.rpGap
            end

            if a1.skillGap ~= nil
                and a2.skillGap ~= nil
                and a1.skillGap ~= a2.skillGap then
                return a1.skillGap < a2.skillGap
            end

            if a1.entry.created ~= a2.entry.created then
                return a1.entry.created < a2.entry.created
            end

            return a1.entry.privateId < a2.entry.privateId
        end
    )

    return v10
end

function u10.regionStats(a1) -- Line: 1071; types: a1: table
    local v1 = 0
    local v2 = 0
    local v3 = {}
    local v4 = 0
    local v5 = nil
    local v6 = nil
    local v7 = a1

    for i, j in a1.groups, v5, v6 do
        if #j.arrived > 0 then
            if not v3[j.region] then
                v3[j.region] = true
                v4 = v4 + 1
            end

            if j.region ~= "unknown" and v7.region ~= "unknown" then
                v2 = v2 + #j.arrived

                if j.region == v7.region then
                    v1 = v1 + #j.arrived
                end
            end
        end
    end

    return if not (v2 > 0) then 1 else v1 / v2, v4
end

return table.freeze(u10)