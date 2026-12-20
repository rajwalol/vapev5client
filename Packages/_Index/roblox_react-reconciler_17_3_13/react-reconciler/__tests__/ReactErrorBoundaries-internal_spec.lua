-- Script path: game:GetService("ReplicatedStorage").Packages._Index["roblox_react-reconciler@17.3.13"]["react-reconciler"].__tests__["ReactErrorBoundaries-internal.spec"]
-- Decompile time: 277.99 ms

local Parent = script.Parent.Parent.Parent
local u4 = nil
local u5 = nil
local u6 = nil
local ReactGlobals = require(Parent.ReactGlobals)
local LuauPolyfill = require(Parent.LuauPolyfill)
local Array = LuauPolyfill.Array
local ReactFeatureFlags = require(Parent.Shared).ReactFeatureFlags
local JestGlobals = require(Parent.Dev.JestGlobals)
local expect = JestGlobals.expect
local beforeEach = JestGlobals.beforeEach
local describe = JestGlobals.describe
local it = JestGlobals.it
local xit = JestGlobals.xit
local jest = JestGlobals.jest

local function textContent(a1) -- Line: 33; upvalues: Array (val)
    local v1
    local v2 = nil
    local v3 = Array.slice(a1.getChildren())

    while #v3 > 0 do
        v1 = table.remove(v3)

        if v1 and v1.text then
            v2 = v1.text .. (v2 or "")
        end

        if v1 and v1.children then
            for i, j in v1.children do
                table.insert(v3, j)
            end
        end
    end

    return v2 or ""
end

describe(
    "ReactErrorBoundaries",
    function()
        -- Line: 50
        -- upvalues: beforeEach (val), jest (val), ReactFeatureFlags (ref), Parent (val), u4 (ref), u5 (ref), u6 (ref)
        -- upvalues: it (val), expect (val), textContent (val), xit (val), LuauPolyfill (val), ReactGlobals (val)
        local u0 = nil
        local u1 = nil
        local u2 = nil
        local u3 = nil
        local u4_2 = nil
        local u5_2 = nil
        local u6_2 = nil
        local u7 = nil
        local u8 = nil
        local u9 = nil
        local u10 = nil
        local u11 = nil
        local u12 = nil
        local u13 = nil
        local u14 = nil
        local u15 = nil
        local u16 = nil
        local u17 = nil

        beforeEach(function()
            -- Line: 70
            -- upvalues: jest (upval), ReactFeatureFlags (upval), Parent (upval), u4 (upval), u5 (upval), u6 (upval)
            -- upvalues: u0 (ref), u1 (ref), u2 (ref), u3 (ref), u4_2 (ref), u5_2 (ref), u6_2 (ref), u8 (ref), u9 (ref)
            -- upvalues: u7 (ref), u10 (ref), u11 (ref), u12 (ref), u15 (ref), u17 (ref), u13 (ref), u16 (ref)
            -- upvalues: u14 (ref)
            jest.resetModules()
            jest.useFakeTimers()

            ReactFeatureFlags = require(Parent.Shared).ReactFeatureFlags
            ReactFeatureFlags.replayFailedUnitOfWorkWithInvokeGuardedCallback = false
            u4 = require(Parent.React)
            u5 = require(Parent.Dev.ReactNoopRenderer)
            u6 = require(Parent.Scheduler)
            u0 = u4.Component:extend("BrokenConstructor")

            function u0.init(a1) -- Line: 85; upvalues: u6 (upval)
                u6.unstable_yieldValue("BrokenConstructor constructor [!]")
                error("Hello", 0)
            end

            function u0.render(a1) -- Line: 89; upvalues: u6 (upval), u4 (upval)
                u6.unstable_yieldValue("BrokenConstructor render")
                return u4.createElement("div", nil, a1.props.children)
            end

            function u0.UNSAFE_componentWillMount(a1) -- Line: 93; upvalues: u6 (upval)
                u6.unstable_yieldValue("BrokenConstructor componentWillMount")
            end

            function u0.componentDidMount(a1) -- Line: 96; upvalues: u6 (upval)
                u6.unstable_yieldValue("BrokenConstructor componentDidMount")
            end

            function u0.UNSAFE_componentWillReceiveProps(a1) -- Line: 99; upvalues: u6 (upval)
                u6.unstable_yieldValue("BrokenConstructor componentWillReceiveProps")
            end

            function u0.UNSAFE_componentWillUpdate(a1) -- Line: 102; upvalues: u6 (upval)
                u6.unstable_yieldValue("BrokenConstructor componentWillUpdate")
            end

            function u0.componentDidUpdate(a1) -- Line: 105; upvalues: u6 (upval)
                u6.unstable_yieldValue("BrokenConstructor componentDidUpdate")
            end

            function u0.componentWillUnmount(a1) -- Line: 109; upvalues: u6 (upval)
                u6.unstable_yieldValue("BrokenConstructor componentWillUnmount")
            end

            u1 = u4.Component:extend("BrokenComponentWillMount")

            function u1.init(a1) -- Line: 115; upvalues: u6 (upval)
                u6.unstable_yieldValue("BrokenComponentWillMount constructor")
            end

            function u1.render(a1) -- Line: 119; upvalues: u6 (upval), u4 (upval)
                u6.unstable_yieldValue("BrokenComponentWillMount render")
                return u4.createElement("div", nil, a1.props.children)
            end

            function u1.UNSAFE_componentWillMount(a1) -- Line: 124; upvalues: u6 (upval)
                u6.unstable_yieldValue("BrokenComponentWillMount componentWillMount [!]")
                error("Hello", 0)
            end

            function u1.componentDidMount(a1) -- Line: 131; upvalues: u6 (upval)
                u6.unstable_yieldValue("BrokenComponentWillMount componentDidMount")
            end

            function u1.UNSAFE_componentWillReceiveProps(a1) -- Line: 134; upvalues: u6 (upval)
                u6.unstable_yieldValue("BrokenComponentWillMount componentWillReceiveProps")
            end

            function u1.UNSAFE_componentWillUpdate(a1) -- Line: 140; upvalues: u6 (upval)
                u6.unstable_yieldValue("BrokenComponentWillMount componentWillUpdate")
            end

            function u1.componentDidUpdate(a1) -- Line: 144; upvalues: u6 (upval)
                u6.unstable_yieldValue("BrokenComponentWillMount componentDidUpdate")
            end

            function u1.componentWillUnmount(a1) -- Line: 148; upvalues: u6 (upval)
                u6.unstable_yieldValue("BrokenComponentWillMount componentWillUnmount")
            end

            u2 = u4.Component:extend("BrokenComponentDidMount")

            function u2.init(a1) -- Line: 154; upvalues: u6 (upval)
                u6.unstable_yieldValue("BrokenComponentDidMount constructor")
            end

            function u2.render(a1) -- Line: 157; upvalues: u6 (upval), u4 (upval)
                u6.unstable_yieldValue("BrokenComponentDidMount render")
                return u4.createElement("div", nil, a1.props.children)
            end

            function u2.UNSAFE_componentWillMount(a1) -- Line: 161; upvalues: u6 (upval)
                u6.unstable_yieldValue("BrokenComponentDidMount componentWillMount")
            end

            function u2.componentDidMount(a1) -- Line: 164; upvalues: u6 (upval)
                u6.unstable_yieldValue("BrokenComponentDidMount componentDidMount [!]")
                error("Hello", 0)
            end

            function u2.UNSAFE_componentWillReceiveProps(a1) -- Line: 168; upvalues: u6 (upval)
                u6.unstable_yieldValue("BrokenComponentDidMount componentWillReceiveProps")
            end

            function u2.UNSAFE_componentWillUpdate(a1) -- Line: 173; upvalues: u6 (upval)
                u6.unstable_yieldValue("BrokenComponentDidMount componentWillUpdate")
            end

            function u2.componentDidUpdate(a1) -- Line: 176; upvalues: u6 (upval)
                u6.unstable_yieldValue("BrokenComponentDidMount componentDidUpdate")
            end

            function u2.componentWillUnmount(a1) -- Line: 179; upvalues: u6 (upval)
                u6.unstable_yieldValue("BrokenComponentDidMount componentWillUnmount")
            end

            u3 = u4.Component:extend("BrokenComponentWillReceiveProps")

            function u3.init(a1) -- Line: 186; upvalues: u6 (upval)
                u6.unstable_yieldValue("BrokenComponentWillReceiveProps constructor")
            end

            function u3.render(a1) -- Line: 189; upvalues: u6 (upval), u4 (upval)
                u6.unstable_yieldValue("BrokenComponentWillReceiveProps render")
                return u4.createElement("div", nil, a1.props.children)
            end

            function u3.UNSAFE_componentWillMount(a1) -- Line: 193; upvalues: u6 (upval)
                u6.unstable_yieldValue("BrokenComponentWillReceiveProps componentWillMount")
            end

            function u3.componentDidMount(a1) -- Line: 198; upvalues: u6 (upval)
                u6.unstable_yieldValue("BrokenComponentWillReceiveProps componentDidMount")
            end

            function u3.UNSAFE_componentWillReceiveProps(a1) -- Line: 203; upvalues: u6 (upval)
                u6.unstable_yieldValue("BrokenComponentWillReceiveProps componentWillReceiveProps [!]")
                error("Hello", 0)
            end

            function u3.UNSAFE_componentWillUpdate(a1) -- Line: 209; upvalues: u6 (upval)
                u6.unstable_yieldValue("BrokenComponentWillReceiveProps componentWillUpdate")
            end

            function u3.componentDidUpdate(a1) -- Line: 214; upvalues: u6 (upval)
                u6.unstable_yieldValue("BrokenComponentWillReceiveProps componentDidUpdate")
            end

            function u3.componentWillUnmount(a1) -- Line: 219; upvalues: u6 (upval)
                u6.unstable_yieldValue("BrokenComponentWillReceiveProps componentWillUnmount")
            end

            u4_2 = u4.Component:extend("BrokenComponentWillUpdate")

            function u4_2.init(a1) -- Line: 227; upvalues: u6 (upval)
                u6.unstable_yieldValue("BrokenComponentWillUpdate constructor")
            end

            function u4_2.render(a1) -- Line: 230; upvalues: u6 (upval), u4 (upval)
                u6.unstable_yieldValue("BrokenComponentWillUpdate render")
                return u4.createElement("div", nil, a1.props.children)
            end

            function u4_2.UNSAFE_componentWillMount(a1) -- Line: 234; upvalues: u6 (upval)
                u6.unstable_yieldValue("BrokenComponentWillUpdate componentWillMount")
            end

            function u4_2.componentDidMount(a1) -- Line: 237; upvalues: u6 (upval)
                u6.unstable_yieldValue("BrokenComponentWillUpdate componentDidMount")
            end

            function u4_2.UNSAFE_componentWillReceiveProps(a1) -- Line: 240; upvalues: u6 (upval)
                u6.unstable_yieldValue("BrokenComponentWillUpdate componentWillReceiveProps")
            end

            function u4_2.UNSAFE_componentWillUpdate(a1) -- Line: 245; upvalues: u6 (upval)
                u6.unstable_yieldValue("BrokenComponentWillUpdate componentWillUpdate [!]")
                error("Hello", 0)
            end

            function u4_2.componentDidUpdate(a1) -- Line: 251; upvalues: u6 (upval)
                u6.unstable_yieldValue("BrokenComponentWillUpdate componentDidUpdate")
            end

            function u4_2.componentWillUnmount(a1) -- Line: 254; upvalues: u6 (upval)
                u6.unstable_yieldValue("BrokenComponentWillUpdate componentWillUnmount")
            end

            u5_2 = u4.Component:extend("BrokenComponentDidUpdate")

            function u5_2.init(a1) -- Line: 262; upvalues: u6 (upval)
                u6.unstable_yieldValue("BrokenComponentDidUpdate constructor")
            end

            function u5_2.render(a1) -- Line: 265; upvalues: u6 (upval), u4 (upval)
                u6.unstable_yieldValue("BrokenComponentDidUpdate render")
                return u4.createElement("div", nil, a1.props.children)
            end

            function u5_2.UNSAFE_componentWillMount(a1) -- Line: 269; upvalues: u6 (upval)
                u6.unstable_yieldValue("BrokenComponentDidUpdate componentWillMount")
            end

            function u5_2.componentDidMount(a1) -- Line: 272; upvalues: u6 (upval)
                u6.unstable_yieldValue("BrokenComponentDidUpdate componentDidMount")
            end

            function u5_2.UNSAFE_componentWillReceiveProps(a1) -- Line: 275; upvalues: u6 (upval)
                u6.unstable_yieldValue("BrokenComponentDidUpdate componentWillReceiveProps")
            end

            function u5_2.UNSAFE_componentWillUpdate(a1) -- Line: 280; upvalues: u6 (upval)
                u6.unstable_yieldValue("BrokenComponentDidUpdate componentWillUpdate")
            end

            function u5_2.componentDidUpdate(a1) -- Line: 283; upvalues: u6 (upval)
                u6.unstable_yieldValue("BrokenComponentDidUpdate componentDidUpdate [!]")
                error(a1.props.errorText or "Hello", 0)
            end

            function u5_2.componentWillUnmount(a1) -- Line: 291; upvalues: u6 (upval)
                u6.unstable_yieldValue("BrokenComponentDidUpdate componentWillUnmount")
            end

            u6_2 = u4.Component:extend("BrokenComponentWillUnmount")

            function u6_2.init(a1) -- Line: 297; upvalues: u6 (upval)
                u6.unstable_yieldValue("BrokenComponentWillUnmount constructor")
            end

            function u6_2.render(a1) -- Line: 300; upvalues: u6 (upval), u4 (upval)
                u6.unstable_yieldValue("BrokenComponentWillUnmount render")
                return u4.createElement("div", nil, a1.props.children)
            end

            function u6_2.UNSAFE_componentWillMount(a1) -- Line: 304; upvalues: u6 (upval)
                u6.unstable_yieldValue("BrokenComponentWillUnmount componentWillMount")
            end

            function u6_2.componentDidMount(a1) -- Line: 307; upvalues: u6 (upval)
                u6.unstable_yieldValue("BrokenComponentWillUnmount componentDidMount")
            end

            function u6_2.UNSAFE_componentWillReceiveProps(a1) -- Line: 310; upvalues: u6 (upval)
                u6.unstable_yieldValue("BrokenComponentWillUnmount componentWillReceiveProps")
            end

            function u6_2.UNSAFE_componentWillUpdate(a1) -- Line: 315; upvalues: u6 (upval)
                u6.unstable_yieldValue("BrokenComponentWillUnmount componentWillUpdate")
            end

            function u6_2.componentDidUpdate(a1) -- Line: 320; upvalues: u6 (upval)
                u6.unstable_yieldValue("BrokenComponentWillUnmount componentDidUpdate")
            end

            function u6_2.componentWillUnmount(a1) -- Line: 323; upvalues: u6 (upval)
                u6.unstable_yieldValue("BrokenComponentWillUnmount componentWillUnmount [!]")
                error(a1.props.errorText or "Hello", 0)
            end

            u8 = u4.Component:extend("BrokenComponentWillMountErrorBoundary")

            function u8.init(a1) -- Line: 334; upvalues: u6 (upval)
                a1.state = {}
                u6.unstable_yieldValue("BrokenComponentWillMountErrorBoundary constructor")
            end

            function u8.render(a1) -- Line: 340; upvalues: u6 (upval), u4 (upval)
                if a1.state.error then
                    u6.unstable_yieldValue("BrokenComponentWillMountErrorBoundary render error")
                    return u4.createElement("div", nil, "Caught an error: " .. tostring(a1.state.error.message))
                end

                u6.unstable_yieldValue("BrokenComponentWillMountErrorBoundary render success")

                return u4.createElement("div", nil, a1.props.children)
            end

            function u8.UNSAFE_componentWillMount(a1) -- Line: 356; upvalues: u6 (upval)
                u6.unstable_yieldValue("BrokenComponentWillMountErrorBoundary componentWillMount [!]")
                error("Hello", 0)
            end

            function u8.componentDidMount(a1) -- Line: 362; upvalues: u6 (upval)
                u6.unstable_yieldValue("BrokenComponentWillMountErrorBoundary componentDidMount")
            end

            function u8.componentWillUnmount(a1) -- Line: 367; upvalues: u6 (upval)
                u6.unstable_yieldValue("BrokenComponentWillMountErrorBoundary componentWillUnmount")
            end

            function u8.getDerivedStateFromError(a1) -- Line: 372; upvalues: u6 (upval)
                u6.unstable_yieldValue("BrokenComponentWillMountErrorBoundary static getDerivedStateFromError")
                return {error = a1}
            end

            u9 = u4.Component:extend("BrokenComponentDidMountErrorBoundary")

            function u9.init(a1) -- Line: 382; upvalues: u6 (upval)
                a1.state = {}
                u6.unstable_yieldValue("BrokenComponentDidMountErrorBoundary constructor")
            end

            function u9.render(a1) -- Line: 388; upvalues: u6 (upval), u4 (upval)
                if a1.state.error then
                    u6.unstable_yieldValue("BrokenComponentDidMountErrorBoundary render error")
                    return u4.createElement("div", nil, "Caught an error: " .. tostring(a1.state.error.message))
                end

                u6.unstable_yieldValue("BrokenComponentDidMountErrorBoundary render success")

                return u4.createElement("div", nil, a1.props.children)
            end

            function u9.UNSAFE_componentWillMount(a1) -- Line: 404; upvalues: u6 (upval)
                u6.unstable_yieldValue("BrokenComponentDidMountErrorBoundary componentWillMount")
            end

            function u9.componentDidMount(a1) -- Line: 409; upvalues: u6 (upval)
                u6.unstable_yieldValue("BrokenComponentDidMountErrorBoundary componentDidMount [!]")
                error("Hello", 0)
            end

            function u9.componentWillUnmount(a1) -- Line: 415; upvalues: u6 (upval)
                u6.unstable_yieldValue("BrokenComponentDidMountErrorBoundary componentWillUnmount")
            end

            function u9.getDerivedStateFromError(a1) -- Line: 420; upvalues: u6 (upval)
                u6.unstable_yieldValue("BrokenComponentDidMountErrorBoundary static getDerivedStateFromError")
                return {error = a1}
            end

            u7 = u4.Component:extend("BrokenRenderErrorBoundary")

            function u7.init(a1) -- Line: 429; upvalues: u6 (upval)
                a1.state = {}
                u6.unstable_yieldValue("BrokenRenderErrorBoundary constructor")
            end

            function u7.render(a1) -- Line: 433; upvalues: u6 (upval), u4 (upval)
                if a1.state.error then
                    u6.unstable_yieldValue("BrokenRenderErrorBoundary render error [!]")
                    error("Hello", 0)
                end

                u6.unstable_yieldValue("BrokenRenderErrorBoundary render success")

                return u4.createElement("div", nil, a1.props.children)
            end

            function u7.UNSAFE_componentWillMount(a1) -- Line: 443; upvalues: u6 (upval)
                u6.unstable_yieldValue("BrokenRenderErrorBoundary componentWillMount")
            end

            function u7.componentDidMount(a1) -- Line: 446; upvalues: u6 (upval)
                u6.unstable_yieldValue("BrokenRenderErrorBoundary componentDidMount")
            end

            function u7.componentWillUnmount(a1) -- Line: 449; upvalues: u6 (upval)
                u6.unstable_yieldValue("BrokenRenderErrorBoundary componentWillUnmount")
            end

            function u7.getDerivedStateFromError(a1) -- Line: 454; upvalues: u6 (upval)
                u6.unstable_yieldValue("BrokenRenderErrorBoundary static getDerivedStateFromError")
                return {error = a1}
            end

            u10 = u4.Component:extend("BrokenRender")

            function u10.init(a1) -- Line: 463; upvalues: u6 (upval)
                u6.unstable_yieldValue("BrokenRender constructor")
            end

            function u10.render(a1) -- Line: 466; upvalues: u6 (upval)
                u6.unstable_yieldValue("BrokenRender render [!]")
                error("Hello", 0)
            end

            function u10.UNSAFE_componentWillMount(a1) -- Line: 470; upvalues: u6 (upval)
                u6.unstable_yieldValue("BrokenRender componentWillMount")
            end

            function u10.componentDidMount(a1) -- Line: 473; upvalues: u6 (upval)
                u6.unstable_yieldValue("BrokenRender componentDidMount")
            end

            function u10.UNSAFE_componentWillReceiveProps(a1) -- Line: 476; upvalues: u6 (upval)
                u6.unstable_yieldValue("BrokenRender componentWillReceiveProps")
            end

            function u10.UNSAFE_componentWillUpdate(a1) -- Line: 479; upvalues: u6 (upval)
                u6.unstable_yieldValue("BrokenRender componentWillUpdate")
            end

            function u10.componentDidUpdate(a1) -- Line: 482; upvalues: u6 (upval)
                u6.unstable_yieldValue("BrokenRender componentDidUpdate")
            end

            function u10.componentWillUnmount(a1) -- Line: 485; upvalues: u6 (upval)
                u6.unstable_yieldValue("BrokenRender componentWillUnmount")
            end

            function u11(a1) -- Line: 489; upvalues: u6 (upval), u4 (upval)
                local children = a1.children
                u6.unstable_yieldValue("BrokenUseEffect render")

                u4.useEffect(function() -- Line: 493; upvalues: u6 (upval)
                    u6.unstable_yieldValue("BrokenUseEffect useEffect [!]")
                    error("Hello", 0)
                end)

                return children
            end

            function u12(a1) -- Line: 500; upvalues: u6 (upval), u4 (upval)
                local children = a1.children
                u6.unstable_yieldValue("BrokenUseLayoutEffect render")

                u4.useLayoutEffect(function() -- Line: 504; upvalues: u6 (upval)
                    u6.unstable_yieldValue("BrokenUseLayoutEffect useLayoutEffect [!]")
                    error("Hello", 0)
                end)

                return children
            end

            u15 = u4.Component:extend("NoopErrorBoundary")

            function u15.init(a1) -- Line: 514; upvalues: u6 (upval)
                u6.unstable_yieldValue("NoopErrorBoundary constructor")
            end

            function u15.render(a1) -- Line: 517; upvalues: u6 (upval), u4 (upval), u10 (upval)
                u6.unstable_yieldValue("NoopErrorBoundary render")
                return u4.createElement(u10)
            end

            function u15.UNSAFE_componentWillMount(a1) -- Line: 521; upvalues: u6 (upval)
                u6.unstable_yieldValue("NoopErrorBoundary componentWillMount")
            end

            function u15.componentDidMount(a1) -- Line: 524; upvalues: u6 (upval)
                u6.unstable_yieldValue("NoopErrorBoundary componentDidMount")
            end

            function u15.componentWillUnmount(a1) -- Line: 527; upvalues: u6 (upval)
                u6.unstable_yieldValue("NoopErrorBoundary componentWillUnmount")
            end

            function u15.getDerivedStateFromError() -- Line: 530; upvalues: u6 (upval)
                u6.unstable_yieldValue("NoopErrorBoundary static getDerivedStateFromError")
                return nil
            end

            u17 = u4.Component:extend("Normal")
            u17.defaultProps = {logName = "Normal"}

            function u17.init(a1) -- Line: 542; upvalues: u6 (upval)
                u6.unstable_yieldValue(a1.props.logName .. " constructor")
            end

            function u17.render(a1) -- Line: 545; upvalues: u6 (upval), u4 (upval)
                u6.unstable_yieldValue(a1.props.logName .. " render")
                return u4.createElement("div", nil, a1.props.children)
            end

            function u17.UNSAFE_componentWillMount(a1) -- Line: 549; upvalues: u6 (upval)
                u6.unstable_yieldValue(a1.props.logName .. " componentWillMount")
            end

            function u17.componentDidMount(a1) -- Line: 552; upvalues: u6 (upval)
                u6.unstable_yieldValue(a1.props.logName .. " componentDidMount")
            end

            function u17.UNSAFE_componentWillReceiveProps(a1) -- Line: 555; upvalues: u6 (upval)
                u6.unstable_yieldValue(a1.props.logName .. " componentWillReceiveProps")
            end

            function u17.UNSAFE_componentWillUpdate(a1) -- Line: 560; upvalues: u6 (upval)
                u6.unstable_yieldValue(a1.props.logName .. " componentWillUpdate")
            end

            function u17.componentDidUpdate(a1) -- Line: 563; upvalues: u6 (upval)
                u6.unstable_yieldValue(a1.props.logName .. " componentDidUpdate")
            end

            function u17.componentWillUnmount(a1) -- Line: 566; upvalues: u6 (upval)
                u6.unstable_yieldValue(a1.props.logName .. " componentWillUnmount")
            end

            u13 = u4.Component:extend("ErrorBoundary")

            function u13.init(a1) -- Line: 572; upvalues: u6 (upval)
                a1.state = {}
                u6.unstable_yieldValue(a1.props.logName .. " constructor")
            end

            function u13.render(a1) -- Line: 578; upvalues: u6 (upval), u4 (upval)
                if a1.state.error and not a1.props.forceRetry then
                    u6.unstable_yieldValue(a1.props.logName .. " render error")
                    return a1.props.renderError(a1.state.error, a1.props)
                end

                u6.unstable_yieldValue(a1.props.logName .. " render success")

                return u4.createElement("div", nil, a1.props.children)
            end

            function u13.getDerivedStateFromError(a1) -- Line: 586; upvalues: u6 (upval)
                u6.unstable_yieldValue("ErrorBoundary static getDerivedStateFromError")
                return {error = a1}
            end

            function u13.UNSAFE_componentWillMount(a1) -- Line: 590; upvalues: u6 (upval)
                u6.unstable_yieldValue(a1.props.logName .. " componentWillMount")
            end

            function u13.componentDidMount(a1) -- Line: 593; upvalues: u6 (upval)
                u6.unstable_yieldValue(a1.props.logName .. " componentDidMount")
            end

            function u13.UNSAFE_componentWillReceiveProps(a1) -- Line: 596; upvalues: u6 (upval)
                u6.unstable_yieldValue(a1.props.logName .. " componentWillReceiveProps")
            end

            function u13.UNSAFE_componentWillUpdate(a1) -- Line: 601; upvalues: u6 (upval)
                u6.unstable_yieldValue(a1.props.logName .. " componentWillUpdate")
            end

            function u13.componentDidUpdate(a1) -- Line: 604; upvalues: u6 (upval)
                u6.unstable_yieldValue(a1.props.logName .. " componentDidUpdate")
            end

            function u13.componentWillUnmount(a1) -- Line: 607; upvalues: u6 (upval)
                u6.unstable_yieldValue(a1.props.logName .. " componentWillUnmount")
            end

            u13.defaultProps = {
                logName = "ErrorBoundary",
                renderError = function(a1, a2) -- Line: 612; upvalues: u4 (upval)
                    local message = a1

                    if typeof(a1) == "table" then
                        message = a1.message
                    end

                    return u4.createElement(
                        "div",
                        {ref = a2.errorMessageRef},
                        "Caught an error: ",
                        message,
                        "."
                    )
                end,
            }
            u16 = u4.Component:extend("RetryErrorBoundary")

            function u16.init(a1) -- Line: 626; upvalues: u6 (upval)
                u6.unstable_yieldValue("RetryErrorBoundary constructor")
            end

            function u16.render(a1) -- Line: 629; upvalues: u6 (upval), u4 (upval), u10 (upval)
                u6.unstable_yieldValue("RetryErrorBoundary render")
                return u4.createElement(u10)
            end

            function u16.UNSAFE_componentWillMount(a1) -- Line: 633; upvalues: u6 (upval)
                u6.unstable_yieldValue("RetryErrorBoundary componentWillMount")
            end

            function u16.componentDidMount(a1) -- Line: 636; upvalues: u6 (upval)
                u6.unstable_yieldValue("RetryErrorBoundary componentDidMount")
            end

            function u16.componentWillUnmount(a1) -- Line: 639; upvalues: u6 (upval)
                u6.unstable_yieldValue("RetryErrorBoundary componentWillUnmount")
            end

            function u16.getDerivedStateFromError(a1) -- Line: 642; upvalues: u6 (upval)
                u6.unstable_yieldValue("RetryErrorBoundary static getDerivedStateFromError [!]")
                return {}
            end

            u14 = u4.Component:extend("ErrorMessage")

            function u14.init(a1) -- Line: 652; upvalues: u6 (upval)
                u6.unstable_yieldValue("ErrorMessage constructor")
            end

            function u14.UNSAFE_componentWillMount(a1) -- Line: 655; upvalues: u6 (upval)
                u6.unstable_yieldValue("ErrorMessage componentWillMount")
            end

            function u14.componentDidMount(a1) -- Line: 658; upvalues: u6 (upval)
                u6.unstable_yieldValue("ErrorMessage componentDidMount")
            end

            function u14.componentWillUnmount(a1) -- Line: 661; upvalues: u6 (upval)
                u6.unstable_yieldValue("ErrorMessage componentWillUnmount")
            end

            function u14.render(a1) -- Line: 664; upvalues: u6 (upval), u4 (upval)
                u6.unstable_yieldValue("ErrorMessage render")
                return u4.createElement("div", nil, "Caught an error: " .. tostring(a1.props.message))
            end
        end)

        it(
            "does not swallow exceptions on mounting without boundaries",
            function() -- Line: 673; upvalues: expect (upval), u5 (upval), u4 (upval), u10 (ref), u1 (ref), u2 (ref)
                expect(function() -- Line: 674; upvalues: u5 (upval), u4 (upval), u10 (upval)
                    u5.act(function() -- Line: 675; upvalues: u5 (upval), u4 (upval), u10 (upval)
                        u5.render(u4.createElement(u10))
                    end)
                end).toThrow("Hello")

                expect(function() -- Line: 680; upvalues: u5 (upval), u4 (upval), u1 (upval)
                    u5.act(function() -- Line: 681; upvalues: u5 (upval), u4 (upval), u1 (upval)
                        u5.render(u4.createElement(u1))
                    end)
                end).toThrow("Hello")

                expect(function() -- Line: 686; upvalues: u5 (upval), u4 (upval), u2 (upval)
                    u5.act(function() -- Line: 687; upvalues: u5 (upval), u4 (upval), u2 (upval)
                        u5.render(u4.createElement(u2))
                    end)
                end).toThrow("Hello")
            end
        )

        it(
            "does not swallow exceptions on updating without boundaries",
            function()
                -- Line: 692
                -- upvalues: u5 (upval), u4 (upval), u4_2 (ref), expect (upval), u3 (ref), u5_2 (ref)
                local u2 = u5.createLegacyRoot()
                u2.render(u4.createElement(u4_2))

                expect(function() -- Line: 697; upvalues: u2 (ref), u4 (upval), u4_2 (upval)
                    u2.render(u4.createElement(u4_2))
                end).toThrow("Hello")

                u2 = u5.createLegacyRoot()
                u2.render(u4.createElement(u3))

                expect(function() -- Line: 704; upvalues: u2 (ref), u4 (upval), u3 (upval)
                    u2.render(u4.createElement(u3))
                end).toThrow("Hello")

                u2 = u5.createLegacyRoot()
                u2.render(u4.createElement(u5_2))

                expect(function() -- Line: 711; upvalues: u2 (ref), u4 (upval), u5_2 (upval)
                    u2.render(u4.createElement(u5_2))
                end).toThrow("Hello")
            end
        )

        it(
            "does not swallow exceptions on unmounting without boundaries",
            function() -- Line: 715; upvalues: u5 (upval), u4 (upval), u6_2 (ref), expect (upval)
                local u2 = u5.createLegacyRoot()
                u2.render(u4.createElement(u6_2))

                expect(function() -- Line: 720; upvalues: u2 (val)
                    u2.render(nil)
                end).toThrow("Hello")
            end
        )

        it(
            "prevents errors from leaking into other roots",
            function()
                -- Line: 725
                -- upvalues: u5 (upval), u4 (upval), expect (upval), u10 (ref), u13 (ref), textContent (upval)
                local v1 = u5.createLegacyRoot()
                local u5_2 = u5.createLegacyRoot()
                local v2 = u5.createLegacyRoot()

                v1.render(u4.createElement("span", nil, "Before 1"))

                expect(function() -- Line: 731; upvalues: u5_2 (val), u4 (upval), u10 (upval)
                    u5_2.render(u4.createElement(u10))
                end).toThrow("Hello")

                v2.render(u4.createElement(u13, nil, u4.createElement(u10)))
                expect(v1.getChildren()[1].text).toEqual("Before 1")
                expect(u5_2.getChildren()[1]).toEqual(nil)
                expect((textContent(v2))).toEqual("Caught an error: Hello.")
                v1.render(u4.createElement("span", nil, "After 1"), v1)
                u5_2.render(u4.createElement("span", nil, "After 2"), u5_2)

                v2.render(
                    u4.createElement(
                        u13,
                        {forceRetry = true},
                        "After 3"
                    ),
                    v2
                )

                expect(v1.getChildren()[1].text).toEqual("After 1")
                expect(u5_2.getChildren()[1].text).toEqual("After 2")
                expect(v2.getChildren()[1].text).toEqual("After 3")
                v1.render(nil)
                u5_2.render(nil)
                v2.render(nil)
                expect(v1.getChildren()[1]).toEqual(nil)
                expect(u5_2.getChildren()[1]).toEqual(nil)
                expect(v2.getChildren()[1]).toEqual(nil)
            end
        )

        it(
            "logs a single error when using error boundary",
            function()
                -- Line: 759
                -- upvalues: u5 (upval), expect (upval), u4 (upval), u13 (ref), u10 (ref), textContent (upval)
                -- upvalues: u6 (upval)
                local u2 = u5.createLegacyRoot()
                expect(function() -- Line: 763; upvalues: u2 (val), u4 (upval), u13 (upval), u10 (upval)
                    return u2.render(u4.createElement(u13, nil, u4.createElement(u10)))
                end).toErrorDev(
                    "The above error occurred in the <BrokenRender> component:",
                    {logAllErrors = true}
                )

                expect((textContent(u2))).toEqual("Caught an error: Hello.")

                ;(expect(u6)).toHaveYielded({
                    "ErrorBoundary constructor",
                    "ErrorBoundary componentWillMount",
                    "ErrorBoundary render success",
                    "BrokenRender constructor",
                    "BrokenRender componentWillMount",
                    "BrokenRender render [!]",
                    "ErrorBoundary static getDerivedStateFromError",
                    "ErrorBoundary componentWillMount",
                    "ErrorBoundary render error",
                    "ErrorBoundary componentDidMount",
                })

                u2.render(nil)
                ;(expect(u6)).toHaveYielded({"ErrorBoundary componentWillUnmount"})
            end
        )

        it(
            "renders an error state if child throws in render",
            function()
                -- Line: 793
                -- upvalues: u5 (upval), u4 (upval), u13 (ref), u10 (ref), expect (upval), textContent (upval)
                -- upvalues: u6 (upval)
                local v1 = u5.createLegacyRoot()
                v1.render(u4.createElement(u13, nil, u4.createElement(u10)))
                expect((textContent(v1))).toEqual("Caught an error: Hello.")

                ;(expect(u6)).toHaveYielded({
                    "ErrorBoundary constructor",
                    "ErrorBoundary componentWillMount",
                    "ErrorBoundary render success",
                    "BrokenRender constructor",
                    "BrokenRender componentWillMount",
                    "BrokenRender render [!]",
                    "ErrorBoundary static getDerivedStateFromError",
                    "ErrorBoundary componentWillMount",
                    "ErrorBoundary render error",
                    "ErrorBoundary componentDidMount",
                })

                v1.render(nil)
                ;(expect(u6)).toHaveYielded({"ErrorBoundary componentWillUnmount"})
            end
        )

        it(
            "renders an error state if child throws in constructor",
            function()
                -- Line: 820
                -- upvalues: u5 (upval), u4 (upval), u13 (ref), u0 (ref), expect (upval), textContent (upval)
                -- upvalues: u6 (upval)
                local v1 = u5.createLegacyRoot()
                v1.render(u4.createElement(u13, nil, u4.createElement(u0)))
                expect((textContent(v1))).toEqual("Caught an error: Hello.")

                ;(expect(u6)).toHaveYielded({
                    "ErrorBoundary constructor",
                    "ErrorBoundary componentWillMount",
                    "ErrorBoundary render success",
                    "BrokenConstructor constructor [!]",
                    "ErrorBoundary static getDerivedStateFromError",
                    "ErrorBoundary componentWillMount",
                    "ErrorBoundary render error",
                    "ErrorBoundary componentDidMount",
                })

                v1.render(nil)
                ;(expect(u6)).toHaveYielded({"ErrorBoundary componentWillUnmount"})
            end
        )

        it(
            "renders an error state if child throws in componentWillMount",
            function()
                -- Line: 850
                -- upvalues: u5 (upval), u4 (upval), u13 (ref), u1 (ref), expect (upval), textContent (upval)
                -- upvalues: u6 (upval)
                local v1 = u5.createLegacyRoot()
                v1.render(u4.createElement(u13, nil, u4.createElement(u1)))
                expect((textContent(v1))).toEqual("Caught an error: Hello.")

                ;(expect(u6)).toHaveYielded({
                    "ErrorBoundary constructor",
                    "ErrorBoundary componentWillMount",
                    "ErrorBoundary render success",
                    "BrokenComponentWillMount constructor",
                    "BrokenComponentWillMount componentWillMount [!]",
                    "ErrorBoundary static getDerivedStateFromError",
                    "ErrorBoundary componentWillMount",
                    "ErrorBoundary render error",
                    "ErrorBoundary componentDidMount",
                })

                v1.render(nil)
                ;(expect(u6)).toHaveYielded({"ErrorBoundary componentWillUnmount"})
            end
        )

        it(
            "renders an error state if context provider throws in componentWillMount",
            function() -- Line: 883; upvalues: u5 (upval), u4 (upval), u13 (ref), expect (upval), textContent (upval)
                local v1 = u5.createLegacyRoot()
                local v2 = u4.Component:extend("BrokenComponentWillMountWithContext")

                function v2.getChildContext(a1) -- Line: 890
                    return {foo = 42}
                end

                function v2.render(a1) -- Line: 893; upvalues: u4 (upval)
                    return u4.createElement("div", nil, a1.props.children)
                end

                function v2.UNSAFE_componentWillMount(a1) -- Line: 896
                    error("Hello", 0)
                end

                v2.childContextTypes = {foo = 0}

                v1.render(u4.createElement(u13, nil, u4.createElement(v2)))
                expect((textContent(v1))).toEqual("Caught an error: Hello.")
            end
        )

        if not ReactFeatureFlags.disableModulePatternComponents then
            it(
                "renders an error state if module-style context provider throws in componentWillMount",
                function() -- Line: 918; upvalues: u5 (upval), u4 (upval), expect (upval), u13 (ref)
                    local u2 = u5.createLegacyRoot()

                    local function BrokenComponentWillMountWithContext() -- Line: 922; upvalues: u4 (upval)
                        return {
                            getChildContext = function() -- Line: 924
                                return {foo = 42}
                            end,
                            render = function(a1) -- Line: 927; upvalues: u4 (upval)
                                return u4.createElement("div", nil, a1.props.children)
                            end,
                            UNSAFE_componentWillMount = function() -- Line: 930
                                error("Hello")
                            end,
                        }
                    end

                    expect(function()
                        -- Line: 941
                        -- upvalues: u2 (val), u4 (upval), u13 (upval), BrokenComponentWillMountWithContext (val)
                        return u2.render(u4.createElement(u13, nil, u4.createElement(BrokenComponentWillMountWithContext)))
                    end).toErrorDev("Warning: The <BrokenComponentWillMountWithContext /> component appears to be a function component that returns a class instance. Change BrokenComponentWillMountWithContext to a class that extends React.Component instead. ")
                end
            )
        end

        it(
            "mounts the error message if mounting fails",
            function()
                -- Line: 963
                -- upvalues: u4 (upval), u14 (ref), u5 (upval), u13 (ref), u10 (ref), expect (upval), u6 (upval)
                local v1 = u5.createLegacyRoot()
                v1.render(
                    u4.createElement(
                        u13,
                        {
                            renderError = function(a1) -- Line: 964; upvalues: u4 (upval), u14 (upval)
                                local message = a1

                                if typeof(a1) == "table" then
                                    message = a1.message
                                end

                                return u4.createElement(
                                    u14,
                                    {message = message}
                                )
                            end,
                        },
                        u4.createElement(u10)
                    )
                )

                ;(expect(u6)).toHaveYielded({
                    "ErrorBoundary constructor",
                    "ErrorBoundary componentWillMount",
                    "ErrorBoundary render success",
                    "BrokenRender constructor",
                    "BrokenRender componentWillMount",
                    "BrokenRender render [!]",
                    "ErrorBoundary static getDerivedStateFromError",
                    "ErrorBoundary componentWillMount",
                    "ErrorBoundary render error",
                    "ErrorMessage constructor",
                    "ErrorMessage componentWillMount",
                    "ErrorMessage render",
                    "ErrorMessage componentDidMount",
                    "ErrorBoundary componentDidMount",
                })

                v1.render(nil)
                ;(expect(u6)).toHaveYielded({"ErrorBoundary componentWillUnmount", "ErrorMessage componentWillUnmount"})
            end
        )

        it(
            "propagates errors on retry on mounting",
            function()
                -- Line: 1009
                -- upvalues: u5 (upval), u4 (upval), u13 (ref), u16 (ref), u10 (ref), expect (upval)
                -- upvalues: textContent (upval), u6 (upval)
                local v1 = u5.createLegacyRoot()
                v1.render(u4.createElement(u13, nil, u4.createElement(u16, nil, u4.createElement(u10))))
                expect((textContent(v1))).toEqual("Caught an error: Hello.")

                ;(expect(u6)).toHaveYielded({
                    "ErrorBoundary constructor",
                    "ErrorBoundary componentWillMount",
                    "ErrorBoundary render success",
                    "RetryErrorBoundary constructor",
                    "RetryErrorBoundary componentWillMount",
                    "RetryErrorBoundary render",
                    "BrokenRender constructor",
                    "BrokenRender componentWillMount",
                    "BrokenRender render [!]",
                    "RetryErrorBoundary static getDerivedStateFromError [!]",
                    "RetryErrorBoundary componentWillMount",
                    "RetryErrorBoundary render",
                    "BrokenRender constructor",
                    "BrokenRender componentWillMount",
                    "BrokenRender render [!]",
                    "ErrorBoundary static getDerivedStateFromError",
                    "ErrorBoundary componentWillMount",
                    "ErrorBoundary render error",
                    "ErrorBoundary componentDidMount",
                })

                v1.render(nil)
                ;(expect(u6)).toHaveYielded({"ErrorBoundary componentWillUnmount"})
            end
        )

        it(
            "propagates errors inside boundary during componentWillMount",
            function()
                -- Line: 1055
                -- upvalues: u5 (upval), u4 (upval), u13 (ref), u8 (ref), expect (upval), textContent (upval)
                -- upvalues: u6 (upval)
                local v1 = u5.createLegacyRoot()
                v1.render(u4.createElement(u13, nil, u4.createElement(u8)))
                expect((textContent(v1))).toEqual("Caught an error: Hello.")

                ;(expect(u6)).toHaveYielded({
                    "ErrorBoundary constructor",
                    "ErrorBoundary componentWillMount",
                    "ErrorBoundary render success",
                    "BrokenComponentWillMountErrorBoundary constructor",
                    "BrokenComponentWillMountErrorBoundary componentWillMount [!]",
                    "ErrorBoundary static getDerivedStateFromError",
                    "ErrorBoundary componentWillMount",
                    "ErrorBoundary render error",
                    "ErrorBoundary componentDidMount",
                })

                v1.render(nil)
                ;(expect(u6)).toHaveYielded({"ErrorBoundary componentWillUnmount"})
            end
        )

        it(
            "propagates errors inside boundary while rendering error state",
            function()
                -- Line: 1085
                -- upvalues: u5 (upval), u4 (upval), u13 (ref), u7 (ref), u10 (ref), expect (upval), textContent (upval)
                -- upvalues: u6 (upval)
                local v1 = u5.createLegacyRoot()
                v1.render(u4.createElement(u13, nil, u4.createElement(u7, nil, u4.createElement(u10))))
                expect((textContent(v1))).toEqual("Caught an error: Hello.")

                ;(expect(u6)).toHaveYielded({
                    "ErrorBoundary constructor",
                    "ErrorBoundary componentWillMount",
                    "ErrorBoundary render success",
                    "BrokenRenderErrorBoundary constructor",
                    "BrokenRenderErrorBoundary componentWillMount",
                    "BrokenRenderErrorBoundary render success",
                    "BrokenRender constructor",
                    "BrokenRender componentWillMount",
                    "BrokenRender render [!]",
                    "BrokenRenderErrorBoundary static getDerivedStateFromError",
                    "BrokenRenderErrorBoundary componentWillMount",
                    "BrokenRenderErrorBoundary render error [!]",
                    "ErrorBoundary static getDerivedStateFromError",
                    "ErrorBoundary componentWillMount",
                    "ErrorBoundary render error",
                    "ErrorBoundary componentDidMount",
                })

                v1.render(nil)
                ;(expect(u6)).toHaveYielded({"ErrorBoundary componentWillUnmount"})
            end
        )

        it(
            "does not call componentWillUnmount when aborting initial mount",
            function()
                -- Line: 1128
                -- upvalues: u5 (upval), u4 (upval), u13 (ref), u17 (ref), u10 (ref), expect (upval)
                -- upvalues: textContent (upval), u6 (upval)
                local v1 = u5.createLegacyRoot()
                v1.render(u4.createElement(u13, nil, u4.createElement(u17), u4.createElement(u10), u4.createElement(u17)))
                expect((textContent(v1))).toEqual("Caught an error: Hello.")

                ;(expect(u6)).toHaveYielded({
                    "ErrorBoundary constructor",
                    "ErrorBoundary componentWillMount",
                    "ErrorBoundary render success",
                    "Normal constructor",
                    "Normal componentWillMount",
                    "Normal render",
                    "BrokenRender constructor",
                    "BrokenRender componentWillMount",
                    "BrokenRender render [!]",
                    "Normal constructor",
                    "Normal componentWillMount",
                    "Normal render",
                    "ErrorBoundary static getDerivedStateFromError",
                    "ErrorBoundary componentWillMount",
                    "ErrorBoundary render error",
                    "ErrorBoundary componentDidMount",
                })

                v1.render(nil)
                ;(expect(u6)).toHaveYielded({"ErrorBoundary componentWillUnmount"})
            end
        )

        it(
            "resets callback refs if mounting aborts",
            function()
                -- Line: 1171
                -- upvalues: u6 (upval), u5 (upval), u4 (upval), u13 (ref), u10 (ref), expect (upval)
                -- upvalues: textContent (upval)
                local v1 = u5.createLegacyRoot()
                v1.render(
                    u4.createElement(
                        u13,
                        {
                            errorMessageRef = function(a1) -- Line: 1178; upvalues: u6 (upval)
                                local v1 = if not a1 then "nil" else "[object HTMLDivElement]"
                                u6.unstable_yieldValue("Error message ref is set to " .. v1)
                            end,
                        },
                        u4.createElement(
                            "div",
                            {
                                ref = function(a1) -- Line: 1172; upvalues: u6 (upval)
                                    local v1 = if not a1 then "nil" else "[object HTMLDivElement]"
                                    u6.unstable_yieldValue("Child ref is set to " .. v1)
                                end,
                            }
                        ),
                        u4.createElement(u10)
                    )
                )

                expect((textContent(v1))).toEqual("Caught an error: Hello.")

                ;(expect(u6)).toHaveYielded({
                    "ErrorBoundary constructor",
                    "ErrorBoundary componentWillMount",
                    "ErrorBoundary render success",
                    "BrokenRender constructor",
                    "BrokenRender componentWillMount",
                    "BrokenRender render [!]",
                    "ErrorBoundary static getDerivedStateFromError",
                    "ErrorBoundary componentWillMount",
                    "ErrorBoundary render error",
                    "Error message ref is set to [object HTMLDivElement]",
                    "ErrorBoundary componentDidMount",
                })

                v1.render(nil)
                ;(expect(u6)).toHaveYielded({"ErrorBoundary componentWillUnmount", "Error message ref is set to nil"})
            end
        )

        it(
            "resets object refs if mounting aborts",
            function()
                -- Line: 1218
                -- upvalues: u4 (upval), u5 (upval), u13 (ref), u10 (ref), expect (upval), textContent (upval)
                -- upvalues: u6 (upval)
                local v1 = u4.createRef()
                local v2 = u4.createRef()
                local v3 = u5.createLegacyRoot()

                v3.render(
                    u4.createElement(
                        u13,
                        {errorMessageRef = v2},
                        u4.createElement(
                            "div",
                            {ref = v1}
                        ),
                        u4.createElement(u10)
                    )
                )

                expect((textContent(v3))).toEqual("Caught an error: Hello.")

                ;(expect(u6)).toHaveYielded({
                    "ErrorBoundary constructor",
                    "ErrorBoundary componentWillMount",
                    "ErrorBoundary render success",
                    "BrokenRender constructor",
                    "BrokenRender componentWillMount",
                    "BrokenRender render [!]",
                    "ErrorBoundary static getDerivedStateFromError",
                    "ErrorBoundary componentWillMount",
                    "ErrorBoundary render error",
                    "ErrorBoundary componentDidMount",
                })

                local v4 = expect
                v4(string.find(tostring(v2.current), "table: ") ~= nil).toEqual(true)
                v3.render(nil)
                ;(expect(u6)).toHaveYielded({"ErrorBoundary componentWillUnmount"})
                expect(v2.current).toEqual(nil)
            end
        )

        it(
            "successfully mounts if no error occurs",
            function()
                -- Line: 1258
                -- upvalues: u5 (upval), u4 (upval), u13 (ref), expect (upval), textContent (upval), u6 (upval)
                local v1 = u5.createLegacyRoot()
                v1.render(
                    u4.createElement(
                        u13,
                        nil,
                        u4.createElement(
                            "div",
                            nil,
                            {"Mounted successfully."}
                        )
                    )
                )

                expect((textContent(v1))).toEqual("Mounted successfully.")

                ;(expect(u6)).toHaveYielded({
                    "ErrorBoundary constructor",
                    "ErrorBoundary componentWillMount",
                    "ErrorBoundary render success",
                    "ErrorBoundary componentDidMount",
                })

                v1.render(nil)
                ;(expect(u6)).toHaveYielded({"ErrorBoundary componentWillUnmount"})
            end
        )

        it(
            "catches if child throws in constructor during update",
            function()
                -- Line: 1283
                -- upvalues: u5 (upval), u4 (upval), u13 (ref), u17 (ref), u6 (upval), u0 (ref), expect (upval)
                -- upvalues: textContent (upval)
                local v1 = u5.createLegacyRoot()
                v1.render(u4.createElement(u13, nil, u4.createElement(u17)))
                u6.unstable_clearYields()

                v1.render(
                    u4.createElement(
                        u13,
                        nil,
                        u4.createElement(u17),
                        u4.createElement(
                            u17,
                            {logName = "Normal2"}
                        ),
                        u4.createElement(u0)
                    )
                )

                expect((textContent(v1))).toEqual("Caught an error: Hello.")

                ;(expect(u6)).toHaveYielded({
                    "ErrorBoundary componentWillReceiveProps",
                    "ErrorBoundary componentWillUpdate",
                    "ErrorBoundary render success",
                    "Normal componentWillReceiveProps",
                    "Normal componentWillUpdate",
                    "Normal render",
                    "Normal2 constructor",
                    "Normal2 componentWillMount",
                    "Normal2 render",
                    "BrokenConstructor constructor [!]",
                    "ErrorBoundary static getDerivedStateFromError",
                    "ErrorBoundary componentWillUpdate",
                    "ErrorBoundary render error",
                    "Normal componentWillUnmount",
                    "ErrorBoundary componentDidUpdate",
                })

                v1.render(nil)
                ;(expect(u6)).toHaveYielded({"ErrorBoundary componentWillUnmount"})
            end
        )

        it(
            "catches if child throws in componentWillMount during update",
            function()
                -- Line: 1330
                -- upvalues: u5 (upval), u4 (upval), u13 (ref), u17 (ref), u6 (upval), u1 (ref), expect (upval)
                -- upvalues: textContent (upval)
                local v1 = u5.createLegacyRoot()
                v1.render(u4.createElement(u13, nil, u4.createElement(u17)))
                u6.unstable_clearYields()

                v1.render(
                    u4.createElement(
                        u13,
                        nil,
                        u4.createElement(u17),
                        u4.createElement(
                            u17,
                            {logName = "Normal2"}
                        ),
                        u4.createElement(u1)
                    )
                )

                expect((textContent(v1))).toEqual("Caught an error: Hello.")

                ;(expect(u6)).toHaveYielded({
                    "ErrorBoundary componentWillReceiveProps",
                    "ErrorBoundary componentWillUpdate",
                    "ErrorBoundary render success",
                    "Normal componentWillReceiveProps",
                    "Normal componentWillUpdate",
                    "Normal render",
                    "Normal2 constructor",
                    "Normal2 componentWillMount",
                    "Normal2 render",
                    "BrokenComponentWillMount constructor",
                    "BrokenComponentWillMount componentWillMount [!]",
                    "ErrorBoundary static getDerivedStateFromError",
                    "ErrorBoundary componentWillUpdate",
                    "ErrorBoundary render error",
                    "Normal componentWillUnmount",
                    "ErrorBoundary componentDidUpdate",
                })

                v1.render(nil)
                ;(expect(u6)).toHaveYielded({"ErrorBoundary componentWillUnmount"})
            end
        )

        it(
            "catches if child throws in componentWillReceiveProps during update",
            function()
                -- Line: 1376
                -- upvalues: u5 (upval), u4 (upval), u13 (ref), u17 (ref), u3 (ref), u6 (upval), expect (upval)
                -- upvalues: textContent (upval)
                local v1 = u5.createLegacyRoot()
                v1.render(u4.createElement(u13, nil, u4.createElement(u17), u4.createElement(u3)))
                u6.unstable_clearYields()
                v1.render(u4.createElement(u13, nil, u4.createElement(u17), u4.createElement(u3)))
                expect((textContent(v1))).toEqual("Caught an error: Hello.")

                ;(expect(u6)).toHaveYielded({
                    "ErrorBoundary componentWillReceiveProps",
                    "ErrorBoundary componentWillUpdate",
                    "ErrorBoundary render success",
                    "Normal componentWillReceiveProps",
                    "Normal componentWillUpdate",
                    "Normal render",
                    "BrokenComponentWillReceiveProps componentWillReceiveProps [!]",
                    "ErrorBoundary static getDerivedStateFromError",
                    "ErrorBoundary componentWillUpdate",
                    "ErrorBoundary render error",
                    "Normal componentWillUnmount",
                    "BrokenComponentWillReceiveProps componentWillUnmount",
                    "ErrorBoundary componentDidUpdate",
                })

                v1.render(nil)
                ;(expect(u6)).toHaveYielded({"ErrorBoundary componentWillUnmount"})
            end
        )

        it(
            "catches if child throws in componentWillUpdate during update",
            function()
                -- Line: 1422
                -- upvalues: u5 (upval), u4 (upval), u13 (ref), u17 (ref), u4_2 (ref), u6 (upval), expect (upval)
                -- upvalues: textContent (upval)
                local v1 = u5.createLegacyRoot()
                v1.render(u4.createElement(u13, nil, u4.createElement(u17), u4.createElement(u4_2)))
                u6.unstable_clearYields()
                v1.render(u4.createElement(u13, nil, u4.createElement(u17), u4.createElement(u4_2)))
                expect((textContent(v1))).toEqual("Caught an error: Hello.")

                ;(expect(u6)).toHaveYielded({
                    "ErrorBoundary componentWillReceiveProps",
                    "ErrorBoundary componentWillUpdate",
                    "ErrorBoundary render success",
                    "Normal componentWillReceiveProps",
                    "Normal componentWillUpdate",
                    "Normal render",
                    "BrokenComponentWillUpdate componentWillReceiveProps",
                    "BrokenComponentWillUpdate componentWillUpdate [!]",
                    "ErrorBoundary static getDerivedStateFromError",
                    "ErrorBoundary componentWillUpdate",
                    "ErrorBoundary render error",
                    "Normal componentWillUnmount",
                    "BrokenComponentWillUpdate componentWillUnmount",
                    "ErrorBoundary componentDidUpdate",
                })

                v1.render(nil)
                ;(expect(u6)).toHaveYielded({"ErrorBoundary componentWillUnmount"})
            end
        )

        it(
            "catches if child throws in render during update",
            function()
                -- Line: 1468
                -- upvalues: u5 (upval), u4 (upval), u13 (ref), u17 (ref), u6 (upval), u10 (ref), expect (upval)
                -- upvalues: textContent (upval)
                local v1 = u5.createLegacyRoot()
                v1.render(u4.createElement(u13, nil, u4.createElement(u17)))
                u6.unstable_clearYields()

                v1.render(
                    u4.createElement(
                        u13,
                        nil,
                        u4.createElement(u17),
                        u4.createElement(
                            u17,
                            {logName = "Normal2"}
                        ),
                        u4.createElement(u10)
                    )
                )

                expect((textContent(v1))).toEqual("Caught an error: Hello.")

                ;(expect(u6)).toHaveYielded({
                    "ErrorBoundary componentWillReceiveProps",
                    "ErrorBoundary componentWillUpdate",
                    "ErrorBoundary render success",
                    "Normal componentWillReceiveProps",
                    "Normal componentWillUpdate",
                    "Normal render",
                    "Normal2 constructor",
                    "Normal2 componentWillMount",
                    "Normal2 render",
                    "BrokenRender constructor",
                    "BrokenRender componentWillMount",
                    "BrokenRender render [!]",
                    "ErrorBoundary static getDerivedStateFromError",
                    "ErrorBoundary componentWillUpdate",
                    "ErrorBoundary render error",
                    "Normal componentWillUnmount",
                    "ErrorBoundary componentDidUpdate",
                })

                v1.render(nil)
                ;(expect(u6)).toHaveYielded({"ErrorBoundary componentWillUnmount"})
            end
        )

        it(
            "keeps refs up-to-date during updates",
            function()
                -- Line: 1514
                -- upvalues: u6 (upval), u5 (upval), u4 (upval), u13 (ref), expect (upval), u10 (ref)
                -- upvalues: textContent (upval)
                local function child1Ref(a1) -- Line: 1515; upvalues: u6 (upval)
                    local v1 = if not a1 then "nil" else "[object HTMLDivElement]"
                    u6.unstable_yieldValue("Child1 ref is set to " .. v1)
                end

                local function errorMessageRef(a1) -- Line: 1525; upvalues: u6 (upval)
                    local v1 = if not a1 then "nil" else "[object HTMLDivElement]"
                    u6.unstable_yieldValue("Error message ref is set to " .. v1)
                end

                local v1 = u5.createLegacyRoot()

                v1.render(
                    u4.createElement(
                        u13,
                        {errorMessageRef = errorMessageRef},
                        u4.createElement(
                            "div",
                            {ref = child1Ref}
                        )
                    )
                )

                ;(expect(u6)).toHaveYielded({
                    "ErrorBoundary constructor",
                    "ErrorBoundary componentWillMount",
                    "ErrorBoundary render success",
                    "Child1 ref is set to [object HTMLDivElement]",
                    "ErrorBoundary componentDidMount",
                })

                v1.render(
                    u4.createElement(
                        u13,
                        {errorMessageRef = errorMessageRef},
                        u4.createElement(
                            "div",
                            {ref = child1Ref}
                        ),
                        u4.createElement(
                            "div",
                            {
                                ref = function(a1) -- Line: 1520; upvalues: u6 (upval)
                                    local v1 = if not a1 then "nil" else "[object HTMLDivElement]"
                                    u6.unstable_yieldValue("Child2 ref is set to " .. v1)
                                end,
                            }
                        ),
                        u4.createElement(u10)
                    )
                )

                expect((textContent(v1))).toEqual("Caught an error: Hello.")

                ;(expect(u6)).toHaveYielded({
                    "ErrorBoundary componentWillReceiveProps",
                    "ErrorBoundary componentWillUpdate",
                    "ErrorBoundary render success",
                    "BrokenRender constructor",
                    "BrokenRender componentWillMount",
                    "BrokenRender render [!]",
                    "ErrorBoundary static getDerivedStateFromError",
                    "ErrorBoundary componentWillUpdate",
                    "ErrorBoundary render error",
                    "Child1 ref is set to nil",
                    "Error message ref is set to [object HTMLDivElement]",
                    "ErrorBoundary componentDidUpdate",
                })

                v1.render(nil)
                ;(expect(u6)).toHaveYielded({"ErrorBoundary componentWillUnmount", "Error message ref is set to nil"})
            end
        )

        it(
            "recovers from componentWillUnmount errors on update",
            function()
                -- Line: 1582
                -- upvalues: u5 (upval), u4 (upval), u13 (ref), u6_2 (ref), u17 (ref), u6 (upval), expect (upval)
                -- upvalues: textContent (upval)
                local v1 = u5.createLegacyRoot()
                v1.render(u4.createElement(u13, nil, u4.createElement(u6_2), u4.createElement(u6_2), u4.createElement(u17)))
                u6.unstable_clearYields()

                v1.render(
                    u4.createElement(
                        u13,
                        nil,
                        u4.createElement(
                            u6_2,
                            {key = 1}
                        )
                    )
                )

                expect((textContent(v1))).toEqual("Caught an error: Hello.")

                ;(expect(u6)).toHaveYielded({
                    "ErrorBoundary componentWillReceiveProps",
                    "ErrorBoundary componentWillUpdate",
                    "ErrorBoundary render success",
                    "BrokenComponentWillUnmount componentWillReceiveProps",
                    "BrokenComponentWillUnmount componentWillUpdate",
                    "BrokenComponentWillUnmount render",
                    "BrokenComponentWillUnmount componentWillUnmount [!]",
                    "Normal componentWillUnmount",
                    "BrokenComponentWillUnmount componentDidUpdate",
                    "ErrorBoundary componentDidUpdate",
                    "ErrorBoundary static getDerivedStateFromError",
                    "ErrorBoundary componentWillUpdate",
                    "ErrorBoundary render error",
                    "BrokenComponentWillUnmount componentWillUnmount [!]",
                    "ErrorBoundary componentDidUpdate",
                    "ErrorBoundary static getDerivedStateFromError",
                    "ErrorBoundary componentWillUpdate",
                    "ErrorBoundary render error",
                    "ErrorBoundary componentDidUpdate",
                })

                v1.render(nil)
                ;(expect(u6)).toHaveYielded({"ErrorBoundary componentWillUnmount"})
            end
        )

        it(
            "recovers from nested componentWillUnmount errors on update",
            function()
                -- Line: 1643
                -- upvalues: u5 (upval), u4 (upval), u13 (ref), u17 (ref), u6_2 (ref), u6 (upval), expect (upval)
                -- upvalues: textContent (upval)
                local v1 = u5.createLegacyRoot()
                v1.render(u4.createElement(u13, nil, u4.createElement(u17, nil, u4.createElement(u6_2)), u4.createElement(u6_2)))
                u6.unstable_clearYields()

                v1.render(
                    u4.createElement(
                        u13,
                        nil,
                        u4.createElement(
                            u17,
                            {key = 1},
                            u4.createElement(u6_2)
                        )
                    )
                )

                expect((textContent(v1))).toEqual("Caught an error: Hello.")

                ;(expect(u6)).toHaveYielded({
                    "ErrorBoundary componentWillReceiveProps",
                    "ErrorBoundary componentWillUpdate",
                    "ErrorBoundary render success",
                    "Normal componentWillReceiveProps",
                    "Normal componentWillUpdate",
                    "Normal render",
                    "BrokenComponentWillUnmount componentWillReceiveProps",
                    "BrokenComponentWillUnmount componentWillUpdate",
                    "BrokenComponentWillUnmount render",
                    "BrokenComponentWillUnmount componentWillUnmount [!]",
                    "BrokenComponentWillUnmount componentDidUpdate",
                    "Normal componentDidUpdate",
                    "ErrorBoundary componentDidUpdate",
                    "ErrorBoundary static getDerivedStateFromError",
                    "ErrorBoundary componentWillUpdate",
                    "ErrorBoundary render error",
                    "Normal componentWillUnmount",
                    "BrokenComponentWillUnmount componentWillUnmount [!]",
                    "ErrorBoundary componentDidUpdate",
                    "ErrorBoundary static getDerivedStateFromError",
                    "ErrorBoundary componentWillUpdate",
                    "ErrorBoundary render error",
                    "ErrorBoundary componentDidUpdate",
                })

                v1.render(nil)
                ;(expect(u6)).toHaveYielded({"ErrorBoundary componentWillUnmount"})
            end
        )

        it(
            "picks the right boundary when handling unmounting errors",
            function()
                -- Line: 1711
                -- upvalues: u4 (upval), u5 (upval), u13 (ref), u6_2 (ref), u6 (upval), expect (upval)
                -- upvalues: textContent (upval)
                local function renderInnerError(a1) -- Line: 1712; upvalues: u4 (upval)
                    return u4.createElement("div", nil, "Caught an inner error: ", a1.message, ".")
                end

                local function renderOuterError(a1) -- Line: 1721; upvalues: u4 (upval)
                    return u4.createElement("div", nil, "Caught an outer error: ", a1.message, ".")
                end

                local v1 = u5.createLegacyRoot()

                v1.render(
                    u4.createElement(
                        u13,
                        {logName = "OuterErrorBoundary", renderError = renderOuterError},
                        u4.createElement(
                            u13,
                            {logName = "InnerErrorBoundary", renderError = renderInnerError},
                            u4.createElement(u6_2)
                        )
                    )
                )

                u6.unstable_clearYields()

                v1.render(
                    u4.createElement(
                        u13,
                        {logName = "OuterErrorBoundary", renderError = renderOuterError},
                        u4.createElement(
                            u13,
                            {logName = "InnerErrorBoundary", renderError = renderInnerError}
                        )
                    )
                )

                expect((textContent(v1))).toEqual("Caught an inner error: Hello.")

                ;(expect(u6)).toHaveYielded({
                    "OuterErrorBoundary componentWillReceiveProps",
                    "OuterErrorBoundary componentWillUpdate",
                    "OuterErrorBoundary render success",
                    "InnerErrorBoundary componentWillReceiveProps",
                    "InnerErrorBoundary componentWillUpdate",
                    "InnerErrorBoundary render success",
                    "BrokenComponentWillUnmount componentWillUnmount [!]",
                    "InnerErrorBoundary componentDidUpdate",
                    "OuterErrorBoundary componentDidUpdate",
                    "ErrorBoundary static getDerivedStateFromError",
                    "InnerErrorBoundary componentWillUpdate",
                    "InnerErrorBoundary render error",
                    "InnerErrorBoundary componentDidUpdate",
                })

                v1.render(nil)
                ;(expect(u6)).toHaveYielded({"OuterErrorBoundary componentWillUnmount", "InnerErrorBoundary componentWillUnmount"})
            end
        )

        it(
            "can recover from error state",
            function()
                -- Line: 1786
                -- upvalues: u5 (upval), u4 (upval), u13 (ref), u10 (ref), u17 (ref), expect (upval)
                -- upvalues: textContent (upval), u6 (upval)
                local v1 = u5.createLegacyRoot()
                v1.render(u4.createElement(u13, nil, u4.createElement(u10)))
                v1.render(u4.createElement(u13, nil, u4.createElement(u17)))
                expect((textContent(v1))).toEqual("Caught an error: Hello.")
                u6.unstable_clearYields()

                v1.render(
                    u4.createElement(
                        u13,
                        {forceRetry = true},
                        u4.createElement(u17)
                    )
                )

                expect((textContent(v1))).never.toContain("Caught an error")

                ;(expect(u6)).toHaveYielded({
                    "ErrorBoundary componentWillReceiveProps",
                    "ErrorBoundary componentWillUpdate",
                    "ErrorBoundary render success",
                    "Normal constructor",
                    "Normal componentWillMount",
                    "Normal render",
                    "Normal componentDidMount",
                    "ErrorBoundary componentDidUpdate",
                })

                v1.render(nil)
                ;(expect(u6)).toHaveYielded({"ErrorBoundary componentWillUnmount", "Normal componentWillUnmount"})
            end
        )

        it(
            "can update multiple times in error state",
            function()
                -- Line: 1827
                -- upvalues: u5 (upval), u4 (upval), u13 (ref), u10 (ref), expect (upval), textContent (upval)
                local v1 = u5.createLegacyRoot()
                v1.render(u4.createElement(u13, nil, u4.createElement(u10)))
                expect((textContent(v1))).toEqual("Caught an error: Hello.")
                v1.render(u4.createElement(u13, nil, u4.createElement(u10)))
                expect((textContent(v1))).toEqual("Caught an error: Hello.")
                v1.render(nil)
                v1.render(u4.createElement("div", nil, "Other screen"))
                expect((textContent(v1))).toEqual("Other screen")
                v1.render(nil)
            end
        )

        it(
            "doesn't get into inconsistent state during removals",
            function()
                -- Line: 1845
                -- upvalues: u5 (upval), u4 (upval), u13 (ref), u17 (ref), u6_2 (ref), expect (upval)
                -- upvalues: textContent (upval), u6 (upval)
                local v1 = u5.createLegacyRoot()
                v1.render(u4.createElement(u13, nil, u4.createElement(u17), u4.createElement(u6_2), u4.createElement(u17)))
                v1.render(u4.createElement(u13))
                expect((textContent(v1))).toEqual("Caught an error: Hello.")
                u6.unstable_clearYields()
                v1.render(nil)
                ;(expect(u6)).toHaveYielded({"ErrorBoundary componentWillUnmount"})
            end
        )

        it(
            "doesn't get into inconsistent state during additions",
            function()
                -- Line: 1866
                -- upvalues: u5 (upval), u4 (upval), u13 (ref), u17 (ref), u10 (ref), expect (upval)
                -- upvalues: textContent (upval), u6 (upval)
                local v1 = u5.createLegacyRoot()
                v1.render(u4.createElement(u13))
                v1.render(u4.createElement(u13, nil, u4.createElement(u17), u4.createElement(u10), u4.createElement(u17)))
                expect((textContent(v1))).toEqual("Caught an error: Hello.")
                u6.unstable_clearYields()
                v1.render(nil)
                ;(expect(u6)).toHaveYielded({"ErrorBoundary componentWillUnmount"})
            end
        )

        it(
            "doesn't get into inconsistent state during reorders",
            function()
                -- Line: 1886
                -- upvalues: u4 (upval), u17 (ref), u5 (upval), u13 (ref), expect (upval), textContent (upval)
                -- upvalues: u6 (upval)
                local u0 = false
                local u6_2 = u4.Component:extend("MaybeBrokenRender")

                function u6_2.render(a1) -- Line: 1890; upvalues: u0 (ref), u4 (upval)
                    if u0 then
                        error("Hello", 0)
                    end

                    return u4.createElement("div", nil, a1.props.children)
                end

                local function getAMixOfNormalAndBrokenRenderElements()
                    -- Line: 1898
                    -- upvalues: u4 (upval), u17 (upval), u6_2 (val)
                    local v1, v2
                    local v3 = {}

                    for i = 1, 1000 do
                        table.insert(
                            v3,
                            (u4.createElement(
                                u17,
                                {key = i}
                            ))
                        )
                    end

                    table.insert(
                        v3,
                        (u4.createElement(
                            u6_2,
                            {key = 101}
                        ))
                    )

                    local v4 = #v3

                    while v4 ~= 1 do
                        v1 = math.floor((math.random()) * v4) + 1
                        v4 = v4 - 1
                        v2 = v3[v4]
                        v3[v4] = v3[v1]
                        v3[v1] = v2
                    end

                    return v3
                end

                local v1 = u5.createLegacyRoot()

                v1.render(u4.createElement(u13, nil, (getAMixOfNormalAndBrokenRenderElements())))
                expect((textContent(v1))).never.toContain("Caught an error")

                u0 = true
                v1.render(u4.createElement(u13, nil, (getAMixOfNormalAndBrokenRenderElements())))
                expect((textContent(v1))).toEqual("Caught an error: Hello.")
                u6.unstable_clearYields()
                v1.render(nil)
                ;(expect(u6)).toHaveYielded({"ErrorBoundary componentWillUnmount"})
            end
        )

        it(
            "catches errors originating downstream",
            function() -- Line: 1956; upvalues: u4 (upval), u6 (upval), u5 (upval), u13 (ref), expect (upval)
                local u0 = false
                local v1 = u4.Component:extend("Stateful")

                function v1.init(a1) -- Line: 1960
                    a1.state = {shouldThrow = false}
                end

                function v1.render(a1) -- Line: 1965; upvalues: u0 (ref), u6 (upval), u4 (upval)
                    if u0 then
                        u6.unstable_yieldValue("Stateful render [!]")
                        error("Hello", 0)
                    end

                    return u4.createElement("div", nil, a1.props.children)
                end

                local u9 = nil
                local v2 = u5.createLegacyRoot()

                v2.render(
                    u4.createElement(
                        u13,
                        nil,
                        u4.createElement(
                            v1,
                            {
                                ref = function(a1) -- Line: 1982; upvalues: u9 (ref)
                                    u9 = a1
                                end,
                            }
                        )
                    )
                )

                u6.unstable_clearYields()

                expect(function() -- Line: 1989; upvalues: u0 (ref), u9 (ref)
                    u0 = true
                    u9:forceUpdate()
                end).never.toThrow()

                ;(expect(u6)).toHaveYielded({
                    "Stateful render [!]",
                    "ErrorBoundary static getDerivedStateFromError",
                    "ErrorBoundary componentWillUpdate",
                    "ErrorBoundary render error",
                    "ErrorBoundary componentDidUpdate",
                })

                v2.render(nil)
                ;(expect(u6)).toHaveYielded({"ErrorBoundary componentWillUnmount"})
            end
        )

        it(
            "catches errors in componentDidMount",
            function()
                -- Line: 2005
                -- upvalues: u5 (upval), u4 (upval), u13 (ref), u6_2 (ref), u17 (ref), u2 (ref), expect (upval)
                -- upvalues: u6 (upval)
                local v1 = u5.createLegacyRoot()
                v1.render(
                    u4.createElement(
                        u13,
                        nil,
                        u4.createElement(u6_2, nil, u4.createElement(u17)),
                        u4.createElement(u2),
                        u4.createElement(
                            u17,
                            {logName = "LastChild"}
                        )
                    )
                )

                ;(expect(u6)).toHaveYielded({
                    "ErrorBoundary constructor",
                    "ErrorBoundary componentWillMount",
                    "ErrorBoundary render success",
                    "BrokenComponentWillUnmount constructor",
                    "BrokenComponentWillUnmount componentWillMount",
                    "BrokenComponentWillUnmount render",
                    "Normal constructor",
                    "Normal componentWillMount",
                    "Normal render",
                    "BrokenComponentDidMount constructor",
                    "BrokenComponentDidMount componentWillMount",
                    "BrokenComponentDidMount render",
                    "LastChild constructor",
                    "LastChild componentWillMount",
                    "LastChild render",
                    "Normal componentDidMount",
                    "BrokenComponentWillUnmount componentDidMount",
                    "BrokenComponentDidMount componentDidMount [!]",
                    "LastChild componentDidMount",
                    "ErrorBoundary componentDidMount",
                    "ErrorBoundary static getDerivedStateFromError",
                    "ErrorBoundary componentWillUpdate",
                    "ErrorBoundary render error",
                    "BrokenComponentWillUnmount componentWillUnmount [!]",
                    "Normal componentWillUnmount",
                    "BrokenComponentDidMount componentWillUnmount",
                    "LastChild componentWillUnmount",
                    "ErrorBoundary componentDidUpdate",
                    "ErrorBoundary static getDerivedStateFromError",
                    "ErrorBoundary componentWillUpdate",
                    "ErrorBoundary render error",
                    "ErrorBoundary componentDidUpdate",
                })

                v1.render(nil)
                ;(expect(u6)).toHaveYielded({"ErrorBoundary componentWillUnmount"})
            end
        )

        it(
            "catches errors in componentDidUpdate",
            function()
                -- Line: 2069
                -- upvalues: u5 (upval), u4 (upval), u13 (ref), u5_2 (ref), u6 (upval), expect (upval)
                local v1 = u5.createLegacyRoot()
                v1.render(u4.createElement(u13, nil, u4.createElement(u5_2)))
                u6.unstable_clearYields()
                v1.render(u4.createElement(u13, nil, u4.createElement(u5_2)))

                ;(expect(u6)).toHaveYielded({
                    "ErrorBoundary componentWillReceiveProps",
                    "ErrorBoundary componentWillUpdate",
                    "ErrorBoundary render success",
                    "BrokenComponentDidUpdate componentWillReceiveProps",
                    "BrokenComponentDidUpdate componentWillUpdate",
                    "BrokenComponentDidUpdate render",
                    "BrokenComponentDidUpdate componentDidUpdate [!]",
                    "ErrorBoundary componentDidUpdate",
                    "ErrorBoundary static getDerivedStateFromError",
                    "ErrorBoundary componentWillUpdate",
                    "ErrorBoundary render error",
                    "BrokenComponentDidUpdate componentWillUnmount",
                    "ErrorBoundary componentDidUpdate",
                })

                v1.render(nil)
                ;(expect(u6)).toHaveYielded({"ErrorBoundary componentWillUnmount"})
            end
        )

        xit(
            "catches errors in useEffect",
            function()
                -- Line: 2111
                -- upvalues: u5 (upval), u4 (upval), u13 (ref), u11 (ref), expect (upval), u6 (upval)
                -- upvalues: textContent (upval)
                local u2 = u5.createLegacyRoot()
                u5.act(function()
                    -- Line: 2114
                    -- upvalues: u2 (val), u4 (upval), u13 (upval), u11 (upval), expect (upval), u6 (upval)
                    -- upvalues: textContent (upval)
                    u2.render(u4.createElement(u13, nil, u4.createElement(u11, nil, "Initial value")))

                    ;(expect(u6)).toHaveYielded({
                        "ErrorBoundary constructor",
                        "ErrorBoundary componentWillMount",
                        "ErrorBoundary render success",
                        "BrokenUseEffect render",
                        "ErrorBoundary componentDidMount",
                    })

                    expect((textContent(u2))).toEqual("Initial value")
                    u6.unstable_clearYields()
                end)

                ;(expect(u6)).toHaveYielded({
                    "BrokenUseEffect useEffect [!]",
                    "ErrorBoundary static getDerivedStateFromError",
                    "ErrorBoundary componentWillUpdate",
                    "ErrorBoundary render error",
                    "ErrorBoundary componentDidUpdate",
                })

                expect((textContent(u2))).toEqual("Caught an error: Hello.")
            end
        )

        it(
            "catches errors in useLayoutEffect",
            function()
                -- Line: 2144
                -- upvalues: u5 (upval), u4 (upval), u13 (ref), u12 (ref), expect (upval), u6 (upval)
                -- upvalues: textContent (upval)
                local v1 = u5.createLegacyRoot()
                v1.render(u4.createElement(u13, nil, u4.createElement(u12, nil, "Initial value")))

                ;(expect(u6)).toHaveYielded({
                    "ErrorBoundary constructor",
                    "ErrorBoundary componentWillMount",
                    "ErrorBoundary render success",
                    "BrokenUseLayoutEffect render",
                    "BrokenUseLayoutEffect useLayoutEffect [!]",
                    "ErrorBoundary componentDidMount",
                    "ErrorBoundary static getDerivedStateFromError",
                    "ErrorBoundary componentWillUpdate",
                    "ErrorBoundary render error",
                    "ErrorBoundary componentDidUpdate",
                })

                expect((textContent(v1))).toEqual("Caught an error: Hello.")
            end
        )

        it(
            "propagates errors inside boundary during componentDidMount",
            function()
                -- Line: 2172
                -- upvalues: u5 (upval), u4 (upval), u13 (ref), u9 (ref), expect (upval), textContent (upval)
                -- upvalues: u6 (upval)
                local v1 = u5.createLegacyRoot()
                v1.render(
                    u4.createElement(
                        u13,
                        nil,
                        u4.createElement(
                            u9,
                            {
                                renderError = function(a1) -- Line: 2181; upvalues: u4 (upval)
                                    return u4.createElement("div", nil, "We should never catch our own error: ", a1.message, ".")
                                end,
                            }
                        )
                    )
                )

                expect((textContent(v1))).toEqual("Caught an error: Hello.")

                ;(expect(u6)).toHaveYielded({
                    "ErrorBoundary constructor",
                    "ErrorBoundary componentWillMount",
                    "ErrorBoundary render success",
                    "BrokenComponentDidMountErrorBoundary constructor",
                    "BrokenComponentDidMountErrorBoundary componentWillMount",
                    "BrokenComponentDidMountErrorBoundary render success",
                    "BrokenComponentDidMountErrorBoundary componentDidMount [!]",
                    "ErrorBoundary componentDidMount",
                    "ErrorBoundary static getDerivedStateFromError",
                    "ErrorBoundary componentWillUpdate",
                    "ErrorBoundary render error",
                    "BrokenComponentDidMountErrorBoundary componentWillUnmount",
                    "ErrorBoundary componentDidUpdate",
                })

                v1.render(nil)
                ;(expect(u6)).toHaveYielded({"ErrorBoundary componentWillUnmount"})
            end
        )

        it(
            "calls static getDerivedStateFromError for each error that is captured",
            function()
                -- Line: 2217
                -- upvalues: u4 (upval), u5 (upval), u13 (ref), u6_2 (ref), u5_2 (ref), u6 (upval), expect (upval)
                -- upvalues: textContent (upval)
                local function renderUnmountError(a1) -- Line: 2218; upvalues: u4 (upval)
                    return u4.createElement("div", nil, "Caught an unmounting error: ", a1.message, ".")
                end

                local function renderUpdateError(a1) -- Line: 2227; upvalues: u4 (upval)
                    return u4.createElement("div", nil, "Caught an updating error: ", a1.message, ".")
                end

                local v1 = u5.createLegacyRoot()

                v1.render(
                    u4.createElement(
                        u13,
                        {logName = "OuterErrorBoundary"},
                        u4.createElement(
                            u13,
                            {logName = "InnerUnmountBoundary", renderError = renderUnmountError},
                            u4.createElement(
                                u6_2,
                                {errorText = "E1"}
                            ),
                            u4.createElement(
                                u6_2,
                                {errorText = "E2"}
                            )
                        ),
                        u4.createElement(
                            u13,
                            {logName = "InnerUpdateBoundary", renderError = renderUpdateError},
                            u4.createElement(
                                u5_2,
                                {errorText = "E3"}
                            ),
                            u4.createElement(
                                u5_2,
                                {errorText = "E4"}
                            )
                        )
                    )
                )

                u6.unstable_clearYields()

                v1.render(
                    u4.createElement(
                        u13,
                        {logName = "OuterErrorBoundary"},
                        u4.createElement(
                            u13,
                            {logName = "InnerUnmountBoundary", renderError = renderUnmountError}
                        ),
                        u4.createElement(
                            u13,
                            {logName = "InnerUpdateBoundary", renderError = renderUpdateError},
                            u4.createElement(
                                u5_2,
                                {errorText = "E3"}
                            ),
                            u4.createElement(
                                u5_2,
                                {errorText = "E4"}
                            )
                        )
                    )
                )

                expect((textContent(v1))).toEqual("Caught an unmounting error: E2.Caught an updating error: E4.")

                ;(expect(u6)).toHaveYielded({
                    "OuterErrorBoundary componentWillReceiveProps",
                    "OuterErrorBoundary componentWillUpdate",
                    "OuterErrorBoundary render success",
                    "InnerUnmountBoundary componentWillReceiveProps",
                    "InnerUnmountBoundary componentWillUpdate",
                    "InnerUnmountBoundary render success",
                    "InnerUpdateBoundary componentWillReceiveProps",
                    "InnerUpdateBoundary componentWillUpdate",
                    "InnerUpdateBoundary render success",
                    "BrokenComponentDidUpdate componentWillReceiveProps",
                    "BrokenComponentDidUpdate componentWillUpdate",
                    "BrokenComponentDidUpdate render",
                    "BrokenComponentDidUpdate componentWillReceiveProps",
                    "BrokenComponentDidUpdate componentWillUpdate",
                    "BrokenComponentDidUpdate render",
                    "BrokenComponentWillUnmount componentWillUnmount [!]",
                    "BrokenComponentWillUnmount componentWillUnmount [!]",
                    "InnerUnmountBoundary componentDidUpdate",
                    "BrokenComponentDidUpdate componentDidUpdate [!]",
                    "BrokenComponentDidUpdate componentDidUpdate [!]",
                    "InnerUpdateBoundary componentDidUpdate",
                    "OuterErrorBoundary componentDidUpdate",
                    "ErrorBoundary static getDerivedStateFromError",
                    "ErrorBoundary static getDerivedStateFromError",
                    "InnerUnmountBoundary componentWillUpdate",
                    "InnerUnmountBoundary render error",
                    "ErrorBoundary static getDerivedStateFromError",
                    "ErrorBoundary static getDerivedStateFromError",
                    "InnerUpdateBoundary componentWillUpdate",
                    "InnerUpdateBoundary render error",
                    "BrokenComponentDidUpdate componentWillUnmount",
                    "BrokenComponentDidUpdate componentWillUnmount",
                    "InnerUnmountBoundary componentDidUpdate",
                    "InnerUpdateBoundary componentDidUpdate",
                })

                v1.render(nil)

                ;(expect(u6)).toHaveYielded({
                    "OuterErrorBoundary componentWillUnmount",
                    "InnerUnmountBoundary componentWillUnmount",
                    "InnerUpdateBoundary componentWillUnmount",
                })
            end
        )

        it(
            "discards a bad root if the root component fails",
            function() -- Line: 2350; upvalues: u5 (upval), expect (upval), u4 (upval)
                local v1 = nil
                local v2 = nil
                local u6 = u5.createLegacyRoot()
                local success, err = pcall(function() -- Line: 2360; upvalues: expect (upval), u6 (val), u4 (upval)
                    expect(function() -- Line: 2361; upvalues: u6 (upval), u4 (upval)
                        return u6.render(u4.createElement(nil))
                    end).toErrorDev("React.createElement: type is invalid -- expected a string (for built-in components) or a class/function (for composite components) but got: nil.")
                end)

                if not success then
                    v1 = err
                end

                local success_2, err_2 = pcall(function()
                    -- Line: 2373
                    -- upvalues: expect (upval), u6 (val), u4 (upval)
                    expect(function() -- Line: 2374; upvalues: u6 (upval), u4 (upval)
                        return u6.render(u4.createElement(nil))
                    end).toErrorDev("React.createElement: type is invalid -- expected a string (for built-in components) or a class/function (for composite components) but got: nil.")
                end)

                if not success_2 then
                    v2 = err_2
                end

                expect(v1.message).toMatch("but got: nil")
                expect(v2.message).toMatch("but got: nil")
            end
        )

        it(
            "renders empty output if error boundary does not handle the error",
            function()
                -- Line: 2389
                -- upvalues: u5 (upval), expect (upval), u4 (upval), u15 (ref), u10 (ref), textContent (upval)
                -- upvalues: u6 (upval)
                local u2 = u5.createLegacyRoot()
                expect(function() -- Line: 2393; upvalues: u2 (val), u4 (upval), u15 (upval), u10 (upval)
                    return u2.render(u4.createElement("div", nil, "Sibling", u4.createElement(u15, nil, u4.createElement(u10))))
                end).toThrow("Hello")

                expect((textContent(u2))).toEqual("")

                ;(expect(u6)).toHaveYielded({
                    "NoopErrorBoundary constructor",
                    "NoopErrorBoundary componentWillMount",
                    "NoopErrorBoundary render",
                    "BrokenRender constructor",
                    "BrokenRender componentWillMount",
                    "BrokenRender render [!]",
                    "NoopErrorBoundary static getDerivedStateFromError",
                    "NoopErrorBoundary render",
                    "BrokenRender constructor",
                    "BrokenRender componentWillMount",
                    "BrokenRender render [!]",
                })
            end
        )

        it(
            "passes first error when two errors happen in commit",
            function() -- Line: 2423; upvalues: u4 (upval), u5 (upval), expect (upval)
                local u0 = {}
                local v1 = nil
                local u7 = u4.Component:extend("Child")

                function u7.render(a1) -- Line: 2429; upvalues: u4 (upval)
                    return u4.createElement("div")
                end

                function u7.componentDidMount(a1) -- Line: 2432; upvalues: u0 (val)
                    table.insert(u0, "child sad")
                    error("child sad")
                end

                local v2 = u4.Component:extend("Parent")

                function v2.render(a1) -- Line: 2438; upvalues: u4 (upval), u7 (val)
                    return u4.createElement(u7)
                end

                function v2.componentDidMount(a1) -- Line: 2441; upvalues: u0 (val)
                    table.insert(u0, "parent sad")
                    error("parent sad")
                end

                local success, err = pcall((u5.createLegacyRoot()).render, (u4.createElement(v2)))

                if not success then
                    if err.message ~= "parent sad" and err.message ~= "child sad" then
                        error(err)
                    end

                    v1 = err
                end

                ;(expect(u0)).toEqual({"child sad", "parent sad"})
                expect(v1.message).toBe("child sad")
            end
        )

        it(
            "propagates uncaught error inside unbatched initial mount",
            function() -- Line: 2466; upvalues: u5 (upval), expect (upval), u4 (upval)
                local function Foo() -- Line: 2467
                    error("foo error", 0)
                end

                local u3 = u5.createLegacyRoot()

                expect(function() -- Line: 2474; upvalues: u5 (upval), u3 (val), u4 (upval), Foo (val)
                    u5.batchedUpdates(function() -- Line: 2475; upvalues: u3 (upval), u4 (upval), Foo (upval)
                        u3.render(u4.createElement(Foo))
                    end)
                end).toThrow("foo error")
            end
        )

        it(
            "handles errors that occur in before-mutation commit hook",
            function() -- Line: 2480; upvalues: u4 (upval), u5 (upval), expect (upval)
                local u0 = {}
                local v1 = nil
                local u7 = u4.Component:extend("Child")

                function u7.getSnapshotBeforeUpdate(a1) -- Line: 2486; upvalues: u0 (val)
                    table.insert(u0, "child sad")
                    error("child sad")
                end

                function u7.componentDidUpdate(a1) -- Line: 2490
                end

                function u7.render(a1) -- Line: 2491; upvalues: u4 (upval)
                    return u4.createElement("div")
                end

                local v2 = u4.Component:extend("Parent")

                function v2.getSnapshotBeforeUpdate(a1) -- Line: 2496; upvalues: u0 (val)
                    table.insert(u0, "parent sad")
                    error("parent sad")
                end

                function v2.componentDidUpdate(a1) -- Line: 2500
                end

                function v2.render(a1) -- Line: 2501; upvalues: u4 (upval), u7 (val)
                    return u4.createElement(u7, a1.props)
                end

                local v3 = u5.createLegacyRoot()

                v3.render(
                    u4.createElement(
                        v2,
                        {value = 1}
                    )
                )

                local success, err = pcall(
                    v3.render,
                    (u4.createElement(
                        v2,
                        {value = 2}
                    ))
                )

                if not success then
                    if string.sub(err.message, -10) ~= "parent sad"
                        and string.sub(err.message, -9) ~= "child sad" then
                        error(err)
                    end

                    v1 = err
                end

                ;(expect(u0)).toEqual({"child sad", "parent sad"})
                expect(v1.message).toBe("child sad")
            end
        )

        it(
            "should warn if an error boundary with only componentDidCatch does not update state",
            function() -- Line: 2528; upvalues: u4 (upval), u5 (upval), expect (upval), textContent (upval)
                local u5_2 = u4.Component:extend("InvalidErrorBoundary")

                function u5_2.componentDidCatch(a1, a2, a3) -- Line: 2531
                end

                function u5_2.render(a1) -- Line: 2536
                    return a1.props.children
                end

                local function Throws() -- Line: 2540
                    error("expected")
                end

                local u11 = u5.createLegacyRoot()

                expect(function() -- Line: 2548; upvalues: u11 (val), u4 (upval), u5_2 (val), Throws (val)
                    u11.render(u4.createElement(u5_2, nil, u4.createElement(Throws)))
                end).toErrorDev("InvalidErrorBoundary: Error boundaries should implement getDerivedStateFromError(). In that method, return a state update to display an error message or fallback UI.")

                expect((textContent(u11))).toEqual("")
            end
        )

        it(
            "should call both componentDidCatch and getDerivedStateFromError if both exist on a component",
            function()
                -- Line: 2565
                -- upvalues: u5 (upval), u4 (upval), LuauPolyfill (upval), expect (upval), textContent (upval)
                local v1 = u5.createLegacyRoot()
                local u3 = nil
                local u4_2 = nil
                local v2 = u4.Component:extend("ErrorBoundaryWithBothMethods")

                function v2.init(a1) -- Line: 2572
                    a1.state = {}
                end

                function v2.getDerivedStateFromError(a1) -- Line: 2575; upvalues: u4_2 (ref)
                    u4_2 = a1
                    return {error = a1}
                end

                function v2.componentDidCatch(a1, a2, a3) -- Line: 2580; upvalues: u3 (ref)
                    u3 = a2
                end

                function v2.render(a1) -- Line: 2583
                    if a1.state.error then
                        return "ErrorBoundary"
                    end

                    return a1.props.children
                end

                local expected = LuauPolyfill.Error.new("expected")

                v1.render(
                    u4.createElement(
                        v2,
                        nil,
                        u4.createElement(function() -- Line: 2594; upvalues: expected (val)
                            error(expected, 0)
                        end)
                    )
                )

                expect((textContent(v1))).toEqual("ErrorBoundary")
                expect(u3).toEqual(expected)
                expect(u4_2).toEqual(expected)
            end
        )

        xit(
            "should catch errors from invariants in completion phase",
            function() -- Line: 2612; upvalues: u5 (upval), u4 (upval), u13 (ref), expect (upval), textContent (upval)
                local v1 = u5.createLegacyRoot()
                v1.render(u4.createElement(u13, nil, u4.createElement("input", nil, u4.createElement("div"))))
                expect((textContent(v1))).toContain("Caught an error: input is a void element tag")
            end
        )

        it(
            "should catch errors from errors in the throw phase from boundaries",
            function() -- Line: 2627; upvalues: u5 (upval), u4 (upval), u13 (ref), expect (upval), textContent (upval)
                local v1 = u5.createLegacyRoot()
                local v2 = u4.Component:extend("EvilErrorBoundary")

                function v2.componentDidCatch(a1) -- Line: 2636
                    error("gotta catch em all", 0)
                end

                function v2.render(a1) -- Line: 2640
                    return a1.props.children
                end

                v1.render(
                    u4.createElement(
                        u13,
                        nil,
                        u4.createElement(
                            v2,
                            nil,
                            u4.createElement(function() -- Line: 2631
                                error("original error", 0)
                            end)
                        )
                    )
                )

                expect((textContent(v1))).toContain("Caught an error: gotta catch em all.")
            end
        )

        ;(if not ReactGlobals.__DEV__ then it else it.skip)(
            "should protect errors from errors in the stack generation",
            function() -- Line: 2661; upvalues: u5 (upval), u4 (upval), u13 (ref), expect (upval), textContent (upval)
                local v1 = u5.createLegacyRoot()
                local v2 = {
                    __index = function(a1, a2) -- Line: 2667
                        if a2 ~= "stack" then
                            return a1
                        end

                        error("gotta catch em all")
                    end,
                }
                local u7 = setmetatable(
                    {message = "gotta catch em all"},
                    v2
                )
                local u13_2 = u4.Component:extend("Throws")

                function u13_2.render(a1) -- Line: 2679; upvalues: u7 (val)
                    error(u7)
                end

                local v3 = {
                    __index = function(a1, a2) -- Line: 2684; upvalues: u13_2 (ref)
                        if a2 ~= "displayName" then
                            return u13_2
                        end

                        error("gotta catch em all", 0)
                    end,
                }
                local v4 = u13_2
                u13_2 = setmetatable(v4, v3)

                v1.render(
                    u4.createElement(
                        u13,
                        nil,
                        u4.createElement(function() -- Line: 2693; upvalues: u4 (upval), u13_2 (ref)
                            return u4.createElement(u13_2)
                        end)
                    )
                )

                expect((textContent(v1))).toContain("Caught an error: gotta catch em all.")
            end
        )

        it(
            "catches errors thrown in componentWillUnmount",
            function()
                -- Line: 2702
                -- upvalues: u5 (upval), u4 (upval), u6 (upval), expect (upval), textContent (upval)
                local v1 = u5.createLegacyRoot()
                local u8 = u4.Component:extend("Component")

                function u8.render(a1) -- Line: 2707; upvalues: u6 (upval)
                    local id = a1.props.id
                    u6.unstable_yieldValue("Component render " .. id)

                    return id
                end

                local v2 = u4.Component:extend("LocalErrorBoundary")

                function v2.init(a1) -- Line: 2715
                    a1.state = {}
                end

                function v2.getDerivedStateFromError(a1) -- Line: 2719; upvalues: u6 (upval)
                    u6.unstable_yieldValue("ErrorBoundary static getDerivedStateFromError")
                    return {error = a1}
                end

                function v2.render(a1) -- Line: 2723; upvalues: u6 (upval), u4 (upval), u8 (val)
                    local children = a1.props.children
                    local id = a1.props.id
                    local fallbackID = a1.props.fallbackID

                    if a1.state.error then
                        u6.unstable_yieldValue(string.format("%s render error", id))
                        return u4.createElement(
                            u8,
                            {id = fallbackID}
                        )
                    end

                    u6.unstable_yieldValue(string.format("%s render success", id))

                    return children or nil
                end

                local v3 = u4.Component:extend("LocalBrokenComponentWillUnmount")

                function v3.componentWillUnmount(a1) -- Line: 2742; upvalues: u6 (upval)
                    u6.unstable_yieldValue("BrokenComponentWillUnmount componentWillUnmount")
                    error("Expected")
                end

                function v3.render(a1) -- Line: 2748; upvalues: u6 (upval)
                    u6.unstable_yieldValue("BrokenComponentWillUnmount render")
                    return "broken"
                end

                v1.render(
                    u4.createElement(
                        v2,
                        {id = "OuterBoundary", fallbackID = "OuterFallback"},
                        u4.createElement(
                            u8,
                            {id = "sibling"}
                        ),
                        u4.createElement(
                            v2,
                            {id = "InnerBoundary", fallbackID = "InnerFallback"},
                            u4.createElement(v3)
                        )
                    )
                )

                expect(v1.getChildren()[1].text).toEqual("sibling")
                expect(v1.getChildren()[2].text).toEqual("broken")

                ;(expect(u6)).toHaveYielded({
                    "OuterBoundary render success",
                    "Component render sibling",
                    "InnerBoundary render success",
                    "BrokenComponentWillUnmount render",
                })

                v1.render(
                    u4.createElement(
                        v2,
                        {id = "OuterBoundary", fallbackID = "OuterFallback"},
                        u4.createElement(
                            u8,
                            {id = "sibling"}
                        )
                    )
                )

                expect((textContent(v1))).toEqual("OuterFallback")
                expect((textContent(v1))).toEqual("OuterFallback")

                ;(expect(u6)).toHaveYielded({
                    "OuterBoundary render success",
                    "Component render sibling",
                    "BrokenComponentWillUnmount componentWillUnmount",
                    "ErrorBoundary static getDerivedStateFromError",
                    "OuterBoundary render error",
                    "Component render OuterFallback",
                })
            end
        )

        it(
            "catches errors thrown while detaching refs",
            function() -- Line: 2798; upvalues: u5 (upval), u4 (upval), u6 (upval), expect (upval)
                local v1 = u5.createLegacyRoot()
                local u8 = u4.Component:extend("Component")

                function u8.render(a1) -- Line: 2804; upvalues: u6 (upval)
                    local id = a1.props.id
                    u6.unstable_yieldValue("Component render " .. id)

                    return id
                end

                local v2 = u4.Component:extend("LocalErrorBoundary")

                function v2.init(a1) -- Line: 2814
                    a1.state = {}
                end

                function v2.getDerivedStateFromError(a1) -- Line: 2817; upvalues: u6 (upval)
                    u6.unstable_yieldValue("ErrorBoundary static getDerivedStateFromError")
                    return {error = a1}
                end

                function v2.render(a1) -- Line: 2821; upvalues: u6 (upval), u4 (upval), u8 (val)
                    local children = a1.props.children
                    local id = a1.props.id
                    local fallbackID = a1.props.fallbackID

                    if a1.state.error then
                        u6.unstable_yieldValue(string.format("%s render error", id))
                        return u4.createElement(
                            u8,
                            {id = fallbackID}
                        )
                    end

                    u6.unstable_yieldValue(string.format("%s render success", id))

                    return children or nil
                end

                local v3 = u4.Component:extend("LocalBrokenCallbackRef")

                function v3._ref(a1) -- Line: 2839; upvalues: u6 (upval)
                    u6.unstable_yieldValue("LocalBrokenCallbackRef ref " .. tostring(not not a1))

                    if a1 == nil then
                        error("Expected")
                    end
                end

                function v3.render(a1) -- Line: 2847; upvalues: u6 (upval), u4 (upval)
                    u6.unstable_yieldValue("LocalBrokenCallbackRef render")
                    return u4.createElement(
                        "div",
                        {ref = a1._ref},
                        "ref"
                    )
                end

                v1.render(
                    u4.createElement(
                        v2,
                        {id = "OuterBoundary", fallbackID = "OuterFallback"},
                        u4.createElement(
                            u8,
                            {id = "sibling"}
                        ),
                        u4.createElement(
                            v2,
                            {id = "InnerBoundary", fallbackID = "InnerFallback"},
                            u4.createElement(v3)
                        )
                    )
                )

                expect(v1.getChildren()[1].text).toEqual("sibling")
                expect(v1.getChildren()[2].text).toEqual("ref")

                ;(expect(u6)).toHaveYielded({
                    "OuterBoundary render success",
                    "Component render sibling",
                    "InnerBoundary render success",
                    "LocalBrokenCallbackRef render",
                    "LocalBrokenCallbackRef ref true",
                })

                v1.render(
                    u4.createElement(
                        v2,
                        {id = "OuterBoundary", fallbackID = "OuterFallback"},
                        u4.createElement(
                            u8,
                            {id = "sibling"}
                        )
                    )
                )

                v3 = v1.getChildren()
                expect(v3[1].text).toEqual("OuterFallback")
                expect(v3[#v3].text).toEqual("OuterFallback")

                ;(expect(u6)).toHaveYielded({
                    "OuterBoundary render success",
                    "Component render sibling",
                    "LocalBrokenCallbackRef ref false",
                    "ErrorBoundary static getDerivedStateFromError",
                    "OuterBoundary render error",
                    "Component render OuterFallback",
                })
            end
        )
    end
)