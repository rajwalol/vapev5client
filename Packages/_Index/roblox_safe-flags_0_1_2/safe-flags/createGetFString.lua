-- Script path: game:GetService("ReplicatedStorage").Packages._Index["roblox_safe-flags@0.1.2"]["safe-flags"].createGetFString
-- Decompile time: 2.86 ms

return function(a1, a2) -- Line: 1; types: a1: string, a2: string
    local success, err = pcall(function() -- Line: 2; upvalues: a1 (val), a2 (val)
        game:DefineFastString(a1, a2)
    end)

    if not success and err:match("The current thread cannot call") then
        return function() -- Line: 7; upvalues: a2 (val)
            return a2
        end
    end

    return function() -- Line: 12; upvalues: a1 (val)
        return game:GetFastString(a1)
    end
end