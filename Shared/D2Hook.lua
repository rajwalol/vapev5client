-- Script path: game:GetService("ReplicatedStorage").Shared.D2Hook
-- Decompile time: 2.95 ms

return {
    KEY = "r2_d2_hook",
    shouldShowCard = function(a1, a2) -- Line: 15; types: a1: string?, a2: boolean
        local v1 = false

        if a1 == "test" then
            v1 = a2 == true
        end

        return v1
    end,
    shouldPromptNotify = function(a1, a2, a3) -- Line: 20; types: a1: string?, a2: boolean, a3: boolean
        local v1 = false

        if a1 == "test" then
            v1 = false

            if a2 == true then
                v1 = not a3
            end
        end

        return v1
    end,
    previewText = function(a1, a2, a3) -- Line: 26; types: a1: number, a2: number, a3: string?
        local v1 = math.max(1, (math.floor(a1)))
        local v2 = math.max(0, (math.floor(a2)))

        return {
            title = "COME BACK TOMORROW",
            subtitle = if not a3 then
                if not a3 then
                    if not (v2 > 0) then
                        ("Day %* Daily Bonus"):format(v1)
                    else
                        ("Day %* Bonus: +%* coins"):format(v1, v2)
                else
                    ("Day %*: %*"):format(v1, a3)
            else
                if not (v2 > 0) then
                    if not a3 then
                        if not (v2 > 0) then
                            ("Day %* Daily Bonus"):format(v1)
                        else
                            ("Day %* Bonus: +%* coins"):format(v1, v2)
                    else
                        ("Day %*: %*"):format(v1, a3)
                else
                    ("Day %*: %* + %* coins"):format(v1, a3, v2),
        }
    end,
}