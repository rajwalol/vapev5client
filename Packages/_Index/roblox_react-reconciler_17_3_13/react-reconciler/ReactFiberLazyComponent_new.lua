-- Script path: game:GetService("ReplicatedStorage").Packages._Index["roblox_react-reconciler@17.3.13"]["react-reconciler"]["ReactFiberLazyComponent.new"]
-- Decompile time: 2.49 ms

return {
    resolveDefaultProps = function(a1, a2) -- Line: 14; types: a2: table
        if a1 and typeof(a1) == "table" and a1.defaultProps then
            local v1 = table.clone(a2)
            local defaultProps = a1.defaultProps

            for i, j in defaultProps do
                if v1[i] == nil then
                    v1[i] = defaultProps[i]
                end
            end

            return v1
        end

        return a2
    end,
}