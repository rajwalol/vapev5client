-- Script path: game:GetService("ReplicatedStorage").Shared.SecondWind
-- Decompile time: 2.09 ms

local u0 = {
    KEY = "e2_second_wind",
    ARM = "test",
    UNDER_GAMES = 10,
    WINDOW = 300,
    DELAY = 5,
    ATTR = "SecondWind",
    LINE = "&eA free extra life for new players. &7Your bed is still gone!",
}

function u0.qualifies(a1) -- Line: 39; upvalues: u0 (val); types: a1: table
    local running = a1.running

    if running then
        running = a1.real

        if running then
            running = a1.final

            if running then
                running = false

                if a1.cause ~= "left" then
                    running = not a1.used

                    if running then
                        running = false

                        if 0 <= a1.matchSeconds then
                            running = false

                            if a1.matchSeconds <= u0.WINDOW then
                                running = false

                                if type(a1.gamesPlayed) == "number" then
                                    running = a1.gamesPlayed < u0.UNDER_GAMES
                                end
                            end
                        end
                    end
                end
            end
        end
    end

    return running
end

function u0.grants(a1, a2) -- Line: 52; upvalues: u0 (val); types: a1: string?, a2: table
    local v1 = false

    if a1 == u0.ARM then
        v1 = u0.qualifies(a2)
    end

    return v1
end

return u0