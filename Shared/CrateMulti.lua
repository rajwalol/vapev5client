-- Script path: game:GetService("ReplicatedStorage").Shared.CrateMulti
-- Decompile time: 0.54 ms

return table.freeze({
    KEY = "crate_3_items",
    rollCount = function(a1) -- Line: 18; types: a1: string?
        if a1 == "test" then
            return 3
        end

        return 1
    end,
})