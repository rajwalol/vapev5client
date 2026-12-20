-- Script path: game:GetService("ReplicatedStorage").Packages._Index["littensy_ripple@0.10.2"].ripple.utils.intermediate
-- Decompile time: 16.80 ms

local u2 = require("./merge")
local u5 = require("./oklab")
local u6 = {}

function u6.number(a1, a2) -- Line: 15; types: a1: table, a2: number
    a1[1] = a2
end

function u6.vector(a1, a2) -- Line: 18; types: a1: table, a2: vector
    a1[1] = a2
end

function u6.Vector3(a1, a2) -- Line: 21; types: a1: table, a2: vector
    a1[1] = a2
end

function u6.table(a1, a2) -- Line: 24; types: a1: table, a2: table
    for i, j in a2 do
        a1[i] = j
    end
end

function u6.Vector2(a1, a2) -- Line: 29; types: a1: table, a2: userdata
    a1[1] = (vector.create(a2.X, a2.Y, 0))
end

function u6.CFrame(a1, a2) -- Line: 32; types: a1: table, a2: Vector2
    a1[1] = a2.Position
    a1[2] = a2.XVector
    a1[3] = a2.YVector
    a1[4] = a2.ZVector
end

function u6.Color3(a1, a2) -- Line: 38; upvalues: u5 (val); types: a1: table, a2: Rect
    a1[1] = (u5.fromSRGB((vector.create(a2.R, a2.G, a2.B))))
end

function u6.UDim(a1, a2) -- Line: 41; types: a1: table, a2: UDim2
    a1[1] = (vector.create(a2.Scale, a2.Offset, 0))
end

function u6.UDim2(a1, a2) -- Line: 44; types: a1: table, a2: CFrame
    a1[1] = (vector.create(a2.X.Scale, a2.X.Offset, a2.Y.Scale))
    a1[2] = a2.Y.Offset
end

function u6.Rect(a1, a2) -- Line: 48; types: a1: table, a2: UDim
    a1[1] = (vector.create(a2.Min.X, a2.Min.Y, a2.Max.X))
    a1[2] = a2.Max.Y
end

local u17 = {}

function u17.number(a1) -- Line: 55; types: a1: table
    return a1[1]
end

function u17.vector(a1) -- Line: 58; types: a1: table
    return a1[1]
end

function u17.Vector3(a1) -- Line: 61; types: a1: table
    return a1[1]
end

function u17.table(a1) -- Line: 64; types: a1: table
    return table.clone(a1)
end

function u17.Vector2(a1) -- Line: 67; types: a1: table
    local v1 = a1[1]
    return Vector2.new(v1.x, v1.y)
end

function u17.CFrame(a1) -- Line: 71; types: a1: table
    return CFrame.fromMatrix(a1[1], a1[2], a1[3], a1[4]):Orthonormalize()
end

function u17.Color3(a1) -- Line: 74; upvalues: u5 (val); types: a1: table
    local v1 = u5.toSRGB(a1[1])
    local v2 = vector.max(v1, (Vector3.new(0, 0, 0)))

    return Color3.new(v2.x, v2.y, v2.z)
end

function u17.UDim(a1) -- Line: 78; types: a1: table
    local v1 = a1[1]
    return UDim.new(v1.x, (math.round(v1.y)))
end

function u17.UDim2(a1) -- Line: 82; types: a1: table
    local v1 = a1[1]
    return UDim2.new(v1.x, math.round(v1.y), v1.z, (math.round(a1[2])))
end

function u17.Rect(a1) -- Line: 87; types: a1: table
    local v1 = a1[1]
    return Rect.new(v1.x, v1.y, v1.z, a1[2])
end

return {
    create = function(a1) -- Line: 94; upvalues: u6 (val), u17 (val)
        local v1 = typeof(a1)
        local v2 = {}
        local v3 = u6[v1]
        local v4 = u17[v1]

        if not v3 or not v4 then
            error((("Unsupported type %* for Ripple animation value"):format(v1)))
        end

        v3(v2, a1)

        return {components = v2, value = a1, encode = v3, decode = v4}
    end,
    copy = function(a1) -- Line: 114; types: a1: table
        return {
            components = table.clone(a1.components),
            value = a1.value,
            encode = a1.encode,
            decode = a1.decode,
        }
    end,
    zero = function(a1) -- Line: 123; types: a1: table
        local components = a1.components

        for i in components do
            components[i] = components[i] * 0
        end

        a1.dirty = true

        return a1
    end,
    setValue = function(a1, a2) -- Line: 146; upvalues: u2 (val); types: a1: table
        local value

        if not a1.dirty then
            value = a1.value
        else
            value = a1.decode(a1.components)
            a1.value = value
            a1.dirty = nil
        end

        local v1 = if type(a2) ~= "table" then a2 else u2(value, a2)

        if v1 == value then
            return false
        end

        a1.encode(a1.components, v1)

        a1.value = v1
        a1.dirty = nil

        return true
    end,
    addValue = function(a1, a2) -- Line: 164; types: a1: table
        local components
        local v1 = {}

        a1.encode(v1, a2)

        for i, j in v1 do
            components = a1.components
            components[i] = components[i] + j
        end

        a1.dirty = true
    end,
    getValue = function(a1) -- Line: 142; types: a1: table
        if not a1.dirty then
            return a1.value
        end

        local v1 = a1.decode(a1.components)
        a1.value = v1
        a1.dirty = nil

        return v1
    end,
    recomputeValue = function(a1) -- Line: 135; types: a1: table
        local v1 = a1.decode(a1.components)
        a1.value = v1
        a1.dirty = nil

        return v1
    end,
    assign = function(a1, a2) -- Line: 176; types: a1: table, a2: table
        local value

        for i, j in a2.components do
            a1.components[i] = j
        end

        if not a2.dirty then
            value = a2.value
        else
            value = a2.decode(a2.components)
            a2.value = value
            a2.dirty = nil
        end

        a1.value = value
        a1.dirty = nil
    end,
    lerp = function(a1, a2, a3, a4) -- Line: 185; types: a1: table, a2: table, a3: table, a4: number
        local v1

        for i, j in a3.components do
            v1 = a2.components[i]
            a1.components[i] = v1 + (j - v1) * a4
        end

        a1.dirty = true
    end,
}