-- Script path: game:GetService("ReplicatedStorage").Shared.Damage
-- Decompile time: 53.20 ms

local Avatar = require(script.Parent.Avatar)
local Config = require(script.Parent.Config)
local Grid = require(script.Parent.Grid)
local PlayerPhysics = require(script.Parent.PlayerPhysics)
local u20 = {}

function u20.melee(a1, a2, a3) -- Line: 16; upvalues: Config (val); types: a1: number, a2: boolean, a3: boolean
    local v1 = a1

    if a3 then
        v1 = v1 * Config.combat.critMultiplier
    end

    return v1 + (if not a2 then 0 else Config.combat.sharpnessBonus)
end

function u20.reduction(a1, a2) -- Line: 26; upvalues: Config (val); types: a1: string?, a2: number
    local combat = Config.combat
    return (math.clamp((math.clamp(a1 and combat.armorReduction[a1] or 0, 0, combat.maxArmorReduction)) + (math.max(0, a2)) * combat.protectionPerLevel, 0, combat.maxReduction))
end

function u20.afterArmor(a1, a2, a3) -- Line: 33; upvalues: u20 (val); types: a1: number, a2: string?, a3: number
    return a1 * (1 - u20.reduction(a2, a3))
end

function u20.blocked(a1) -- Line: 39; upvalues: Config (val); types: a1: number
    return (math.min(a1, (Config.combat.blockedBase + a1) * 0.5))
end

function u20.fall(a1) -- Line: 44; upvalues: Config (val); types: a1: number
    return (math.max(0, (math.ceil(a1 / 3 - Config.health.fallSafeBlocks - 0.05))))
        * Config.health.fallDamagePerBlock
end

function u20.bowPower(a1) -- Line: 51; types: a1: number
    local v1 = math.floor((math.clamp(a1, 0, 2)) * 20 + 1e-06) / 20
    return (math.min(1, (v1 * v1 + v1 * 2) / 3))
end

function u20.canShoot(a1) -- Line: 56; types: a1: number
    return a1 >= 0.1
end

function u20.arrow(a1, a2, a3, a4, a5)
    -- Line: 63
    -- upvalues: Config (val), Grid (val)
    -- types: a1: number, a2: boolean, a3: number, a4: number?, a5: number?
    local bow = Config.combat.bow
    local damage = a5 or bow.damage

    if a4 and a4 > 0 then
        damage = damage + (bow.powerPerLevel * a4 + 0.5)
    end

    local v1 = math.ceil((math.max(0, a1)) / (Grid.SIZE * 20) * damage - 1e-09)

    if a2 then
        v1 = v1
            + math.floor((math.clamp(a3, 0, 0.999999)) * ((math.floor(v1 / 2)) + bow.critBonus))
    end

    return v1 * Config.health.max / 20
end

function u20.newImmunity() -- Line: 87
    return {since = (-1 / 0), last = 0}
end

function u20.hurt(a1, a2, a3)
    -- Line: 93
    -- upvalues: Config (val), PlayerPhysics (val)
    -- types: a1: table, a2: number, a3: number
    if not (a3 - a1.since < Config.combat.hurtResistantTicks / 2 * PlayerPhysics.TICK) then
        a1.since = a3
        a1.last = a2

        return a2, true
    end

    if a2 <= a1.last then
        return 0, false
    end

    local v1 = a2 - a1.last
    a1.last = a2

    return v1, false
end

function u20.knockback(a1) -- Line: 113; upvalues: Config (val); types: a1: vector
    local combat = Config.combat
    local v1 = Vector3.new(a1.X, 0, a1.Z)

    return (if not (0.0001 < v1.Magnitude) then Vector3.new(0, 0, 1) else v1.Unit)
        * combat.knockbackHorizontal
        + Vector3.new(0, combat.knockbackVertical, 0)
end

function u20.explosionPush(a1, a2, a3, a4) -- Line: 127; types: a1: vector, a2: number, a3: number, a4: number?
    local Unit
    local Magnitude = a1.Magnitude

    if a2 <= Magnitude then
        return (Vector3.new(0, 0, 0))
    end

    return Vector3.new((if not (Magnitude > 0.1) then Vector3.new(0, 1, 0) else a1.Unit).X, math.max(Unit.Y, 0) + 0.6, Unit.Z).Unit
        * a3
        * (1 - (Magnitude / a2) ^ (a4 or 1))
end

function u20.knockbackBonus(a1, a2) -- Line: 140; upvalues: Config (val); types: a1: vector, a2: number
    local v1 = Vector3.new(a1.X, 0, a1.Z)

    if not (a2 <= 0) and not (v1.Magnitude < 0.0001) then
        local combat = Config.combat
        return v1.Unit * combat.knockbackEnchant * a2
            + Vector3.new(0, combat.knockbackEnchantVertical, 0)
    end

    return nil
end

function u20.punchBonus(a1, a2) -- Line: 151; upvalues: Config (val); types: a1: vector, a2: number
    local v1 = Vector3.new(a1.X, 0, a1.Z)

    if not (a2 <= 0) and not (v1.Magnitude < 0.0001) then
        local combat = Config.combat
        return v1.Unit * combat.punchEnchant * a2
            + Vector3.new(0, combat.knockbackEnchantVertical, 0)
    end

    return nil
end

function u20.partialBonus(a1) -- Line: 162; types: a1: vector?
    if not a1 then
        return nil
    end

    local v1 = Vector3.new(a1.X, 0, a1.Z)

    if 1e-06 < v1.Magnitude then
        return v1
    end

    return nil
end

local function finite(a1) -- Line: 170; types: a1: vector
    local v1 = false

    if a1.X == a1.X then
        v1 = false

        if a1.Y == a1.Y then
            v1 = false

            if a1.Z == a1.Z then
                v1 = a1.Magnitude < (1 / 0)
            end
        end
    end

    return v1
end

function u20.clampLook(a1, a2) -- Line: 177; upvalues: Config (val); types: a1: vector, a2: vector
    local combat = Config.combat
    local v1 = Vector3.new(a2.X, 0, a2.Z)
    local v2 = false

    if a1.X == a1.X then
        v2 = false

        if a1.Y == a1.Y then
            v2 = false

            if a1.Z == a1.Z then
                v2 = a1.Magnitude < (1 / 0)
            end
        end
    end

    if v2 then
        v2 = false

        if a2.X == a2.X then
            v2 = false

            if a2.Y == a2.Y then
                v2 = false

                if a2.Z == a2.Z then
                    v2 = a2.Magnitude < (1 / 0)
                end
            end
        end

        if v2 and not (a1.Magnitude < 0.5) and not (v1.Magnitude < 0.01) then
            local Unit = a1.Unit
            local v3 = math.atan2(v1.X, v1.Z)
            v1 = Vector3.new(Unit.X, 0, Unit.Z)
            local v4 = if not (0.01 < v1.Magnitude) then
                v3
            else
                math.atan2(v1.X, v1.Z)
            v1 = math.rad(combat.maxLookYaw)
            local v5 = v3
                + math.clamp((v4 - v3 + 3.141592653589793) % 6.283185307179586 - 3.141592653589793, -v1, v1)
            v4 = math.rad(combat.maxLookPitch)
            v3 = math.clamp(math.asin((math.clamp(Unit.Y, -1, 1))), -v4, v4)

            return (Vector3.new((math.sin(v5)) * math.cos(v3), math.sin(v3), (math.cos(v5)) * (math.cos(v3))))
        end
    end

    return nil
end

function u20.clampLookRecent(a1, a2) -- Line: 196; upvalues: u20 (val); types: a1: vector, a2: table
    local v1, v2
    local v3 = false

    if a1.X == a1.X then
        v3 = false

        if a1.Y == a1.Y then
            v3 = false

            if a1.Z == a1.Z then
                v3 = a1.Magnitude < (1 / 0)
            end
        end
    end

    if not v3 then
        return nil
    end

    v3 = Vector3.new(a1.X, 0, a1.Z)
    local v4 = if not (0.0001 < v3.Magnitude) then nil else math.atan2(v3.X, v3.Z)
    v3 = nil
    local v5 = (1 / 0)
    local v6 = nil
    local v7 = nil

    for i, j in a2, v6, v7 do
        v1 = Vector3.new(j.X, 0, j.Z)
        v2 = false

        if j.X == j.X then
            v2 = false

            if j.Y == j.Y then
                v2 = false

                if j.Z == j.Z then
                    v2 = j.Magnitude < (1 / 0)
                end
            end
        end

        if v2 and 0.01 <= v1.Magnitude then
            v2 = if not v4 then
                0
            else
                math.abs(((math.atan2(v1.X, v1.Z)) - v4 + 3.141592653589793) % 6.283185307179586 - 3.141592653589793)

            if v2 < v5 then
                v3 = j
                v5 = v2
            end
        end
    end

    if v3 then
        return (u20.clampLook(a1, v3))
    end

    return nil
end

function u20.bodyBox(a1)
    -- Line: 229
    -- upvalues: PlayerPhysics (val), Grid (val), Config (val), Avatar (val)
    -- types: a1: vector
    local v1 = PlayerPhysics.HALF_WIDTH * Grid.SIZE + Config.combat.hitBorder
    local v2 = a1.Y - Avatar.ROOT_TO_FEET
    local hitBorder = Config.combat.hitBorder

    return {
        min = Vector3.new(a1.X - v1, v2 - hitBorder, a1.Z - v1),
        max = Vector3.new(a1.X + v1, v2 + PlayerPhysics.HEIGHT * Grid.SIZE + hitBorder, a1.Z + v1),
    }
end

function u20.boundsBox(a1, a2) -- Line: 241; upvalues: Config (val); types: a1: userdata, a2: vector
    local v1 = a1.RightVector * a2.X / 2
    local v2 = a1.UpVector * a2.Y / 2
    local v3 = a1.LookVector * a2.Z / 2
    local hitBorder = Config.combat.hitBorder
    local v4 = Vector3.new((math.abs(v1.X)) + math.abs(v2.X) + math.abs(v3.X) + hitBorder, (math.abs(v1.Y)) + math.abs(v2.Y) + math.abs(v3.Y) + hitBorder, (math.abs(v1.Z)) + math.abs(v2.Z) + (math.abs(v3.Z)) + hitBorder)

    return {min = a1.Position - v4, max = a1.Position + v4}
end

function u20.eye(a1, a2)
    -- Line: 254
    -- upvalues: Config (val), Grid (val), Avatar (val)
    -- types: a1: vector, a2: boolean
    local movement = Config.movement
    return (Vector3.new(a1.X, a1.Y - Avatar.ROOT_TO_FEET + (if not a2 then movement.eyeHeight else movement.sneakEyeHeight) * Grid.SIZE, a1.Z))
end

function u20.swingEye(a1, a2, a3) -- Line: 264; upvalues: u20 (val); types: a1: vector, a2: vector, a3: number
    local v1 = u20.eye(a1, true)
    local v2 = u20.eye(a1, false)
    local v3 = false

    if a2.X == a2.X then
        v3 = false

        if a2.Y == a2.Y then
            v3 = false

            if a2.Z == a2.Z then
                v3 = a2.Magnitude < (1 / 0)
            end
        end
    end

    if v3 then
        v3 = false

        if a1.X == a1.X then
            v3 = false

            if a1.Y == a1.Y then
                v3 = false

                if a1.Z == a1.Z then
                    v3 = a1.Magnitude < (1 / 0)
                end
            end
        end

        if v3 then
            v3 = Vector3.new(a1.X, math.clamp(a2.Y, v1.Y, v2.Y), a1.Z)
            v2 = a2 - v3
            v1 = math.max(0, a3)

            if v2.Magnitude <= v1 then
                return a2
            end

            return v3 + v2.Unit * v1
        end
    end

    return v2
end

local function slab(a1, a2, a3, a4, a5, a6)
    -- Line: 279
    -- types: a1: number, a2: number, a3: number, a4: number, a5: number, a6: number
    if (math.abs(a2)) < 1e-09 then
        if not (a1 < a3) and not (a4 < a1) then
            return a5, a6
        end

        return (1 / 0), (-1 / 0)
    end

    local v1 = (a3 - a1) / a2
    local v2 = (a4 - a1) / a2

    if v2 < v1 then
        local v3 = v2
        v2 = v1
        v1 = v3
    end

    return (math.max(a5, v1)), (math.min(a6, v2))
end

function u20.rayBox(a1, a2, a3) -- Line: 295; types: a1: vector, a2: vector, a3: table
    local v1, v2, v3, v4
    local v5 = 0
    local v6 = (1 / 0)
    local X = a1.X
    local X_2 = a2.X
    local X_3 = a3.min.X
    local X_4 = a3.max.X
    local v7 = math.abs(X_2)

    if not (v7 < 1e-09) then
        v7 = (X_3 - X) / X_2
        v1 = (X_4 - X) / X_2

        if v1 < v7 then
            v2 = v1
            v1 = v7
            v7 = v2
        end

        v3 = math.max(v5, v7)
        v4 = math.min(v6, v1)
    elseif X < X_3 then
        v3 = (1 / 0)
        v4 = (-1 / 0)
    elseif not (X_4 < X) then
        v3 = v5
        v4 = v6
    else
        v3 = (1 / 0)
        v4 = (-1 / 0)
    end

    v5 = v3
    v6 = v4
    local Y = a1.Y
    local Y_2 = a2.Y
    local Y_3 = a3.min.Y
    local Y_4 = a3.max.Y
    v7 = math.abs(Y_2)

    if not (v7 < 1e-09) then
        v7 = (Y_3 - Y) / Y_2
        v1 = (Y_4 - Y) / Y_2

        if v1 < v7 then
            v2 = v1
            v1 = v7
            v7 = v2
        end

        v3 = math.max(v5, v7)
        v4 = math.min(v6, v1)
    elseif Y < Y_3 then
        v3 = (1 / 0)
        v4 = (-1 / 0)
    elseif not (Y_4 < Y) then
        v3 = v5
        v4 = v6
    else
        v3 = (1 / 0)
        v4 = (-1 / 0)
    end

    v5 = v3
    v6 = v4
    local Z = a1.Z
    local Z_2 = a2.Z
    local Z_3 = a3.min.Z
    local Z_4 = a3.max.Z
    v7 = math.abs(Z_2)

    if not (v7 < 1e-09) then
        v7 = (Z_3 - Z) / Z_2
        v1 = (Z_4 - Z) / Z_2

        if v1 < v7 then
            v2 = v1
            v1 = v7
            v7 = v2
        end

        v3 = math.max(v5, v7)
        v4 = math.min(v6, v1)
    elseif Z < Z_3 then
        v3 = (1 / 0)
        v4 = (-1 / 0)
    elseif not (Z_4 < Z) then
        v3 = v5
        v4 = v6
    else
        v3 = (1 / 0)
        v4 = (-1 / 0)
    end

    v5 = v3

    if v4 < v5 then
        return nil
    end

    return v5
end

function u20.boxGap(a1, a2) -- Line: 307; types: a1: vector, a2: table
    local v1 = math.max(a2.min.X - a1.X, 0, a1.X - a2.max.X)
    local v2 = math.max(a2.min.Y - a1.Y, 0, a1.Y - a2.max.Y)
    local v3 = math.max(a2.min.Z - a1.Z, 0, a1.Z - a2.max.Z)

    return (math.sqrt(v1 * v1 + v2 * v2 + v3 * v3))
end

function u20.lagBoxes(a1, a2, a3)
    -- Line: 319
    -- upvalues: Config (val), u20 (val)
    -- types: a1: vector, a2: vector, a3: table
    local combat = Config.combat
    local v1 = u20.bodyBox(a2)
    local v2 = {v1}

    if #a3 > 0
        and (u20.boxGap(a1, v1))
            <= combat.reach + combat.reachLeniency + combat.rewindReach then
        for i, j in a3 do
            table.insert(v2, (u20.bodyBox(j)))
        end
    end

    return v2
end

function u20.firstHit(a1, a2, a3, a4)
    -- Line: 333
    -- upvalues: u20 (val)
    -- types: a1: vector, a2: vector, a3: table, a4: number
    local v1
    local v2 = nil
    local v3 = (1 / 0)

    for i, j in a3 do
        v1 = u20.rayBox(a1, a2, j)

        if v1 and v1 <= a4 and v1 < v3 then
            v2 = i
            v3 = v1
        end
    end

    return v2, v3
end

return table.freeze(u20)