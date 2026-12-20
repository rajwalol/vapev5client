-- Script path: game:GetService("ReplicatedStorage").Shared.Feedback
-- Decompile time: 2.14 ms

local u0 = {MIN_GAMES = 3, MAX_LENGTH = 500}
u0.CATEGORIES = table.freeze({"general", "suggestion", "bug"})

function u0.available(a1, a2, a3, a4, a5)
    -- Line: 9
    -- upvalues: u0 (val)
    -- types: a1: number?, a2: boolean, a3: boolean, a4: boolean, a5: boolean
    local v1 = false

    if u0.MIN_GAMES <= (a1 or 0) then
        v1 = not a2 and not a3 and (not a4 or a5)
    end

    return v1
end

function u0.message(a1) -- Line: 19; upvalues: u0 (val)
    if type(a1) == "string" then
        local v1 = #a1

        if not (u0.MAX_LENGTH * 4 < v1) then
            v1 = utf8.len(a1)

            if v1 and not (u0.MAX_LENGTH < v1) and not a1:find("[%z\001-\008\011\012\014-\031\127]") then
                v1 = a1:match("^%s*(.-)%s*$")

                if v1 and ((v1:gsub("Â ", "")):gsub("â€[€-]", "")):find("%S") then
                    return v1
                end

                return nil
            end

            return nil
        end
    end

    return nil
end

return table.freeze(u0)