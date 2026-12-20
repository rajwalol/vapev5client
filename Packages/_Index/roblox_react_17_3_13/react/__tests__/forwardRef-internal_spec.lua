-- Script path: game:GetService("ReplicatedStorage").Packages._Index["roblox_react@17.3.13"].react.__tests__["forwardRef-internal.spec"]
-- Decompile time: 39.12 ms

local Parent = script.Parent.Parent.Parent
local JestGlobals = require(Parent.Dev.JestGlobals)
local expect = JestGlobals.expect
local jest = JestGlobals.jest
local it = JestGlobals.it
local beforeEach = JestGlobals.beforeEach
local Error = require(Parent.LuauPolyfill).Error
local Object = require(Parent.LuauPolyfill).Object
local u21 = nil
local u22 = nil
local u23 = nil
local u24 = nil

beforeEach(function() -- Line: 28; upvalues: jest (val), u22 (ref), Parent (val), u21 (ref), u23 (ref), u24 (ref)
    jest.resetModules()

    u22 = require(Parent.Shared).ReactFeatureFlags
    u22.replayFailedUnitOfWorkWithInvokeGuardedCallback = false
    u21 = require(script.Parent.Parent)
    u23 = require(Parent.Dev.ReactNoopRenderer)
    u24 = require(Parent.Dev.Scheduler)
end)

it(
    "should work without a ref to be forwarded",
    function() -- Line: 38; upvalues: u21 (ref), u24 (ref), Object (val), u23 (ref), expect (val)
        local u5 = u21.Component:extend("Child")

        function u5.render(a1) -- Line: 40; upvalues: u24 (upval)
            u24.unstable_yieldValue(a1.props.value)
            return nil
        end

        local function Wrapper(a1) -- Line: 45; upvalues: u21 (upval), u5 (val), Object (upval)
            return u21.createElement(
                u5,
                Object.assign(
                    {},
                    a1,
                    {ref = a1.forwardedRef}
                )
            )
        end

        local v1 = u21.forwardRef(function(a1, a2) -- Line: 52; upvalues: u21 (upval), Wrapper (val), Object (upval)
            return u21.createElement(
                Wrapper,
                Object.assign(
                    {},
                    a1,
                    {forwardedRef = a2}
                )
            )
        end)

        u23.render(
            u21.createElement(
                v1,
                {value = 123}
            )
        )

        ;(expect(u24)).toFlushAndYield({123})
    end
)

it(
    "should forward a ref for a single child",
    function() -- Line: 63; upvalues: u21 (ref), u24 (ref), Object (val), u23 (ref), expect (val)
        local u5 = u21.Component:extend("Child")

        function u5.render(a1) -- Line: 65; upvalues: u24 (upval)
            u24.unstable_yieldValue(a1.props.value)
            return nil
        end

        local function Wrapper(a1) -- Line: 70; upvalues: u21 (upval), u5 (val), Object (upval)
            return u21.createElement(
                u5,
                Object.assign(
                    {},
                    a1,
                    {ref = a1.forwardedRef}
                )
            )
        end

        local v1 = u21.forwardRef(function(a1, a2) -- Line: 77; upvalues: u21 (upval), Wrapper (val), Object (upval)
            return u21.createElement(
                Wrapper,
                Object.assign(
                    {},
                    a1,
                    {forwardedRef = a2}
                )
            )
        end)
        local v2 = u21.createRef()

        u23.render(
            u21.createElement(
                v1,
                {value = 123, ref = v2}
            )
        )

        ;(expect(u24)).toFlushAndYield({123})

        local current = v2.current
        expect(getmetatable(current).__index).toBe(u5)
    end
)

it(
    "should forward a ref for multiple children",
    function() -- Line: 94; upvalues: u21 (ref), u24 (ref), Object (val), u23 (ref), expect (val)
        local u5 = u21.Component:extend("Child")

        function u5.render(a1) -- Line: 96; upvalues: u24 (upval)
            u24.unstable_yieldValue(a1.props.value)
            return nil
        end

        local function Wrapper(a1) -- Line: 101; upvalues: u21 (upval), u5 (val), Object (upval)
            return u21.createElement(
                u5,
                Object.assign(
                    {},
                    a1,
                    {ref = a1.forwardedRef}
                )
            )
        end

        local v1 = u21.forwardRef(function(a1, a2) -- Line: 108; upvalues: u21 (upval), Wrapper (val), Object (upval)
            return u21.createElement(
                Wrapper,
                Object.assign(
                    {},
                    a1,
                    {forwardedRef = a2}
                )
            )
        end)
        local v2 = u21.createRef()

        u23.render(
            u21.createElement(
                "div",
                {},
                u21.createElement("div"),
                u21.createElement(
                    v1,
                    {value = 123, ref = v2}
                ),
                u21.createElement("div")
            )
        )

        ;(expect(u24)).toFlushAndYield({123})

        local current = v2.current
        expect(getmetatable(current).__index).toBe(u5)
    end
)

it(
    "should maintain child instance and ref through updates",
    function() -- Line: 132; upvalues: u21 (ref), u24 (ref), Object (val), u23 (ref), expect (val)
        local u5 = u21.Component:extend("Child")

        function u5.render(a1) -- Line: 134; upvalues: u24 (upval)
            u24.unstable_yieldValue(a1.props.value)
            return nil
        end

        local function Wrapper(a1) -- Line: 139; upvalues: u21 (upval), u5 (val), Object (upval)
            return u21.createElement(
                u5,
                Object.assign(
                    {},
                    a1,
                    {ref = a1.forwardedRef}
                )
            )
        end

        local v1 = u21.forwardRef(function(a1, a2) -- Line: 146; upvalues: u21 (upval), Wrapper (val), Object (upval)
            return u21.createElement(
                Wrapper,
                Object.assign(
                    {},
                    a1,
                    {forwardedRef = a2}
                )
            )
        end)
        local u12 = 0
        local u13 = nil

        local function v2(a1) -- Line: 156; upvalues: u12 (ref), u13 (ref)
            u12 = u12 + 1
            u13 = a1
        end

        u23.render(
            u21.createElement(
                v1,
                {value = 123, ref = v2}
            )
        )

        ;(expect(u24)).toFlushAndYield({123})

        local v3 = u13
        expect(getmetatable(v3).__index).toBe(u5)
        expect(u12).toBe(1)

        u23.render(
            u21.createElement(
                v1,
                {value = 456, ref = v2}
            )
        )

        ;(expect(u24)).toFlushAndYield({456})

        v3 = u13
        expect(getmetatable(v3).__index).toBe(u5)
        expect(u12).toBe(1)
    end
)

it(
    "should not break lifecycle error handling",
    function() -- Line: 179; upvalues: u21 (ref), u24 (ref), Error (val), Object (val), u23 (ref), expect (val)
        local v1 = u21.Component:extend("ErrorBoundary")

        function v1.init(a1) -- Line: 181
            a1.state = {}
        end

        function v1.componentDidCatch(a1, a2) -- Line: 184; upvalues: u24 (upval)
            u24.unstable_yieldValue("ErrorBoundary.componentDidCatch")
            a1:setState({error = a2})
        end

        function v1.render(a1) -- Line: 188; upvalues: u24 (upval)
            if a1.state.error then
                u24.unstable_yieldValue("ErrorBoundary.render: catch")
                return nil
            end

            u24.unstable_yieldValue("ErrorBoundary.render: try")

            return a1.props.children
        end

        local u14 = u21.Component:extend("BadRender")

        function u14.render(a1) -- Line: 198; upvalues: u24 (upval), Error (upval)
            u24.unstable_yieldValue("BadRender throw")
            error(Error.new("oops!"))
        end

        local function Wrapper(a1) -- Line: 203; upvalues: u24 (upval), u21 (upval), u14 (val), Object (upval)
            local forwardedRef = a1.forwardedRef
            u24.unstable_yieldValue("Wrapper")

            return u21.createElement(
                u14,
                Object.assign(
                    {},
                    a1,
                    {ref = forwardedRef}
                )
            )
        end

        local v2 = u21.forwardRef(function(a1, a2) -- Line: 212; upvalues: u21 (upval), Wrapper (val), Object (upval)
            return u21.createElement(
                Wrapper,
                Object.assign(
                    {},
                    a1,
                    {forwardedRef = a2}
                )
            )
        end)
        local v3 = u21.createRef()

        u23.render(
            u21.createElement(
                v1,
                nil,
                u21.createElement(
                    v2,
                    {ref = v3}
                )
            )
        )

        ;(expect(u24)).toFlushAndYield({
            "ErrorBoundary.render: try",
            "Wrapper",
            "BadRender throw",
            "ErrorBoundary.render: try",
            "Wrapper",
            "BadRender throw",
            "ErrorBoundary.componentDidCatch",
            "ErrorBoundary.render: catch",
        })

        expect(v3.current).toBe(nil)
    end
)

it(
    "should not re-run the render callback on a deep setState",
    function() -- Line: 247; upvalues: u21 (ref), u24 (ref), Object (val), u23 (ref), expect (val)
        local u0 = nil
        local u6 = u21.Component:extend("Inner")

        function u6.render(a1) -- Line: 251; upvalues: u24 (upval), u0 (ref), u21 (upval)
            u24.unstable_yieldValue("Inner")

            u0 = a1

            return u21.createElement(
                "div",
                {ref = a1.props.forwardedRef}
            )
        end

        local function Middle(a1) -- Line: 257; upvalues: u24 (upval), u21 (upval), u6 (val)
            u24.unstable_yieldValue("Middle")
            return u21.createElement(u6, a1)
        end

        local u12 = u21.forwardRef(function(a1, a2)
            -- Line: 262
            -- upvalues: u24 (upval), u21 (upval), Middle (val), Object (upval)
            u24.unstable_yieldValue("Forward")
            return u21.createElement(
                Middle,
                Object.assign(
                    {},
                    a1,
                    {forwardedRef = a2}
                )
            )
        end)

        u23.render(
            u21.createElement(function() -- Line: 270; upvalues: u24 (upval), u21 (upval), u12 (val)
                u24.unstable_yieldValue("App")
                return u21.createElement(u12)
            end)
        )

        ;(expect(u24)).toFlushAndYield({"App", "Forward", "Middle", "Inner"})
        u0:setState({})
        ;(expect(u24)).toFlushAndYield({"Inner"})
    end
)