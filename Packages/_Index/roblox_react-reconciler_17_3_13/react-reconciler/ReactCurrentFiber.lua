-- Script path: game:GetService("ReplicatedStorage").Packages._Index["roblox_react-reconciler@17.3.13"]["react-reconciler"].ReactCurrentFiber
-- Decompile time: 4.74 ms

local Parent = script.Parent.Parent
local __DEV__ = require(Parent.ReactGlobals).__DEV__

require(script.Parent.ReactInternalTypes)

local ReactSharedInternals = require(Parent.Shared).ReactSharedInternals
local getStackByFiberInDevAndProd = require(script.Parent.ReactFiberComponentStack).getStackByFiberInDevAndProd
local getComponentName = (require(Parent.Shared)).getComponentName
local ReactDebugCurrentFrame = ReactSharedInternals.ReactDebugCurrentFrame
local u30 = {isRendering = false}

function u30.getCurrentFiberOwnerNameInDevOrNull()
    -- Line: 39
    -- upvalues: __DEV__ (val), u30 (val), getComponentName (val)
    if __DEV__ then
        if u30.current == nil then
            return nil
        end

        local _debugOwner = u30.current._debugOwner

        if _debugOwner then
            return getComponentName(_debugOwner.type)
        end
    end

    return nil
end

local function getCurrentFiberStackInDev()
    -- Line: 53
    -- upvalues: __DEV__ (val), u30 (val), getStackByFiberInDevAndProd (val)
    if not __DEV__ or u30.current == nil then
        return ""
    end

    return getStackByFiberInDevAndProd(u30.current)
end

function u30.resetCurrentFiber() -- Line: 66; upvalues: __DEV__ (val), ReactDebugCurrentFrame (val), u30 (val)
    if __DEV__ then
        ReactDebugCurrentFrame.getCurrentStack = nil
        u30.current = nil
        u30.isRendering = false
    end
end

function u30.setCurrentFiber(a1)
    -- Line: 75
    -- upvalues: __DEV__ (val), ReactDebugCurrentFrame (val), getCurrentFiberStackInDev (val), u30 (val)
    if __DEV__ then
        ReactDebugCurrentFrame.getCurrentStack = getCurrentFiberStackInDev
        u30.current = a1
        u30.isRendering = false
    end
end

function u30.setIsRendering(a1) -- Line: 84; upvalues: __DEV__ (val), u30 (val); types: a1: boolean
    if __DEV__ then
        u30.isRendering = a1
    end
end

function u30.getIsRendering() -- Line: 90; upvalues: __DEV__ (val), u30 (val)
    if __DEV__ then
        return u30.isRendering
    end

    return false
end

return u30