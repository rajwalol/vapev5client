-- Script path: game:GetService("ReplicatedStorage").Packages._Index["roblox_react-reconciler@17.3.13"]["react-reconciler"]
-- Decompile time: 1.48 ms

require(script.ReactInternalTypes)
require(script.ReactRootTags)
require(script.ReactFiberHostConfig)
require(script["ReactFiberHotReloading.new"])

return function(a1) -- Line: 39
    local ReactFiberHostConfig = require(script.ReactFiberHostConfig)

    for i, j in a1 do
        ReactFiberHostConfig[i] = j
    end

    return require(script.ReactFiberReconciler)
end