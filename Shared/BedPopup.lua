-- Script path: game:GetService("ReplicatedStorage").Shared.BedPopup
-- Decompile time: 4.79 ms

return {
    kind = function(a1) -- Line: 27; types: a1: table
        if a1.eliminated ~= true and a1.myTeam ~= nil then
            if a1.bedTeam ~= nil and a1.bedTeam == a1.myTeam then
                return "mine"
            end

            if a1.byBot == true then
                return nil
            end

            if a1.byUserId ~= nil then
                if a1.myUserId ~= nil and a1.byUserId == a1.myUserId then
                    return "byMe"
                end

                return nil
            end

            if a1.by ~= nil and a1.myName ~= nil and a1.by == a1.myName then
                return "byMe"
            end

            return nil
        end

        return nil
    end,
}