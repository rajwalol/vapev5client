-- Script path: game:GetService("ReplicatedStorage").Packages._Index["roblox_react-reconciler@17.3.13"]["react-reconciler"].__tests__["ReactIncrementalScheduling.spec"]
-- Decompile time: 41.60 ms

local Parent = script.Parent.Parent.Parent
local u4 = nil
local u5 = nil
local u6 = nil
local JestGlobals = require(Parent.Dev.JestGlobals)
local expect = JestGlobals.expect
local jest = JestGlobals.jest
local describe = JestGlobals.describe
local beforeEach = JestGlobals.beforeEach
local it = JestGlobals.it

describe(
    "ReactIncrementalScheduling",
    function()
        -- Line: 23
        -- upvalues: beforeEach (val), jest (val), u4 (ref), Parent (val), u5 (ref), u6 (ref), it (val), expect (val)
        beforeEach(function() -- Line: 24; upvalues: jest (upval), u4 (upval), Parent (upval), u5 (upval), u6 (upval)
            jest.resetModules()

            u4 = require(Parent.React)
            u5 = require(Parent.Dev.ReactNoopRenderer)
            u6 = require(Parent.Scheduler)
        end)

        local function span(a1) -- Line: 32
            return {type = "span", hidden = false, children = {}, prop = a1}
        end

        it(
            "schedules and flushes deferred work",
            function() -- Line: 41; upvalues: u5 (upval), u4 (upval), expect (upval), u6 (upval)
                u5.render(
                    u4.createElement(
                        "span",
                        {prop = "1"}
                    )
                )

                expect(u5.getChildren()).toEqual({})
                expect(u6).toFlushWithoutYielding()

                expect(u5).toMatchRenderedOutput(
                    u4.createElement(
                        "span",
                        {prop = "1"}
                    )
                )
            end
        )

        it(
            "searches for work on other roots once the current root completes",
            function() -- Line: 52; upvalues: u5 (upval), u4 (upval), expect (upval), u6 (upval)
                u5.renderToRootWithID(
                    u4.createElement(
                        "span",
                        {prop = "a:1"}
                    ),
                    "a"
                )

                u5.renderToRootWithID(
                    u4.createElement(
                        "span",
                        {prop = "b:1"}
                    ),
                    "b"
                )

                u5.renderToRootWithID(
                    u4.createElement(
                        "span",
                        {prop = "c:1"}
                    ),
                    "c"
                )

                expect(u6).toFlushWithoutYielding()
                ;(expect((u5.getChildren("a")))).toEqual({{type = "span", prop = "a:1", hidden = false, children = {}}})
                ;(expect((u5.getChildren("b")))).toEqual({{type = "span", prop = "b:1", hidden = false, children = {}}})
                ;(expect((u5.getChildren("c")))).toEqual({{type = "span", prop = "c:1", hidden = false, children = {}}})
            end
        )

        it(
            "schedules top-level updates in order of priority",
            function() -- Line: 82; upvalues: u5 (upval), u4 (upval), expect (upval), u6 (upval)
                u5.render(
                    u4.createElement(
                        "span",
                        {prop = 1}
                    )
                )

                expect(u6).toFlushWithoutYielding()

                expect(u5).toMatchRenderedOutput(
                    u4.createElement(
                        "span",
                        {prop = 1}
                    )
                )

                u5.batchedUpdates(function() -- Line: 90; upvalues: u5 (upval), u4 (upval)
                    u5.render(
                        u4.createElement(
                            "span",
                            {prop = 5}
                        )
                    )

                    u5.flushSync(function() -- Line: 92; upvalues: u5 (upval), u4 (upval)
                        u5.render(
                            u4.createElement(
                                "span",
                                {prop = 2}
                            )
                        )

                        u5.render(
                            u4.createElement(
                                "span",
                                {prop = 3}
                            )
                        )

                        u5.render(
                            u4.createElement(
                                "span",
                                {prop = 4}
                            )
                        )
                    end)
                end)

                expect(u5).toMatchRenderedOutput(
                    u4.createElement(
                        "span",
                        {prop = 4}
                    )
                )

                expect(u6).toFlushWithoutYielding()

                expect(u5).toMatchRenderedOutput(
                    u4.createElement(
                        "span",
                        {prop = 4}
                    )
                )
            end
        )

        it(
            "schedules top-level updates with same priority in order of insertion",
            function() -- Line: 113; upvalues: u5 (upval), u4 (upval), expect (upval), u6 (upval)
                u5.render(
                    u4.createElement(
                        "span",
                        {prop = 1}
                    )
                )

                expect(u6).toFlushWithoutYielding()

                expect(u5).toMatchRenderedOutput(
                    u4.createElement(
                        "span",
                        {prop = 1}
                    )
                )

                u5.render(
                    u4.createElement(
                        "span",
                        {prop = 2}
                    )
                )

                u5.render(
                    u4.createElement(
                        "span",
                        {prop = 3}
                    )
                )

                u5.render(
                    u4.createElement(
                        "span",
                        {prop = 4}
                    )
                )

                u5.render(
                    u4.createElement(
                        "span",
                        {prop = 5}
                    )
                )

                expect(u6).toFlushWithoutYielding()

                expect(u5).toMatchRenderedOutput(
                    u4.createElement(
                        "span",
                        {prop = 5}
                    )
                )
            end
        )

        it(
            "works on deferred roots in the order they were scheduled",
            function() -- Line: 132; upvalues: u4 (upval), u6 (upval), u5 (upval), expect (upval)
                local useEffect = u4.useEffect

                local function Text(a1) -- Line: 135; upvalues: useEffect (val), u6 (upval)
                    local text = a1.text
                    local v1 = {text}

                    useEffect(
                        function() -- Line: 138; upvalues: u6 (upval), text (val)
                            u6.unstable_yieldValue(text)
                        end,
                        v1
                    )

                    return text
                end

                u5.act(function() -- Line: 145; upvalues: u5 (upval), u4 (upval), Text (val)
                    u5.renderToRootWithID(
                        u4.createElement(
                            Text,
                            {text = "a:1"}
                        ),
                        "a"
                    )

                    u5.renderToRootWithID(
                        u4.createElement(
                            Text,
                            {text = "b:1"}
                        ),
                        "b"
                    )

                    u5.renderToRootWithID(
                        u4.createElement(
                            Text,
                            {text = "c:1"}
                        ),
                        "c"
                    )
                end)

                ;(expect(u6)).toHaveYielded({"a:1", "b:1", "c:1"})
                expect(u5.getChildren("a")[1].text).toEqual("a:1")
                expect(u5.getChildren("b")[1].text).toEqual("b:1")
                expect(u5.getChildren("c")[1].text).toEqual("c:1")
                expect(#u5.getChildren("a")).toEqual(1)
                expect(#u5.getChildren("b")).toEqual(1)
                expect(#u5.getChildren("c")).toEqual(1)

                u5.act(function()
                    -- Line: 182
                    -- upvalues: u5 (upval), u4 (upval), Text (val), expect (upval), u6 (upval)
                    u5.renderToRootWithID(
                        u4.createElement(
                            Text,
                            {text = "c:2"}
                        ),
                        "c"
                    )

                    u5.renderToRootWithID(
                        u4.createElement(
                            Text,
                            {text = "b:2"}
                        ),
                        "b"
                    )

                    ;(expect(u6)).toFlushAndYieldThrough({"c:2"})
                    expect(u5.getChildren("a")[1].text).toEqual("a:1")
                    expect(u5.getChildren("b")[1].text).toEqual("b:1")
                    expect(u5.getChildren("c")[1].text).toEqual("c:2")
                    expect(#u5.getChildren("a")).toEqual(1)
                    expect(#u5.getChildren("b")).toEqual(1)
                    expect(#u5.getChildren("c")).toEqual(1)

                    u5.renderToRootWithID(
                        u4.createElement(
                            Text,
                            {text = "a:2"}
                        ),
                        "a"
                    )

                    ;(expect(u6)).toFlushAndYieldThrough({"b:2"})
                    expect(u5.getChildren("a")[1].text).toEqual("a:1")
                    expect(u5.getChildren("b")[1].text).toEqual("b:2")
                    expect(u5.getChildren("c")[1].text).toEqual("c:2")
                    expect(#u5.getChildren("a")).toEqual(1)
                    expect(#u5.getChildren("b")).toEqual(1)
                    expect(#u5.getChildren("c")).toEqual(1)
                    ;(expect(u6)).toFlushAndYieldThrough({"a:2"})
                    expect(u5.getChildren("a")[1].text).toEqual("a:2")
                    expect(u5.getChildren("b")[1].text).toEqual("b:2")
                    expect(u5.getChildren("c")[1].text).toEqual("c:2")
                    expect(#u5.getChildren("a")).toEqual(1)
                    expect(#u5.getChildren("b")).toEqual(1)
                    expect(#u5.getChildren("c")).toEqual(1)
                end)
            end
        )

        it(
            "schedules sync updates when inside componentDidMount/Update",
            function() -- Line: 234; upvalues: u4 (upval), u6 (upval), u5 (upval), expect (upval)
                local u0 = nil
                local v1 = u4.Component:extend("Foo")

                function v1.init(a1) -- Line: 238
                    a1.state = {tick = 0}
                end

                function v1.componentDidMount(a1) -- Line: 242; upvalues: u6 (upval)
                    u6.unstable_yieldValue("componentDidMount (before setState): " .. a1.state.tick)
                    a1:setState({tick = 1})
                    u6.unstable_yieldValue("componentDidMount (after setState): " .. a1.state.tick)
                end

                function v1.componentDidUpdate(a1) -- Line: 256; upvalues: u6 (upval)
                    u6.unstable_yieldValue("componentDidUpdate: " .. a1.state.tick)

                    if a1.state.tick == 2 then
                        u6.unstable_yieldValue("componentDidUpdate (before setState): " .. a1.state.tick)
                        a1:setState({tick = 3})
                        u6.unstable_yieldValue("componentDidUpdate (after setState): " .. a1.state.tick)
                    end
                end

                function v1.render(a1) -- Line: 273; upvalues: u6 (upval), u0 (ref), u4 (upval)
                    u6.unstable_yieldValue("render: " .. a1.state.tick)

                    u0 = a1

                    return u4.createElement(
                        "span",
                        {prop = a1.state.tick}
                    )
                end

                u5.render(u4.createElement(v1))
                ;(expect(u6)).toFlushAndYieldThrough({"render: 0"})

                ;(expect((u5.flushNextYield()))).toEqual({
                    "componentDidMount (before setState): 0",
                    "componentDidMount (after setState): 0",
                    "render: 1",
                    "componentDidUpdate: 1",
                })

                u0:setState({tick = 2})
                ;(expect(u6)).toFlushAndYieldThrough({"render: 2"})

                ;(expect((u5.flushNextYield()))).toEqual({
                    "componentDidUpdate: 2",
                    "componentDidUpdate (before setState): 2",
                    "componentDidUpdate (after setState): 2",
                    "render: 3",
                    "componentDidUpdate: 3",
                })
            end
        )

        it(
            "can opt-in to async scheduling inside componentDidMount/Update",
            function() -- Line: 310; upvalues: u4 (upval), u5 (upval), u6 (upval), expect (upval)
                local u0 = nil
                local u6_2 = u4.Component:extend("Foo")

                function u6_2.init(a1) -- Line: 314
                    a1.state = {tick = 0}
                end

                function u6_2.componentDidMount(a1) -- Line: 317; upvalues: u5 (upval), u6 (upval)
                    u5.deferredUpdates(function() -- Line: 319; upvalues: u6 (upval), a1 (val)
                        u6.unstable_yieldValue("componentDidMount (before setState): " .. a1.state.tick)
                        a1:setState({tick = 1})
                        u6.unstable_yieldValue("componentDidMount (after setState): " .. a1.state.tick)
                    end)
                end

                function u6_2.componentDidUpdate(a1) -- Line: 334; upvalues: u5 (upval), u6 (upval)
                    u5.deferredUpdates(function() -- Line: 337; upvalues: u6 (upval), a1 (val)
                        u6.unstable_yieldValue("componentDidUpdate: " .. a1.state.tick)

                        if a1.state.tick == 2 then
                            u6.unstable_yieldValue("componentDidUpdate (before setState): " .. a1.state.tick)
                            a1:setState({tick = 3})
                            u6.unstable_yieldValue("componentDidUpdate (after setState): " .. a1.state.tick)
                        end
                    end)
                end

                function u6_2.render(a1) -- Line: 356; upvalues: u6 (upval), u0 (ref), u4 (upval)
                    u6.unstable_yieldValue("render: " .. a1.state.tick)

                    u0 = a1

                    return u4.createElement(
                        "span",
                        {prop = a1.state.tick}
                    )
                end

                u5.flushSync(function() -- Line: 363; upvalues: u5 (upval), u4 (upval), u6_2 (val)
                    u5.render(u4.createElement(u6_2))
                end)

                ;(expect(u6)).toHaveYielded({
                    "render: 0",
                    "componentDidMount (before setState): 0",
                    "componentDidMount (after setState): 0",
                })

                expect(u5).toMatchRenderedOutput(
                    u4.createElement(
                        "span",
                        {prop = 0}
                    )
                )

                ;(expect(u6)).toFlushAndYield({"render: 1", "componentDidUpdate: 1"})

                expect(u5).toMatchRenderedOutput(
                    u4.createElement(
                        "span",
                        {prop = 1}
                    )
                )

                u0:setState({tick = 2})

                ;(expect(u6)).toFlushAndYieldThrough({
                    "render: 2",
                    "componentDidUpdate: 2",
                    "componentDidUpdate (before setState): 2",
                    "componentDidUpdate (after setState): 2",
                })

                expect(u5).toMatchRenderedOutput(
                    u4.createElement(
                        "span",
                        {prop = 2}
                    )
                )

                ;(expect(u6)).toFlushAndYield({"render: 3", "componentDidUpdate: 3"})

                expect(u5).toMatchRenderedOutput(
                    u4.createElement(
                        "span",
                        {prop = 3}
                    )
                )
            end
        )

        it(
            "performs Task work even after time runs out",
            function() -- Line: 411; upvalues: u4 (upval), u6 (upval), u5 (upval), expect (upval)
                local v1 = u4.Component:extend("Foo")

                function v1.init(a1) -- Line: 413
                    a1.state = {step = 1}
                end

                function v1.componentDidMount(a1) -- Line: 417
                    a1:setState(
                        {step = 2},
                        function() -- Line: 421; upvalues: a1 (val)
                            a1:setState(
                                {step = 3},
                                function() -- Line: 424; upvalues: a1 (upval)
                                    a1:setState(
                                        {step = 4},
                                        function() -- Line: 427; upvalues: a1 (upval)
                                            a1:setState({step = 5})
                                        end
                                    )
                                end
                            )
                        end
                    )
                end

                function v1.render(a1) -- Line: 436; upvalues: u6 (upval), u4 (upval)
                    u6.unstable_yieldValue("Foo")
                    return u4.createElement(
                        "span",
                        {prop = a1.state.step}
                    )
                end

                u5.render(u4.createElement(v1))
                ;(expect(u6)).toFlushAndYieldThrough({"Foo"})
                expect(u5).toMatchRenderedOutput(nil)
                u5.flushNextYield()

                expect(u5).toMatchRenderedOutput(
                    u4.createElement(
                        "span",
                        {prop = 5}
                    )
                )
            end
        )

        it(
            "can opt-out of batching using unbatchedUpdates",
            function() -- Line: 459; upvalues: u5 (upval), u4 (upval), expect (upval)
                u5.flushSync(function() -- Line: 460; upvalues: u5 (upval), u4 (upval), expect (upval)
                    u5.render(
                        u4.createElement(
                            "span",
                            {prop = 0}
                        )
                    )

                    expect(u5.getChildren()).toEqual({})

                    u5.unbatchedUpdates(function() -- Line: 467; upvalues: u5 (upval), u4 (upval), expect (upval)
                        u5.render(
                            u4.createElement(
                                "span",
                                {prop = 1}
                            )
                        )

                        expect(u5).toMatchRenderedOutput(
                            u4.createElement(
                                "span",
                                {prop = 1}
                            )
                        )

                        u5.render(
                            u4.createElement(
                                "span",
                                {prop = 2}
                            )
                        )

                        expect(u5).toMatchRenderedOutput(
                            u4.createElement(
                                "span",
                                {prop = 2}
                            )
                        )
                    end)

                    u5.render(
                        u4.createElement(
                            "span",
                            {prop = 3}
                        )
                    )

                    expect(u5).toMatchRenderedOutput(
                        u4.createElement(
                            "span",
                            {prop = 2}
                        )
                    )
                end)

                expect(u5).toMatchRenderedOutput(
                    u4.createElement(
                        "span",
                        {prop = 3}
                    )
                )
            end
        )

        it(
            "nested updates are always deferred, even inside unbatchedUpdates",
            function() -- Line: 493; upvalues: u4 (upval), u6 (upval), u5 (upval), expect (upval)
                local u0 = nil
                local v1 = u4.Component:extend("Foo")

                function v1.init(a1) -- Line: 496
                    a1.state = {step = 0}
                end

                function v1.componentDidUpdate(a1)
                    -- Line: 501
                    -- upvalues: u6 (upval), u5 (upval), expect (upval), u4 (upval)
                    u6.unstable_yieldValue("componentDidUpdate: " .. a1.state.step)

                    if a1.state.step == 1 then
                        u5.unbatchedUpdates(function() -- Line: 506; upvalues: a1 (val)
                            a1:setState({step = 2})
                        end)

                        ;(expect(u6)).toHaveYielded({"render: 1", "componentDidUpdate: 1"})

                        expect(u5).toMatchRenderedOutput(
                            u4.createElement(
                                "span",
                                {prop = 1}
                            )
                        )
                    end
                end

                function v1.render(a1) -- Line: 525; upvalues: u6 (upval), u0 (ref), u4 (upval)
                    u6.unstable_yieldValue("render: " .. a1.state.step)

                    u0 = a1

                    return u4.createElement(
                        "span",
                        {prop = a1.state.step}
                    )
                end

                u5.render(u4.createElement(v1))
                ;(expect(u6)).toFlushAndYield({"render: 0"})

                expect(u5).toMatchRenderedOutput(
                    u4.createElement(
                        "span",
                        {prop = 0}
                    )
                )

                u5.flushSync(function() -- Line: 542; upvalues: u0 (ref)
                    u0:setState({step = 1})
                end)

                ;(expect(u6)).toHaveYielded({"render: 2", "componentDidUpdate: 2"})

                expect(u5).toMatchRenderedOutput(
                    u4.createElement(
                        "span",
                        {prop = 2}
                    )
                )
            end
        )
    end
)