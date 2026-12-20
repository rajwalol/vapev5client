-- Script path: game:GetService("ReplicatedStorage").Packages._Index["littensy_ripple@0.10.2"].ripple.utils.signal
-- Decompile time: 2.42 ms

local u2 = require("./spawn")
return function() -- Line: 6; upvalues: u2 (val)
    local u0 = {}
    local u1 = 0

    return function(a1) -- Line: 10; upvalues: u0 (val), u1 (ref); types: a1: function
        table.insert(u0, a1)

        u1 = u1 + 1

        return function() -- Line: 14; upvalues: u0 (upval), a1 (val), u1 (upval)
            local v1 = table.find(u0, a1)

            if v1 then
                u0[v1] = u0[u1]
                u0[u1] = nil
                u1 = u1 - 1
            end
        end
    end,
        function(...) -- Line: 25; upvalues: u1 (ref), u2 (upval), u0 (val)
            for i = u1, 1, -1 do
                u2(u0[i], ...)
            end
        end
end