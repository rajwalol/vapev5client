-- Script path: game:GetService("ReplicatedStorage").Shared.Signal
-- Decompile time: 1.62 ms

return {
    new = function() -- Line: 15
        local u0 = {}
        local u1 = 0

        return {
            Connect = function(a1, a2) -- Line: 20; upvalues: u1 (ref), u0 (val); types: a1: table, a2: function
                u1 = u1 + 1
                local u4 = u1
                u0[u4] = a2

                return function() -- Line: 24; upvalues: u0 (upval), u4 (val)
                    u0[u4] = nil
                end
            end,
            Fire = function(a1, ...) -- Line: 29; upvalues: u0 (val); types: a1: table
                for i, j in table.clone(u0) do
                    task.spawn(j, ...)
                end
            end,
        }
    end,
}