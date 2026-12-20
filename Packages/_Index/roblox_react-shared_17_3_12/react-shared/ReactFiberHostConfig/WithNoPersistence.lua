-- Script path: game:GetService("ReplicatedStorage").Packages._Index["roblox_react-shared@17.3.12"]["react-shared"].ReactFiberHostConfig.WithNoPersistence
-- Decompile time: 1.31 ms

local invariant = require(script.Parent.Parent.invariant)

local function shim(...) -- Line: 16; upvalues: invariant (val)
    invariant(false, "The current renderer does not support persistence. This error is likely caused by a bug in React. Please file an issue.")
end

return {
    supportsPersistence = false,
    cloneInstance = shim,
    cloneFundamentalInstance = shim,
    createContainerChildSet = shim,
    appendChildToContainerChildSet = shim,
    finalizeContainerChildren = shim,
    replaceContainerChildren = shim,
    cloneHiddenInstance = shim,
    cloneHiddenTextInstance = shim,
}