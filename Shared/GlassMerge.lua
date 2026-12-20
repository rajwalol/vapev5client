-- Script path: game:GetService("ReplicatedStorage").Shared.GlassMerge
-- Decompile time: 7.19 ms

local u0 = {}

function u0.isGlassBlock(a1) -- Line: 21
    local v1 = true

    if a1 ~= "glass" then
        v1 = true

        if a1 ~= "blastglass" then
            v1 = a1 == "mapglass"
        end
    end

    return v1
end

function u0.familyOf(a1) -- Line: 25; types: a1: string
    if a1 == "blastglass" then
        return "blastglass"
    end

    return "glass"
end

function u0.groupKey(a1, a2, a3) -- Line: 32; upvalues: u0 (val); types: a1: string, a2: userdata, a3: number?
    return (("%*|%*,%*,%*|%*"):format(u0.familyOf(a1), math.round((math.clamp(a2.R, 0, 1)) * 255), math.round((math.clamp(a2.G, 0, 1)) * 255), math.round((math.clamp(a2.B, 0, 1)) * 255), (math.round((math.clamp(a3 or 0, 0, 1)) * 100))))
end

function u0.shouldDeferWatch(a1, a2) -- Line: 41; upvalues: u0 (val); types: a2: number
    if u0.isGlassBlock(a1) then
        return true
    end

    if a1 == nil and a2 >= 0.99 then
        return true
    end

    return false
end

function u0.mergeRowRuns(a1) -- Line: 51; types: a1: table
    local v1, v2, v3, v4, v5
    local v6 = {}

    for i in a1 do
        table.insert(v6, i)
    end

    table.sort(v6)

    local v7 = {}
    local v8 = nil
    local v9 = nil

    for j, k in v6, v8, v9 do
        v4 = a1[k]

        if #v4 ~= 0 then
            v5 = table.clone(v4)
            table.sort(v5)

            v4 = v5[1]
            v1 = v4
            v2 = #v5

            for n = 2, v2 do
                v3 = v5[n]

                if not (v3 <= v1 + 1) then
                    table.insert(
                        v7,
                        {row = k, from = v4, to = v1}
                    )

                    v4 = v3
                    v1 = v3
                elseif v1 < v3 then
                    v1 = v3
                end
            end

            table.insert(
                v7,
                {row = k, from = v4, to = v1}
            )
        end
    end

    return v7
end

return u0