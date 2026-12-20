-- Script path: game:GetService("ReplicatedStorage").Packages._Index["roblox_safe-flags@0.1.2"]["safe-flags"].createGetFInt
-- Decompile time: 1.67 ms

return function(a1, a2) -- Line: 1; types: a1: string, a2: number
    local success, err = pcall(function() -- Line: 2; upvalues: a1 (val), a2 (val)
        game:DefineFastInt(a1, a2)
    end)

    if not success and err:match("The current thread cannot call") then
        return function() -- Line: 7; upvalues: a2 (val)
            return a2
        end
    end

    return function() -- Line: 12; upvalues: a1 (val)
        return game:GetFastInt(a1)
    end
end