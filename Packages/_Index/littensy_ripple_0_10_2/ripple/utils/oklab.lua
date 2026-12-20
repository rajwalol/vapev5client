-- Script path: game:GetService("ReplicatedStorage").Packages._Index["littensy_ripple@0.10.2"].ripple.utils.oklab
-- Decompile time: 9.21 ms

local function f(a1) -- Line: 22; types: a1: number
    if a1 >= 0.0031308 then
        return a1 ^ 0.4166666666666667 * 1.055 - 0.055
    end

    return a1 * 12.92
end

local function fInv(a1) -- Line: 26; types: a1: number
    if a1 >= 0.04045 then
        return ((a1 + 0.055) / 1.055) ^ 2.4
    end

    return a1 / 12.92
end

local function cbrt(a1) -- Line: 30; types: a1: number
    if a1 >= 0 then
        return a1 ^ 0.3333333333333333
    end

    return -(-a1) ^ 0.3333333333333333
end

return {
    fromSRGB = function(a1) -- Line: 34; types: a1: vector
        local x = a1.x
        local v1 = if not (x >= 0.04045) then x / 12.92 else ((x + 0.055) / 1.055) ^ 2.4
        local y = a1.y
        local v2 = if not (y >= 0.04045) then y / 12.92 else ((y + 0.055) / 1.055) ^ 2.4
        local z = a1.z
        local v3 = if not (z >= 0.04045) then z / 12.92 else ((z + 0.055) / 1.055) ^ 2.4
        local v4 = vector.create(v1, v2, v3)
        v3 = vector.dot(Vector3.new(0.4122214615345001, 0.5363325476646423, 0.05144599452614784), v4)
        v2 = if not (v3 >= 0) then -(-v3) ^ 0.3333333333333333 else v3 ^ 0.3333333333333333
        local v5 = vector.dot(Vector3.new(0.21190349757671356, 0.6806995272636414, 0.10739696025848389), v4)
        v3 = if not (v5 >= 0) then -(-v5) ^ 0.3333333333333333 else v5 ^ 0.3333333333333333
        local v6 = vector.dot(Vector3.new(0.08830246329307556, 0.2817188501358032, 0.6299787163734436), v4)
        v5 = if not (v6 >= 0) then -(-v6) ^ 0.3333333333333333 else v6 ^ 0.3333333333333333
        v1 = vector.create(v2, v3, v5)

        return (vector.create(vector.dot(Vector3.new(0.21045425534248352, 0.7936177849769592, -0.004072046838700771), v1), vector.dot(Vector3.new(1.9779984951019287, -2.4285922050476074, 0.4505937099456787), v1), (vector.dot(Vector3.new(0.025904037058353424, 0.7827717661857605, -0.8086757659912109), v1))))
    end,
    toSRGB = function(a1) -- Line: 51; types: a1: vector
        local v1 = vector.dot(Vector3.new(1, 0.3963377773761749, 0.21580375730991364), a1)
        local v2 = vector.dot(Vector3.new(1, -0.10556134581565857, -0.0638541728258133), a1)
        local v3 = vector.dot(Vector3.new(1, -0.08948417752981186, -1.2914855480194092), a1)
        local v4 = vector.create(v1, v2, v3)
        v1 = v4 * v4 * v4
        v3 = vector.dot(Vector3.new(4.076741695404053, -3.307711601257324, 0.23096993565559387), v1)
        local v5 = vector.dot(Vector3.new(-1.2684379816055298, 2.609757423400879, -0.34131938219070435), v1)
        local v6 = vector.dot(Vector3.new(-0.004196086432784796, -0.7034186124801636, 1.7076146602630615), v1)
        v4 = vector.create(v3, v5, v6)
        local x = v4.x
        v3 = if not (x >= 0.0031308) then x * 12.92 else x ^ 0.4166666666666667 * 1.055 - 0.055
        local y = v4.y
        v5 = if not (y >= 0.0031308) then y * 12.92 else y ^ 0.4166666666666667 * 1.055 - 0.055
        local z = v4.z

        return (vector.create(v3, v5, if not (z >= 0.0031308) then z * 12.92 else z ^ 0.4166666666666667 * 1.055 - 0.055))
    end,
}