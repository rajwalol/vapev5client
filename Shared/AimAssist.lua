-- Script path: game:GetService("ReplicatedStorage").Shared.AimAssist
-- Decompile time: 8.00 ms

local u0 = {}

function u0.wrap(a1) -- Line: 23; types: a1: number
    return (a1 + 3.141592653589793) % 6.283185307179586 - 3.141592653589793
end

function u0.gap(a1, a2) -- Line: 27; upvalues: u0 (val)
    local v1 = math.atan2(-a1.X, -a1.Z)
    local v2 = math.asin((math.clamp(a1.Y, -1, 1)))
    local v3 = math.atan2(-a2.X, -a2.Z)
    local v4 = math.asin((math.clamp(a2.Y, -1, 1)))

    return (u0.wrap(v3 - v1)), v4 - v2
end

function u0.magnet(a1, a2, a3, a4) -- Line: 35; types: a1: number, a2: number, a3: table, a4: number
    local v1 = math.sqrt(a1 * a1 + a2 * a2)
    local v2 = math.rad(a3.cone)

    if not (v1 < math.rad(a3.dead)) and not (v2 <= v1) then
        local v3 = math.min(v1, (math.rad(a3.pull)) * (1 - v1 / v2) * a4)
        return a1 / v1 * v3, a2 / v1 * v3 * a3.pitch
    end

    return 0, 0
end

function u0.held(a1, a2, a3, a4) -- Line: 50; types: a1: number, a2: number, a3: table, a4: number
    local v1 = math.rad(a3.dead)
    local v2 = if not (math.abs(a1) < v1) then a1 else 0
    local v3 = if not (math.abs(a2 * a3.pitch) < v1) then a2 * a3.pitch else 0
    v1 = 1 - math.exp(-a3.rate * a4)
    v2 = v2 * v1
    v3 = v3 * v1
    v1 = math.sqrt(v2 * v2 + v3 * v3)
    local v4 = math.rad(a3.max) * a4

    if v4 < v1 then
        v2 = v2 / v1 * v4
        v3 = v3 / v1 * v4
    end

    return v2, v3
end

function u0.angle(a1, a2) -- Line: 69; types: a1: vector, a2: vector
    return (math.acos((math.clamp(a1:Dot(a2), -1, 1))))
end

function u0.boxPoint(a1, a2, a3, a4, a5)
    -- Line: 73
    -- types: a1: vector, a2: vector, a3: vector, a4: vector, a5: number
    local v1 = a3 + Vector3.new(1, 1, 1) * a5
    local v2 = a4 - Vector3.new(1, 1, 1) * a5
    local v3 = (a3 + a4) / 2
    v1 = v1:Min(v3)
    v2 = v2:Max(v3)

    return ((a1 + a2 * math.max(0, ((v3 - a1):Dot(a2)))):Max(v1)):Min(v2)
end

return u0