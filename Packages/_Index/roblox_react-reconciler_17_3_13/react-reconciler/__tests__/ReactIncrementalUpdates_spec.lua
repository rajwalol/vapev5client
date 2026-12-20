-- Script path: game:GetService("ReplicatedStorage").Packages._Index["roblox_react-reconciler@17.3.13"]["react-reconciler"].__tests__["ReactIncrementalUpdates.spec"]
-- Decompile time: 92.23 ms

local Parent = script.Parent.Parent.Parent
local Object = require(Parent.LuauPolyfill).Object
local ReactFeatureFlags = require(Parent.Shared).ReactFeatureFlags
local u13 = nil
local u14 = nil
local u15 = nil
local JestGlobals = require(Parent.Dev.JestGlobals)
local expect = JestGlobals.expect
local describe = JestGlobals.describe
local beforeEach = JestGlobals.beforeEach
local it = JestGlobals.it
local xit = JestGlobals.xit
local jest = JestGlobals.jest

describe(
    "ReactIncrementalUpdates",
    function()
        -- Line: 27
        -- upvalues: ReactFeatureFlags (val), beforeEach (val), jest (val), u13 (ref), Parent (val), u14 (ref)
        -- upvalues: u15 (ref), it (val), expect (val), Object (val), xit (val)
        local function gate(a1) -- Line: 28; upvalues: ReactFeatureFlags (upval)
            return a1(ReactFeatureFlags)
        end

        beforeEach(function()
            -- Line: 31
            -- upvalues: jest (upval), u13 (upval), Parent (upval), u14 (upval), u15 (upval)
            jest.resetModules()

            u13 = require(Parent.React)
            u14 = require(Parent.Dev.ReactNoopRenderer)
            u15 = require(Parent.Scheduler)
        end)

        local function span(a1) -- Line: 39
            return {type = "span", hidden = false, children = {}, prop = a1}
        end

        it(
            "applies updates in order of priority",
            function() -- Line: 48; upvalues: u13 (upval), u15 (upval), u14 (upval), expect (upval)
                local u0 = nil
                local v1 = u13.Component:extend("Foo")

                function v1.init(a1) -- Line: 51
                    a1.state = {}
                end

                function v1.componentDidMount(a1) -- Line: 54; upvalues: u15 (upval), u14 (upval)
                    u15.unstable_yieldValue("commit")

                    u14.deferredUpdates(function() -- Line: 57; upvalues: a1 (val)
                        a1:setState({b = "b"})
                        a1:setState({c = "c"})
                    end)

                    a1:setState({a = "a"})
                end

                function v1.render(a1) -- Line: 66; upvalues: u0 (ref), u13 (upval)
                    u0 = a1.state
                    return u13.createElement("div")
                end

                u14.render(u13.createElement(v1))
                ;(expect(u15)).toFlushAndYieldThrough({"commit"})
                expect(u0).toEqual({a = "a"})
                expect(u15).toFlushWithoutYielding()
                expect(u0).toEqual({a = "a", b = "b", c = "c"})
            end
        )

        it(
            "applies updates with equal priority in insertion order",
            function() -- Line: 83; upvalues: u13 (upval), u14 (upval), expect (upval), u15 (upval)
                local u0 = nil
                local v1 = u13.Component:extend("Foo")

                function v1.init(a1) -- Line: 86
                    a1.state = {}
                end

                function v1.componentDidMount(a1) -- Line: 89
                    a1:setState({a = "a"})
                    a1:setState({b = "b"})
                    a1:setState({c = "c"})
                end

                function v1.render(a1) -- Line: 96; upvalues: u0 (ref), u13 (upval)
                    u0 = a1.state
                    return u13.createElement("div")
                end

                u14.render(u13.createElement(v1))
                expect(u15).toFlushWithoutYielding()
                expect(u0).toEqual({a = "a", b = "b", c = "c"})
            end
        )

        it(
            "only drops updates with equal or lesser priority when replaceState is called",
            function() -- Line: 110; upvalues: u13 (upval), u15 (upval), u14 (upval), expect (upval)
                local u0 = nil
                local v1 = u13.Component:extend("Foo")

                function v1.init(a1) -- Line: 113
                    a1.state = {}
                end

                function v1.componentDidMount(a1) -- Line: 117; upvalues: u15 (upval)
                    u15.unstable_yieldValue("componentDidMount")
                end

                function v1.componentDidUpdate(a1) -- Line: 121; upvalues: u15 (upval)
                    u15.unstable_yieldValue("componentDidUpdate")
                end

                function v1.render(a1) -- Line: 125; upvalues: u15 (upval), u0 (ref), u13 (upval)
                    u15.unstable_yieldValue("render")

                    u0 = a1

                    return u13.createElement("div")
                end

                u14.render(u13.createElement(v1))
                ;(expect(u15)).toFlushAndYield({"render", "componentDidMount"})

                u14.flushSync(function() -- Line: 136; upvalues: u14 (upval), u0 (ref)
                    u14.deferredUpdates(function() -- Line: 137; upvalues: u0 (upval)
                        u0:setState({x = "x"})
                        u0:setState({y = "y"})
                    end)

                    u0:setState({a = "a"})
                    u0:setState({b = "b"})

                    u14.deferredUpdates(function() -- Line: 151; upvalues: u0 (upval)
                        u0.__updater.enqueueReplaceState(
                            u0,
                            {c = "c"}
                        )

                        u0:setState({d = "d"})
                    end)
                end)

                expect(u0.state).toEqual({a = "a", b = "b"})
                ;(expect(u15)).toHaveYielded({"render", "componentDidUpdate"})
                ;(expect(u15)).toFlushAndYield({"render", "componentDidUpdate"})
                expect(u0.state).toEqual({c = "c", d = "d"})
            end
        )

        it(
            "can abort an update, schedule additional updates, and resume",
            function() -- Line: 183; upvalues: u13 (upval), Object (upval), u14 (upval), expect (upval), u15 (upval)
                local u0 = nil
                local v1 = u13.Component:extend("Foo")

                function v1.init(a1) -- Line: 186
                    a1.state = {}
                end

                function v1.render(a1) -- Line: 190; upvalues: u0 (ref), Object (upval), u13 (upval)
                    u0 = a1
                    local v1 = Object.keys(a1.state)

                    table.sort(v1)

                    return u13.createElement(
                        "span",
                        {prop = table.concat(v1, "")}
                    )
                end

                u14.render(u13.createElement(v1))
                expect(u15).toFlushWithoutYielding()

                local function createUpdate(a1) -- Line: 202; upvalues: u15 (upval)
                    return function() -- Line: 203; upvalues: u15 (upval), a1 (val)
                        u15.unstable_yieldValue(a1)
                        return {[a1] = a1}
                    end
                end

                local u22 = "a"

                u0:setState(function() -- Line: 203; upvalues: u15 (upval), u22 (val)
                    u15.unstable_yieldValue(u22)
                    return {[u22] = u22}
                end)

                local u27 = "b"
                u0:setState(function() -- Line: 203; upvalues: u15 (upval), u27 (val)
                    u15.unstable_yieldValue(u27)
                    return {[u27] = u27}
                end)

                local u32 = "c"
                u0:setState(function() -- Line: 203; upvalues: u15 (upval), u32 (val)
                    u15.unstable_yieldValue(u32)
                    return {[u32] = u32}
                end)

                ;(expect(u15)).toFlushAndYieldThrough({"a", "b", "c"})
                ;(expect((u14.getChildren()))).toEqual({{type = "span", prop = "", hidden = false, children = {}}})

                local u56 = "d"
                u0:setState(function() -- Line: 203; upvalues: u15 (upval), u56 (val)
                    u15.unstable_yieldValue(u56)
                    return {[u56] = u56}
                end)

                u14.flushSync(function() -- Line: 222; upvalues: u0 (ref), u15 (upval)
                    local v1 = u0
                    local u1 = "e"

                    v1:setState(function() -- Line: 203; upvalues: u15 (upval), u1 (val)
                        u15.unstable_yieldValue(u1)
                        return {[u1] = u1}
                    end)

                    v1 = u0
                    local u7 = "f"

                    v1:setState(function() -- Line: 203; upvalues: u15 (upval), u7 (val)
                        u15.unstable_yieldValue(u7)
                        return {[u7] = u7}
                    end)
                end)

                local u65 = "g"
                u0:setState(function() -- Line: 203; upvalues: u15 (upval), u65 (val)
                    u15.unstable_yieldValue(u65)
                    return {[u65] = u65}
                end)

                ;(expect(u15)).toHaveYielded({"e", "f"})
                ;(expect((u14.getChildren()))).toEqual({{type = "span", prop = "ef", hidden = false, children = {}}})
                ;(expect(u15)).toFlushAndYield({"a", "b", "c", "d", "e", "f", "g"})
                ;(expect((u14.getChildren()))).toEqual({{type = "span", prop = "abcdefg", hidden = false, children = {}}})
            end
        )

        it(
            "can abort an update, schedule a replaceState, and resume",
            function() -- Line: 251; upvalues: u13 (upval), Object (upval), u14 (upval), expect (upval), u15 (upval)
                local u0 = nil
                local v1 = u13.Component:extend("Foo")

                function v1.init(a1) -- Line: 255
                    a1.state = {}
                end

                function v1.render(a1) -- Line: 259; upvalues: u0 (ref), Object (upval), u13 (upval)
                    u0 = a1
                    local v1 = Object.keys(a1.state)

                    table.sort(v1)

                    return u13.createElement(
                        "span",
                        {prop = table.concat(v1, "")}
                    )
                end

                u14.render(u13.createElement(v1))
                expect(u15).toFlushWithoutYielding()

                local function createUpdate(a1) -- Line: 271; upvalues: u15 (upval)
                    return function() -- Line: 272; upvalues: u15 (upval), a1 (val)
                        u15.unstable_yieldValue(a1)
                        return {[a1] = a1}
                    end
                end

                local u22 = "a"

                u0:setState(function() -- Line: 272; upvalues: u15 (upval), u22 (val)
                    u15.unstable_yieldValue(u22)
                    return {[u22] = u22}
                end)

                local u27 = "b"
                u0:setState(function() -- Line: 272; upvalues: u15 (upval), u27 (val)
                    u15.unstable_yieldValue(u27)
                    return {[u27] = u27}
                end)

                local u32 = "c"
                u0:setState(function() -- Line: 272; upvalues: u15 (upval), u32 (val)
                    u15.unstable_yieldValue(u32)
                    return {[u32] = u32}
                end)

                ;(expect(u15)).toFlushAndYieldThrough({"a", "b", "c"})
                ;(expect((u14.getChildren()))).toEqual({{type = "span", prop = "", hidden = false, children = {}}})

                local u56 = "d"
                u0:setState(function() -- Line: 272; upvalues: u15 (upval), u56 (val)
                    u15.unstable_yieldValue(u56)
                    return {[u56] = u56}
                end)

                u14.flushSync(function() -- Line: 295; upvalues: u0 (ref), u15 (upval)
                    local v1 = u0
                    local u1 = "e"

                    v1:setState(function() -- Line: 272; upvalues: u15 (upval), u1 (val)
                        u15.unstable_yieldValue(u1)
                        return {[u1] = u1}
                    end)

                    local enqueueReplaceState = u0.__updater.enqueueReplaceState
                    local v2 = u0
                    local u10 = "f"

                    enqueueReplaceState(
                        v2,
                        function() -- Line: 272; upvalues: u15 (upval), u10 (val)
                            u15.unstable_yieldValue(u10)
                            return {[u10] = u10}
                        end
                    )
                end)

                local u65 = "g"
                u0:setState(function() -- Line: 272; upvalues: u15 (upval), u65 (val)
                    u15.unstable_yieldValue(u65)
                    return {[u65] = u65}
                end)

                ;(expect(u15)).toHaveYielded({"e", "f"})
                ;(expect((u14.getChildren()))).toEqual({{type = "span", prop = "f", hidden = false, children = {}}})
                ;(expect(u15)).toFlushAndYield({"a", "b", "c", "d", "e", "f", "g"})
                ;(expect((u14.getChildren()))).toEqual({{type = "span", prop = "fg", hidden = false, children = {}}})
            end
        )

        it(
            "can abort an update, schedule a replaceState, and resume many times",
            function() -- Line: 326; upvalues: u13 (upval), Object (upval), u14 (upval), expect (upval), u15 (upval)
                local u0 = nil
                local v1 = u13.Component:extend("Foo")

                function v1.init(a1) -- Line: 330
                    a1.state = {}
                end

                function v1.render(a1) -- Line: 334; upvalues: u0 (ref), Object (upval), u13 (upval)
                    u0 = a1
                    local v1 = Object.keys(a1.state)

                    table.sort(v1)

                    return u13.createElement(
                        "span",
                        {prop = table.concat(v1, "")}
                    )
                end

                u14.render(u13.createElement(v1))
                expect(u15).toFlushWithoutYielding()

                local function createUpdate(a1) -- Line: 346; upvalues: u15 (upval)
                    return function() -- Line: 347; upvalues: u15 (upval), a1 (val)
                        u15.unstable_yieldValue(a1)
                        return {[a1] = a1}
                    end
                end

                for i = 1, 500 do
                    local u27 = "a"
                    u0:setState(function() -- Line: 347; upvalues: u15 (upval), u27 (val)
                        u15.unstable_yieldValue(u27)
                        return {[u27] = u27}
                    end)

                    local u33 = "b"
                    u0:setState(function() -- Line: 347; upvalues: u15 (upval), u33 (val)
                        u15.unstable_yieldValue(u33)
                        return {[u33] = u33}
                    end)

                    local u38 = "c"
                    u0:setState(function() -- Line: 347; upvalues: u15 (upval), u38 (val)
                        u15.unstable_yieldValue(u38)
                        return {[u38] = u38}
                    end)
                end

                ;(expect((u14.getChildren()))).toEqual({{type = "span", prop = "", hidden = false, children = {}}})

                local u58 = "d"
                u0:setState(function() -- Line: 347; upvalues: u15 (upval), u58 (val)
                    u15.unstable_yieldValue(u58)
                    return {[u58] = u58}
                end)

                u14.flushSync(function() -- Line: 365; upvalues: u0 (ref), u15 (upval)
                    local v1 = u0
                    local u1 = "e"

                    v1:setState(function() -- Line: 347; upvalues: u15 (upval), u1 (val)
                        u15.unstable_yieldValue(u1)
                        return {[u1] = u1}
                    end)

                    local enqueueReplaceState = u0.__updater.enqueueReplaceState
                    local v2 = u0
                    local u10 = "f"

                    enqueueReplaceState(
                        v2,
                        function() -- Line: 347; upvalues: u15 (upval), u10 (val)
                            u15.unstable_yieldValue(u10)
                            return {[u10] = u10}
                        end
                    )
                end)

                local u68 = "g"
                u0:setState(function() -- Line: 347; upvalues: u15 (upval), u68 (val)
                    u15.unstable_yieldValue(u68)
                    return {[u68] = u68}
                end)

                ;(expect(u15)).toHaveYielded({"e", "f"})
                ;(expect((u14.getChildren()))).toEqual({{type = "span", prop = "f", hidden = false, children = {}}})

                u14.flushSync(function() -- Line: 380; upvalues: u0 (ref), u15 (upval)
                    local v1 = u0
                    local u1 = "g"

                    v1:setState(function() -- Line: 347; upvalues: u15 (upval), u1 (val)
                        u15.unstable_yieldValue(u1)
                        return {[u1] = u1}
                    end)
                end)

                ;(expect((u14.getChildren()))).toEqual({{type = "span", prop = "fg", hidden = false, children = {}}})
            end
        )

        it(
            "passes accumulation of previous updates to replaceState updater function",
            function() -- Line: 390; upvalues: u13 (upval), u14 (upval), expect (upval), u15 (upval)
                local u0 = nil
                local v1 = u13.Component:extend("Foo")

                function v1.init(a1) -- Line: 393
                    a1.state = {}
                end

                function v1.render(a1) -- Line: 397; upvalues: u0 (ref), u13 (upval)
                    u0 = a1
                    return u13.createElement("span")
                end

                u14.render(u13.createElement(v1))
                expect(u15).toFlushWithoutYielding()
                u0:setState({a = "a"})
                u0:setState({b = "b"})

                u0.__updater.enqueueReplaceState(
                    u0,
                    function(a1) -- Line: 408
                        return {previousState = a1}
                    end
                )

                expect(u15).toFlushWithoutYielding()
                expect(u0.state.previousState).toEqual({a = "a", b = "b"})
            end
        )

        it(
            "does not call callbacks that are scheduled by another callback until a later commit",
            function() -- Line: 420; upvalues: u13 (upval), u15 (upval), u14 (upval), expect (upval)
                local v1 = u13.Component:extend("Foo")

                function v1.init(a1) -- Line: 422
                    a1.state = {}
                end

                function v1.componentDidMount(a1) -- Line: 426; upvalues: u15 (upval)
                    u15.unstable_yieldValue("did mount")

                    a1:setState(
                        {a = "a"},
                        function() -- Line: 431; upvalues: u15 (upval), a1 (val)
                            u15.unstable_yieldValue("callback a")

                            a1:setState(
                                {b = "b"},
                                function() -- Line: 435; upvalues: u15 (upval)
                                    u15.unstable_yieldValue("callback b")
                                end
                            )
                        end
                    )
                end

                function v1.render(a1) -- Line: 441; upvalues: u15 (upval), u13 (upval)
                    u15.unstable_yieldValue("render")
                    return u13.createElement("div")
                end

                u14.render(u13.createElement(v1))
                ;(expect(u15)).toFlushAndYield({"render", "did mount", "render", "callback a", "render", "callback b"})
            end
        )

        it(
            "gives setState during reconciliation the same priority as whatever level is currently reconciling",
            function() -- Line: 459; upvalues: u13 (upval), u15 (upval), u14 (upval), expect (upval)
                local u0 = nil
                local u6 = u13.Component:extend("Foo")

                function u6.init(a1) -- Line: 463
                    a1.state = {}
                end

                function u6.UNSAFE_componentWillReceiveProps(a1) -- Line: 467; upvalues: u15 (upval)
                    u15.unstable_yieldValue("componentWillReceiveProps")
                    a1:setState({b = "b"})
                end

                function u6.render(a1) -- Line: 474; upvalues: u15 (upval), u0 (ref), u13 (upval)
                    u15.unstable_yieldValue("render")

                    u0 = a1

                    return u13.createElement("div")
                end

                u14.render(u13.createElement(u6))

                expect(function() -- Line: 481; upvalues: expect (upval), u15 (upval)
                    return (expect(u15)).toFlushAndYield({"render"})
                end).toErrorDev(
                    "Using UNSAFE_componentWillReceiveProps in strict mode is not recommended",
                    {withoutStack = true}
                )

                u14.flushSync(function() -- Line: 489; upvalues: u0 (ref), u14 (upval), u13 (upval), u6 (val)
                    u0:setState({a = "a"})
                    u14.render(u13.createElement(u6))

                    return "test"
                end)

                expect(u0.state).toEqual({a = "a", b = "b"})
                ;(expect(u15)).toHaveYielded({"componentWillReceiveProps", "render"})
            end
        )

        it(
            "updates triggered from inside a class setState updater",
            function() -- Line: 506; upvalues: u13 (upval), u15 (upval), u14 (upval), expect (upval), gate (val)
                local u0 = nil
                local v1 = u13.Component:extend("Foo")

                function v1.init(a1) -- Line: 509
                    a1.state = {}
                end

                function v1.render(a1) -- Line: 513; upvalues: u15 (upval), u0 (ref), u13 (upval)
                    u15.unstable_yieldValue("render")

                    u0 = a1

                    return u13.createElement("div")
                end

                u14.render(u13.createElement(v1))
                ;(expect(u15)).toFlushAndYield({"render"})

                u0:setState(function() -- Line: 524; upvalues: u15 (upval), u0 (ref)
                    u15.unstable_yieldValue("setState updater")
                    u0:setState({b = "b"})

                    return {a = "a"}
                end)

                expect(function() -- Line: 533; upvalues: expect (upval), u15 (upval), gate (upval)
                    return expect(u15).toFlushAndYield(
                        gate(function(a1) -- Line: 536
                            if a1.deferRenderPhaseUpdateToNextBatch then
                                return {"setState updater", "render", "render"}
                            end

                            return {"setState updater", "render"}
                        end)
                    )
                end).toErrorDev("An update (setState, replaceState, or forceUpdate) was scheduled from inside an update function. Update functions should be pure, with zero side-effects. Consider using componentDidUpdate or a callback.")

                expect(u0.state).toEqual({a = "a", b = "b"})

                u0:setState(function() -- Line: 564; upvalues: u0 (ref)
                    u0:setState({a = "a"})
                    return {b = "b"}
                end)

                expect(u15).toFlushAndYield(
                    gate(function(a1) -- Line: 572
                        if a1.deferRenderPhaseUpdateToNextBatch then
                            return {"render", "render"}
                        end

                        return {"render"}
                    end)
                )
            end
        )

        it(
            "getDerivedStateFromProps should update base state of updateQueue (based on product bug)",
            function() -- Line: 591; upvalues: u13 (upval), u14 (upval), expect (upval)
                local u0 = nil
                local u1 = nil
                local u7 = u13.Component:extend("Bar")

                function u7.render(a1) -- Line: 597; upvalues: u1 (ref)
                    u1 = a1
                    return nil
                end

                local u14_2 = u13.Component:extend("Foo")

                function u14_2.init(a1) -- Line: 603
                    a1.state = {value = "initial state"}
                end

                function u14_2.getDerivedStateFromProps(a1) -- Line: 606
                    return {value = "derived state"}
                end

                function u14_2.render(a1) -- Line: 609; upvalues: u0 (ref), u13 (upval), u7 (val)
                    u0 = a1
                    return u13.createElement(
                        u13.Fragment,
                        nil,
                        u13.createElement(
                            "span",
                            {prop = a1.state.value}
                        ),
                        u13.createElement(u7)
                    )
                end

                u14.flushSync(function() -- Line: 620; upvalues: u14 (upval), u13 (upval), u14_2 (val)
                    u14.render(u13.createElement(u14_2))
                end)

                ;(expect((u14.getChildren()))).toEqual({{type = "span", prop = "derived state", hidden = false, children = {}}})

                u14.flushSync(function() -- Line: 629; upvalues: u14 (upval), u13 (upval), u14_2 (val), u0 (ref)
                    u14.render(u13.createElement(u14_2))

                    u0:setState(
                        {value = "update state"},
                        function() -- Line: 633
                        end
                    )
                end)

                ;(expect((u14.getChildren()))).toEqual({{type = "span", prop = "derived state", hidden = false, children = {}}})

                u14.flushSync(function() -- Line: 638; upvalues: u1 (ref)
                    u1:setState({})
                end)

                ;(expect((u14.getChildren()))).toEqual({{type = "span", prop = "derived state", hidden = false, children = {}}})
            end
        )

        it(
            "regression: does not expire soon due to layout effects in the last batch",
            function() -- Line: 648; upvalues: u13 (upval), u15 (upval), u14 (upval), expect (upval)
                local useState = u13.useState
                local useLayoutEffect = u13.useLayoutEffect
                local u4 = nil

                local function App()
                    -- Line: 653
                    -- upvalues: useState (val), u4 (ref), u15 (upval), useLayoutEffect (val)
                    local u2, v1 = useState(0)
                    u4 = v1

                    u15.unstable_yieldValue("Render: " .. u2)

                    useLayoutEffect(
                        function() -- Line: 658; upvalues: u4 (upval), u15 (upval), u2 (val)
                            u4(function(a1) -- Line: 659
                                return a1 + 1
                            end)

                            u15.unstable_yieldValue("Commit: " .. u2)
                        end,
                        {}
                    )

                    return nil
                end

                u14.act(function()
                    -- Line: 667
                    -- upvalues: u14 (upval), u13 (upval), App (val), expect (upval), u15 (upval), u4 (ref)
                    u14.render(u13.createElement(App))
                    expect(u15).toFlushExpired({})
                    ;(expect(u15)).toFlushAndYield({"Render: 0", "Commit: 0", "Render: 1"})
                    u15.unstable_advanceTime(10000)
                    u4(2)
                    expect(u15).toFlushExpired({})
                end)
            end
        )

        it(
            "regression: does not expire soon due to previous flushSync",
            function() -- Line: 681; upvalues: u15 (upval), u14 (upval), u13 (upval), expect (upval)
                local function Text(a1) -- Line: 682; upvalues: u15 (upval)
                    local text = a1.text
                    u15.unstable_yieldValue(text)

                    return text
                end

                u14.flushSync(function() -- Line: 688; upvalues: u14 (upval), u13 (upval), Text (val)
                    u14.render(
                        u13.createElement(
                            Text,
                            {text = "A"}
                        )
                    )
                end)

                ;(expect(u15)).toHaveYielded({"A"})
                u15.unstable_advanceTime(10000)

                u14.render(
                    u13.createElement(
                        Text,
                        {text = "B"}
                    )
                )

                expect(u15).toFlushExpired({})
            end
        )

        it(
            "regression: does not expire soon due to previous expired work",
            function() -- Line: 702; upvalues: u15 (upval), u14 (upval), u13 (upval), expect (upval)
                local function Text(a1) -- Line: 703; upvalues: u15 (upval)
                    local text = a1.text
                    u15.unstable_yieldValue(text)

                    return text
                end

                u14.render(
                    u13.createElement(
                        Text,
                        {text = "A"}
                    )
                )

                u15.unstable_advanceTime(10000)
                ;(expect(u15)).toFlushExpired({"A"})
                u15.unstable_advanceTime(10000)

                u14.render(
                    u13.createElement(
                        Text,
                        {text = "B"}
                    )
                )

                expect(u15).toFlushExpired({})
            end
        )

        it(
            "when rebasing, does not exclude updates that were already committed, regardless of priority",
            function() -- Line: 727; upvalues: u13 (upval), u15 (upval), u14 (upval), expect (upval)
                local useState = u13.useState
                local useLayoutEffect = u13.useLayoutEffect
                local u4 = nil

                local function App()
                    -- Line: 732
                    -- upvalues: useState (val), u4 (ref), useLayoutEffect (val), u15 (upval), u14 (upval)
                    local u2, u3 = useState("")

                    function u4(a1) -- Line: 734; upvalues: u3 (val)
                        return u3(function(a1_2) -- Line: 735; upvalues: a1 (val)
                            return a1_2 .. a1
                        end)
                    end

                    local v1 = {u2}

                    useLayoutEffect(
                        function() -- Line: 740; upvalues: u15 (upval), u2 (val), u14 (upval), u4 (upval), u3 (val)
                            u15.unstable_yieldValue("Committed: " .. u2)

                            if u2 == "B" then
                                u14.unstable_runWithPriority(
                                    10,
                                    function() -- Line: 748; upvalues: u15 (upval), u4 (upval)
                                        return u15.unstable_runWithPriority(
                                            u15.unstable_UserBlockingPriority,
                                            function() -- Line: 751; upvalues: u4 (upval)
                                                u4("C")
                                            end
                                        )
                                    end
                                )

                                u3(function(a1) -- Line: 757
                                    return a1 .. "D"
                                end)
                            end
                        end,
                        v1
                    )

                    return u2
                end

                local u8 = u14.createRoot()

                u14.act(function() -- Line: 769; upvalues: u8 (val), u13 (upval), App (val)
                    u8.render(u13.createElement(App))
                end)

                ;(expect(u15)).toHaveYielded({"Committed: "})
                expect(u8).toMatchRenderedOutput("")

                u14.act(function() -- Line: 778; upvalues: u4 (ref), u14 (upval), u15 (upval)
                    u4("A")

                    u14.unstable_runWithPriority(
                        10,
                        function() -- Line: 782; upvalues: u15 (upval), u4 (upval)
                            return u15.unstable_runWithPriority(
                                u15.unstable_UserBlockingPriority,
                                function() -- Line: 785; upvalues: u4 (upval)
                                    u4("B")
                                end
                            )
                        end
                    )
                end)

                ;(expect(u15)).toHaveYielded({"Committed: B", "Committed: BD", "Committed: BCD", "Committed: ABCD"})
                expect(u8).toMatchRenderedOutput("ABCD")
            end
        )

        xit(
            "when rebasing, does not exclude updates that were already committed, regardless of priority (classes)",
            function() -- Line: 813; upvalues: u13 (upval), u15 (upval), u14 (upval), expect (upval)
                local u0 = nil
                local v1 = u13.Component:extend("App")

                function v1.init(a1) -- Line: 816
                    a1.state = {log = ""}
                end

                function v1:pushToLog(a2) -- Line: 819
                    self:setState(function(a1) -- Line: 820; upvalues: a2 (val)
                        return {log = a1.state.log .. a2}
                    end)
                end

                function v1.componentDidUpdate(a1) -- Line: 825; upvalues: u15 (upval), u14 (upval)
                    u15.unstable_yieldValue("Committed: " .. a1.state.log)

                    if a1.state.log == "B" then
                        u14.unstable_runWithPriority(
                            10,
                            function() -- Line: 832; upvalues: u15 (upval), a1 (val)
                                u15.unstable_runWithPriority(
                                    u15.unstable_UserBlockingPriority,
                                    function() -- Line: 835; upvalues: a1 (upval)
                                        a1:pushToLog("C")
                                    end
                                )
                            end
                        )

                        a1:pushToLog("D")
                    end
                end

                function v1.render(a1) -- Line: 845; upvalues: u0 (ref)
                    u0 = a1
                    return a1.state.log
                end

                local u13_2 = u14.createRoot()
                local u17 = u13.createElement(v1)

                u14.act(function() -- Line: 853; upvalues: u13_2 (val), u17 (val)
                    u13_2.render(u17)
                end)

                expect(u15).toHaveYielded({})
                expect(u13_2).toMatchRenderedOutput("")

                u14.act(function() -- Line: 860; upvalues: u0 (ref), u14 (upval), u15 (upval)
                    u0:pushToLog("A")

                    u14.unstable_runWithPriority(
                        10,
                        function() -- Line: 863; upvalues: u15 (upval), u0 (upval)
                            u15.unstable_runWithPriority(
                                u15.unstable_UserBlockingPriority,
                                function() -- Line: 866; upvalues: u0 (upval)
                                    u0:pushToLog("B")
                                end
                            )
                        end
                    )
                end)

                ;(expect(u15)).toHaveYielded({"Committed: B", "Committed: BD", "Committed: BCD", "Committed: ABCD"})
                expect(u13_2).toMatchRenderedOutput("ABCD")
            end
        )

        it(
            "base state of update queue is initialized to its fiber's memoized state",
            function() -- Line: 892; upvalues: u13 (upval), u14 (upval), expect (upval)
                local u0 = nil
                local u6 = u13.Component:extend("App")

                function u6.init(a1) -- Line: 895
                    a1.state = {prevProp = "A", count = 0}
                end

                function u6.getDerivedStateFromProps(a1, a2) -- Line: 902
                    if a1.prop ~= a2.prevProp then
                        return {prevProp = a1.prop, count = a2.count + 100}
                    end

                    return nil
                end

                function u6.render(a1) -- Line: 916; upvalues: u0 (ref)
                    u0 = a1
                    return a1.state.count
                end

                local u12 = u14.createRoot()

                u14.act(function() -- Line: 922; upvalues: u12 (val), u13 (upval), u6 (val)
                    u12.render(
                        u13.createElement(
                            u6,
                            {prop = "A"}
                        )
                    )
                end)

                expect(u12).toMatchRenderedOutput("0")

                u14.act(function() -- Line: 928; upvalues: u12 (val), u13 (upval), u6 (val)
                    u12.render(
                        u13.createElement(
                            u6,
                            {prop = "B"}
                        )
                    )
                end)

                expect(u12).toMatchRenderedOutput("100")

                u14.act(function() -- Line: 935; upvalues: u12 (val), u13 (upval), u6 (val), u0 (ref)
                    u12.render(
                        u13.createElement(
                            u6,
                            {prop = "A"}
                        )
                    )

                    u0:setState(function(a1) -- Line: 937
                        return {count = a1.count + 1}
                    end)
                end)

                expect(u12).toMatchRenderedOutput("201")
            end
        )
    end
)