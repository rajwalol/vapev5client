-- Script path: game:GetService("ReplicatedStorage").Packages._Index["littensy_ripple@0.10.2"].ripple.utils.merge
-- Decompile time: 1.64 ms

return function(a1, a2) -- Line: 1
    local v1 = a1
    local v2 = nil
    local v3 = nil
    local v4 = a1

    for i, j in a2, v2, v3 do
        if v4[i] ~= j then
            if v1 == v4 then
                v1 = table.clone(v4)
            end

            v1[i] = j
        end
    end

    return v1
end