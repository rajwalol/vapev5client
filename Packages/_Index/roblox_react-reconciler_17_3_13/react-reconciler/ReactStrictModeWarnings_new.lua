-- Script path: game:GetService("ReplicatedStorage").Packages._Index["roblox_react-reconciler@17.3.13"]["react-reconciler"]["ReactStrictModeWarnings.new"]
-- Decompile time: 17.71 ms

local Parent = script.Parent.Parent
local ReactGlobals = require(Parent.ReactGlobals)
local console = require(Parent.Shared).console

require(script.Parent.ReactInternalTypes)

local ReactCurrentFiber = require(script.Parent.ReactCurrentFiber)
local resetCurrentFiber = ReactCurrentFiber.resetCurrentFiber
local setCurrentFiber = ReactCurrentFiber.setCurrentFiber
local getComponentName = require(Parent.Shared).getComponentName
local StrictMode = require(script.Parent.ReactTypeOfMode).StrictMode
local v1 = {
    recordUnsafeLifecycleWarnings = function(a1, a2) -- Line: 32
    end,
    flushPendingUnsafeLifecycleWarnings = function() -- Line: 33
    end,
    recordLegacyContextWarning = function(a1, a2) -- Line: 34
    end,
    flushLegacyContextWarning = function() -- Line: 35
    end,
    discardPendingWarnings = function() -- Line: 36
    end,
}

if ReactGlobals.__DEV__ then
    local function v2(a1) -- Line: 40; upvalues: StrictMode (val)
        local v1 = nil
        local return_ = a1

        while return_ ~= nil do
            if bit32.band(return_.mode, StrictMode) ~= 0 then
                v1 = return_
            end

            return_ = return_.return_
        end

        return v1
    end

    local function u42(a1) -- Line: 55
        local v1 = {}

        for i, j in a1 do
            table.insert(v1, i)
        end

        table.sort(v1)

        return table.concat(v1, ", ")
    end

    local u43 = {}
    local u44 = {}
    local u45 = {}
    local u46 = {}
    local u47 = {}
    local u48 = {}
    local u49 = {}

    function v1.recordUnsafeLifecycleWarnings(a1, a2)
        -- Line: 74
        -- upvalues: u49 (val), u43 (val), StrictMode (val), u44 (val), u45 (val), u46 (val), u47 (val), u48 (val)
        if u49[a1.type] then
            return
        end

        if typeof(a2.componentWillMount) == "function" then
            table.insert(u43, a1)
        end

        if bit32.band(a1.mode, StrictMode) ~= 0
            and typeof(a2.UNSAFE_componentWillMount) == "function" then
            table.insert(u44, a1)
        end

        if typeof(a2.componentWillReceiveProps) == "function" then
            table.insert(u45, a1)
        end

        if bit32.band(a1.mode, StrictMode) ~= 0
            and typeof(a2.UNSAFE_componentWillReceiveProps) == "function" then
            table.insert(u46, a1)
        end

        if typeof(a2.componentWillUpdate) == "function" then
            table.insert(u47, a1)
        end

        if bit32.band(a1.mode, StrictMode) ~= 0
            and typeof(a2.UNSAFE_componentWillUpdate) == "function" then
            table.insert(u48, a1)
        end
    end

    function v1.flushPendingUnsafeLifecycleWarnings()
        -- Line: 130
        -- upvalues: u43 (val), getComponentName (val), u49 (val), u44 (val), u45 (val), u46 (val), u47 (val), u48 (val)
        -- upvalues: u42 (val), console (val)
        local v1 = {}

        if #u43 > 0 then
            for i, j in u43 do
                v1[getComponentName(j.type) or "Component"] = true
                u49[j.type] = true
            end

            table.clear(u43)
        end

        local v2 = {}

        if #u44 > 0 then
            for k, n in u44 do
                v2[getComponentName(n.type) or "Component"] = true
                u49[n.type] = true
            end

            table.clear(u44)
        end

        local v3 = {}

        if #u45 > 0 then
            for m, i5 in u45 do
                v3[getComponentName(i5.type) or "Component"] = true
                u49[i5.type] = true
            end

            table.clear(u45)
        end

        local v4 = {}

        if #u46 > 0 then
            for i6, i7 in u46 do
                v4[getComponentName(i7.type) or "Component"] = true
                u49[i7.type] = true
            end

            table.clear(u46)
        end

        local v5 = {}

        if #u47 > 0 then
            for i8, i9 in u47 do
                v5[getComponentName(i9.type) or "Component"] = true
                u49[i9.type] = true
            end

            table.clear(u47)
        end

        local v6 = {}

        if #u48 > 0 then
            for i10, i11 in u48 do
                v6[getComponentName(i11.type) or "Component"] = true
                u49[i11.type] = true
            end

            table.clear(u48)
        end

        if next(v2) ~= nil then
            console.error("Using UNSAFE_componentWillMount in strict mode is not recommended and may indicate bugs in your code. See https://reactjs.org/link/unsafe-component-lifecycles for details.\n\n* Move code with side effects to componentDidMount, and set initial state in the constructor.\n\nPlease update the following components: %s", (u42(v2)))
        end

        if next(v4) ~= nil then
            console.error("Using UNSAFE_componentWillReceiveProps in strict mode is not recommended and may indicate bugs in your code. See https://reactjs.org/link/unsafe-component-lifecycles for details.\n\n* Move data fetching code or side effects to componentDidUpdate.\n* If you're updating state whenever props change, refactor your code to use memoization techniques or move it to static getDerivedStateFromProps. Learn more at: https://reactjs.org/link/derived-state\n\nPlease update the following components: %s", (u42(v4)))
        end

        if next(v6) ~= nil then
            console.error("Using UNSAFE_componentWillUpdate in strict mode is not recommended and may indicate bugs in your code. See https://reactjs.org/link/unsafe-component-lifecycles for details.\n\n* Move data fetching code or side effects to componentDidUpdate.\n\nPlease update the following components: %s", (u42(v6)))
        end

        if next(v1) ~= nil then
            console.warn("componentWillMount has been renamed, and is not recommended for use. See https://reactjs.org/link/unsafe-component-lifecycles for details.\n\n* Move code with side effects to componentDidMount, and set initial state in the constructor.\n* Rename componentWillMount to UNSAFE_componentWillMount to suppress this warning in non-strict mode. In React 18.x, only the UNSAFE_ name will work.\n\nPlease update the following components: %s", (u42(v1)))
        end

        if next(v3) ~= nil then
            console.warn("componentWillReceiveProps has been renamed, and is not recommended for use. See https://reactjs.org/link/unsafe-component-lifecycles for details.\n\n* Move data fetching code or side effects to componentDidUpdate.\n* If you're updating state whenever props change, refactor your code to use memoization techniques or move it to static getDerivedStateFromProps. Learn more at: https://reactjs.org/link/derived-state\n* Rename componentWillReceiveProps to UNSAFE_componentWillReceiveProps to suppress this warning in non-strict mode. In React 18.x, only the UNSAFE_ name will work.\n\nPlease update the following components: %s", (u42(v3)))
        end

        if next(v5) ~= nil then
            console.warn("componentWillUpdate has been renamed, and is not recommended for use. See https://reactjs.org/link/unsafe-component-lifecycles for details.\n\n* Move data fetching code or side effects to componentDidUpdate.\n* Rename componentWillUpdate to UNSAFE_componentWillUpdate to suppress this warning in non-strict mode. In React 18.x, only the UNSAFE_ name will work.\n\nPlease update the following components: %s", (u42(v5)))
        end
    end

    local u52 = {}
    local u53 = {}

    function v1.recordLegacyContextWarning(a1, a2)
        -- Line: 303
        -- upvalues: StrictMode (val), console (val), u53 (val), u52 (val)
        local v1 = nil
        local return_ = a1
        local v2, v3 = a1, a2

        while return_ ~= nil do
            if bit32.band(return_.mode, StrictMode) ~= 0 then
                v1 = return_
            end

            return_ = return_.return_
        end

        if v1 == nil then
            console.error("Expected to find a StrictMode component in a strict mode tree. This error is likely caused by a bug in React. Please file an issue.")
            return
        end

        if u53[v2.type] then
            return
        end

        local v4 = u52[v1]

        if typeof(v2.type) ~= "function" then
            if v2.type.contextTypes ~= nil
                or v2.type.childContextTypes ~= nil
                or v3 ~= nil and typeof(v3.getChildContext) == "function" then
                if v4 == nil then
                    u52[v1] = {}
                end

                table.insert(v4, v2)
            end
        end
    end

    function v1.flushLegacyContextWarning()
        -- Line: 342
        -- upvalues: u52 (val), getComponentName (val), u53 (val), u42 (val), setCurrentFiber (val), console (val)
        -- upvalues: resetCurrentFiber (val)
        local err, success, v1
        local v2 = nil
        local v3 = nil

        for i, j in u52, v2, v3 do
            if #j == 0 then
                return
            end

            local u11 = j[1]
            v1 = {}

            for k, n in j do
                v1[getComponentName(n.type) or "Component"] = true
                u53[n.type] = true
            end

            local u26 = u42(v1)
            success, err = pcall(function()
                -- Line: 357
                -- upvalues: setCurrentFiber (upval), u11 (val), console (upval), u26 (val)
                setCurrentFiber(u11)
                console.error("Legacy context API has been detected within a strict-mode tree.\n\nThe old API will be supported in all 16.x releases, but applications using it should migrate to the new version.\n\nPlease update the following components: %s\n\nLearn more about this warning here: https://reactjs.org/link/legacy-context", u26)
            end)

            resetCurrentFiber()

            if not success then
                error(err)
            end
        end
    end

    function v1.discardPendingWarnings()
        -- Line: 378
        -- upvalues: u43 (val), u44 (val), u45 (val), u46 (val), u47 (val), u48 (val), u52 (val)
        table.clear(u43)
        table.clear(u44)
        table.clear(u45)
        table.clear(u46)
        table.clear(u47)
        table.clear(u48)
        table.clear(u52)
    end
end

return v1