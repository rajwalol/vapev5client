-- Script path: game:GetService("ReplicatedStorage").Shared.GiftPriceCheck
-- Decompile time: 3.76 ms

return {
    parseLevels = function(a1) -- Line: 11
        local PriceLevel, UserId
        local v1 = {}

        if type(a1) ~= "table" then
            return v1
        end

        local v2 = nil
        local v3 = nil

        for i, j in a1, v2, v3 do
            if type(j) == "table" then
                UserId = j.UserId or j.userId
                PriceLevel = j.PriceLevel or j.priceLevel

                if type(UserId) == "number" and type(PriceLevel) == "number" then
                    v1[UserId] = PriceLevel
                end
            elseif type(i) == "number" and type(j) == "number" then
                v1[i] = j
            end
        end

        return v1
    end,
    allowed = function(a1, a2, a3) -- Line: 33; types: a1: number?, a2: number?, a3: boolean?
        if a1 ~= nil and a2 ~= nil then
            if a1 < a2 then
                return false, "You can't gift to a player in a higher-priced region."
            end

            return true, nil
        end

        if a3 then
            return true, nil
        end

        return false, "Couldn't verify regional pricing right now. Try again in a moment."
    end,
}