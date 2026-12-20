-- Script path: game:GetService("ReplicatedStorage").Packages._Index["roblox_react-reconciler@17.3.13"]["react-reconciler"]["ReactFiberHotReloading.new"]
-- Decompile time: 37.12 ms

local Parent = script.Parent.Parent
local ReactGlobals = require(Parent.ReactGlobals)
local LuauPolyfill = require(Parent.LuauPolyfill)
local Array = LuauPolyfill.Array
local Error = LuauPolyfill.Error
local Set = LuauPolyfill.Set

require(Parent.Shared)
require(script.Parent.ReactInternalTypes)
require(script.Parent.ReactFiberHostConfig)

local v1 = require(script.Parent.ReactFiberLane)
local SyncLane = v1.SyncLane
local NoTimestamp = v1.NoTimestamp
v1 = require(script.Parent.ReactWorkTags)
local ClassComponent = v1.ClassComponent
local FunctionComponent = v1.FunctionComponent
local ForwardRef = v1.ForwardRef
local HostComponent = v1.HostComponent
local HostPortal = v1.HostPortal
local HostRoot = v1.HostRoot
local MemoComponent = v1.MemoComponent
local SimpleMemoComponent = v1.SimpleMemoComponent
local ReactSymbols = require(Parent.Shared).ReactSymbols
local REACT_FORWARD_REF_TYPE = ReactSymbols.REACT_FORWARD_REF_TYPE
local REACT_MEMO_TYPE = ReactSymbols.REACT_MEMO_TYPE
local REACT_LAZY_TYPE = ReactSymbols.REACT_LAZY_TYPE
local __DEV__ = ReactGlobals.__DEV__
local u59 = nil
local u60 = nil
local v2 = {}
local findChildHostInstancesForFiberShallowly = nil
local findHostInstancesForFiberShallowly = nil
local findHostInstancesForMatchingFibersRecursively = nil
local scheduleFibersWithFamiliesRecursively = nil

function v2.setRefreshHandler(a1) -- Line: 92; upvalues: __DEV__ (val), u59 (ref); types: a1: function?
    if __DEV__ then
        u59 = a1
    end
end

function v2.resolveFunctionForHotReloading(a1) -- Line: 99; upvalues: __DEV__ (val), u59 (ref)
    if not __DEV__ or u59 == nil then
        return a1
    end

    local v1 = u59(a1)

    if v1 == nil then
        return a1
    end

    return v1.current
end

function v2.resolveClassForHotReloading(a1) -- Line: 117; upvalues: __DEV__ (val), u59 (ref)
    if not __DEV__ or u59 == nil then
        return a1
    end

    local v1 = u59(a1)

    if v1 == nil then
        return a1
    end

    return v1.current
end

function v2.resolveForwardRefForHotReloading(a1)
    -- Line: 123
    -- upvalues: __DEV__ (val), u59 (ref), REACT_FORWARD_REF_TYPE (val)
    if not __DEV__ or u59 == nil then
        return a1
    end

    local v1 = u59(a1)

    if v1 ~= nil then
        return v1.current
    end

    if a1 ~= nil and typeof(a1.render) == "function" then
        local current
        local render_2 = a1.render

        if not __DEV__ then
            current = render_2
        elseif u59 ~= nil then
            local v2 = u59(render_2)
            current = if v2 ~= nil then v2.current else render_2
        else
            current = render_2
        end

        if a1.render ~= current then
            local v3 = {["$$typeof"] = REACT_FORWARD_REF_TYPE, render = current, displayName = nil}

            if a1.displayName ~= nil then
                v3.displayName = a1.displayName
            end

            return v3
        end
    end

    return a1
end

function v2.isCompatibleFamilyForHotReloading(a1, a2)
    -- Line: 160
    -- upvalues: __DEV__ (val), u59 (ref), ClassComponent (val), FunctionComponent (val), REACT_LAZY_TYPE (val)
    -- upvalues: ForwardRef (val), REACT_FORWARD_REF_TYPE (val), MemoComponent (val), SimpleMemoComponent (val)
    -- upvalues: REACT_MEMO_TYPE (val)
    if not __DEV__ or u59 == nil then
        return false
    end

    local elementType = a1.elementType
    local type = a2.type
    local v1 = false
    local v2 = if typeof(type) ~= "table" then nil else if type == nil then nil else type["$$typeof"]
    local tag = a1.tag

    if tag == ClassComponent then
        if typeof(type) == "function" then
            v1 = true
        end

        if v1 then
            v2 = u59(elementType)

            if v2 ~= nil and v2 == u59(type) then
                return true
            end
        end

        return false
    end

    if tag == FunctionComponent then
        if typeof(type) == "function" or v2 == REACT_LAZY_TYPE then
            v1 = true
        end

        if v1 then
            v2 = u59(elementType)

            if v2 ~= nil and v2 == u59(type) then
                return true
            end
        end

        return false
    end

    if tag == ForwardRef then
        if v2 == REACT_FORWARD_REF_TYPE or v2 == REACT_LAZY_TYPE then
            v1 = true
        end

        if v1 then
            v2 = u59(elementType)

            if v2 ~= nil and v2 == u59(type) then
                return true
            end
        end

        return false
    end

    if tag ~= MemoComponent and tag ~= SimpleMemoComponent then
        return false
    end

    if v2 == REACT_MEMO_TYPE or v2 == REACT_LAZY_TYPE then
        v1 = true
    end

    if v1 then
        v2 = u59(elementType)

        if v2 ~= nil and v2 == u59(type) then
            return true
        end
    end

    return false
end

function v2.markFailedErrorBoundaryForHotReloading(a1)
    -- Line: 247
    -- upvalues: __DEV__ (val), u59 (ref), u60 (ref), Set (val)
    if __DEV__ then
        if u59 == nil then
            return
        end

        if u60 == nil then
            u60 = Set.new()
        end

        u60:add(a1)
    end
end

function v2.scheduleRefresh(a1, a2)
    -- Line: 267
    -- upvalues: __DEV__ (val), u59 (ref), scheduleFibersWithFamiliesRecursively (ref)
    -- types: a2: table
    if __DEV__ then
        if u59 == nil then
            return
        end

        local staleFamilies = a2.staleFamilies
        local updatedFamilies = a2.updatedFamilies
        local v1 = require(script.Parent["ReactFiberWorkLoop.new"])
        local flushPassiveEffects = v1.flushPassiveEffects
        local flushSync = v1.flushSync

        flushPassiveEffects()

        flushSync(function()
            -- Line: 279
            -- upvalues: scheduleFibersWithFamiliesRecursively (upval), a1 (val), updatedFamilies (val)
            -- upvalues: staleFamilies (val)
            scheduleFibersWithFamiliesRecursively(a1.current, updatedFamilies, staleFamilies)
        end)
    end
end

function v2.scheduleRoot(a1, a2) -- Line: 291; upvalues: __DEV__ (val)
    if __DEV__ then
        if a1.context ~= (require(script.Parent["ReactFiberContext.new"])).emptyContextObject then
            return
        end

        local v1 = require(script.Parent["ReactFiberWorkLoop.new"])
        local flushPassiveEffects = v1.flushPassiveEffects
        local flushSync = v1.flushSync

        flushPassiveEffects()

        flushSync(function() -- Line: 306; upvalues: a2 (val), a1 (val)
            require(script.Parent["ReactFiberReconciler.new"]).updateContainer(a2, a1, nil, nil)
        end)
    end
end

function scheduleFibersWithFamiliesRecursively(a1, a2, a3)
    -- Line: 316
    -- upvalues: __DEV__ (val), FunctionComponent (val), SimpleMemoComponent (val), ClassComponent (val)
    -- upvalues: ForwardRef (val), u59 (ref), Error (val), u60 (ref), SyncLane (val), NoTimestamp (val)
    -- upvalues: scheduleFibersWithFamiliesRecursively (ref)
    if __DEV__ then
        local alternate = a1.alternate
        local child = a1.child
        local sibling = a1.sibling
        local tag = a1.tag
        local type = a1.type
        local render = nil

        if tag == FunctionComponent or tag == SimpleMemoComponent or tag == ClassComponent then
            render = type
        elseif tag == ForwardRef then
            render = type.render
        end

        if u59 == nil then
            error(Error.new("Expected resolveFamily to be set during hot reload."))
        end

        local v1 = false
        local v2 = false

        if render ~= nil then
            local v3 = u59(render)

            if v3 ~= nil then
                if a3:has(v3) then
                    v2 = true
                elseif a2:has(v3) then
                    if tag ~= ClassComponent then
                        v1 = true
                    else
                        v2 = true
                    end
                end
            end
        end

        if u60 ~= nil then
            if u60:has(a1) or alternate ~= nil and u60:has(alternate) then
                v2 = true
            end
        end

        if v2 then
            a1._debugNeedsRemount = true
        end

        if v2 or v1 then
            require(script.Parent["ReactFiberWorkLoop.new"]).scheduleUpdateOnFiber(a1, SyncLane, NoTimestamp)
        end

        if child ~= nil and not v2 then
            scheduleFibersWithFamiliesRecursively(child, a2, a3)
        end

        if sibling ~= nil then
            scheduleFibersWithFamiliesRecursively(sibling, a2, a3)
        end
    end
end

function v2.findHostInstancesForRefresh(a1, a2)
    -- Line: 383
    -- upvalues: __DEV__ (val), Set (val), Array (val), findHostInstancesForMatchingFibersRecursively (ref), Error (val)
    if not __DEV__ then
        error(Error.new("Did not expect findHostInstancesForRefresh to be called in production."))
        return
    end

    local v1 = Set.new()
    local v2 = Set.new(
        Array.map(
            a2,
            function(a1) -- Line: 389
                return a1.current
            end
        )
    )

    findHostInstancesForMatchingFibersRecursively(a1.current, v2, v1)

    return v1
end

function findHostInstancesForMatchingFibersRecursively(a1, a2, a3)
    -- Line: 404
    -- upvalues: __DEV__ (val), FunctionComponent (val), SimpleMemoComponent (val), ClassComponent (val)
    -- upvalues: ForwardRef (val), findHostInstancesForFiberShallowly (ref)
    -- upvalues: findHostInstancesForMatchingFibersRecursively (ref)
    if __DEV__ then
        local child = a1.child
        local sibling = a1.sibling
        local tag = a1.tag
        local type = a1.type
        local render = nil

        if tag == FunctionComponent or tag == SimpleMemoComponent or tag == ClassComponent then
            render = type
        elseif tag == ForwardRef then
            render = type.render
        end

        local v1 = false

        if render ~= nil and a2:has(render) then
            v1 = true
        end

        if v1 then
            findHostInstancesForFiberShallowly(a1, a3)
        elseif child ~= nil then
            findHostInstancesForMatchingFibersRecursively(child, a2, a3)
        end

        if sibling ~= nil then
            findHostInstancesForMatchingFibersRecursively(sibling, a2, a3)
        end
    end
end

function findHostInstancesForFiberShallowly(a1, a2)
    -- Line: 448
    -- upvalues: __DEV__ (val), findChildHostInstancesForFiberShallowly (ref), HostComponent (val), HostPortal (val)
    -- upvalues: HostRoot (val), Error (val)
    local tag

    if not __DEV__ or findChildHostInstancesForFiberShallowly(a1, a2) then
        return
    end

    local return_ = a1
    local v1 = a2

    while true do
        tag = return_.tag

        if tag == HostComponent then
            break
        end

        if tag == HostPortal or tag == HostRoot then
            v1:add(return_.stateNode.containerInfo)
            return
        end

        if return_.return_ == nil then
            error(Error.new("Expected to reach root first."))
        end

        return_ = return_.return_
    end

    v1:add(return_.stateNode)
end

function findChildHostInstancesForFiberShallowly(a1, a2) -- Line: 480; upvalues: __DEV__ (val), HostComponent (val)
    if not __DEV__ then
        return false
    else
        local child = a1
        local v1 = false
        local v2, v3 = a2, a1

        while true do
            if child.tag == HostComponent then
                v1 = true
                v2:add(child.stateNode)
            elseif child.child ~= nil then
                child.child.return_ = child
                child = child.child
                continue
            end

            if child == v3 then
                return v1
            end

            while child.sibling == nil do
                if child.return_ ~= nil and child.return_ ~= v3 then
                    child = child.return_
                    continue
                end

                return v1
            end

            assert(child.sibling ~= nil, "should be non-nil")

            child.sibling.return_ = child.return_
            child = child.sibling
        end
    end
end

return v2