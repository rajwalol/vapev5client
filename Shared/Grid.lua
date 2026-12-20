-- Script path: game:GetService("ReplicatedStorage").Shared.Grid
-- Decompile time: 11.95 ms

local u0 = {SIZE = 3}
local u2 = {}
local u3 = 0

function u0.key(a1) -- Line: 18; upvalues: u2 (val), u3 (ref); types: a1: vector
    local v1 = u2[a1]

    if v1 then
        return v1
    end

    v1 = ("%*,%*,%*"):format(a1.X + 0, a1.Y + 0, a1.Z + 0)

    if u3 >= 200000 then
        table.clear(u2)

        u3 = 0
    end

    u2[a1] = v1
    u3 = u3 + 1

    return v1
end

function u0.fromKey(a1) -- Line: 34; types: a1: string
    local v1, v2, v3 = string.match(a1, "^(-?%d+),(-?%d+),(-?%d+)$")
    return (Vector3.new(tonumber(v1), tonumber(v2), (tonumber(v3))))
end

function u0.toCell(a1) -- Line: 40; upvalues: u0 (val); types: a1: vector
    local SIZE = u0.SIZE
    return (Vector3.new(math.floor(a1.X / SIZE + 0.5), math.floor(a1.Y / SIZE + 0.5), (math.floor(a1.Z / SIZE + 0.5))))
end

function u0.toWorld(a1) -- Line: 50; upvalues: u0 (val); types: a1: vector
    return a1 * u0.SIZE
end

u0.FACES = table.freeze({
    Vector3.new(1, 0, 0),
    Vector3.new(-1, 0, 0),
    Vector3.new(0, 1, 0),
    Vector3.new(0, -1, 0),
    Vector3.new(0, 0, 1),
    (Vector3.new(0, 0, -1)),
})

function u0.faceFromNormal(a1) -- Line: 65; types: a1: vector
    local v1 = math.abs(a1.X)
    local v2 = math.abs(a1.Y)
    local v3 = math.abs(a1.Z)

    if v2 <= v1 and v3 <= v1 then
        return (Vector3.new(math.sign(a1.X), 0, 0))
    end

    if v3 <= v2 then
        return (Vector3.new(0, math.sign(a1.Y), 0))
    end

    return (Vector3.new(0, 0, (math.sign(a1.Z))))
end

function u0.sphere(a1, a2) -- Line: 76; types: a1: vector, a2: number
    local v1
    local v2 = {}
    local v3 = math.ceil(a2)
    local v4, v5 = a1, a2

    for i = -v3, v3 do
        for j = -v3, v3 do
            for k = -v3, v3 do
                v1 = Vector3.new(i, j, k)

                if v1.Magnitude <= v5 then
                    table.insert(v2, v4 + v1)
                end
            end
        end
    end

    return v2
end

function u0.overlapsBox(a1, a2, a3) -- Line: 93; upvalues: u0 (val); types: a1: vector, a2: vector, a3: vector
    local v1 = u0.toWorld(a1)
    local v2 = u0.SIZE / 2
    local v3 = false

    if a2.X < v1.X + v2 then
        v3 = false

        if v1.X - v2 < a3.X then
            v3 = false

            if a2.Y < v1.Y + v2 then
                v3 = false

                if v1.Y - v2 < a3.Y then
                    v3 = false

                    if a2.Z < v1.Z + v2 then
                        v3 = v1.Z - v2 < a3.Z
                    end
                end
            end
        end
    end

    return v3
end

return (table.freeze(u0))