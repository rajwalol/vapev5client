-- Script path: game:GetService("ReplicatedStorage").Shared.DefaultFov
-- Decompile time: 2.96 ms

local u0 = {KEY = "default_fov"}
u0.ARMS = table.freeze({control = 70, wide_85 = 85, pro_95 = 95, quake_105 = 105})

function u0.fovForArm(a1) -- Line: 19; upvalues: u0 (val); types: a1: string?
    if type(a1) == "string" then
        local v1 = u0.ARMS[a1]

        if v1 ~= nil then
            return v1
        end
    end

    return 70
end

function u0.isUntouched(a1, a2) -- Line: 29; types: a1: number?, a2: boolean?
    local v1 = not a2

    if v1 then
        v1 = true

        if a1 ~= nil then
            v1 = (math.abs(a1 - 70)) < 0.5
        end
    end

    return v1
end

function u0.resolve(a1, a2, a3) -- Line: 33; upvalues: u0 (val); types: a1: string?, a2: number?, a3: boolean?
    if u0.isUntouched(a2, a3) then
        return u0.fovForArm(a1)
    end

    return a2 or 70
end

return u0