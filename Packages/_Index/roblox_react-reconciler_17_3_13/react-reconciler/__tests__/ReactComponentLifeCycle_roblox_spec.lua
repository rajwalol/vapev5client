-- Script path: game:GetService("ReplicatedStorage").Packages._Index["roblox_react-reconciler@17.3.13"]["react-reconciler"].__tests__["ReactComponentLifeCycle.roblox.spec"]
-- Decompile time: 117.81 ms

local HttpService = game:GetService("HttpService")
local Parent = script.Parent.Parent.Parent
local ReactGlobals = require(Parent.ReactGlobals)
local JestGlobals = require(Parent.Dev.JestGlobals)
local expect = JestGlobals.expect
local describe = JestGlobals.describe
local beforeEach = JestGlobals.beforeEach
local afterEach = JestGlobals.afterEach
local it = JestGlobals.it
local jest = JestGlobals.jest
local u22 = nil
local u23 = nil

local function v1(a1) -- Line: 38; upvalues: HttpService (val)
    return HttpService:JSONDecode((HttpService:JSONEncode(a1)))
end

local u25 = {
    hasWillMountCompleted = false,
    hasRenderCompleted = false,
    hasDidMountCompleted = false,
    hasWillUnmountCompleted = false,
}
local u26 = {
    hasWillMountCompleted = true,
    hasRenderCompleted = false,
    hasDidMountCompleted = false,
    hasWillUnmountCompleted = false,
}
local u27 = {
    hasWillMountCompleted = true,
    hasRenderCompleted = true,
    hasDidMountCompleted = false,
    hasWillUnmountCompleted = false,
}
local u28 = {
    hasWillMountCompleted = true,
    hasRenderCompleted = true,
    hasDidMountCompleted = true,
    hasWillUnmountCompleted = false,
}
local u29 = {
    hasWillMountCompleted = true,
    hasDidMountCompleted = true,
    hasRenderCompleted = true,
    hasWillUnmountCompleted = false,
}
local u30 = {
    hasWillMountCompleted = true,
    hasDidMountCompleted = true,
    hasRenderCompleted = true,
    hasWillUnmountCompleted = true,
}

local function getLifeCycleState(a1) -- Line: 94
    if a1.__updater.isMounted(a1) then
        return "MOUNTED"
    end

    return "UNMOUNTED"
end

local u32 = nil

beforeEach(function()
    -- Line: 99
    -- upvalues: jest (val), u32 (ref), ReactGlobals (val), u22 (ref), Parent (val), u23 (ref)
    jest.resetModules()
    jest.useFakeTimers()

    u32 = ReactGlobals.__COMPAT_WARNINGS__
    ReactGlobals.__COMPAT_WARNINGS__ = false
    u22 = require(Parent.React)
    u23 = require(Parent.Dev.ReactNoopRenderer)
    require(Parent.Shared).ReactFeatureFlags.debugRenderPhaseSideEffectsForStrictMode = false
end)

afterEach(function() -- Line: 118; upvalues: ReactGlobals (val), u32 (ref)
    ReactGlobals.__COMPAT_WARNINGS__ = u32
end)

it(
    "should correctly determine if a component is mounted",
    function() -- Line: 122; upvalues: u22 (ref), expect (val), u23 (ref)
        local u0 = nil
        local v1 = u22.Component:extend("Component")

        function v1.init(a1) -- Line: 126; upvalues: u0 (ref)
            function u0() -- Line: 127; upvalues: a1 (val)
                return a1.__updater.isMounted(a1)
            end
        end

        function v1.UNSAFE_componentWillMount(a1) -- Line: 133; upvalues: expect (upval), u0 (ref)
            expect(u0()).toBe(false)
        end

        function v1.didMount(a1) -- Line: 136; upvalues: expect (upval), u0 (ref)
            expect(a1).never.toEqual(nil)
            expect(u0()).toBe(true)
        end

        function v1.render(a1) -- Line: 141; upvalues: expect (upval), u0 (ref), u22 (upval)
            expect(u0()).toBe(false)
            return u22.createElement("div")
        end

        local u14 = u22.createElement(v1)

        ;(expect(function() -- Line: 148; upvalues: u23 (upval), u14 (val), expect (upval), u0 (ref)
            u23.act(function() -- Line: 149; upvalues: u23 (upval), u14 (upval)
                u23.render(u14)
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
    function() -- Line: 159; upvalues: u22 (ref), expect (val), u23 (ref)
        local u0 = nil
        local v1 = u22.Component:extend("Component")

        function v1.init(a1) -- Line: 163; upvalues: u0 (ref)
            function u0() -- Line: 164; upvalues: a1 (val)
                return a1.__updater.isMounted(a1)
            end
        end

        function v1.UNSAFE_componentWillMount(a1) -- Line: 170; upvalues: expect (upval), u0 (ref)
            expect(u0()).toBe(false)
        end

        function v1.didMount(a1) -- Line: 173; upvalues: expect (upval), u0 (ref)
            expect(u0()).toBe(true)
        end

        function v1.render(a1) -- Line: 176; upvalues: expect (upval), u0 (ref)
            expect(u0()).toBe(false)
            return nil
        end

        local u14 = u22.createElement(v1)

        ;(expect(function() -- Line: 183; upvalues: u23 (upval), u14 (val), expect (upval), u0 (ref)
            u23.act(function() -- Line: 184; upvalues: u23 (upval), u14 (upval)
                u23.render(u14)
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
    "should carry through each of the phases of setup",
    function()
        -- Line: 194
        -- upvalues: u22 (ref), HttpService (val), expect (val), u23 (ref), u25 (val), u27 (val), u26 (val), u28 (val)
        -- upvalues: u29 (val), u30 (val)
        local u0 = {}
        local u1 = nil
        local u2 = nil
        local u8 = u22.Component:extend("LifeCycleComponent")

        function u8.init(a1) -- Line: 198; upvalues: u1 (ref), u2 (ref), u0 (val), HttpService (upval)
            local v1 = {
                hasWillMountCompleted = false,
                hasDidMountCompleted = false,
                hasRenderCompleted = false,
                hasWillUnmountCompleted = false,
            }

            function u1() -- Line: 205; upvalues: a1 (val)
                if a1.__updater.isMounted(a1) then
                    return "MOUNTED"
                end

                return "UNMOUNTED"
            end

            function u2() -- Line: 208; upvalues: a1 (val)
                return a1.state
            end

            u0.returnedFromGetInitialState = HttpService:JSONDecode((HttpService:JSONEncode(v1)))
            u0.lifeCycleAtStartOfGetInitialState = u1()
            a1.state = v1
        end

        function u8.UNSAFE_componentWillMount(a1) -- Line: 216; upvalues: u0 (val), HttpService (upval), u1 (ref)
            u0.stateAtStartOfWillMount = HttpService:JSONDecode((HttpService:JSONEncode(a1.state)))
            u0.lifeCycleAtStartOfWillMount = u1()
            a1.state.hasWillMountCompleted = true
        end

        function u8.didMount(a1) -- Line: 222; upvalues: u0 (val), HttpService (upval), u1 (ref)
            u0.stateAtStartOfDidMount = HttpService:JSONDecode((HttpService:JSONEncode(a1.state)))
            u0.lifeCycleAtStartOfDidMount = u1()

            a1:setState({hasDidMountCompleted = true})
        end

        function u8.render(a1) -- Line: 228; upvalues: u0 (val), HttpService (upval), u1 (ref), u22 (upval)
            if a1.state.hasRenderCompleted then
                u0.stateInLaterRender = HttpService:JSONDecode((HttpService:JSONEncode(a1.state)))
                u0.lifeCycleInLaterRender = u1()
            else
                u0.stateInInitialRender = HttpService:JSONDecode((HttpService:JSONEncode(a1.state)))
                u0.lifeCycleInInitialRender = u1()
            end

            a1.state.hasRenderCompleted = true

            return u22.createElement(
                "TextLabel",
                {Text = "I am the inner DIV"}
            )
        end

        function u8.willUnmount(a1) -- Line: 242; upvalues: expect (upval), u0 (val), HttpService (upval), u1 (ref)
            expect(a1).never.toEqual(nil)

            u0.stateAtStartOfWillUnmount = HttpService:JSONDecode((HttpService:JSONEncode(a1.state)))
            u0.lifeCycleAtStartOfWillUnmount = u1()
            a1.state.hasWillUnmountCompleted = true
        end

        ;(expect(function() -- Line: 256; upvalues: u23 (upval), u22 (upval), u8 (val)
            u23.act(function() -- Line: 257; upvalues: u23 (upval), u22 (upval), u8 (upval)
                u23.render(u22.createElement(u8))
            end)
        end)).toErrorDev(
            {
                "LifeCycleComponent is accessing isMounted inside its render() function",
                "UNSAFE_componentWillMount in strict mode is not recommended",
            },
            {withoutStack = 1}
        )

        expect(u0.returnedFromGetInitialState).toEqual(u25)
        expect(u0.lifeCycleAtStartOfGetInitialState).toBe("UNMOUNTED")
        expect(u0.stateAtStartOfWillMount).toEqual(u0.returnedFromGetInitialState)
        expect(u0.lifeCycleAtStartOfWillMount).toBe("UNMOUNTED")
        expect(u0.stateAtStartOfDidMount).toEqual(u27)
        expect(u0.lifeCycleAtStartOfDidMount).toBe("MOUNTED")
        expect(u0.stateInInitialRender).toEqual(u26)
        expect(u0.lifeCycleInInitialRender).toBe("UNMOUNTED")
        expect(u1()).toBe("MOUNTED")

        u23.act(function() -- Line: 289; upvalues: u23 (upval), u22 (upval), u8 (val)
            u23.render(u22.createElement(u8))
        end)

        expect(u0.stateInLaterRender).toEqual(u28)
        expect(u0.lifeCycleInLaterRender).toBe("MOUNTED")
        expect(u1()).toBe("MOUNTED")

        u23.act(function() -- Line: 299; upvalues: u23 (upval)
            u23.render(nil)
        end)

        expect(u0.stateAtStartOfWillUnmount).toEqual(u29)
        expect(u0.lifeCycleAtStartOfWillUnmount).toBe("MOUNTED")
        expect(u1()).toBe("UNMOUNTED")
        expect(u2()).toEqual(u30)
    end
)

it(
    "should allow state updates in didMount",
    function() -- Line: 312; upvalues: u22 (ref), u23 (ref), expect (val)
        local u0 = nil
        local v1 = u22.Component:extend("SetStateInComponentDidMount")

        function v1.init(a1) -- Line: 319; upvalues: u0 (ref)
            a1.state = {stateField = a1.props.valueToUseInitially}

            function u0() -- Line: 323; upvalues: a1 (val)
                return a1.state
            end
        end

        function v1.didMount(a1) -- Line: 328
            a1:setState({stateField = a1.props.valueToUseAfterMount})
        end

        function v1.render(a1) -- Line: 332; upvalues: u22 (upval)
            return u22.createElement("div")
        end

        local u14 = u22.createElement(
            v1,
            {valueToUseInitially = "hello", valueToUseAfterMount = "goodbye"}
        )

        u23.act(function() -- Line: 340; upvalues: u23 (upval), u14 (val)
            u23.render(u14)
        end)

        expect(u0().stateField).toBe("goodbye")
    end
)

it(
    "should call nested legacy lifecycle methods in the right order",
    function() -- Line: 346; upvalues: u22 (ref), expect (val), u23 (ref)
        local u0 = nil

        local function v1(a1) -- Line: 348; upvalues: u0 (ref)
            return function() -- Line: 349; upvalues: u0 (upval), a1 (val)
                table.insert(u0, a1)
                return true
            end
        end

        local u7 = u22.Component:extend("Outer")
        local u13 = u22.Component:extend("Inner")
        local u14 = "outer componentWillMount"

        function u7.UNSAFE_componentWillMount() -- Line: 349; upvalues: u0 (ref), u14 (val)
            table.insert(u0, u14)
            return true
        end

        local u16 = "outer didMount"

        function u7.didMount() -- Line: 349; upvalues: u0 (ref), u16 (val)
            table.insert(u0, u16)
            return true
        end

        local u18 = "outer componentWillReceiveProps"

        function u7.UNSAFE_componentWillReceiveProps() -- Line: 349; upvalues: u0 (ref), u18 (val)
            table.insert(u0, u18)
            return true
        end

        local u20 = "outer shouldUpdate"

        function u7.shouldUpdate() -- Line: 349; upvalues: u0 (ref), u20 (val)
            table.insert(u0, u20)
            return true
        end

        local u22_2 = "outer willUpdate"

        function u7.willUpdate() -- Line: 349; upvalues: u0 (ref), u22_2 (val)
            table.insert(u0, u22_2)
            return true
        end

        local u24 = "outer didUpdate"

        function u7.didUpdate() -- Line: 349; upvalues: u0 (ref), u24 (val)
            table.insert(u0, u24)
            return true
        end

        local u26 = "outer willUnmount"

        function u7.willUnmount() -- Line: 349; upvalues: u0 (ref), u26 (val)
            table.insert(u0, u26)
            return true
        end

        function u7.render(a1) -- Line: 366; upvalues: u22 (upval), u13 (val)
            return u22.createElement(
                "Frame",
                {},
                u22.createElement(
                    u13,
                    {x = a1.props.x}
                )
            )
        end

        local u29 = "inner componentWillMount"

        function u13.UNSAFE_componentWillMount() -- Line: 349; upvalues: u0 (ref), u29 (val)
            table.insert(u0, u29)
            return true
        end

        local u31 = "inner didMount"

        function u13.didMount() -- Line: 349; upvalues: u0 (ref), u31 (val)
            table.insert(u0, u31)
            return true
        end

        local u33 = "inner componentWillReceiveProps"

        function u13.UNSAFE_componentWillReceiveProps() -- Line: 349; upvalues: u0 (ref), u33 (val)
            table.insert(u0, u33)
            return true
        end

        local u35 = "inner shouldUpdate"

        function u13.shouldUpdate() -- Line: 349; upvalues: u0 (ref), u35 (val)
            table.insert(u0, u35)
            return true
        end

        local u37 = "inner willUpdate"

        function u13.willUpdate() -- Line: 349; upvalues: u0 (ref), u37 (val)
            table.insert(u0, u37)
            return true
        end

        local u39 = "inner didUpdate"

        function u13.didUpdate() -- Line: 349; upvalues: u0 (ref), u39 (val)
            table.insert(u0, u39)
            return true
        end

        local u41 = "inner willUnmount"

        function u13.willUnmount() -- Line: 349; upvalues: u0 (ref), u41 (val)
            table.insert(u0, u41)
            return true
        end

        function u13.render(a1) -- Line: 383; upvalues: u22 (upval)
            return u22.createElement(
                "TextLabel",
                {Text = a1.props.x}
            )
        end

        u0 = {}

        ;(expect(function() -- Line: 388; upvalues: u23 (upval), u22 (upval), u7 (val)
            u23.act(function() -- Line: 389; upvalues: u23 (upval), u22 (upval), u7 (upval)
                u23.render(
                    u22.createElement(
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

        ;(expect(u0)).toEqual({"outer componentWillMount", "inner componentWillMount", "inner didMount", "outer didMount"})

        u0 = {}
        u23.act(function() -- Line: 411; upvalues: u23 (upval), u22 (upval), u7 (val)
            u23.render(
                u22.createElement(
                    u7,
                    {x = 2}
                )
            )
        end)

        ;(expect(u0)).toEqual({
            "outer componentWillReceiveProps",
            "outer shouldUpdate",
            "outer willUpdate",
            "inner componentWillReceiveProps",
            "inner shouldUpdate",
            "inner willUpdate",
            "inner didUpdate",
            "outer didUpdate",
        })

        u0 = {}
        u23.act(function() -- Line: 426; upvalues: u23 (upval)
            u23.render(nil)
        end)

        ;(expect(u0)).toEqual({"outer willUnmount", "inner willUnmount"})
    end
)

it(
    "should call nested new lifecycle methods in the right order",
    function() -- Line: 435; upvalues: u22 (ref), u23 (ref), expect (val)
        local u0 = nil

        local function v1(a1) -- Line: 437; upvalues: u0 (ref)
            return function() -- Line: 438; upvalues: u0 (upval), a1 (val)
                table.insert(u0, a1)
                return true
            end
        end

        local u7 = u22.Component:extend("Outer")
        local u13 = u22.Component:extend("Inner")

        function u7.init(a1) -- Line: 447
            a1.state = {}
        end

        function u7.getDerivedStateFromProps(a1, a2) -- Line: 450; upvalues: u0 (ref)
            table.insert(u0, "outer getDerivedStateFromProps")
            return nil
        end

        local u16 = "outer didMount"

        function u7.didMount() -- Line: 438; upvalues: u0 (ref), u16 (val)
            table.insert(u0, u16)
            return true
        end

        local u18 = "outer shouldUpdate"

        function u7.shouldUpdate() -- Line: 438; upvalues: u0 (ref), u18 (val)
            table.insert(u0, u18)
            return true
        end

        local u20 = "outer getSnapshotBeforeUpdate"

        function u7.getSnapshotBeforeUpdate() -- Line: 438; upvalues: u0 (ref), u20 (val)
            table.insert(u0, u20)
            return true
        end

        local u22_2 = "outer didUpdate"

        function u7.didUpdate() -- Line: 438; upvalues: u0 (ref), u22_2 (val)
            table.insert(u0, u22_2)
            return true
        end

        local u24 = "outer willUnmount"

        function u7.willUnmount() -- Line: 438; upvalues: u0 (ref), u24 (val)
            table.insert(u0, u24)
            return true
        end

        function u7.render(a1) -- Line: 459; upvalues: u22 (upval), u13 (val)
            return u22.createElement(
                "Frame",
                {},
                u22.createElement(
                    u13,
                    {x = a1.props.x}
                )
            )
        end

        function u13.init(a1) -- Line: 467
            a1.state = {}
        end

        function u13.getDerivedStateFromProps(a1, a2) -- Line: 470; upvalues: u0 (ref)
            table.insert(u0, "inner getDerivedStateFromProps")
            return nil
        end

        local u29 = "inner didMount"

        function u13.didMount() -- Line: 438; upvalues: u0 (ref), u29 (val)
            table.insert(u0, u29)
            return true
        end

        local u31 = "inner shouldUpdate"

        function u13.shouldUpdate() -- Line: 438; upvalues: u0 (ref), u31 (val)
            table.insert(u0, u31)
            return true
        end

        local u33 = "inner getSnapshotBeforeUpdate"

        function u13.getSnapshotBeforeUpdate() -- Line: 438; upvalues: u0 (ref), u33 (val)
            table.insert(u0, u33)
            return true
        end

        local u35 = "inner didUpdate"

        function u13.didUpdate() -- Line: 438; upvalues: u0 (ref), u35 (val)
            table.insert(u0, u35)
            return true
        end

        local u37 = "inner willUnmount"

        function u13.willUnmount() -- Line: 438; upvalues: u0 (ref), u37 (val)
            table.insert(u0, u37)
            return true
        end

        function u13.render(a1) -- Line: 479; upvalues: u22 (upval)
            return u22.createElement(
                "TextLabel",
                {Text = a1.props.x}
            )
        end

        u0 = {}

        u23.act(function() -- Line: 484; upvalues: u23 (upval), u22 (upval), u7 (val)
            u23.render(
                u22.createElement(
                    u7,
                    {x = 1}
                )
            )
        end)

        ;(expect(u0)).toEqual({
            "outer getDerivedStateFromProps",
            "inner getDerivedStateFromProps",
            "inner didMount",
            "outer didMount",
        })

        u0 = {}
        u23.act(function() -- Line: 496; upvalues: u23 (upval), u22 (upval), u7 (val)
            u23.render(
                u22.createElement(
                    u7,
                    {x = 2}
                )
            )
        end)

        ;(expect(u0)).toEqual({
            "outer getDerivedStateFromProps",
            "outer shouldUpdate",
            "inner getDerivedStateFromProps",
            "inner shouldUpdate",
            "inner getSnapshotBeforeUpdate",
            "outer getSnapshotBeforeUpdate",
            "inner didUpdate",
            "outer didUpdate",
        })

        u0 = {}
        u23.act(function() -- Line: 511; upvalues: u23 (upval)
            u23.render(nil)
        end)

        ;(expect(u0)).toEqual({"outer willUnmount", "inner willUnmount"})
    end
)

it(
    "should warn if state is not initialized before getDerivedStateFromProps",
    function() -- Line: 520; upvalues: u22 (ref), expect (val), u23 (ref)
        local u5 = u22.Component:extend("MyComponent")

        function u5.getDerivedStateFromProps() -- Line: 522
            return nil
        end

        function u5.render(a1) -- Line: 525
            return nil
        end

        expect(function() -- Line: 529; upvalues: u23 (upval), u22 (upval), u5 (val)
            u23.act(function() -- Line: 530; upvalues: u23 (upval), u22 (upval), u5 (upval)
                u23.render(u22.createElement(u5))
            end)
        end).toErrorDev("`MyComponent` uses `getDerivedStateFromProps` but its initial state has not been initialized. This is not recommended. Instead, define the initial state by passing an object to `self:setState` in the `init` method of `MyComponent`. This ensures that `getDerivedStateFromProps` arguments have a consistent shape.")

        u23.act(function() -- Line: 541; upvalues: u23 (upval), u22 (upval), u5 (val)
            u23.render(u22.createElement(u5))
        end)
    end
)

it(
    "should pass the return value from getSnapshotBeforeUpdate to didUpdate",
    function() -- Line: 546; upvalues: u22 (ref), u23 (ref), expect (val)
        local u0 = {}
        local u6 = u22.Component:extend("MyComponent")

        function u6.init(a1) -- Line: 550
            a1.state = {value = 0}
        end

        function u6.getDerivedStateFromProps(a1, a2) -- Line: 555
            return {value = a2.value + 1}
        end

        function u6.getSnapshotBeforeUpdate(a1, a2, a3) -- Line: 560; upvalues: u0 (ref)
            table.insert(u0, (string.format("getSnapshotBeforeUpdate() prevProps:%s prevState:%s", a2.value, a3.value)))
            return "abc"
        end

        function u6.didUpdate(a1, a2, a3, a4) -- Line: 571; upvalues: u0 (ref)
            table.insert(u0, (string.format("didUpdate() prevProps:%s prevState:%s snapshot:%s", a2.value, a3.value, a4)))
        end

        function u6.render(a1) -- Line: 582; upvalues: u0 (ref)
            table.insert(u0, "render")
            return nil
        end

        u23.act(function() -- Line: 587; upvalues: u23 (upval), u22 (upval), u6 (val)
            u23.render(
                u22.createElement(
                    "Frame",
                    {},
                    u22.createElement(
                        u6,
                        {value = "foo"}
                    )
                )
            )
        end)

        ;(expect(u0)).toEqual({"render"})

        u0 = {}
        u23.act(function() -- Line: 601; upvalues: u23 (upval), u22 (upval), u6 (val)
            u23.render(
                u22.createElement(
                    "Frame",
                    {},
                    u22.createElement(
                        u6,
                        {value = "bar"}
                    )
                )
            )
        end)

        ;(expect(u0)).toEqual({
            "render",
            "getSnapshotBeforeUpdate() prevProps:foo prevState:1",
            "didUpdate() prevProps:foo prevState:1 snapshot:abc",
        })

        u0 = {}
        u23.act(function() -- Line: 619; upvalues: u23 (upval), u22 (upval), u6 (val)
            u23.render(
                u22.createElement(
                    "Frame",
                    {},
                    u22.createElement(
                        u6,
                        {value = "baz"}
                    )
                )
            )
        end)

        ;(expect(u0)).toEqual({
            "render",
            "getSnapshotBeforeUpdate() prevProps:bar prevState:2",
            "didUpdate() prevProps:bar prevState:2 snapshot:abc",
        })

        u0 = {}
        u23.act(function() -- Line: 637; upvalues: u23 (upval), u22 (upval)
            u23.render(u22.createElement("Frame"))
        end)

        expect(u0).toEqual({})
    end
)

it(
    "should pass previous state to shouldUpdate even with getDerivedStateFromProps",
    function() -- Line: 645; upvalues: u22 (ref), u23 (ref), expect (val)
        local u2 = u22.createRef()
        local u3 = nil
        local u9 = u22.Component:extend("SimpleComponent")

        function u9.init(a1, a2) -- Line: 649
            a1.state = {value = a2.value}
        end

        function u9.getDerivedStateFromProps(a1, a2) -- Line: 655
            if a1.value == a2.value then
                return nil
            end

            return {value = a1.value}
        end

        function u9.shouldUpdate(a1, a2, a3) -- Line: 662
            return a3.value ~= a1.state.value
        end

        function u9.render(a1) -- Line: 666; upvalues: u3 (ref), u22 (upval), u2 (val)
            u3 = a1.state.value
            return u22.createElement(
                "Frame",
                {ref = u2},
                u22.createElement(
                    "TextLabel",
                    {Text = a1.state.value}
                )
            )
        end

        u23.act(function() -- Line: 675; upvalues: u23 (upval), u22 (upval), u9 (val)
            u23.render(
                u22.createElement(
                    u9,
                    {value = "initial"}
                )
            )
        end)

        expect(u3).toBe("initial")

        u23.act(function() -- Line: 679; upvalues: u23 (upval), u22 (upval), u9 (val)
            u23.render(
                u22.createElement(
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
    function() -- Line: 688; upvalues: u22 (ref), expect (val), u23 (ref)
        local u5 = u22.Component:extend("MyComponent")

        function u5.getSnapshotBeforeUpdate(a1) -- Line: 690
            return nil
        end

        function u5.render(a1) -- Line: 693
            return nil
        end

        expect(function() -- Line: 697; upvalues: u23 (upval), u22 (upval), u5 (val)
            u23.act(function() -- Line: 698; upvalues: u23 (upval), u22 (upval), u5 (upval)
                u23.render(u22.createElement(u5))
            end)
        end).toErrorDev("MyComponent: getSnapshotBeforeUpdate() should be used with componentDidUpdate(). This component defines getSnapshotBeforeUpdate() only.")

        u23.act(function() -- Line: 707; upvalues: u23 (upval), u22 (upval), u5 (val)
            u23.render(u22.createElement(u5))
        end)
    end
)

describe(
    "Naming conventions",
    function()
        -- Line: 713
        -- upvalues: beforeEach (val), ReactGlobals (val), jest (val), u22 (ref), Parent (val), u23 (ref)
        -- upvalues: afterEach (val), it (val), expect (val)
        local u0 = nil
        beforeEach(function()
            -- Line: 715
            -- upvalues: u0 (ref), ReactGlobals (upval), jest (upval), u22 (upval), Parent (upval), u23 (upval)
            u0 = ReactGlobals.__COMPAT_WARNINGS__
            ReactGlobals.__COMPAT_WARNINGS__ = true

            jest.resetModules()
            jest.useFakeTimers()

            u22 = require(Parent.React)
            u23 = require(Parent.Dev.ReactNoopRenderer)
            require(Parent.Shared).ReactFeatureFlags.debugRenderPhaseSideEffectsForStrictMode = false
        end)

        afterEach(function() -- Line: 726; upvalues: ReactGlobals (upval), u0 (ref)
            ReactGlobals.__COMPAT_WARNINGS__ = u0
        end)

        local function testWithComponentKind(a1)
            -- Line: 730
            -- upvalues: it (upval), u22 (upval), expect (upval)
            -- types: a1: string
            it(
                "should warn if using old Roact didMount naming in " .. a1,
                function() -- Line: 731; upvalues: u22 (upval), a1 (val), expect (upval)
                    local u6 = u22[a1]:extend("Foo")
                    expect(function() -- Line: 733; upvalues: u6 (val)
                        function u6.didMount(a1) -- Line: 734
                        end
                    end).toWarnDev(
                        "Foo is using method 'didMount', which is no longer supported and should be updated to 'componentDidMount'\nFile: ReactComponentLifeCycle.roblox.spec:",
                        {withoutStack = true}
                    )
                end
            )

            it(
                "should warn if using old Roact shouldUpdate naming in " .. a1,
                function() -- Line: 742; upvalues: u22 (upval), a1 (val), expect (upval)
                    local u6 = u22[a1]:extend("Foo")
                    expect(function() -- Line: 744; upvalues: u6 (val)
                        function u6.shouldUpdate(a1) -- Line: 745
                        end
                    end).toWarnDev(
                        "Foo is using method 'shouldUpdate', which is no longer supported and should be updated to 'shouldComponentUpdate'\nFile: ReactComponentLifeCycle.roblox.spec:",
                        {withoutStack = true}
                    )
                end
            )

            it(
                "should warn if using old Roact willUpdate naming in " .. a1,
                function() -- Line: 752; upvalues: u22 (upval), a1 (val), expect (upval)
                    local u6 = u22[a1]:extend("Foo")
                    expect(function() -- Line: 754; upvalues: u6 (val)
                        function u6.willUpdate(a1) -- Line: 755
                        end
                    end).toWarnDev(
                        "Foo is using method 'willUpdate', which is no longer supported and should be updated to 'UNSAFE_componentWillUpdate'\nFile: ReactComponentLifeCycle.roblox.spec:",
                        {withoutStack = true}
                    )
                end
            )

            it(
                "should warn if using old Roact didUpdate naming in " .. a1,
                function() -- Line: 761; upvalues: u22 (upval), a1 (val), expect (upval)
                    local u6 = u22[a1]:extend("Foo")
                    expect(function() -- Line: 763; upvalues: u6 (val)
                        function u6.didUpdate(a1) -- Line: 764
                        end
                    end).toWarnDev(
                        "Foo is using method 'didUpdate', which is no longer supported and should be updated to 'componentDidUpdate'\nFile: ReactComponentLifeCycle.roblox.spec:",
                        {withoutStack = true}
                    )
                end
            )

            it(
                "should warn if using old Roact willUnmount naming in " .. a1,
                function() -- Line: 772; upvalues: u22 (upval), a1 (val), expect (upval)
                    local u6 = u22[a1]:extend("Foo")
                    expect(function() -- Line: 774; upvalues: u6 (val)
                        function u6.willUnmount(a1) -- Line: 775
                        end
                    end).toWarnDev(
                        "Foo is using method 'willUnmount', which is no longer supported and should be updated to 'componentWillUnmount'\nFile: ReactComponentLifeCycle.roblox.spec:",
                        {withoutStack = true}
                    )
                end
            )

            it(
                "should warn if both didMount and componentDidMount are defined on the same " .. a1,
                function() -- Line: 785; upvalues: u22 (upval), a1 (val), expect (upval)
                    local u6 = u22[a1]:extend("Foo")

                    function u6.componentDidMount(a1) -- Line: 787
                    end

                    expect(function() -- Line: 788; upvalues: u6 (val)
                        function u6.didMount(a1) -- Line: 789
                        end
                    end).toWarnDev(
                        "Warning: Foo already defined 'componentDidMount', but it also defining the deprecated Roact method 'didMount'. Foo should only implement one of these methods, preferably using the non-deprecated name.",
                        {withoutStack = true}
                    )
                end
            )

            it(
                "should warn if both shouldUpdate and shouldComponentUpdate are defined on the same " .. a1,
                function() -- Line: 799; upvalues: u22 (upval), a1 (val), expect (upval)
                    local u6 = u22[a1]:extend("Foo")

                    function u6.shouldComponentUpdate(a1) -- Line: 801
                    end

                    expect(function() -- Line: 802; upvalues: u6 (val)
                        function u6.shouldUpdate(a1) -- Line: 803
                        end
                    end).toWarnDev(
                        "Warning: Foo already defined 'shouldComponentUpdate', but it also defining the deprecated Roact method 'shouldUpdate'. Foo should only implement one of these methods, preferably using the non-deprecated name.",
                        {withoutStack = true}
                    )
                end
            )

            it(
                "should warn if both willUpdate and componentWillUpdate are defined on the same " .. a1,
                function() -- Line: 813; upvalues: u22 (upval), a1 (val), expect (upval)
                    local u6 = u22[a1]:extend("Foo")

                    function u6.componentWillUpdate(a1) -- Line: 815
                    end

                    expect(function() -- Line: 816; upvalues: u6 (val)
                        function u6.willUpdate(a1) -- Line: 817
                        end
                    end).toWarnDev(
                        "Warning: Foo already defined 'UNSAFE_componentWillUpdate', but it also defining the deprecated Roact method 'willUpdate'. Foo should only implement one of these methods, preferably using the non-deprecated name.",
                        {withoutStack = true}
                    )

                    local u21 = u22[a1]:extend("Bar")

                    function u21.UNSAFE_componentWillUpdate(a1) -- Line: 825
                    end

                    expect(function() -- Line: 826; upvalues: u21 (val)
                        function u21.willUpdate(a1) -- Line: 827
                        end
                    end).toWarnDev(
                        "Warning: Bar already defined 'UNSAFE_componentWillUpdate', but it also defining the deprecated Roact method 'willUpdate'. Bar should only implement one of these methods, preferably using the non-deprecated name.",
                        {withoutStack = true}
                    )
                end
            )

            it(
                "should worn if both didUpdate and componentDidUpdate are defined on the same " .. a1,
                function() -- Line: 837; upvalues: u22 (upval), a1 (val), expect (upval)
                    local u6 = u22[a1]:extend("Foo")

                    function u6.componentDidUpdate(a1) -- Line: 839
                    end

                    expect(function() -- Line: 840; upvalues: u6 (val)
                        function u6.didUpdate(a1) -- Line: 841
                        end
                    end).toWarnDev(
                        "Warning: Foo already defined 'componentDidUpdate', but it also defining the deprecated Roact method 'didUpdate'. Foo should only implement one of these methods, preferably using the non-deprecated name.",
                        {withoutStack = true}
                    )
                end
            )

            it(
                "should warn if both willUnmount and componentWillUnmount are defined on the same " .. a1,
                function() -- Line: 851; upvalues: u22 (upval), a1 (val), expect (upval)
                    local u6 = u22[a1]:extend("Foo")

                    function u6.componentWillUnmount(a1) -- Line: 853
                    end

                    expect(function() -- Line: 854; upvalues: u6 (val)
                        function u6.willUnmount(a1) -- Line: 855
                        end
                    end).toWarnDev(
                        "Warning: Foo already defined 'componentWillUnmount', but it also defining the deprecated Roact method 'willUnmount'. Foo should only implement one of these methods, preferably using the non-deprecated name",
                        {withoutStack = true}
                    )
                end
            )
        end

        testWithComponentKind("Component")
        testWithComponentKind("PureComponent")
    end
)