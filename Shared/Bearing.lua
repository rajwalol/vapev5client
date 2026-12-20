-- Script path: game:GetService("ReplicatedStorage").Shared.Bearing
-- Decompile time: 3.92 ms

return {
    sector = function(a1, a2) -- Line: 13; types: a1: number, a2: number?
        if a2
            and (math.abs((a1 - a2 * 0.7853981633974483 + 3.141592653589793) % 6.283185307179586 - 3.141592653589793))
                <= 0.5323254218582705 then
            return a2
        end

        return math.round(a1 / 0.7853981633974483) % 8
    end,
    angleTo = function(a1, a2, a3) -- Line: 25; types: a1: userdata, a2: vector, a3: vector
        local v1 = a3 - a2
        local LookVector = a1.LookVector
        local v2 = Vector3.new(LookVector.X, 0, LookVector.Z)

        if v2.Magnitude < 0.001 then
            local UpVector = a1.UpVector
            v2 = Vector3.new(UpVector.X, 0, UpVector.Z)
        end

        local Unit = v2.Unit

        return (math.atan2(v1:Dot((Vector3.new(-Unit.Z, 0, Unit.X))), (v1:Dot(Unit))))
    end,
}