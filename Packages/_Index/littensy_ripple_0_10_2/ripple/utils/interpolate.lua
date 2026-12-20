-- Script path: game:GetService("ReplicatedStorage").Packages._Index["littensy_ripple@0.10.2"].ripple.utils.interpolate
-- Decompile time: 9.94 ms

local u2 = require("./oklab")
require("../types")

return function(a1, a2, a3) -- Line: 6; upvalues: u2 (val); types: a3: number
    local v1 = typeof(a1)

    if v1 ~= "number" and v1 ~= "vector" and v1 ~= "Vector3" and v1 ~= "Vector2" then
        local v2, v3, v4

        if v1 == "Color3" then
            local fromSRGB = u2.fromSRGB
            local R = a1.R
            local G = a1.G
            local B = a1.B
            v2 = fromSRGB((vector.create(R, G, B)))
            local fromSRGB_2 = u2.fromSRGB
            local R_2 = a2.R
            local G_2 = a2.G
            local B_2 = a2.B
            v4 = u2.toSRGB(v2 + ((fromSRGB_2((vector.create(R_2, G_2, B_2)))) - v2) * a3)
            v3 = vector.max(v4, (Vector3.new(0, 0, 0)))

            return Color3.new(v3.x, v3.y, v3.z)
        end

        if v1 ~= "UDim2" and v1 ~= "CFrame" then
            local v5, v6

            if v1 == "UDim" then
                return UDim.new(math.lerp(a1.Scale, a2.Scale, a3), (math.lerp(a1.Offset, a2.Offset, a3)))
            end

            if v1 == "Rect" then
                return Rect.new(math.lerp(a1.Min.X, a2.Min.X, a3), math.lerp(a1.Min.Y, a2.Min.Y, a3), math.lerp(a1.Max.X, a2.Max.X, a3), (math.lerp(a1.Max.Y, a2.Max.Y, a3)))
            end

            if v1 ~= "table" then
                error((("Unsupported type for interpolation: %*"):format(v1)))
                return
            end

            v2 = a1
            v3 = nil
            v4 = nil
            local v7, v8 = a1, a3

            for i, j in a2, v3, v4 do
                v5 = v7[i]

                if v5 then
                    v6 = v5 + (j - v5) * v8

                    if v2[i] ~= v6 then
                        if v2 == v7 then
                            v2 = table.clone(v7)
                        end

                        v2[i] = v6
                    end
                end
            end

            return v2
        end

        return a1:Lerp(a2, a3)
    end

    return a1 + (a2 - a1) * a3
end