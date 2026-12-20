-- Script path: game:GetService("ReplicatedStorage").Shared.SkySpace
-- Decompile time: 0.93 ms

return {
    KEY = "sky_space",
    arm = function(a1, a2) -- Line: 5; types: a1: boolean
        if not a1 then
            return "control"
        end

        if a2 ~= "tray" and a2 ~= "focus" then
            return "control"
        end

        return a2
    end,
    visible = function(a1, a2, a3, a4) -- Line: 9; types: a1: string, a2: string, a3: boolean, a4: string
        local v1 = true

        if a1 ~= "control" then
            v1 = not a3 and a2 == a4
        end

        return v1
    end,
    mobile = function(a1) -- Line: 13; types: a1: string?
        local v1 = true

        if a1 ~= "Phone" then
            v1 = a1 == "Tablet"
        end

        return v1
    end,
}