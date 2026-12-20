-- Script path: game:GetService("ReplicatedStorage").Shared.FirstMatch
-- Decompile time: 44.24 ms

local Grid = require(script.Parent.Grid)
local u5 = {
    GUIDED_ID = "first_match",
    EXPERIMENT_KEY = "new_tut",
    MAP_ID = "treetops",
    FALLBACK_MAP_ID = "harbor",
    HOME_TEAM = "Red",
    NEIGHBOR_TEAM = "Gray",
}
u5.OTHER_TEAMS = table.freeze({"Blue", "Green"})
u5.TEAMS = table.freeze({"Red", "Gray", "Blue", "Green"})
u5.IRON_GOAL = 4
u5.WOOL_COST = 4
u5.ATTR = table.freeze({
    step = "FM_step",
    done = "FM_done",
    skipped = "FM_skipped",
    cover = "FM_cover",
    lane = "FM_lane",
    entry = "FM_entry",
    prebuilt = "FM_prebuilt",
    neighbor = "FM_neighbor",
    neighborBed = "FM_neighborBed",
    letGoAt = "FM_letGoAt",
    flavor = "FM_flavor",
    flavorColor = "FM_flavorColor",
    flavorAt = "FM_flavorAt",
    lowWool = "FM_lowWool",
})
local u29 = {
    {
        index = 1,
        id = "iron",
        objId = "iron",
        title = "COLLECT IRON",
        text = "Stand on your forge.",
        goal = 4,
        coins = 5,
        xp = 10,
        icon = "icon_iron",
        flavor = "IRON! Spend it at the shop!",
    },
    {
        index = 2,
        id = "wool",
        objId = "wool",
        title = "BUY WOOL",
        text = "ITEM SHOP: Wool for 4 iron.",
        goal = 1,
        coins = 10,
        xp = 15,
        icon = "icon3d_wool",
        flavor = "WOOL! Cover your bed!",
    },
    {
        index = 3,
        id = "fm_cover",
        objId = "fm_cover",
        title = "COVER YOUR BED",
        text = "Fill the 8 glowing blocks.",
        goal = 8,
        coins = 15,
        xp = 20,
        icon = "icon3d_bed_red",
        flavor = "BED COVERED! Go get Gray!",
    },
    {
        index = 4,
        id = "fm_bridge",
        objId = "fm_bridge",
        title = "BRIDGE TO GRAY",
        text = "Place the last 3 blocks.",
        goal = 1,
        coins = 15,
        xp = 20,
        icon = "icon3d_wool",
        flavor = "ACROSS! Break Gray's bed!",
    },
    {
        index = 5,
        id = "fm_neighbor",
        objId = "fm_neighbor",
        title = "ELIMINATE GRAY",
        text = "Break their bed, then kill.",
        goal = 2,
        coins = 25,
        xp = 30,
        icon = "icon_sword_stone",
        flavor = "GRAY ELIMINATED!",
    },
}

for i, j in u29 do
    table.freeze(j)
end

u5.STEPS = table.freeze(u29)
u5.STEP_COUNT = #u29

function u5.step(a1) -- Line: 193; upvalues: u29 (val); types: a1: number
    return u29[a1]
end

function u5.bedCover(a1, a2) -- Line: 200; types: a1: vector, a2: vector
    local v1 = a2 - a1
    local v2 = math.abs(v1.X)
    local v3 = if not (math.abs(v1.Z) <= v2) then
        Vector3.new(1, 0, 0)
    else
        Vector3.new(0, 0, 1)

    return {
        a1 - v1,
        a2 + v1,
        a1 + v3,
        a1 - v3,
        a2 + v3,
        a2 - v3,
        a1 + Vector3.new(0, 1, 0),
        a2 + Vector3.new(0, 1, 0),
    }
end

local function canReachBed(a1, a2, a3, a4)
    -- Line: 217
    -- upvalues: Grid (val)
    -- types: a1: table, a2: vector, a3: table, a4: number
    local v1, v2, v3, v4, v5
    local v6 = {}
    local v7 = nil
    local v8 = nil
    local v9, v10, v11 = a2, a1, a4

    for i, j in a3, v7, v8 do
        for k, n in {
            Vector3.new(0, -1, 0),
            Vector3.new(1, -1, 0),
            Vector3.new(-1, -1, 0),
            Vector3.new(0, -1, 1),
            (Vector3.new(0, -1, -1)),
        } do
            v6[(Grid.key(j + n))] = true
        end
    end

    local v12 = Grid.key(v9)

    if v6[v12] then
        return true
    end

    v7 = {[v12] = true}
    v12 = {{dist = 0, cell = v9}}
    v8 = 1
    local v13 = {
        Vector3.new(1, 0, 0),
        Vector3.new(-1, 0, 0),
        Vector3.new(0, 0, 1),
        (Vector3.new(0, 0, -1)),
    }

    while v8 <= #v12 do
        v5 = v12[v8]
        v8 = v8 + 1

        if not (v11 <= v5.dist) then
            v1 = nil
            v2 = nil

            for m, i5 in v13, v1, v2 do
                for i6, i7 in {0, 1, -1} do
                    v3 = v5.cell + i5 + Vector3.new(0, i7, 0)
                    v4 = Grid.key(v3)

                    if not v7[v4]
                        and v10.solid(v3)
                        and not v10.solid(v3 + Vector3.new(0, 1, 0))
                        and not v10.solid(v3 + Vector3.new(0, 2, 0)) then
                        if v6[v4] then
                            return true
                        end

                        v7[v4] = true
                        table.insert(
                            v12,
                            {cell = v3, dist = v5.dist + 1}
                        )
                    end
                end
            end
        end
    end

    return false
end

function u5.lane(a1, a2, a3, a4)
    -- Line: 278
    -- upvalues: canReachBed (val)
    -- types: a1: table, a2: table, a3: table, a4: table?
    local v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12
    local v13 = a4 or {}
    local v14 = v13.prebuiltShare or 0.75
    local v15 = v13.minGhosts or 3
    local v16 = v13.maxGhosts or 4
    local v17 = v13.maxGap or 24
    local v18 = v13.maxOffsets or 8
    local v19 = v13.maxWalkSteps or 40
    v13 = a3.center - a2.center
    local v20 = math.abs(v13.X)
    local u735 = math.abs(v13.Z) <= v20
    v20 = if not u735 then
        Vector3.new(0, 0, if not (0 <= v13.Z) then -1 else 1)
    else
        Vector3.new(if not (0 <= v13.X) then -1 else 1, 0, 0)

    if not u735 then end

    local u601 = a2.bed[1].Y - 1
    local v21 = if not u735 then
        math.round(a2.center.X)
    else
        math.round(a2.center.Z)
    local Z_5 = if not u735 then a2.bed[1].X else a2.bed[1].Z
    local Z_6 = if not u735 then a3.bed[1].X else a3.bed[1].Z
    local v22 = (Z_5 + Z_6) / 2
    local v23 = math.abs((if not u735 then math.round(a3.center.Z) else math.round(a3.center.X)) - (if not u735 then math.round(a2.center.Z) else math.round(a2.center.X)))
    local X_5 = if not u735 then v20.Z else v20.X

    local function cellAt(a1, a2) -- Line: 304; upvalues: u735 (val), u601 (val); types: a1: number, a2: number
        if u735 then
            return (Vector3.new(a1, u601, a2))
        end

        return (Vector3.new(a2, u601, a1))
    end

    local function walkable(a1_2) -- Line: 308; upvalues: a1 (val); types: a1_2: vector
        return a1.solid(a1_2)
            and not a1.solid(a1_2 + Vector3.new(0, 1, 0))
                and not a1.solid(a1_2 + Vector3.new(0, 2, 0))
    end

    local v24 = (1 / 0)
    local v25 = nil

    for i = -v18, v18 do
        v2 = v21 + i
        v3 = nil
        v4 = nil
        v5 = false
        v6 = v23

        for j = 0, v6 do
            v9 = v1 + j * X_5
            v10 = if not u735 then
                Vector3.new(v2, u601, v9)
            else
                Vector3.new(v9, u601, v2)

            if a1.solid(v10) then
                if not v5 then
                    v3 = v9
                    continue
                end

                v4 = v9
                break
            end

            if v3 ~= nil then
                v5 = true
            end
        end

        if v3 ~= nil and v4 ~= nil then
            v5 = math.abs(v4 - v3) - 1

            if not (v5 < 1) and not (v17 < v5) then
                v6 = if not u735 then
                    Vector3.new(v2, u601, v3)
                else
                    Vector3.new(v3, u601, v2)
                v7 = if not u735 then
                    Vector3.new(v2, u601, v4)
                else
                    Vector3.new(v4, u601, v2)
                v8 = a1.solid(v6)
                    and not a1.solid(v6 + Vector3.new(0, 1, 0))
                        and not a1.solid(v6 + Vector3.new(0, 2, 0))

                if v8 then
                    v8 = a1.solid(v7)
                        and not a1.solid(v7 + Vector3.new(0, 1, 0))
                            and not a1.solid(v7 + Vector3.new(0, 2, 0))

                    if v8 then
                        v4 = {}
                        v8 = true
                        v9 = v5

                        for k = 1, v9 do
                            v12 = v3 + k * X_5
                            v11 = if not u735 then
                                Vector3.new(v2, u601, v12)
                            else
                                Vector3.new(v12, u601, v2)

                            if not a1.solid(v11)
                                and not a1.solid(v11 + Vector3.new(0, 1, 0))
                                and not a1.solid(v11 + Vector3.new(0, 2, 0))
                                and a1.allowed(v11) then
                                continue
                            end

                            v8 = false
                            break
                        end

                        if v8 and canReachBed(a1, v7, a3.bed, v19) then
                            v8 = v5 * 10 + math.abs(v2 - v22)

                            if v8 < v24 then
                                v24 = v8
                                v2 = math.max(0, v5 - (math.min(v5, (math.clamp(v5 - math.round(v5 * v14), v15, v16)))))
                                v3 = {}
                                v9 = {}

                                for n, m in v4 do
                                    if not (n <= v2) then
                                        table.insert(v9, m)
                                    else
                                        table.insert(v3, m)
                                    end
                                end

                                v25 = {
                                    axis = v20,
                                    y = u601,
                                    entry = v6,
                                    landing = v7,
                                    cells = v4,
                                    prebuilt = v3,
                                    ghosts = v9,
                                }
                            end
                        end
                    end
                end
            end
        end
    end

    return v25
end

function u5.newState(a1) -- Line: 397; types: a1: number
    return {
        step = 1,
        doneMask = 0,
        skippedMask = 0,
        letGo = false,
        stepEnteredAt = a1,
    }
end

local function bit(a1) -- Line: 408; types: a1: number
    return (bit32.lshift(1, a1 - 1))
end

function u5.hasBit(a1, a2) -- Line: 412; types: a1: number, a2: number
    return bit32.band(a1, (bit32.lshift(1, a2 - 1))) ~= 0
end

function u5.advance(a1, a2) -- Line: 418; upvalues: u5 (val); types: a1: table, a2: table
    local u159 = {}

    if a1.letGo then
        return a1, u159
    end

    local u127 = {
        step = a1.step,
        doneMask = a1.doneMask,
        skippedMask = a1.skippedMask,
        stepEnteredAt = a1.stepEnteredAt,
        letGo = a1.letGo,
        letGoReason = a1.letGoReason,
    }

    local function markDone(a1, a2) -- Line: 433; upvalues: u127 (val), u159 (val); types: a1: number, a2: string
        local v1 = bit32.lshift(1, a1 - 1)

        if bit32.band(u127.doneMask, v1) == 0 then
            u127.doneMask = bit32.bor(u127.doneMask, v1)
            u127.skippedMask = bit32.band(u127.skippedMask, (bit32.bnot(v1)))

            table.insert(
                u159,
                {kind = "step_done", step = a1, how = a2}
            )
        end
    end

    local function markSkipped(a1, a2) -- Line: 442; upvalues: u127 (val), u159 (val); types: a1: number, a2: string
        local v1 = bit32.lshift(1, a1 - 1)

        if bit32.band(u127.doneMask, v1) == 0
            and bit32.band(u127.skippedMask, v1) == 0 then
            u127.skippedMask = bit32.bor(u127.skippedMask, v1)
            table.insert(
                u159,
                {kind = "step_skipped", step = a1, how = a2}
            )
        end
    end

    if u5.IRON_GOAL <= a2.ironPicked or a2.woolBought then
        markDone(1, "done")
    end

    if a2.woolBought then
        markDone(2, "done")
    end

    if (math.max(1, a2.coverTotal)) <= a2.coverFilled then
        markDone(3, "done")
    elseif u127.step == 3 then
        local v1 = a2.now - u127.stepEnteredAt

        if (a2.coverGoodEnoughSeconds or 75) <= v1 then
            local coverFilled = a2.coverFilled

            if (a2.coverGoodEnoughMin or 4) <= coverFilled then
                markDone(3, "good_enough")
            elseif a2.pastBridgeEntry
                or a2.onNeighborIsland
                or a2.neighborBedBroken
                or a2.neighborEliminated then
                markSkipped(3, "skipped")
            end
        elseif a2.pastBridgeEntry
            or a2.onNeighborIsland
            or a2.neighborBedBroken
            or a2.neighborEliminated then
            markSkipped(3, "skipped")
        end
    elseif a2.pastBridgeEntry
        or a2.onNeighborIsland
        or a2.neighborBedBroken
        or a2.neighborEliminated then
        markSkipped(3, "skipped")
    end

    if a2.onNeighborIsland or a2.neighborBedBroken or a2.neighborEliminated then
        markDone(4, "done")
    end

    if a2.neighborEliminated then
        markDone(5, "done")
    end

    local v2 = 6
    local STEP_COUNT = u5.STEP_COUNT

    for i = 1, STEP_COUNT do
        if not u5.hasBit(u127.doneMask, i) and not u5.hasBit(u127.skippedMask, i) then
            v2 = i
            break
        end
    end

    if v2 ~= u127.step then
        u127.step = v2
        u127.stepEnteredAt = a2.now
    end

    v2 = a2.timeoutSeconds or 240

    if a2.dismissed then
        u127.letGo = true
        u127.step = 6
        u127.letGoReason = "dismissed"

        table.insert(
            u159,
            {kind = "let_go", reason = "dismissed"}
        )
    elseif a2.neighborEliminated then
        u127.letGo = true
        u127.step = 6
        u127.letGoReason = "neighbor_out"

        table.insert(
            u159,
            {kind = "let_go", reason = "neighbor_out"}
        )
    elseif v2 <= a2.matchElapsed then
        u127.letGo = true
        u127.step = 6
        u127.letGoReason = "timeout"

        table.insert(
            u159,
            {kind = "let_go", reason = "timeout"}
        )
    end

    return u127, u159
end

function u5.encodeCells(a1) -- Line: 519; upvalues: Grid (val); types: a1: table
    local v1 = table.create(#a1)

    for i, j in a1 do
        v1[i] = (Grid.key(j))
    end

    return table.concat(v1, ";")
end

function u5.decodeCells(a1) -- Line: 527; upvalues: Grid (val)
    local v1 = {}

    if type(a1) == "string" and a1 ~= "" then
        for i in string.gmatch(a1, "[^;]+") do
            table.insert(v1, (Grid.fromKey(i)))
        end

        return v1
    end

    return v1
end

return table.freeze(u5)