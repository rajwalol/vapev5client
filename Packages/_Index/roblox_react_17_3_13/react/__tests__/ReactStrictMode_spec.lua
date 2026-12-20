-- Script path: game:GetService("ReplicatedStorage").Packages._Index["roblox_react@17.3.13"].react.__tests__["ReactStrictMode.spec"]
-- Decompile time: 54.29 ms

local Parent = script.Parent.Parent.Parent
local ReactGlobals = require(Parent.ReactGlobals)
local u7 = nil
local u8 = nil
local u9 = nil
local JestGlobals = require(Parent.Dev.JestGlobals)
local jest = JestGlobals.jest
local describe = JestGlobals.describe
local beforeEach = JestGlobals.beforeEach
local it = JestGlobals.it
local xit = JestGlobals.xit
local expect = JestGlobals.expect

describe(
    "ReactStrictMode",
    function()
        -- Line: 29
        -- upvalues: beforeEach (val), jest (val), Parent (val), u7 (ref), u8 (ref), u9 (ref), it (val)
        -- upvalues: ReactGlobals (val), expect (val)
        beforeEach(function() -- Line: 30; upvalues: jest (upval), Parent (upval), u7 (upval), u8 (upval), u9 (upval)
            jest.resetModules()

            require(Parent.Shared).ReactFeatureFlags.debugRenderPhaseSideEffectsForStrictMode = true
            u7 = require(script.Parent.Parent)
            u8 = require(Parent.Dev.ReactNoopRenderer)
            u9 = require(Parent.Dev.Scheduler)
        end)

        it(
            "should invoke precommit lifecycle methods twice",
            function() -- Line: 70; upvalues: u7 (upval), u8 (upval), ReactGlobals (upval), expect (upval)
                local v1
                local u0 = {}
                local u1 = false
                local u7_2 = u7.Component:extend("ClassComponent")

                function u7_2.getDerivedStateFromProps() -- Line: 75; upvalues: u0 (ref)
                    table.insert(u0, "getDerivedStateFromProps")
                    return nil
                end

                function u7_2.init(a1) -- Line: 80; upvalues: u0 (ref)
                    a1.state = {}
                    table.insert(u0, "constructor")
                end

                function u7_2.componentDidMount(a1) -- Line: 85; upvalues: u0 (ref)
                    table.insert(u0, "componentDidMount")
                end

                function u7_2.componentDidUpdate(a1) -- Line: 88; upvalues: u0 (ref)
                    table.insert(u0, "componentDidUpdate")
                end

                function u7_2.componentWillUnmount(a1) -- Line: 91; upvalues: u0 (ref)
                    table.insert(u0, "componentWillUnmount")
                end

                function u7_2.shouldComponentUpdate(a1) -- Line: 94; upvalues: u0 (ref), u1 (ref)
                    table.insert(u0, "shouldComponentUpdate")
                    return u1
                end

                function u7_2.render(a1) -- Line: 99; upvalues: u0 (ref)
                    table.insert(u0, "render")
                    return nil
                end

                u8.act(function() -- Line: 106; upvalues: u8 (upval), u7 (upval), u7_2 (val)
                    u8.render(u7.createElement(u7.StrictMode, nil, u7.createElement(u7_2)))
                end)

                if not ReactGlobals.__DEV__ then
                    v1 = u0
                    ;(expect(v1)).toEqual({"constructor", "getDerivedStateFromProps", "render", "componentDidMount"})
                else
                    v1 = u0
                    ;(expect(v1)).toEqual({
                        "constructor",
                        "constructor",
                        "getDerivedStateFromProps",
                        "getDerivedStateFromProps",
                        "render",
                        "render",
                        "componentDidMount",
                    })
                end

                u0 = {}
                u1 = true

                u8.act(function() -- Line: 139; upvalues: u8 (upval), u7 (upval), u7_2 (val)
                    u8.render(u7.createElement(u7.StrictMode, nil, u7.createElement(u7_2)))
                end)

                if not ReactGlobals.__DEV__ then
                    v1 = u0
                    ;(expect(v1)).toEqual({
                        "getDerivedStateFromProps",
                        "shouldComponentUpdate",
                        "render",
                        "componentDidUpdate",
                    })
                else
                    v1 = u0
                    ;(expect(v1)).toEqual({
                        "getDerivedStateFromProps",
                        "getDerivedStateFromProps",
                        "shouldComponentUpdate",
                        "shouldComponentUpdate",
                        "render",
                        "render",
                        "componentDidUpdate",
                    })
                end

                u0 = {}
                u1 = false

                u8.act(function() -- Line: 172; upvalues: u8 (upval), u7 (upval), u7_2 (val)
                    u8.render(u7.createElement(u7.StrictMode, nil, u7.createElement(u7_2)))
                end)

                if not ReactGlobals.__DEV__ then
                    v1 = u0
                    ;(expect(v1)).toEqual({"getDerivedStateFromProps", "shouldComponentUpdate"})
                else
                    v1 = u0
                    ;(expect(v1)).toEqual({
                        "getDerivedStateFromProps",
                        "getDerivedStateFromProps",
                        "shouldComponentUpdate",
                        "shouldComponentUpdate",
                    })
                end
            end
        )

        it(
            "should invoke setState callbacks twice",
            function() -- Line: 196; upvalues: u7 (upval), u8 (upval), expect (upval), ReactGlobals (upval)
                local u0 = nil
                local u6 = u7.Component:extend("ClassComponent")

                function u6.init(a1) -- Line: 200
                    a1.state = {count = 1}
                end

                function u6.render(a1) -- Line: 203; upvalues: u0 (ref)
                    u0 = a1
                    return nil
                end

                local u9 = 0

                u8.act(function() -- Line: 211; upvalues: u8 (upval), u7 (upval), u6 (val)
                    u8.render(u7.createElement(u7.StrictMode, nil, u7.createElement(u6)))
                end)

                u8.flushSync(function() -- Line: 222; upvalues: u0 (ref), u9 (ref)
                    u0:setState(function(a1) -- Line: 223; upvalues: u9 (upval); types: a1: table
                        u9 = u9 + 1
                        return {count = a1.count + 1}
                    end)
                end)

                expect(u9).toEqual(if not ReactGlobals.__DEV__ then 1 else 2)
                expect(u0.state.count).toEqual(2)
            end
        )

        it(
            "should invoke precommit lifecycle methods twice in DEV",
            function() -- Line: 241; upvalues: u7 (upval), u8 (upval), ReactGlobals (upval), expect (upval)
                local v1
                local StrictMode = u7.StrictMode
                local u2 = {}
                local u3 = false
                local u9 = u7.Component:extend("ClassComponent")

                function u9.init(a1, a2) -- Line: 248; upvalues: u2 (ref)
                    a1.state = {}
                    table.insert(u2, "constructor")
                end

                function u9.getDerivedStateFromProps() -- Line: 253; upvalues: u2 (ref)
                    table.insert(u2, "getDerivedStateFromProps")
                    return nil
                end

                function u9.componentDidMount(a1) -- Line: 257; upvalues: u2 (ref)
                    table.insert(u2, "componentDidMount")
                end

                function u9.componentDidUpdate(a1) -- Line: 260; upvalues: u2 (ref)
                    table.insert(u2, "componentDidUpdate")
                end

                function u9.componentWillUnmount(a1) -- Line: 263; upvalues: u2 (ref)
                    table.insert(u2, "componentWillUnmount")
                end

                function u9.shouldComponentUpdate(a1) -- Line: 266; upvalues: u2 (ref), u3 (ref)
                    table.insert(u2, "shouldComponentUpdate")
                    return u3
                end

                function u9.render(a1) -- Line: 271; upvalues: u2 (ref)
                    table.insert(u2, "render")
                    return nil
                end

                local function Root() -- Line: 277; upvalues: u7 (upval), StrictMode (val), u9 (val)
                    return u7.createElement(StrictMode, nil, u7.createElement(u9))
                end

                u8.act(function() -- Line: 286; upvalues: u8 (upval), u7 (upval), Root (val)
                    u8.render(u7.createElement(Root))
                end)

                if not ReactGlobals.__DEV__ then
                    v1 = u2
                    ;(expect(v1)).toEqual({"constructor", "getDerivedStateFromProps", "render", "componentDidMount"})
                else
                    v1 = u2
                    ;(expect(v1)).toEqual({
                        "constructor",
                        "constructor",
                        "getDerivedStateFromProps",
                        "getDerivedStateFromProps",
                        "render",
                        "render",
                        "componentDidMount",
                    })
                end

                u2 = {}
                u3 = true

                u8.act(function() -- Line: 313; upvalues: u8 (upval), u7 (upval), Root (val)
                    u8.render(u7.createElement(Root))
                end)

                if not ReactGlobals.__DEV__ then
                    v1 = u2
                    ;(expect(v1)).toEqual({
                        "getDerivedStateFromProps",
                        "shouldComponentUpdate",
                        "render",
                        "componentDidUpdate",
                    })
                else
                    v1 = u2
                    ;(expect(v1)).toEqual({
                        "getDerivedStateFromProps",
                        "getDerivedStateFromProps",
                        "shouldComponentUpdate",
                        "shouldComponentUpdate",
                        "render",
                        "render",
                        "componentDidUpdate",
                    })
                end

                u2 = {}
                u3 = false

                u8.act(function() -- Line: 340; upvalues: u8 (upval), u7 (upval), Root (val)
                    u8.render(u7.createElement(Root))
                end)

                if not ReactGlobals.__DEV__ then
                    v1 = u2
                    ;(expect(v1)).toEqual({"getDerivedStateFromProps", "shouldComponentUpdate"})
                else
                    v1 = u2
                    ;(expect(v1)).toEqual({
                        "getDerivedStateFromProps",
                        "getDerivedStateFromProps",
                        "shouldComponentUpdate",
                        "shouldComponentUpdate",
                    })
                end
            end
        )

        it(
            "should invoke setState callbacks twice in DEV",
            function() -- Line: 358; upvalues: u7 (upval), u8 (upval), expect (upval), ReactGlobals (upval)
                local StrictMode = u7.StrictMode
                local u2 = nil
                local u8_2 = u7.Component:extend("ClassComponent")

                function u8_2.init(a1) -- Line: 363
                    a1.state = {count = 1}
                end

                function u8_2.render(a1) -- Line: 369; upvalues: u2 (ref)
                    u2 = a1
                    return nil
                end

                local u11 = 0

                u8.act(function() -- Line: 378; upvalues: u8 (upval), u7 (upval), StrictMode (val), u8_2 (val)
                    u8.render(u7.createElement(StrictMode, nil, u7.createElement(u8_2)))
                end)

                u8.flushSync(function() -- Line: 385; upvalues: u2 (ref), u11 (ref)
                    u2:setState(function(a1) -- Line: 386; upvalues: u11 (upval); types: a1: table
                        u11 = u11 + 1
                        return {count = a1.count + 1}
                    end)
                end)

                expect(u11).toEqual(if not ReactGlobals.__DEV__ then 1 else 2)
                expect(u2.state.count).toEqual(2)
            end
        )
    end
)

describe(
    "Concurrent Mode",
    function()
        -- Line: 406
        -- upvalues: beforeEach (val), jest (val), u7 (ref), u8 (ref), Parent (val), u9 (ref), it (val), expect (val)
        beforeEach(function() -- Line: 407; upvalues: jest (upval), u7 (upval), u8 (upval), Parent (upval), u9 (upval)
            jest.resetModules()

            u7 = require(script.Parent.Parent)
            u8 = require(Parent.Dev.ReactNoopRenderer)
            u9 = require(Parent.Dev.Scheduler)
        end)

        it(
            "should warn about unsafe legacy lifecycle methods anywhere in the tree",
            function() -- Line: 418; upvalues: u7 (upval), u8 (upval), expect (upval), u9 (upval)
                local function Wrapper(a1) -- Line: 419; upvalues: u7 (upval)
                    return u7.createElement("div", nil, a1.children)
                end

                local u6 = u7.Component:extend("Foo")

                function u6.UNSAFE_componentWillReceiveProps(a1) -- Line: 427
                end

                function u6.render(a1) -- Line: 428
                    return nil
                end

                local u14 = u7.Component:extend("Bar")

                function u14.UNSAFE_componentWillReceiveProps(a1) -- Line: 434
                end

                function u14.render(a1) -- Line: 435
                    return nil
                end

                local v1 = u7.Component:extend("AsyncRoot")

                function v1.UNSAFE_componentWillMount(a1) -- Line: 441
                end

                function v1.UNSAFE_componentWillUpdate(a1) -- Line: 442
                end

                function v1.render(a1) -- Line: 443; upvalues: u7 (upval), Wrapper (val), u6 (val), u14 (val)
                    return u7.createElement("div", nil, u7.createElement(Wrapper, nil, u7.createElement(u6)), u7.createElement("div", nil, u7.createElement(u14), u7.createElement(u6)))
                end

                local v2 = u8.createRoot()

                v2.render(u7.createElement(v1))

                ;(expect(function() -- Line: 461; upvalues: u9 (upval)
                    return u9.unstable_flushAll()
                end)).toErrorDev(
                    {
                        "Warning: Using UNSAFE_componentWillMount in strict mode is not recommended and may indicate bugs in your code. See https://reactjs.org/link/unsafe-component-lifecycles for details.\n\n* Move code with side effects to componentDidMount, and set initial state in the constructor.\n\nPlease update the following components: AsyncRoot",
                        "Warning: Using UNSAFE_componentWillReceiveProps in strict mode is not recommended and may indicate bugs in your code. See https://reactjs.org/link/unsafe-component-lifecycles for details.\n\n* Move data fetching code or side effects to componentDidUpdate.\n* If you're updating state whenever props change, refactor your code to use memoization techniques or move it to static getDerivedStateFromProps. Learn more at: https://reactjs.org/link/derived-state\n\nPlease update the following components: Bar, Foo",
                        "Warning: Using UNSAFE_componentWillUpdate in strict mode is not recommended and may indicate bugs in your code. See https://reactjs.org/link/unsafe-component-lifecycles for details.\n\n* Move data fetching code or side effects to componentDidUpdate.\n\nPlease update the following components: AsyncRoot",
                    },
                    {withoutStack = true}
                )

                v2.render(u7.createElement(v1))
                u9.unstable_flushAll()
            end
        )

        it(
            "should coalesce warnings by lifecycle name",
            function() -- Line: 488; upvalues: u7 (upval), u8 (upval), expect (upval), u9 (upval)
                local u5 = u7.Component:extend("Child")

                function u5.UNSAFE_componentWillReceiveProps(a1) -- Line: 490
                end

                function u5.render(a1) -- Line: 491
                    return nil
                end

                local u13 = u7.Component:extend("Parent")

                function u13.componentWillMount(a1) -- Line: 496
                end

                function u13.componentWillUpdate(a1) -- Line: 497
                end

                function u13.componentWillReceiveProps(a1) -- Line: 498
                end

                function u13.render(a1) -- Line: 499; upvalues: u7 (upval), u5 (val)
                    return u7.createElement(u5)
                end

                local v1 = u7.Component:extend("AsyncRoot")

                function v1.UNSAFE_componentWillMount(a1) -- Line: 504
                end

                function v1.UNSAFE_componentWillUpdate(a1) -- Line: 505
                end

                function v1.render(a1) -- Line: 506; upvalues: u7 (upval), u13 (val)
                    return u7.createElement(u13)
                end

                local v2 = u8.createRoot()

                v2.render(u7.createElement(v1))

                ;(expect(function() -- Line: 514; upvalues: expect (upval), u9 (upval)
                    (expect(function() -- Line: 515; upvalues: u9 (upval)
                        return u9.unstable_flushAll()
                    end)).toErrorDev(
                        {
                            "Warning: Using UNSAFE_componentWillMount in strict mode is not recommended and may indicate bugs in your code. See https://reactjs.org/link/unsafe-component-lifecycles for details.\n\n* Move code with side effects to componentDidMount, and set initial state in the constructor.\n\nPlease update the following components: AsyncRoot",
                            "Warning: Using UNSAFE_componentWillReceiveProps in strict mode is not recommended and may indicate bugs in your code. See https://reactjs.org/link/unsafe-component-lifecycles for details.\n\n* Move data fetching code or side effects to componentDidUpdate.\n* If you're updating state whenever props change, refactor your code to use memoization techniques or move it to static getDerivedStateFromProps. Learn more at: https://reactjs.org/link/derived-state\n\nPlease update the following components: Child",
                            "Warning: Using UNSAFE_componentWillUpdate in strict mode is not recommended and may indicate bugs in your code. See https://reactjs.org/link/unsafe-component-lifecycles for details.\n\n* Move data fetching code or side effects to componentDidUpdate.\n\nPlease update the following components: AsyncRoot",
                        },
                        {withoutStack = true}
                    )
                end)).toWarnDev(
                    {
                        "Warning: componentWillMount has been renamed, and is not recommended for use. See https://reactjs.org/link/unsafe-component-lifecycles for details.\n\n* Move code with side effects to componentDidMount, and set initial state in the constructor.\n* Rename componentWillMount to UNSAFE_componentWillMount to suppress this warning in non-strict mode. In React 18.x, only the UNSAFE_ name will work.\n\nPlease update the following components: Parent",
                        "Warning: componentWillReceiveProps has been renamed, and is not recommended for use. See https://reactjs.org/link/unsafe-component-lifecycles for details.\n\n* Move data fetching code or side effects to componentDidUpdate.\n* If you're updating state whenever props change, refactor your code to use memoization techniques or move it to static getDerivedStateFromProps. Learn more at: https://reactjs.org/link/derived-state\n* Rename componentWillReceiveProps to UNSAFE_componentWillReceiveProps to suppress this warning in non-strict mode. In React 18.x, only the UNSAFE_ name will work.\n\nPlease update the following components: Parent",
                        "Warning: componentWillUpdate has been renamed, and is not recommended for use. See https://reactjs.org/link/unsafe-component-lifecycles for details.\n\n* Move data fetching code or side effects to componentDidUpdate.\n* Rename componentWillUpdate to UNSAFE_componentWillUpdate to suppress this warning in non-strict mode. In React 18.x, only the UNSAFE_ name will work.\n\nPlease update the following components: Parent",
                    },
                    {withoutStack = true}
                )

                v2.render(u7.createElement(v1))
                u9.unstable_flushAll()
            end
        )

        it(
            "should warn about components not present during the initial render",
            function() -- Line: 566; upvalues: u7 (upval), u8 (upval), expect (upval), u9 (upval)
                local u5 = u7.Component:extend("Foo")

                function u5.UNSAFE_componentWillMount(a1) -- Line: 569
                end

                function u5.render(a1) -- Line: 570
                    return nil
                end

                local u13 = u7.Component:extend("Bar")

                function u13.UNSAFE_componentWillMount(a1) -- Line: 576
                end

                function u13.render(a1) -- Line: 577
                    return nil
                end

                local v1 = u7.Component:extend("AsyncRoot")

                function v1.render(a1) -- Line: 583; upvalues: u7 (upval), u5 (val), u13 (val)
                    return (function() -- Line: 584; upvalues: a1 (val), u7 (upval), u5 (upval), u13 (upval)
                        if a1.props.foo then
                            return u7.createElement(u5)
                        end

                        return u7.createElement(u13)
                    end)()
                end

                local v2 = u8.createRoot()

                v2.render(
                    u7.createElement(
                        v1,
                        {foo = true}
                    )
                )

                expect(function() -- Line: 597; upvalues: u9 (upval)
                    return u9.unstable_flushAll()
                end).toErrorDev(
                    "Using UNSAFE_componentWillMount in strict mode is not recommended",
                    {withoutStack = true}
                )

                v2.render(
                    u7.createElement(
                        v1,
                        {foo = false}
                    )
                )

                expect(function() -- Line: 605; upvalues: u9 (upval)
                    return u9.unstable_flushAll()
                end).toErrorDev(
                    "Using UNSAFE_componentWillMount in strict mode is not recommended",
                    {withoutStack = true}
                )

                v2.render(
                    u7.createElement(
                        v1,
                        {foo = true}
                    )
                )

                u9.unstable_flushAll()

                v2.render(
                    u7.createElement(
                        v1,
                        {foo = false}
                    )
                )

                u9.unstable_flushAll()
            end
        )

        it(
            "should also warn inside of \"strict\" mode trees",
            function() -- Line: 618; upvalues: u7 (upval), u8 (upval), expect (upval)
                local StrictMode = u7.StrictMode
                local u7_2 = u7.Component:extend("Foo")

                function u7_2.UNSAFE_componentWillReceiveProps(a1) -- Line: 622
                end

                function u7_2.render(a1) -- Line: 623
                    return nil
                end

                local u15 = u7.Component:extend("Bar")

                function u15.UNSAFE_componentWillReceiveProps(a1) -- Line: 628
                end

                function u15.render(a1) -- Line: 629
                    return nil
                end

                local function Wrapper(a1) -- Line: 633; upvalues: u7 (upval), u15 (val), u7_2 (val)
                    return u7.createElement("div", nil, u7.createElement(u15), u7.createElement(u7_2))
                end

                local u24 = u7.Component:extend("SyncRoot")

                function u24.UNSAFE_componentWillMount(a1) -- Line: 643
                end

                function u24.UNSAFE_componentWillUpdate(a1) -- Line: 644
                end

                function u24.UNSAFE_componentWillReceiveProps(a1) -- Line: 645
                end

                function u24.render(a1) -- Line: 646; upvalues: u7 (upval), StrictMode (val), Wrapper (val)
                    return u7.createElement(StrictMode, nil, u7.createElement(Wrapper))
                end

                local u31 = u8.createLegacyRoot()

                expect(function() -- Line: 653; upvalues: u31 (val), u7 (upval), u24 (val)
                    return u31.render(u7.createElement(u24))
                end).toErrorDev(
                    "Using UNSAFE_componentWillReceiveProps in strict mode is not recommended",
                    {withoutStack = true}
                )

                u31.render(u7.createElement(u24))
            end
        )
    end
)

describe(
    "symbol checks",
    function()
        -- Line: 664
        -- upvalues: beforeEach (val), jest (val), u7 (ref), u8 (ref), Parent (val), u9 (ref), it (val), expect (val)
        beforeEach(function() -- Line: 665; upvalues: jest (upval), u7 (upval), u8 (upval), Parent (upval), u9 (upval)
            jest.resetModules()

            u7 = require(script.Parent.Parent)
            u8 = require(Parent.Dev.ReactNoopRenderer)
            u9 = require(Parent.Dev.Scheduler)
        end)

        it(
            "should switch from StrictMode to a Fragment and reset state",
            function() -- Line: 674; upvalues: u7 (upval), u8 (upval), expect (upval)
                local Fragment = u7.Fragment
                local StrictMode = u7.StrictMode
                local u9 = u7.Component:extend("ChildComponent")

                function u9.init(a1) -- Line: 679
                    a1.state = {count = 0}
                end

                function u9.getDerivedStateFromProps(a1, a2) -- Line: 685
                    return {count = a2.count + 1}
                end

                function u9.render(a1) -- Line: 690
                    return string.format("count:%s", a1.state.count)
                end

                local function ParentComponent(a1)
                    -- Line: 694
                    -- upvalues: u7 (upval), Fragment (val), u9 (val), StrictMode (val)
                    local useFragment = a1.useFragment
                    return (function()
                        -- Line: 697
                        -- upvalues: useFragment (val), u7 (upval), Fragment (upval), u9 (upval), StrictMode (upval)
                        if useFragment then
                            return u7.createElement(Fragment, nil, u7.createElement(u9))
                        end

                        return u7.createElement(StrictMode, nil, u7.createElement(u9))
                    end)()
                end

                u8.act(function() -- Line: 715; upvalues: u8 (upval), u7 (upval), ParentComponent (val)
                    u8.render(
                        u7.createElement(
                            ParentComponent,
                            {useFragment = false}
                        )
                    )
                end)

                expect(u8.getChildren()[1].text).toEqual("count:1")

                u8.act(function() -- Line: 723; upvalues: u8 (upval), u7 (upval), ParentComponent (val)
                    u8.render(
                        u7.createElement(
                            ParentComponent,
                            {useFragment = true}
                        )
                    )
                end)

                expect(u8.getChildren()[1].text).toEqual("count:1")
            end
        )

        it(
            "should switch from a Fragment to StrictMode and reset state",
            function() -- Line: 728; upvalues: u7 (upval), u8 (upval), expect (upval)
                local Fragment = u7.Fragment
                local StrictMode = u7.StrictMode
                local u9 = u7.Component:extend("ChildComponent")

                function u9.init(a1) -- Line: 733
                    a1.state = {count = 0}
                end

                function u9.getDerivedStateFromProps(a1, a2) -- Line: 738
                    return {count = a2.count + 1}
                end

                function u9.render(a1) -- Line: 743
                    return string.format("count:%s", a1.state.count)
                end

                local function ParentComponent(a1)
                    -- Line: 747
                    -- upvalues: u7 (upval), Fragment (val), u9 (val), StrictMode (val)
                    local useFragment = a1.useFragment
                    return (function()
                        -- Line: 750
                        -- upvalues: useFragment (val), u7 (upval), Fragment (upval), u9 (upval), StrictMode (upval)
                        if useFragment then
                            return u7.createElement(Fragment, nil, u7.createElement(u9))
                        end

                        return u7.createElement(StrictMode, nil, u7.createElement(u9))
                    end)()
                end

                u8.act(function() -- Line: 768; upvalues: u8 (upval), u7 (upval), ParentComponent (val)
                    u8.render(
                        u7.createElement(
                            ParentComponent,
                            {useFragment = false}
                        )
                    )
                end)

                expect(u8.getChildren()[1].text).toEqual("count:1")

                u8.act(function() -- Line: 776; upvalues: u8 (upval), u7 (upval), ParentComponent (val)
                    u8.render(
                        u7.createElement(
                            ParentComponent,
                            {useFragment = true}
                        )
                    )
                end)

                expect(u8.getChildren()[1].text).toEqual("count:1")
            end
        )

        it(
            "should update with StrictMode without losing state",
            function() -- Line: 781; upvalues: u7 (upval), u8 (upval), expect (upval)
                local StrictMode = u7.StrictMode
                local u7_2 = u7.Component:extend("ChildComponent")

                function u7_2.init(a1) -- Line: 786
                    a1.state = {count = 0}
                end

                function u7_2.getDerivedStateFromProps(a1, a2) -- Line: 791
                    return {count = a2.count + 1}
                end

                function u7_2.render(a1) -- Line: 796
                    return string.format("count:%s", a1.state.count)
                end

                local function ParentComponent() -- Line: 800; upvalues: u7 (upval), StrictMode (val), u7_2 (val)
                    return u7.createElement(StrictMode, nil, u7.createElement(u7_2))
                end

                u8.act(function() -- Line: 809; upvalues: u8 (upval), u7 (upval), ParentComponent (val)
                    u8.render(u7.createElement(ParentComponent))
                end)

                expect(u8.getChildren()[1].text).toEqual("count:1")

                u8.act(function() -- Line: 815; upvalues: u8 (upval), u7 (upval), ParentComponent (val)
                    u8.render(u7.createElement(ParentComponent))
                end)

                expect(u8.getChildren()[1].text).toEqual("count:2")
            end
        )
    end
)

describe(
    "string refs",
    function()
        -- Line: 822
        -- upvalues: beforeEach (val), jest (val), u7 (ref), u8 (ref), Parent (val), u9 (ref), xit (val)
        beforeEach(function() -- Line: 823; upvalues: jest (upval), u7 (upval), u8 (upval), Parent (upval), u9 (upval)
            jest.resetModules()

            u7 = require(script.Parent.Parent)
            u8 = require(Parent.Dev.ReactNoopRenderer)
            u9 = require(Parent.Dev.Scheduler)
        end)

        xit(
            "should warn within a strict tree",
            function() -- Line: 833
            end
        )

        xit(
            "should warn within a strict tree 2",
            function() -- Line: 870
            end
        )
    end
)

describe(
    "context legacy",
    function()
        -- Line: 915
        -- upvalues: beforeEach (val), jest (val), u7 (ref), u8 (ref), Parent (val), u9 (ref), xit (val)
        beforeEach(function() -- Line: 916; upvalues: jest (upval), u7 (upval), u8 (upval), Parent (upval), u9 (upval)
            jest.resetModules()

            u7 = require(script.Parent.Parent)
            u8 = require(Parent.Dev.ReactNoopRenderer)
            u9 = require(Parent.Dev.Scheduler)
        end)

        xit(
            "should warn if the legacy context API have been used in strict mode",
            function() -- Line: 927
            end
        )
    end
)