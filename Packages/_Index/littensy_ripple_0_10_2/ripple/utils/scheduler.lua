-- Script path: game:GetService("ReplicatedStorage").Packages._Index["littensy_ripple@0.10.2"].ripple.utils.scheduler
-- Decompile time: 5.19 ms

return function(a1, a2) -- Line: 10; types: a1: string, a2: function
    local u2 = {}
    local u3 = 0
    local u4 = nil

    local function remove(a1) -- Line: 18; upvalues: u2 (val), u3 (ref); types: a1: userdata
        local v1 = table.find(u2, a1)

        if v1 then
            u2[v1] = u2[u3]
            u2[u3] = nil
            u3 = u3 - 1
        end
    end

    return {
        states = u2,
        update = function(a1, a2_2) -- Line: 34; upvalues: a2 (val), remove (val); types: a1: userdata, a2_2: number
            return a2(a1, a2_2, remove)
        end,
        step = function(a1) -- Line: 28; upvalues: u3 (ref), a2 (val), u2 (val), remove (val); types: a1: number
            for i = u3, 1, -1 do
                a2(u2[i], a1, remove)
            end
        end,
        add = function(a1_2)
            -- Line: 38
            -- upvalues: u2 (val), u3 (ref), u4 (ref), a1 (val), a2 (val), remove (val)
            -- types: a1_2: userdata
            if table.find(u2, a1_2) then
                return
            end

            table.insert(u2, a1_2)

            u3 = u3 + 1

            if game and not u4 then
                u4 = (game:GetService("RunService")).Heartbeat:Connect(function(a1_2)
                    -- Line: 50
                    -- upvalues: a1 (upval), u3 (upval), a2 (upval), u2 (upval), remove (upval), u4 (upval)
                    debug.profilebegin((("Ripple%*"):format(a1)))

                    for i = u3, 1, -1 do
                        a2(u2[i], a1_2, remove)
                    end

                    debug.profileend()

                    if u4 and u3 == 0 then
                        u4:Disconnect()

                        u4 = nil
                    end
                end)
            end
        end,
        remove = remove,
        clear = function() -- Line: 62; upvalues: u2 (val), u3 (ref)
            table.clear(u2)

            u3 = 0
        end,
    }
end