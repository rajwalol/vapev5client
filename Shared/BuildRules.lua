-- Script path: game:GetService("ReplicatedStorage").Shared.BuildRules
-- Decompile time: 34.70 ms

local Blocks = require(script.Parent.Blocks)
local BridgeArena = require(script.Parent.BridgeArena)
local Config = require(script.Parent.Config)
local Grid = require(script.Parent.Grid)
local u20 = {UNDER = 4}
u20.VOID_FEET_Y = math.ceil(Config.VOID_Y / Grid.SIZE - 0.5)
u20.MIN_FLOOR = math.floor(Config.VOID_Y / Grid.SIZE) - 1

function u20.floorFor(a1) -- Line: 25; upvalues: Config (val), u20 (val); types: a1: table
    local BUILD_MIN_Y = Config.BUILD_MIN_Y

    for i, j in a1 do
        BUILD_MIN_Y = math.min(BUILD_MIN_Y, j.Y - u20.UNDER)
    end

    return (math.max(BUILD_MIN_Y, u20.MIN_FLOOR))
end

function u20.allowed(a1, a2, a3, a4, a5, a6)
    -- Line: 38
    -- upvalues: BridgeArena (val), Config (val)
    -- types: a1: vector, a2: number, a3: table, a4: number?, a5: userdata?, a6: string?
    local Y_2, v1

    if a6 ~= "bridge_1v1" and a6 ~= "bridge_2v2" then
        if not (Config.BUILD_MAX_Y < a1.Y) then
            Y_2 = a1.Y

            if not (Y_2 < (a4 or Config.BUILD_MIN_Y)) then
                if not a5 then
                    if a2 < math.max(math.abs(a1.X), (math.abs(a1.Z))) then
                        return false
                    end

                    for i, j in a3 do
                        v1 = a1 - j.cell

                        if (math.abs(v1.X)) <= j.radius
                            and (math.abs(v1.Z)) <= j.radius
                            and -1 <= v1.Y
                            and v1.Y <= 2 then
                            return false
                        end
                    end

                    return true
                end

                if not (a5.X < (math.abs(a1.X)))
                    and not (a5.Y < (math.abs(a1.Z))) then
                    for k, n in a3 do
                        v1 = a1 - n.cell

                        if (math.abs(v1.X)) <= n.radius
                            and (math.abs(v1.Z)) <= n.radius
                            and -1 <= v1.Y
                            and v1.Y <= 2 then
                            return false
                        end
                    end

                    return true
                end

                return false
            end
        end

        return false
    end

    if not BridgeArena.canPlace(a1.X, a1.Y, a1.Z) then
        return false
    end

    if not (Config.BUILD_MAX_Y < a1.Y) then
        Y_2 = a1.Y

        if not (Y_2 < (a4 or Config.BUILD_MIN_Y)) then
            if not a5 then
                if a2 < math.max(math.abs(a1.X), (math.abs(a1.Z))) then
                    return false
                end

                for m, i5 in a3 do
                    v1 = a1 - i5.cell

                    if (math.abs(v1.X)) <= i5.radius
                        and (math.abs(v1.Z)) <= i5.radius
                        and -1 <= v1.Y
                        and v1.Y <= 2 then
                        return false
                    end
                end

                return true
            end

            if not (a5.X < (math.abs(a1.X)))
                and not (a5.Y < (math.abs(a1.Z))) then
                for i6, i7 in a3 do
                    v1 = a1 - i7.cell

                    if (math.abs(v1.X)) <= i7.radius
                        and (math.abs(v1.Z)) <= i7.radius
                        and -1 <= v1.Y
                        and v1.Y <= 2 then
                        return false
                    end
                end

                return true
            end

            return false
        end
    end

    return false
end

function u20.replaceable(a1) -- Line: 88; types: a1: string
    local v1 = true

    if a1 ~= "water" then
        v1 = a1 == "fire"
    end

    return v1
end

function u20.solid(a1) -- Line: 93; upvalues: Blocks (val); types: a1: string?
    if a1 == nil then
        return false
    end

    if a1 == "bed" then
        return true
    end

    local v1 = Blocks.get(a1)
    local solid = false

    if v1 ~= nil then
        solid = v1.solid
    end

    return solid
end

local function faceTangents(a1) -- Line: 105; types: a1: vector
    if a1.X ~= 0 then
        return Vector3.new(0, 1, 0), (Vector3.new(0, 0, 1))
    end

    if a1.Y ~= 0 then
        return Vector3.new(1, 0, 0), (Vector3.new(0, 0, 1))
    end

    return Vector3.new(1, 0, 0), (Vector3.new(0, 1, 0))
end

local u40 = Grid.SIZE * 0.42
local u47 = (Config.movement.eyeHeight - Config.movement.sneakEyeHeight) * Grid.SIZE

local function clearTo(a1, a2, a3, a4)
    -- Line: 119
    -- upvalues: Grid (val)
    -- types: a1: table, a2: vector, a3: vector, a4: vector
    local v1, v2 = a1.cast(a2, a4)
    return not v1 or Grid.toCell(v1 - (v2 or Vector3.new(0, 0, 0)) * 0.05) == a3
end

function u20.canSee(a1, a2, a3)
    -- Line: 128
    -- upvalues: Grid (val), u20 (val), u40 (val)
    -- types: a1: table, a2: vector, a3: vector
    local v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11
    local v12 = {}

    for i, j in Grid.FACES do
        if not u20.solid(a1.get(a3 + j)) then
            table.insert(v12, j)
        end
    end

    if #v12 == 0 then
        return false
    end

    local v13 = Grid.toWorld(a3)
    local v14 = Grid.SIZE / 2 - 0.05
    local v15, v16 = a1.cast(a2, v13)

    if not v15 or Grid.toCell(v15 - (v16 or Vector3.new(0, 0, 0)) * 0.05) == a3 then
        return true
    end

    v15 = nil
    v16 = nil
    local v17, v18, v19 = a1, a2, a3

    for k, n in v12, v15, v16 do
        v3, v4 = v17.cast(v18, v13 + n * v14)

        if not v3 or Grid.toCell(v3 - (v4 or Vector3.new(0, 0, 0)) * 0.05) == v19 then
            return true
        end
    end

    v15 = nil
    v16 = nil

    for m, i5 in v12, v15, v16 do
        v1 = v13 + i5 * v14

        if i5.X ~= 0 then
            v2 = Vector3.new(0, 1, 0)
            v3 = Vector3.new(0, 0, 1)
        elseif i5.Y == 0 then
            v2 = Vector3.new(1, 0, 0)
            v3 = Vector3.new(0, 1, 0)
        else
            v2 = Vector3.new(1, 0, 0)
            v3 = Vector3.new(0, 0, 1)
        end

        v4 = {-1, 1}
        v5 = nil
        v6 = nil

        for i6, i7 in v4, v5, v6 do
            v7 = {-1, 1}
            v8 = nil
            v9 = nil

            for i8, i9 in v7, v8, v9 do
                v10, v11 = v17.cast(v18, v1 + v2 * (i7 * u40) + v3 * (i9 * u40))

                if not v10
                    or Grid.toCell(v10 - (v11 or Vector3.new(0, 0, 0)) * 0.05) == v19 then
                    return true
                end
            end
        end
    end

    return false
end

function u20.canSeeBody(a1, a2, a3)
    -- Line: 167
    -- upvalues: u20 (val), u47 (val)
    -- types: a1: table, a2: vector, a3: vector
    if u20.canSee(a1, a2, a3)
        or u20.canSee(a1, a2 - Vector3.new(0, u47, 0), a3) then
        return true
    end

    return u20.canSee(a1, a2 - Vector3.new(0, 2.5, 0), a3)
end

function u20.canPlace(a1, a2, a3, a4, a5)
    -- Line: 181
    -- upvalues: u20 (val), Blocks (val)
    -- types: a1: table, a2: vector, a3: vector, a4: vector, a5: string?
    local v1 = a1.get(a3)

    if v1 and not u20.replaceable(v1) then
        return false
    end

    if not a1.allowed(a3) then
        return false
    end

    v1 = a1.get(a3 - a4)

    if v1 and not u20.replaceable(v1) then
        local v2, v3, v4, v5
        local v6 = if not a5 then nil else Blocks.get(a5)

        if v6 and v6.thin then
            if a4.Y == 0 and u20.solid(v1) then
                v2, v3, v4, v5 = a1, a2, a3, a4
                return u20.canSee(v2, v3, v4 - v5)
            end

            return false
        end

        if v6 then
            if v6.solid then
                if a1.inside(a3) then
                    return false
                end
            end
        end

        v2, v3, v4, v5 = a1, a2, a3, a4

        return u20.canSee(v2, v3, v4 - v5)
    end

    return false
end

function u20.encode(a1) -- Line: 205; types: a1: table
    local v1 = {}

    for i, j in a1 do
        table.insert(v1, (("%*,%*,%*,%*"):format(j.cell.X, j.cell.Y, j.cell.Z, j.radius)))
    end

    return table.concat(v1, ";")
end

function u20.decode(a1) -- Line: 213; types: a1: string
    local v1, v2, v3, v4, v5, v6, v7, v8
    local v9 = {}

    for i in string.gmatch(a1, "[^;]+") do
        v6, v7, v8, v1 = string.match(i, "^(-?[%d.]+),(-?[%d.]+),(-?[%d.]+),([%d.]+)$")
        v2 = tonumber(v6)
        v3 = tonumber(v7)
        v4 = tonumber(v8)
        v5 = tonumber(v1)

        if v2 and v3 and v4 and v5 then
            table.insert(
                v9,
                {cell = Vector3.new(v2, v3, v4), radius = v5}
            )
        end
    end

    return v9
end

return table.freeze(u20)