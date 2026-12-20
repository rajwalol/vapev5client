-- Script path: game:GetService("ReplicatedStorage").Packages._Index["roblox_react-reconciler@17.3.13"]["react-reconciler"].__tests__["ReactComponentLifeCycle.spec"]
-- Decompile time: 170.11 ms

local HttpService = game:GetService("HttpService")
local Parent = script.Parent.Parent.Parent
local JestGlobals = require(Parent.Dev.JestGlobals)
local jest = JestGlobals.jest
local expect = JestGlobals.expect
local it = JestGlobals.it
local xit = JestGlobals.xit
local beforeEach = JestGlobals.beforeEach
local Error = require(Parent.LuauPolyfill).Error
local u23 = nil
local u24 = nil

local function v1(a1) -- Line: 36; upvalues: HttpService (val)
    return HttpService:JSONDecode((HttpService:JSONEncode(a1)))
end

local u26 = {
    hasWillMountCompleted = false,
    hasRenderCompleted = false,
    hasDidMountCompleted = false,
    hasWillUnmountCompleted = false,
}
local u27 = {
    hasWillMountCompleted = true,
    hasRenderCompleted = false,
    hasDidMountCompleted = false,
    hasWillUnmountCompleted = false,
}
local u28 = {
    hasWillMountCompleted = true,
    hasRenderCompleted = true,
    hasDidMountCompleted = false,
    hasWillUnmountCompleted = false,
}
local u29 = {
    hasWillMountCompleted = true,
    hasRenderCompleted = true,
    hasDidMountCompleted = true,
    hasWillUnmountCompleted = false,
}
local u30 = {
    hasWillMountCompleted = true,
    hasDidMountCompleted = true,
    hasRenderCompleted = true,
    hasWillUnmountCompleted = false,
}
local u31 = {
    hasWillMountCompleted = true,
    hasDidMountCompleted = true,
    hasRenderCompleted = true,
    hasWillUnmountCompleted = true,
}

local function getLifeCycleState(a1) -- Line: 92
    if a1.__updater.isMounted(a1) then
        return "MOUNTED"
    end

    return "UNMOUNTED"
end

beforeEach(function() -- Line: 96; upvalues: jest (val), u23 (ref), Parent (val), u24 (ref)
    jest.resetModules()
    jest.useFakeTimers()

    u23 = require(Parent.React)
    u24 = require(Parent.Dev.ReactNoopRenderer)
    require(Parent.Shared).ReactFeatureFlags.debugRenderPhaseSideEffectsForStrictMode = false
end)

xit(
    "throws when accessing state in componentWillMount",
    function() -- Line: 187; upvalues: u23 (ref), expect (val), u24 (ref)
        local v1 = u23.Component:extend("StatefulComponent")

        function v1.UNSAFE_componentWillMount(a1) -- Line: 190; upvalues: expect (upval)
            expect(a1).never.toEqual(nil)
            return a1.state.yada
        end

        function v1.render(a1) -- Line: 197; upvalues: expect (upval), u23 (upval)
            expect(a1).never.toEqual(nil)
            return u23.createElement("div")
        end

        local u11 = u23.createElement(v1)

        expect(function() -- Line: 204; upvalues: u24 (upval), u11 (ref)
            u24.act(function() -- Line: 205; upvalues: u11 (upval), u24 (upval)
                u11 = u24.render(u11)
            end)
        end).toThrow("yada")
    end
)

it(
    "should allow update state inside of componentWillMount",
    function() -- Line: 212; upvalues: u23 (ref), expect (val), u24 (ref)
        local v1 = u23.Component:extend("StatefulComponent")

        function v1.UNSAFE_componentWillMount(a1) -- Line: 215
            a1:setState({stateField = "something"})
        end

        function v1.render(a1) -- Line: 219; upvalues: u23 (upval)
            return u23.createElement("div")
        end

        local u11 = u23.createElement(v1)

        expect(function() -- Line: 224; upvalues: expect (upval), u24 (upval), u11 (ref)
            (expect(function() -- Line: 225; upvalues: u24 (upval), u11 (upval)
                u24.act(function() -- Line: 226; upvalues: u11 (upval), u24 (upval)
                    u11 = u24.render(u11)
                end)
            end)).toErrorDev(
                {"Using UNSAFE_componentWillMount in strict mode is not recommended"},
                {withoutStack = true}
            )
        end).never.toThrow()
    end
)

it(
    "warns if setting 'self.state = props'",
    function() -- Line: 235; upvalues: u23 (ref), expect (val), u24 (ref)
        local u5 = u23.Component:extend("StatefulComponent")

        function u5.init(a1) -- Line: 238
            a1.state = a1.props
        end

        function u5.render(a1) -- Line: 242; upvalues: u23 (upval)
            return u23.createElement("div")
        end

        expect(function() -- Line: 246; upvalues: u24 (upval), u23 (upval), u5 (val)
            u24.act(function() -- Line: 247; upvalues: u24 (upval), u23 (upval), u5 (upval)
                u24.render(u23.createElement(u5))
            end)
        end).toErrorDev("StatefulComponent: It is not recommended to assign props directly to state because updates to props won't be reflected in state. In most cases, it is better to use props directly.")
    end
)

xit(
    "should not allow update state inside of getInitialState",
    function() -- Line: 258; upvalues: u23 (ref), expect (val), u24 (ref)
        local u5 = u23.Component:extend("StatefulComponent")

        function u5.init(a1) -- Line: 261
            a1:setState({stateField = "something"})

            a1.state = {stateField = "somethingelse"}
        end

        function u5.render(a1) -- Line: 266; upvalues: u23 (upval)
            return u23.createElement("div")
        end

        expect(function() -- Line: 270; upvalues: u24 (upval), u23 (upval), u5 (val)
            u24.act(function() -- Line: 271; upvalues: u24 (upval), u23 (upval), u5 (upval)
                u24.render(u23.createElement(u5))
            end)
        end).toErrorDev("Warning: Can't call setState on a component that is not yet mounted. This is a no-op, but it might indicate a bug in your application. Instead, assign to `self.state` directly with the desired state in the StatefulComponent component's `init` method.")

        u24.act(function() -- Line: 282; upvalues: u24 (upval), u23 (upval), u5 (val)
            u24.render(u23.createElement(u5))
        end)
    end
)

it(
    "should correctly determine if a component is mounted",
    function() -- Line: 287; upvalues: u23 (ref), expect (val), u24 (ref)
        local u0 = nil
        local v1 = u23.Component:extend("Component")

        function v1.init(a1) -- Line: 291; upvalues: u0 (ref)
            function u0() -- Line: 292; upvalues: a1 (val)
                return a1.__updater.isMounted(a1)
            end
        end

        function v1.UNSAFE_componentWillMount(a1) -- Line: 298; upvalues: expect (upval), u0 (ref)
            expect(u0()).toBe(false)
        end

        function v1.componentDidMount(a1) -- Line: 301; upvalues: expect (upval), u0 (ref)
            expect(a1).never.toEqual(nil)
            expect(u0()).toBe(true)
        end

        function v1.render(a1) -- Line: 306; upvalues: expect (upval), u0 (ref), u23 (upval)
            expect(u0()).toBe(false)
            return u23.createElement("div")
        end

        local u14 = u23.createElement(v1)

        ;(expect(function() -- Line: 313; upvalues: u24 (upval), u14 (val), expect (upval), u0 (ref)
            u24.act(function() -- Line: 314; upvalues: u24 (upval), u14 (upval)
                u24.render(u14)
            end)

            expect(u0()).toBe(true)
        end)).toErrorDev(
            {
                "Component is accessing isMounted inside its render()",
                "UNSAFE_componentWillMount in strict mode is not recommended",
            },
            {withoutStack = 1}
        )
    end
)

it(
    "should correctly determine if a nil component is mounted",
    function() -- Line: 324; upvalues: u23 (ref), expect (val), u24 (ref)
        local u0 = nil
        local v1 = u23.Component:extend("Component")

        function v1.init(a1) -- Line: 328; upvalues: u0 (ref)
            function u0() -- Line: 329; upvalues: a1 (val)
                return a1.__updater.isMounted(a1)
            end
        end

        function v1.UNSAFE_componentWillMount(a1) -- Line: 335; upvalues: expect (upval), u0 (ref)
            expect(u0()).toBe(false)
        end

        function v1.componentDidMount(a1) -- Line: 338; upvalues: expect (upval), u0 (ref)
            expect(u0()).toBe(true)
        end

        function v1.render(a1) -- Line: 341; upvalues: expect (upval), u0 (ref)
            expect(u0()).toBe(false)
            return nil
        end

        local u14 = u23.createElement(v1)

        ;(expect(function() -- Line: 348; upvalues: u24 (upval), u14 (val), expect (upval), u0 (ref)
            u24.act(function() -- Line: 349; upvalues: u24 (upval), u14 (upval)
                u24.render(u14)
            end)

            expect(u0()).toBe(true)
        end)).toErrorDev(
            {
                "Component is accessing isMounted inside its render()",
                "UNSAFE_componentWillMount in strict mode is not recommended",
            },
            {withoutStack = 1}
        )
    end
)

it(
    "isMounted should return false when unmounted",
    function() -- Line: 359; upvalues: u23 (ref), u24 (ref), expect (val)
        local u0 = nil
        local u6 = u23.Component:extend("Component")

        function u6.init(a1) -- Line: 362; upvalues: u0 (ref)
            function u0() -- Line: 363; upvalues: a1 (val)
                return a1.__updater.isMounted(a1)
            end
        end

        function u6.render(a1) -- Line: 367; upvalues: u23 (upval)
            return u23.createElement("div")
        end

        u24.act(function() -- Line: 371; upvalues: u24 (upval), u23 (upval), u6 (val)
            u24.render(u23.createElement(u6))
        end)

        expect(u0()).toBe(true)

        u24.act(function() -- Line: 379; upvalues: u24 (upval)
            u24.render(nil)
        end)

        expect(u0()).toBe(false)
    end
)

it(
    "should carry through each of the phases of setup",
    function()
        -- Line: 405
        -- upvalues: u23 (ref), HttpService (val), expect (val), u24 (ref), u26 (val), u28 (val), u27 (val), u29 (val)
        -- upvalues: u30 (val), u31 (val)
        local u0 = {}
        local u1 = nil
        local u2 = nil
        local u8 = u23.Component:extend("LifeCycleComponent")

        function u8.init(a1) -- Line: 409; upvalues: u1 (ref), u2 (ref), u0 (val), HttpService (upval)
            local v1 = {
                hasWillMountCompleted = false,
                hasDidMountCompleted = false,
                hasRenderCompleted = false,
                hasWillUnmountCompleted = false,
            }

            function u1() -- Line: 416; upvalues: a1 (val)
                if a1.__updater.isMounted(a1) then
                    return "MOUNTED"
                end

                return "UNMOUNTED"
            end

            function u2() -- Line: 419; upvalues: a1 (val)
                return a1.state
            end

            u0.returnedFromGetInitialState = HttpService:JSONDecode((HttpService:JSONEncode(v1)))
            u0.lifeCycleAtStartOfGetInitialState = u1()
            a1.state = v1
        end

        function u8.UNSAFE_componentWillMount(a1) -- Line: 427; upvalues: u0 (val), HttpService (upval), u1 (ref)
            u0.stateAtStartOfWillMount = HttpService:JSONDecode((HttpService:JSONEncode(a1.state)))
            u0.lifeCycleAtStartOfWillMount = u1()
            a1.state.hasWillMountCompleted = true
        end

        function u8.componentDidMount(a1) -- Line: 433; upvalues: u0 (val), HttpService (upval), u1 (ref)
            u0.stateAtStartOfDidMount = HttpService:JSONDecode((HttpService:JSONEncode(a1.state)))
            u0.lifeCycleAtStartOfDidMount = u1()

            a1:setState({hasDidMountCompleted = true})
        end

        function u8.render(a1) -- Line: 439; upvalues: u0 (val), HttpService (upval), u1 (ref), u23 (upval)
            if a1.state.hasRenderCompleted then
                u0.stateInLaterRender = HttpService:JSONDecode((HttpService:JSONEncode(a1.state)))
                u0.lifeCycleInLaterRender = u1()
            else
                u0.stateInInitialRender = HttpService:JSONDecode((HttpService:JSONEncode(a1.state)))
                u0.lifeCycleInInitialRender = u1()
            end

            a1.state.hasRenderCompleted = true

            return u23.createElement(
                "TextLabel",
                {Text = "I am the inner DIV"}
            )
        end

        function u8.componentWillUnmount(a1)
            -- Line: 453
            -- upvalues: expect (upval), u0 (val), HttpService (upval), u1 (ref)
            expect(a1).never.toEqual(nil)

            u0.stateAtStartOfWillUnmount = HttpService:JSONDecode((HttpService:JSONEncode(a1.state)))
            u0.lifeCycleAtStartOfWillUnmount = u1()
            a1.state.hasWillUnmountCompleted = true
        end

        ;(expect(function() -- Line: 467; upvalues: u24 (upval), u23 (upval), u8 (val)
            u24.act(function() -- Line: 468; upvalues: u24 (upval), u23 (upval), u8 (upval)
                u24.render(u23.createElement(u8))
            end)
        end)).toErrorDev(
            {
                "LifeCycleComponent is accessing isMounted inside its render() function",
                "UNSAFE_componentWillMount in strict mode is not recommended",
            },
            {withoutStack = 1}
        )

        expect(u0.returnedFromGetInitialState).toEqual(u26)
        expect(u0.lifeCycleAtStartOfGetInitialState).toBe("UNMOUNTED")
        expect(u0.stateAtStartOfWillMount).toEqual(u0.returnedFromGetInitialState)
        expect(u0.lifeCycleAtStartOfWillMount).toBe("UNMOUNTED")
        expect(u0.stateAtStartOfDidMount).toEqual(u28)
        expect(u0.lifeCycleAtStartOfDidMount).toBe("MOUNTED")
        expect(u0.stateInInitialRender).toEqual(u27)
        expect(u0.lifeCycleInInitialRender).toBe("UNMOUNTED")
        expect(u1()).toBe("MOUNTED")

        u24.act(function() -- Line: 500; upvalues: u24 (upval), u23 (upval), u8 (val)
            u24.render(u23.createElement(u8))
        end)

        expect(u0.stateInLaterRender).toEqual(u29)
        expect(u0.lifeCycleInLaterRender).toBe("MOUNTED")
        expect(u1()).toBe("MOUNTED")

        u24.act(function() -- Line: 510; upvalues: u24 (upval)
            u24.render(nil)
        end)

        expect(u0.stateAtStartOfWillUnmount).toEqual(u30)
        expect(u0.lifeCycleAtStartOfWillUnmount).toBe("MOUNTED")
        expect(u1()).toBe("UNMOUNTED")
        expect(u2()).toEqual(u31)
    end
)

xit(
    "should not throw when updating an auxiliary component",
    function() -- Line: 548; upvalues: u23 (ref), u24 (ref)
        local u5 = u23.Component:extend("Tooltip")

        function u5.render(a1) -- Line: 550; upvalues: u23 (upval)
            return u23.createElement("div", nil, a1.props.children)
        end

        function u5.componentDidMount(a1) -- Line: 554
            a1.container = "some container"
            a1:updateTooltip()
        end

        function u5.componentDidUpdate(a1) -- Line: 559
            a1:updateTooltip()
        end

        function u5.updateTooltip(a1) -- Line: 563; upvalues: u24 (upval)
            u24.act(function() -- Line: 566; upvalues: u24 (upval), a1 (val)
                u24.renderToRootWithID(a1.props.tooltip, a1.container)
            end)
        end

        local u15 = u23.Component:extend("Component")

        function u15.render(a1) -- Line: 573; upvalues: u23 (upval), u5 (val)
            return u23.createElement(
                u5,
                {tooltip = u23.createElement("div", nil, a1.props.tooltipText)},
                a1.props.text
            )
        end

        u24.act(function() -- Line: 581; upvalues: u24 (upval), u23 (upval), u15 (val)
            u24.render(
                u23.createElement(
                    u15,
                    {text = "uno", tooltipText = "one"}
                )
            )
        end)

        u24.act(function() -- Line: 589; upvalues: u24 (upval), u23 (upval), u15 (val)
            u24.render(
                u23.createElement(
                    u15,
                    {text = "dos", tooltipText = "two"}
                )
            )
        end)
    end
)

it(
    "should allow state updates in componentDidMount",
    function() -- Line: 596; upvalues: u23 (ref), u24 (ref), expect (val)
        local u0 = nil
        local v1 = u23.Component:extend("SetStateInComponentDidMount")

        function v1.init(a1) -- Line: 603; upvalues: u0 (ref)
            a1.state = {stateField = a1.props.valueToUseInitially}

            function u0() -- Line: 607; upvalues: a1 (val)
                return a1.state
            end
        end

        function v1.componentDidMount(a1) -- Line: 612
            a1:setState({stateField = a1.props.valueToUseAfterMount})
        end

        function v1.render(a1) -- Line: 616; upvalues: u23 (upval)
            return u23.createElement("div")
        end

        local u14 = u23.createElement(
            v1,
            {valueToUseInitially = "hello", valueToUseAfterMount = "goodbye"}
        )

        u24.act(function() -- Line: 624; upvalues: u24 (upval), u14 (val)
            u24.render(u14)
        end)

        expect(u0().stateField).toBe("goodbye")
    end
)

it(
    "should call nested legacy lifecycle methods in the right order",
    function() -- Line: 630; upvalues: u23 (ref), expect (val), u24 (ref)
        local u0 = nil

        local function v1(a1) -- Line: 632; upvalues: u0 (ref)
            return function() -- Line: 633; upvalues: u0 (upval), a1 (val)
                table.insert(u0, a1)
                return true
            end
        end

        local u7 = u23.Component:extend("Outer")
        local u13 = u23.Component:extend("Inner")
        local u14 = "outer componentWillMount"

        function u7.UNSAFE_componentWillMount() -- Line: 633; upvalues: u0 (ref), u14 (val)
            table.insert(u0, u14)
            return true
        end

        local u16 = "outer componentDidMount"

        function u7.componentDidMount() -- Line: 633; upvalues: u0 (ref), u16 (val)
            table.insert(u0, u16)
            return true
        end

        local u18 = "outer componentWillReceiveProps"

        function u7.UNSAFE_componentWillReceiveProps() -- Line: 633; upvalues: u0 (ref), u18 (val)
            table.insert(u0, u18)
            return true
        end

        local u20 = "outer shouldComponentUpdate"

        function u7.shouldComponentUpdate() -- Line: 633; upvalues: u0 (ref), u20 (val)
            table.insert(u0, u20)
            return true
        end

        local u22 = "outer componentWillUpdate"

        function u7.UNSAFE_componentWillUpdate() -- Line: 633; upvalues: u0 (ref), u22 (val)
            table.insert(u0, u22)
            return true
        end

        local u24_2 = "outer componentDidUpdate"

        function u7.componentDidUpdate() -- Line: 633; upvalues: u0 (ref), u24_2 (val)
            table.insert(u0, u24_2)
            return true
        end

        local u26 = "outer componentWillUnmount"

        function u7.componentWillUnmount() -- Line: 633; upvalues: u0 (ref), u26 (val)
            table.insert(u0, u26)
            return true
        end

        function u7.render(a1) -- Line: 650; upvalues: u23 (upval), u13 (val)
            return u23.createElement(
                "Frame",
                {},
                u23.createElement(
                    u13,
                    {x = a1.props.x}
                )
            )
        end

        local u29 = "inner componentWillMount"

        function u13.UNSAFE_componentWillMount() -- Line: 633; upvalues: u0 (ref), u29 (val)
            table.insert(u0, u29)
            return true
        end

        local u31 = "inner componentDidMount"

        function u13.componentDidMount() -- Line: 633; upvalues: u0 (ref), u31 (val)
            table.insert(u0, u31)
            return true
        end

        local u33 = "inner componentWillReceiveProps"

        function u13.UNSAFE_componentWillReceiveProps() -- Line: 633; upvalues: u0 (ref), u33 (val)
            table.insert(u0, u33)
            return true
        end

        local u35 = "inner shouldComponentUpdate"

        function u13.shouldComponentUpdate() -- Line: 633; upvalues: u0 (ref), u35 (val)
            table.insert(u0, u35)
            return true
        end

        local u37 = "inner componentWillUpdate"

        function u13.UNSAFE_componentWillUpdate() -- Line: 633; upvalues: u0 (ref), u37 (val)
            table.insert(u0, u37)
            return true
        end

        local u39 = "inner componentDidUpdate"

        function u13.componentDidUpdate() -- Line: 633; upvalues: u0 (ref), u39 (val)
            table.insert(u0, u39)
            return true
        end

        local u41 = "inner componentWillUnmount"

        function u13.componentWillUnmount() -- Line: 633; upvalues: u0 (ref), u41 (val)
            table.insert(u0, u41)
            return true
        end

        function u13.render(a1) -- Line: 667; upvalues: u23 (upval)
            return u23.createElement(
                "TextLabel",
                {Text = a1.props.x}
            )
        end

        u0 = {}

        ;(expect(function() -- Line: 673; upvalues: u24 (upval), u23 (upval), u7 (val)
            u24.act(function() -- Line: 675; upvalues: u24 (upval), u23 (upval), u7 (upval)
                u24.render(
                    u23.createElement(
                        u7,
                        {x = 1}
                    )
                )
            end)
        end)).toErrorDev(
            {
                "Using UNSAFE_componentWillMount in strict mode is not recommended",
                "Using UNSAFE_componentWillReceiveProps in strict mode is not recommended",
                "Using UNSAFE_componentWillUpdate in strict mode is not recommended",
            },
            {withoutStack = true}
        )

        ;(expect(u0)).toEqual({
            "outer componentWillMount",
            "inner componentWillMount",
            "inner componentDidMount",
            "outer componentDidMount",
        })

        u0 = {}
        u24.act(function() -- Line: 697; upvalues: u24 (upval), u23 (upval), u7 (val)
            u24.render(
                u23.createElement(
                    u7,
                    {x = 2}
                )
            )
        end)

        ;(expect(u0)).toEqual({
            "outer componentWillReceiveProps",
            "outer shouldComponentUpdate",
            "outer componentWillUpdate",
            "inner componentWillReceiveProps",
            "inner shouldComponentUpdate",
            "inner componentWillUpdate",
            "inner componentDidUpdate",
            "outer componentDidUpdate",
        })

        u0 = {}
        u24.act(function() -- Line: 712; upvalues: u24 (upval)
            u24.render(nil)
        end)

        ;(expect(u0)).toEqual({"outer componentWillUnmount", "inner componentWillUnmount"})
    end
)

it(
    "should call nested new lifecycle methods in the right order",
    function() -- Line: 721; upvalues: u23 (ref), u24 (ref), expect (val)
        local u0 = nil

        local function v1(a1) -- Line: 723; upvalues: u0 (ref)
            return function() -- Line: 724; upvalues: u0 (upval), a1 (val)
                table.insert(u0, a1)
                return true
            end
        end

        local u7 = u23.Component:extend("Outer")
        local u13 = u23.Component:extend("Inner")

        function u7.init(a1) -- Line: 733
            a1.state = {}
        end

        function u7.getDerivedStateFromProps(a1, a2) -- Line: 736; upvalues: u0 (ref)
            table.insert(u0, "outer getDerivedStateFromProps")
            return nil
        end

        local u16 = "outer componentDidMount"

        function u7.componentDidMount() -- Line: 724; upvalues: u0 (ref), u16 (val)
            table.insert(u0, u16)
            return true
        end

        local u18 = "outer shouldComponentUpdate"

        function u7.shouldComponentUpdate() -- Line: 724; upvalues: u0 (ref), u18 (val)
            table.insert(u0, u18)
            return true
        end

        local u20 = "outer getSnapshotBeforeUpdate"

        function u7.getSnapshotBeforeUpdate() -- Line: 724; upvalues: u0 (ref), u20 (val)
            table.insert(u0, u20)
            return true
        end

        local u22 = "outer componentDidUpdate"

        function u7.componentDidUpdate() -- Line: 724; upvalues: u0 (ref), u22 (val)
            table.insert(u0, u22)
            return true
        end

        local u24_2 = "outer componentWillUnmount"

        function u7.componentWillUnmount() -- Line: 724; upvalues: u0 (ref), u24_2 (val)
            table.insert(u0, u24_2)
            return true
        end

        function u7.render(a1) -- Line: 745; upvalues: u23 (upval), u13 (val)
            return u23.createElement(
                "Frame",
                {},
                u23.createElement(
                    u13,
                    {x = a1.props.x}
                )
            )
        end

        function u13.init(a1) -- Line: 753
            a1.state = {}
        end

        function u13.getDerivedStateFromProps(a1, a2) -- Line: 756; upvalues: u0 (ref)
            table.insert(u0, "inner getDerivedStateFromProps")
            return nil
        end

        local u29 = "inner componentDidMount"

        function u13.componentDidMount() -- Line: 724; upvalues: u0 (ref), u29 (val)
            table.insert(u0, u29)
            return true
        end

        local u31 = "inner shouldComponentUpdate"

        function u13.shouldComponentUpdate() -- Line: 724; upvalues: u0 (ref), u31 (val)
            table.insert(u0, u31)
            return true
        end

        local u33 = "inner getSnapshotBeforeUpdate"

        function u13.getSnapshotBeforeUpdate() -- Line: 724; upvalues: u0 (ref), u33 (val)
            table.insert(u0, u33)
            return true
        end

        local u35 = "inner componentDidUpdate"

        function u13.componentDidUpdate() -- Line: 724; upvalues: u0 (ref), u35 (val)
            table.insert(u0, u35)
            return true
        end

        local u37 = "inner componentWillUnmount"

        function u13.componentWillUnmount() -- Line: 724; upvalues: u0 (ref), u37 (val)
            table.insert(u0, u37)
            return true
        end

        function u13.render(a1) -- Line: 765; upvalues: u23 (upval)
            return u23.createElement(
                "TextLabel",
                {Text = a1.props.x}
            )
        end

        u0 = {}

        u24.act(function() -- Line: 770; upvalues: u24 (upval), u23 (upval), u7 (val)
            u24.render(
                u23.createElement(
                    u7,
                    {x = 1}
                )
            )
        end)

        ;(expect(u0)).toEqual({
            "outer getDerivedStateFromProps",
            "inner getDerivedStateFromProps",
            "inner componentDidMount",
            "outer componentDidMount",
        })

        u0 = {}
        u24.act(function() -- Line: 782; upvalues: u24 (upval), u23 (upval), u7 (val)
            u24.render(
                u23.createElement(
                    u7,
                    {x = 2}
                )
            )
        end)

        ;(expect(u0)).toEqual({
            "outer getDerivedStateFromProps",
            "outer shouldComponentUpdate",
            "inner getDerivedStateFromProps",
            "inner shouldComponentUpdate",
            "inner getSnapshotBeforeUpdate",
            "outer getSnapshotBeforeUpdate",
            "inner componentDidUpdate",
            "outer componentDidUpdate",
        })

        u0 = {}
        u24.act(function() -- Line: 797; upvalues: u24 (upval)
            u24.render(nil)
        end)

        ;(expect(u0)).toEqual({"outer componentWillUnmount", "inner componentWillUnmount"})
    end
)

it(
    "should not invoke deprecated lifecycles (cWM/cWRP/cWU) if new static gDSFP is present",
    function() -- Line: 808; upvalues: u23 (ref), Error (val), expect (val), u24 (ref)
        local u5 = u23.Component:extend("Component")

        function u5.init(a1) -- Line: 810
            a1.state = {}
        end

        function u5.getDerivedStateFromProps() -- Line: 813
            return nil
        end

        function u5.componentWillMount(a1) -- Line: 816; upvalues: Error (upval)
            error(Error("unexpected"))
        end

        function u5.componentWillReceiveProps(a1) -- Line: 819; upvalues: expect (upval), Error (upval)
            expect(a1).never.toEqual(nil)
            error(Error("unexpected"))
        end

        function u5.componentWillUpdate(a1) -- Line: 825; upvalues: Error (upval)
            error(Error("unexpected"))
        end

        function u5.render(a1) -- Line: 828
            return nil
        end

        ;(expect(function() -- Line: 832; upvalues: expect (upval), u24 (upval), u23 (upval), u5 (val)
            expect(function() -- Line: 833; upvalues: u24 (upval), u23 (upval), u5 (upval)
                u24.act(function() -- Line: 834; upvalues: u24 (upval), u23 (upval), u5 (upval)
                    u24.render(u23.createElement(u5))
                end)
            end).toErrorDev("Unsafe legacy lifecycles will not be called for components using new component APIs.")
        end)).toWarnDev(
            {
                "componentWillMount has been renamed",
                "componentWillReceiveProps has been renamed",
                "componentWillUpdate has been renamed",
            },
            {withoutStack = true}
        )
    end
)

it(
    "should not invoke deprecated lifecycles (cWM/cWRP/cWU) if new getSnapshotBeforeUpdate is present",
    function() -- Line: 857; upvalues: u23 (ref), Error (val), expect (val), u24 (ref)
        local u5 = u23.Component:extend("Component")

        function u5.init(a1) -- Line: 859
            a1.state = {}
        end

        function u5.getSnapshotBeforeUpdate(a1) -- Line: 862
            return nil
        end

        function u5.componentWillMount(a1) -- Line: 865; upvalues: Error (upval)
            error(Error("unexpected"))
        end

        function u5.componentWillReceiveProps(a1) -- Line: 868; upvalues: Error (upval)
            error(Error("unexpected"))
        end

        function u5.componentWillUpdate(a1) -- Line: 871; upvalues: expect (upval), Error (upval)
            expect(a1).never.toEqual(nil)
            error(Error("unexpected"))
        end

        function u5.componentDidUpdate(a1) -- Line: 876; upvalues: expect (upval)
            expect(a1).never.toEqual(nil)
        end

        function u5.render(a1) -- Line: 880
            return nil
        end

        ;(expect(function() -- Line: 884; upvalues: expect (upval), u24 (upval), u23 (upval), u5 (val)
            expect(function() -- Line: 885; upvalues: u24 (upval), u23 (upval), u5 (upval)
                u24.act(function() -- Line: 886; upvalues: u24 (upval), u23 (upval), u5 (upval)
                    u24.render(
                        u23.createElement(
                            u5,
                            {value = 1}
                        )
                    )
                end)
            end).toErrorDev("Unsafe legacy lifecycles will not be called for components using new component APIs.")
        end)).toWarnDev(
            {
                "componentWillMount has been renamed",
                "componentWillReceiveProps has been renamed",
                "componentWillUpdate has been renamed",
            },
            {withoutStack = true}
        )

        u24.act(function() -- Line: 897; upvalues: u24 (upval), u23 (upval), u5 (val)
            u24.render(
                u23.createElement(
                    u5,
                    {value = 2}
                )
            )
        end)
    end
)

it(
    "should not invoke new unsafe lifecycles (cWM/cWRP/cWU) if static gDSFP is present",
    function() -- Line: 905; upvalues: u23 (ref), Error (val), expect (val), u24 (ref)
        local u5 = u23.Component:extend("Component")

        function u5.init(a1) -- Line: 907
            a1.state = {}
        end

        function u5.getDerivedStateFromProps() -- Line: 910
            return nil
        end

        function u5.UNSAFE_componentWillMount(a1) -- Line: 913; upvalues: Error (upval)
            error(Error("unexpected"))
        end

        function u5.UNSAFE_componentWillReceiveProps(a1) -- Line: 916; upvalues: Error (upval)
            error(Error("unexpected"))
        end

        function u5.UNSAFE_componentWillUpdate(a1) -- Line: 919; upvalues: Error (upval)
            error(Error("unexpected"))
        end

        function u5.render(a1) -- Line: 922
            return nil
        end

        ;(expect(function() -- Line: 926; upvalues: u24 (upval), u23 (upval), u5 (val)
            u24.act(function() -- Line: 927; upvalues: u24 (upval), u23 (upval), u5 (upval)
                u24.render(
                    u23.createElement(
                        u5,
                        {value = 1}
                    )
                )
            end)
        end)).toErrorDev(
            {
                "Unsafe legacy lifecycles will not be called for components using new component APIs.",
                "Using UNSAFE_componentWillMount in strict mode is not recommended",
                "Using UNSAFE_componentWillReceiveProps in strict mode is not recommended",
                "Using UNSAFE_componentWillUpdate in strict mode is not recommended",
            },
            {withoutStack = 3}
        )

        u24.act(function() -- Line: 937; upvalues: u24 (upval), u23 (upval), u5 (val)
            u24.render(
                u23.createElement(
                    u5,
                    {value = 2}
                )
            )
        end)
    end
)

it(
    "should warn about deprecated lifecycles (cWM/cWRP/cWU) if new static gDSFP is present",
    function() -- Line: 945; upvalues: u23 (ref), expect (val), u24 (ref)
        local u5 = u23.Component:extend("AllLegacyLifecycles")

        function u5.init(a1) -- Line: 947
            a1.state = {}
        end

        function u5.getDerivedStateFromProps() -- Line: 950
            return nil
        end

        function u5.componentWillMount(a1) -- Line: 953
        end

        function u5.UNSAFE_componentWillReceiveProps(a1) -- Line: 954
        end

        function u5.componentWillUpdate(a1) -- Line: 955
        end

        function u5.render(a1) -- Line: 956
            return nil
        end

        ;(expect(function() -- Line: 960; upvalues: expect (upval), u24 (upval), u23 (upval), u5 (val)
            (expect(function() -- Line: 961; upvalues: u24 (upval), u23 (upval), u5 (upval)
                u24.act(function() -- Line: 962; upvalues: u24 (upval), u23 (upval), u5 (upval)
                    u24.render(u23.createElement(u5))
                end)
            end)).toErrorDev(
                {
                    "Unsafe legacy lifecycles will not be called for components using new component APIs.\n\nAllLegacyLifecycles uses getDerivedStateFromProps() but also contains the following legacy lifecycles:\n  componentWillMount\n  UNSAFE_componentWillReceiveProps\n  componentWillUpdate\n\nThe above lifecycles should be removed. Learn more about this warning here:\nhttps://reactjs.org/link/unsafe-component-lifecycles",
                    "UNSAFE_componentWillReceiveProps in strict mode is not recommended",
                },
                {withoutStack = 1}
            )
        end)).toWarnDev(
            {"componentWillMount has been renamed", "componentWillUpdate has been renamed"},
            {withoutStack = true}
        )

        local u26 = u23.Component:extend("WillMount")

        function u26.init(a1) -- Line: 981
            a1.state = {}
        end

        function u26.getDerivedStateFromProps() -- Line: 984
            return nil
        end

        function u26.UNSAFE_componentWillMount(a1) -- Line: 987
        end

        function u26.render(a1) -- Line: 988
            return nil
        end

        expect(function() -- Line: 992; upvalues: u24 (upval), u23 (upval), u26 (val)
            (u24.act(function() -- Line: 993; upvalues: u24 (upval), u23 (upval), u26 (upval)
                u24.render(u23.createElement(u26))
            end)).toErrorDev(
                {
                    "Unsafe legacy lifecycles will not be called for components using new component APIs.\n\nWillMount uses getDerivedStateFromProps() but also contains the following legacy lifecycles:\n  UNSAFE_componentWillMount\n\nThe above lifecycles should be removed. Learn more about this warning here:\nhttps://reactjs.org/link/unsafe-component-lifecycles",
                    "UNSAFE_componentWillMount in strict mode is not recommended",
                },
                {withoutStack = 1}
            )
        end)

        local u39 = u23.Component:extend("WillMountAndUpdate")

        function u39.init(a1) -- Line: 1006
            a1.state = {}
        end

        function u39.getDerivedStateFromProps() -- Line: 1009
            return nil
        end

        function u39.componentWillMount(a1) -- Line: 1012
        end

        function u39.UNSAFE_componentWillUpdate(a1) -- Line: 1013
        end

        function u39.render(a1) -- Line: 1014
            return nil
        end

        ;(expect(function() -- Line: 1018; upvalues: expect (upval), u24 (upval), u23 (upval), u39 (val)
            (expect(function() -- Line: 1019; upvalues: u24 (upval), u23 (upval), u39 (upval)
                u24.act(function() -- Line: 1020; upvalues: u24 (upval), u23 (upval), u39 (upval)
                    u24.render(u23.createElement(u39))
                end)
            end)).toErrorDev(
                {
                    "Unsafe legacy lifecycles will not be called for components using new component APIs.\n\nWillMountAndUpdate uses getDerivedStateFromProps() but also contains the following legacy lifecycles:\n  componentWillMount\n  UNSAFE_componentWillUpdate\n\nThe above lifecycles should be removed. Learn more about this warning here:\nhttps://reactjs.org/link/unsafe-component-lifecycles",
                    "UNSAFE_componentWillUpdate in strict mode is not recommended",
                },
                {withoutStack = 1}
            )
        end)).toWarnDev(
            {"componentWillMount has been renamed"},
            {withoutStack = true}
        )

        local u58 = u23.Component:extend("WillReceiveProps")

        function u58.init(a1) -- Line: 1037
            a1.state = {}
        end

        function u58.getDerivedStateFromProps() -- Line: 1040
            return nil
        end

        function u58.componentWillReceiveProps(a1) -- Line: 1043
        end

        function u58.render(a1) -- Line: 1044
            return nil
        end

        ;(expect(function() -- Line: 1048; upvalues: expect (upval), u24 (upval), u23 (upval), u58 (val)
            expect(function() -- Line: 1049; upvalues: u24 (upval), u23 (upval), u58 (upval)
                u24.act(function() -- Line: 1050; upvalues: u24 (upval), u23 (upval), u58 (upval)
                    u24.render(u23.createElement(u58))
                end)
            end).toErrorDev("Unsafe legacy lifecycles will not be called for components using new component APIs.\n\nWillReceiveProps uses getDerivedStateFromProps() but also contains the following legacy lifecycles:\n  componentWillReceiveProps\n\nThe above lifecycles should be removed. Learn more about this warning here:\nhttps://reactjs.org/link/unsafe-component-lifecycles")
        end)).toWarnDev(
            {"componentWillReceiveProps has been renamed"},
            {withoutStack = true}
        )
    end
)

it(
    "should warn about deprecated lifecycles (cWM/cWRP/cWU) if new getSnapshotBeforeUpdate is present",
    function() -- Line: 1068; upvalues: u23 (ref), expect (val), u24 (ref)
        local u5 = u23.Component:extend("AllLegacyLifecycles")

        function u5.init(a1) -- Line: 1070
            a1.state = {}
        end

        function u5.getSnapshotBeforeUpdate(a1) -- Line: 1073
        end

        function u5.componentWillMount(a1) -- Line: 1074
        end

        function u5.UNSAFE_componentWillReceiveProps(a1) -- Line: 1075
        end

        function u5.componentWillUpdate(a1) -- Line: 1076
        end

        function u5.componentDidUpdate(a1) -- Line: 1077
        end

        function u5.render(a1) -- Line: 1078
            return nil
        end

        ;(expect(function() -- Line: 1082; upvalues: expect (upval), u24 (upval), u23 (upval), u5 (val)
            (expect(function() -- Line: 1083; upvalues: u24 (upval), u23 (upval), u5 (upval)
                u24.act(function() -- Line: 1084; upvalues: u24 (upval), u23 (upval), u5 (upval)
                    u24.render(u23.createElement(u5))
                end)
            end)).toErrorDev(
                {
                    "Unsafe legacy lifecycles will not be called for components using new component APIs.\n\nAllLegacyLifecycles uses getSnapshotBeforeUpdate() but also contains the following legacy lifecycles:\n  componentWillMount\n  UNSAFE_componentWillReceiveProps\n  componentWillUpdate\n\nThe above lifecycles should be removed. Learn more about this warning here:\nhttps://reactjs.org/link/unsafe-component-lifecycles",
                    "UNSAFE_componentWillReceiveProps in strict mode is not recommended",
                },
                {withoutStack = 1}
            )
        end)).toWarnDev(
            {"componentWillMount has been renamed", "componentWillUpdate has been renamed"},
            {withoutStack = true}
        )

        local u27 = u23.Component:extend("WillMount")

        function u27.init(a1) -- Line: 1103
            a1.state = {}
        end

        function u27.getSnapshotBeforeUpdate(a1) -- Line: 1106
        end

        function u27.UNSAFE_componentWillMount(a1) -- Line: 1107
        end

        function u27.componentDidUpdate(a1) -- Line: 1108
        end

        function u27.render(a1) -- Line: 1109
            return nil
        end

        ;(expect(function() -- Line: 1113; upvalues: u24 (upval), u23 (upval), u27 (val)
            u24.act(function() -- Line: 1114; upvalues: u24 (upval), u23 (upval), u27 (upval)
                u24.render(u23.createElement(u27))
            end)
        end)).toErrorDev(
            {
                "Unsafe legacy lifecycles will not be called for components using new component APIs.\n\nWillMount uses getSnapshotBeforeUpdate() but also contains the following legacy lifecycles:\n  UNSAFE_componentWillMount\n\nThe above lifecycles should be removed. Learn more about this warning here:\nhttps://reactjs.org/link/unsafe-component-lifecycles",
                "UNSAFE_componentWillMount in strict mode is not recommended",
            },
            {withoutStack = 1}
        )

        local u47 = u23.Component:extend("WillMountAndUpdate")

        function u47.init(a1) -- Line: 1127
            a1.state = {}
        end

        function u47.getSnapshotBeforeUpdate(a1) -- Line: 1130
        end

        function u47.componentWillMount(a1) -- Line: 1131
        end

        function u47.UNSAFE_componentWillUpdate(a1) -- Line: 1132
        end

        function u47.componentDidUpdate(a1) -- Line: 1133
        end

        function u47.render(a1) -- Line: 1134
            return nil
        end

        ;(expect(function() -- Line: 1138; upvalues: expect (upval), u24 (upval), u23 (upval), u47 (val)
            (expect(function() -- Line: 1139; upvalues: u24 (upval), u23 (upval), u47 (upval)
                u24.act(function() -- Line: 1140; upvalues: u24 (upval), u23 (upval), u47 (upval)
                    u24.render(u23.createElement(u47))
                end)
            end)).toErrorDev(
                {
                    "Unsafe legacy lifecycles will not be called for components using new component APIs.\n\nWillMountAndUpdate uses getSnapshotBeforeUpdate() but also contains the following legacy lifecycles:\n  componentWillMount\n  UNSAFE_componentWillUpdate\n\nThe above lifecycles should be removed. Learn more about this warning here:\nhttps://reactjs.org/link/unsafe-component-lifecycles",
                    "UNSAFE_componentWillUpdate in strict mode is not recommended",
                },
                {withoutStack = 1}
            )
        end)).toWarnDev(
            {"componentWillMount has been renamed"},
            {withoutStack = true}
        )

        local u67 = u23.Component:extend("WillReceiveProps")

        function u67.init(a1) -- Line: 1157
            a1.state = {}
        end

        function u67.getSnapshotBeforeUpdate(a1) -- Line: 1160
        end

        function u67.componentWillReceiveProps(a1) -- Line: 1161
        end

        function u67.componentDidUpdate(a1) -- Line: 1162
        end

        function u67.render(a1) -- Line: 1163
            return nil
        end

        ;(expect(function() -- Line: 1167; upvalues: expect (upval), u24 (upval), u23 (upval), u67 (val)
            expect(function() -- Line: 1168; upvalues: u24 (upval), u23 (upval), u67 (upval)
                u24.act(function() -- Line: 1169; upvalues: u24 (upval), u23 (upval), u67 (upval)
                    u24.render(u23.createElement(u67))
                end)
            end).toErrorDev("Unsafe legacy lifecycles will not be called for components using new component APIs.\n\nWillReceiveProps uses getSnapshotBeforeUpdate() but also contains the following legacy lifecycles:\n  componentWillReceiveProps\n\nThe above lifecycles should be removed. Learn more about this warning here:\nhttps://reactjs.org/link/unsafe-component-lifecycles")
        end)).toWarnDev(
            {"componentWillReceiveProps has been renamed"},
            {withoutStack = true}
        )
    end
)

it(
    "should warn if state is not initialized before getDerivedStateFromProps",
    function() -- Line: 1267; upvalues: u23 (ref), expect (val), u24 (ref)
        local u5 = u23.Component:extend("MyComponent")

        function u5.getDerivedStateFromProps() -- Line: 1269
            return nil
        end

        function u5.render(a1) -- Line: 1272
            return nil
        end

        expect(function() -- Line: 1276; upvalues: u24 (upval), u23 (upval), u5 (val)
            u24.act(function() -- Line: 1277; upvalues: u24 (upval), u23 (upval), u5 (upval)
                u24.render(u23.createElement(u5))
            end)
        end).toErrorDev("Warning: `MyComponent` uses `getDerivedStateFromProps` but its initial state has not been initialized. This is not recommended. Instead, define the initial state by passing an object to `self:setState` in the `init` method of `MyComponent`. This ensures that `getDerivedStateFromProps` arguments have a consistent shape.")

        u24.act(function() -- Line: 1288; upvalues: u24 (upval), u23 (upval), u5 (val)
            u24.render(u23.createElement(u5))
        end)
    end
)

it(
    "should invoke both deprecated and new lifecycles if both are present",
    function() -- Line: 1293; upvalues: u23 (ref), expect (val), u24 (ref)
        local u0 = {}
        local u6 = u23.Component:extend("MyComponent")

        function u6.componentWillMount(a1) -- Line: 1297; upvalues: u0 (ref)
            table.insert(u0, "componentWillMount")
        end

        function u6.componentWillReceiveProps(a1) -- Line: 1300; upvalues: u0 (ref)
            table.insert(u0, "componentWillReceiveProps")
        end

        function u6.componentWillUpdate(a1) -- Line: 1303; upvalues: u0 (ref)
            table.insert(u0, "componentWillUpdate")
        end

        function u6.UNSAFE_componentWillMount(a1) -- Line: 1306; upvalues: u0 (ref)
            table.insert(u0, "UNSAFE_componentWillMount")
        end

        function u6.UNSAFE_componentWillReceiveProps(a1) -- Line: 1309; upvalues: u0 (ref)
            table.insert(u0, "UNSAFE_componentWillReceiveProps")
        end

        function u6.UNSAFE_componentWillUpdate(a1) -- Line: 1312; upvalues: u0 (ref)
            table.insert(u0, "UNSAFE_componentWillUpdate")
        end

        function u6.render(a1) -- Line: 1315
            return nil
        end

        ;(expect(function() -- Line: 1319; upvalues: expect (upval), u24 (upval), u23 (upval), u6 (val)
            (expect(function() -- Line: 1320; upvalues: u24 (upval), u23 (upval), u6 (upval)
                u24.act(function() -- Line: 1321; upvalues: u24 (upval), u23 (upval), u6 (upval)
                    u24.render(
                        u23.createElement(
                            u6,
                            {foo = "bar"}
                        )
                    )
                end)
            end)).toWarnDev(
                {
                    "componentWillMount has been renamed",
                    "componentWillReceiveProps has been renamed",
                    "componentWillUpdate has been renamed",
                },
                {withoutStack = true}
            )
        end)).toErrorDev(
            {
                "Using UNSAFE_componentWillMount in strict mode is not recommended",
                "Using UNSAFE_componentWillReceiveProps in strict mode is not recommended",
                "Using UNSAFE_componentWillUpdate in strict mode is not recommended",
            },
            {withoutStack = true}
        )

        local v1 = u0
        ;(expect(v1)).toEqual({"componentWillMount", "UNSAFE_componentWillMount"})

        u0 = {}
        u24.act(function() -- Line: 1338; upvalues: u24 (upval), u23 (upval), u6 (val)
            u24.render(
                u23.createElement(
                    u6,
                    {foo = "baz"}
                )
            )
        end)

        v1 = u0
        ;(expect(v1)).toEqual({
            "componentWillReceiveProps",
            "UNSAFE_componentWillReceiveProps",
            "componentWillUpdate",
            "UNSAFE_componentWillUpdate",
        })
    end
)

xit(
    "should not override state with stale values if prevState is spread within getDerivedStateFromProps",
    function() -- Line: 1352; upvalues: u23 (ref), u24 (ref), expect (val)
        local u2 = u23.createRef()
        local u3 = nil
        local u4 = nil
        local u10 = u23.Component:extend("Child")

        function u10.init(a1) -- Line: 1359
            a1.state = {local_ = 0}
        end

        function u10.getDerivedStateFromProps(a1, a2) -- Line: 1362
            a2.remote = a1.remote
            return a2
        end

        function u10:updateState() -- Line: 1366
            self:setState(function(a1) -- Line: 1367
                return {local_ = a1.local_ + 1}
            end)

            self.props.onChange(self, self.state.remote + 1)
        end

        function u10.render(a1) -- Line: 1372; upvalues: u4 (ref), u3 (ref), u23 (upval), u2 (val)
            u4 = "remote:"
                .. (tostring(a1.state.remote))
                    .. ", local:" .. tostring(a1.state.local_)
            u3 = a1
            local v1 = u23.createElement(
                "div",
                {onClick = a1.updateState, ref = u2},
                u4
            )
            u2.current = v1

            return v1
        end

        local u20 = u23.Component:extend("Parent")

        function u20.init(a1) -- Line: 1387
            a1.state = {value = 0}
        end

        function u20.handleChange(a1, a2) -- Line: 1390
            a1:setState({value = a2})
        end

        function u20.render(a1) -- Line: 1393; upvalues: u23 (upval), u10 (val)
            return u23.createElement(
                u10,
                {remote = a1.state.value, onChange = a1.handleChange}
            )
        end

        u24.act(function() -- Line: 1400; upvalues: u24 (upval), u23 (upval), u20 (val)
            u24.render(u23.createElement(u20))
        end)

        expect(u4).toBe("remote:0, local:0")

        u24.act(function() -- Line: 1408; upvalues: u3 (ref)
            u3:updateState()
        end)

        expect(u4).toBe("remote:1, local:1")
        u2.current.click()
        expect(u2.current.textContent).toBe("remote:2, local:2")
    end
)

it(
    "should pass the return value from getSnapshotBeforeUpdate to componentDidUpdate",
    function() -- Line: 1424; upvalues: u23 (ref), u24 (ref), expect (val)
        local u0 = {}
        local u6 = u23.Component:extend("MyComponent")

        function u6.init(a1) -- Line: 1428
            a1.state = {value = 0}
        end

        function u6.getDerivedStateFromProps(a1, a2) -- Line: 1433
            return {value = a2.value + 1}
        end

        function u6.getSnapshotBeforeUpdate(a1, a2, a3) -- Line: 1438; upvalues: u0 (ref)
            table.insert(u0, (string.format("getSnapshotBeforeUpdate() prevProps:%s prevState:%s", a2.value, a3.value)))
            return "abc"
        end

        function u6.componentDidUpdate(a1, a2, a3, a4) -- Line: 1449; upvalues: u0 (ref)
            table.insert(u0, (string.format("componentDidUpdate() prevProps:%s prevState:%s snapshot:%s", a2.value, a3.value, a4)))
        end

        function u6.render(a1) -- Line: 1460; upvalues: u0 (ref)
            table.insert(u0, "render")
            return nil
        end

        u24.act(function() -- Line: 1465; upvalues: u24 (upval), u23 (upval), u6 (val)
            u24.render(
                u23.createElement(
                    "Frame",
                    {},
                    u23.createElement(
                        u6,
                        {value = "foo"}
                    )
                )
            )
        end)

        ;(expect(u0)).toEqual({"render"})

        u0 = {}
        u24.act(function() -- Line: 1479; upvalues: u24 (upval), u23 (upval), u6 (val)
            u24.render(
                u23.createElement(
                    "Frame",
                    {},
                    u23.createElement(
                        u6,
                        {value = "bar"}
                    )
                )
            )
        end)

        ;(expect(u0)).toEqual({
            "render",
            "getSnapshotBeforeUpdate() prevProps:foo prevState:1",
            "componentDidUpdate() prevProps:foo prevState:1 snapshot:abc",
        })

        u0 = {}
        u24.act(function() -- Line: 1497; upvalues: u24 (upval), u23 (upval), u6 (val)
            u24.render(
                u23.createElement(
                    "Frame",
                    {},
                    u23.createElement(
                        u6,
                        {value = "baz"}
                    )
                )
            )
        end)

        ;(expect(u0)).toEqual({
            "render",
            "getSnapshotBeforeUpdate() prevProps:bar prevState:2",
            "componentDidUpdate() prevProps:bar prevState:2 snapshot:abc",
        })

        u0 = {}
        u24.act(function() -- Line: 1515; upvalues: u24 (upval), u23 (upval)
            u24.render(u23.createElement("Frame"))
        end)

        expect(u0).toEqual({})
    end
)

it(
    "should pass previous state to shouldComponentUpdate even with getDerivedStateFromProps",
    function() -- Line: 1524; upvalues: u23 (ref), u24 (ref), expect (val)
        local u2 = u23.createRef()
        local u3 = nil
        local u9 = u23.Component:extend("SimpleComponent")

        function u9.init(a1, a2) -- Line: 1528
            a1.state = {value = a2.value}
        end

        function u9.getDerivedStateFromProps(a1, a2) -- Line: 1534
            if a1.value == a2.value then
                return nil
            end

            return {value = a1.value}
        end

        function u9.shouldComponentUpdate(a1, a2, a3) -- Line: 1541
            return a3.value ~= a1.state.value
        end

        function u9.render(a1) -- Line: 1545; upvalues: u3 (ref), u23 (upval), u2 (val)
            u3 = a1.state.value
            return u23.createElement(
                "Frame",
                {ref = u2},
                u23.createElement(
                    "TextLabel",
                    {Text = a1.state.value}
                )
            )
        end

        u24.act(function() -- Line: 1555; upvalues: u24 (upval), u23 (upval), u9 (val)
            u24.render(
                u23.createElement(
                    u9,
                    {value = "initial"}
                )
            )
        end)

        expect(u3).toBe("initial")

        u24.act(function() -- Line: 1559; upvalues: u24 (upval), u23 (upval), u9 (val)
            u24.render(
                u23.createElement(
                    u9,
                    {value = "updated"}
                )
            )
        end)

        expect(u3).toBe("updated")
    end
)

it(
    "should warn if getSnapshotBeforeUpdate is defined with no componentDidUpdate",
    function() -- Line: 1630; upvalues: u23 (ref), expect (val), u24 (ref)
        local u5 = u23.Component:extend("MyComponent")

        function u5.getSnapshotBeforeUpdate(a1) -- Line: 1632
            return nil
        end

        function u5.render(a1) -- Line: 1635
            return nil
        end

        expect(function() -- Line: 1639; upvalues: u24 (upval), u23 (upval), u5 (val)
            u24.act(function() -- Line: 1640; upvalues: u24 (upval), u23 (upval), u5 (upval)
                u24.render(u23.createElement(u5))
            end)
        end).toErrorDev("MyComponent: getSnapshotBeforeUpdate() should be used with componentDidUpdate(). This component defines getSnapshotBeforeUpdate() only.")

        u24.act(function() -- Line: 1649; upvalues: u24 (upval), u23 (upval), u5 (val)
            u24.render(u23.createElement(u5))
        end)
    end
)

it(
    "warns about deprecated unsafe lifecycles",
    function() -- Line: 1655; upvalues: u23 (ref), expect (val), u24 (ref)
        local u5 = u23.Component:extend("MyComponent")

        function u5.componentWillMount(a1) -- Line: 1657
        end

        function u5.componentWillReceiveProps(a1) -- Line: 1658
        end

        function u5.componentWillUpdate(a1) -- Line: 1659
        end

        function u5.render(a1) -- Line: 1660
            return nil
        end

        ;(expect(function() -- Line: 1664; upvalues: u24 (upval), u23 (upval), u5 (val)
            u24.act(function() -- Line: 1665; upvalues: u24 (upval), u23 (upval), u5 (upval)
                u24.render(
                    u23.createElement(
                        u5,
                        {x = 1}
                    )
                )
            end)
        end)).toWarnDev(
            {
                "Warning: componentWillMount has been renamed, and is not recommended for use. See https://reactjs.org/link/unsafe-component-lifecycles for details.\n\n* Move code with side effects to componentDidMount, and set initial state in the constructor.\n* Rename componentWillMount to UNSAFE_componentWillMount to suppress this warning in non-strict mode. In React 18.x, only the UNSAFE_ name will work.\n\nPlease update the following components: MyComponent",
                "Warning: componentWillReceiveProps has been renamed, and is not recommended for use. See https://reactjs.org/link/unsafe-component-lifecycles for details.\n\n* Move data fetching code or side effects to componentDidUpdate.\n* If you're updating state whenever props change, refactor your code to use memoization techniques or move it to static getDerivedStateFromProps. Learn more at: https://reactjs.org/link/derived-state\n* Rename componentWillReceiveProps to UNSAFE_componentWillReceiveProps to suppress this warning in non-strict mode. In React 18.x, only the UNSAFE_ name will work.\n\nPlease update the following components: MyComponent",
                "Warning: componentWillUpdate has been renamed, and is not recommended for use. See https://reactjs.org/link/unsafe-component-lifecycles for details.\n\n* Move data fetching code or side effects to componentDidUpdate.\n* Rename componentWillUpdate to UNSAFE_componentWillUpdate to suppress this warning in non-strict mode. In React 18.x, only the UNSAFE_ name will work.\n\nPlease update the following components: MyComponent",
            },
            {withoutStack = true}
        )

        u24.act(function() -- Line: 1693; upvalues: u24 (upval), u23 (upval), u5 (val)
            u24.render(
                u23.createElement(
                    u5,
                    {x = 2}
                )
            )

            u24.render(
                u23.createElement(
                    u5,
                    {key = "new", x = 1}
                )
            )
        end)
    end
)