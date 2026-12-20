-- Script path: game:GetService("ReplicatedStorage").Packages._Index["roblox_react@17.3.13"].react.__tests__["ReactUpdates.spec"]
-- Decompile time: 171.87 ms

local Parent = script.Parent.Parent.Parent
local LuauPolyfill = require(Parent.LuauPolyfill)
local Array = LuauPolyfill.Array
local Boolean = LuauPolyfill.Boolean
local Error = LuauPolyfill.Error
local u10 = nil
local u11 = nil
local u12 = nil
local v1 = require(Parent.Dev.JestGlobals)
local jest = v1.jest
local describe = v1.describe
local beforeEach = v1.beforeEach
local it = v1.it
local expect = v1.expect

describe(
    "ReactUpdates",
    function()
        -- Line: 34
        -- upvalues: beforeEach (val), jest (val), Parent (val), u10 (ref), u11 (ref), u12 (ref), it (val), expect (val)
        -- upvalues: Array (val), Boolean (val), Error (val)
        beforeEach(function()
            -- Line: 35
            -- upvalues: jest (upval), Parent (upval), u10 (upval), u11 (upval), u12 (upval)
            jest.resetModules()

            require(Parent.Shared).ReactFeatureFlags.debugRenderPhaseSideEffectsForStrictMode = true
            u10 = require(script.Parent.Parent)
            u11 = require(Parent.Dev.ReactTestRenderer)
            u12 = require(Parent.Dev.Scheduler)
        end)

        it(
            "should batch state when updating state twice",
            function() -- Line: 51; upvalues: u10 (upval), u11 (upval), expect (upval)
                local u0 = nil
                local u1 = 0
                local v1 = u10.Component:extend("Component")

                function v1.init(a1) -- Line: 55
                    a1.state = {x = 0}
                end

                function v1.componentDidUpdate(a1) -- Line: 58; upvalues: u1 (ref)
                    u1 = u1 + 1
                end

                function v1.render(a1) -- Line: 65; upvalues: u0 (ref), u10 (upval)
                    u0 = a1
                    return u10.createElement("div", nil, a1.state.x)
                end

                u11.create(u10.createElement(v1))
                expect(u0.state.x).toBe(0)

                u11.unstable_batchedUpdates(function() -- Line: 72; upvalues: u0 (ref), expect (upval), u1 (ref)
                    u0:setState({x = 1})
                    u0:setState({x = 2})
                    expect(u0.state.x).toBe(0)
                    expect(u1).toBe(0)
                end)

                expect(u0.state.x).toBe(2)
                expect(u1).toBe(1)
            end
        )

        it(
            "should batch state when updating two different state keys",
            function() -- Line: 82; upvalues: u10 (upval), u11 (upval), expect (upval)
                local u0 = nil
                local u1 = 0
                local v1 = u10.Component:extend("Component")

                function v1.init(a1) -- Line: 86
                    a1.state = {x = 0, y = 0}
                end

                function v1.componentDidUpdate(a1) -- Line: 89; upvalues: u1 (ref)
                    u1 = u1 + 1
                end

                function v1.render(a1) -- Line: 96; upvalues: u0 (ref), u10 (upval)
                    u0 = a1
                    return u10.createElement("div", nil, string.format("(%s, %s)", a1.state.x, a1.state.y))
                end

                u11.create(u10.createElement(v1))
                expect(u0.state.x).toBe(0)
                expect(u0.state.y).toBe(0)

                u11.unstable_batchedUpdates(function() -- Line: 107; upvalues: u0 (ref), expect (upval), u1 (ref)
                    u0:setState({x = 1})
                    u0:setState({y = 2})
                    expect(u0.state.x).toBe(0)
                    expect(u0.state.y).toBe(0)
                    expect(u1).toBe(0)
                end)

                expect(u0.state.x).toBe(1)
                expect(u0.state.y).toBe(2)
                expect(u1).toBe(1)
            end
        )

        it(
            "should batch state and props together",
            function() -- Line: 119; upvalues: u10 (upval), u11 (upval), expect (upval)
                local u0 = nil
                local u1 = 0
                local u7 = u10.Component:extend("Component")

                function u7.init(a1) -- Line: 123; upvalues: u0 (ref)
                    u0 = a1
                    a1.state = {y = 0}
                end

                function u7.componentDidUpdate(a1) -- Line: 127; upvalues: u1 (ref)
                    u1 = u1 + 1
                end

                function u7.render(a1) -- Line: 134; upvalues: u10 (upval)
                    return u10.createElement("div", nil, string.format("(%s, %s)", tostring(a1.props.x), (tostring(a1.state.y))))
                end

                local u18 = u11.create(
                    u10.createElement(
                        u7,
                        {x = 0}
                    )
                )

                expect(u0.props.x).toBe(0)
                expect(u0.state.y).toBe(0)

                u11.unstable_batchedUpdates(function()
                    -- Line: 144
                    -- upvalues: u18 (val), u10 (upval), u7 (val), u0 (ref), expect (upval), u1 (ref)
                    u18.update(
                        u10.createElement(
                            u7,
                            {x = 1}
                        )
                    )

                    u0:setState({y = 2})
                    expect(u0.props.x).toBe(0)
                    expect(u0.state.y).toBe(0)
                    expect(u1).toBe(0)
                end)

                expect(u0.props.x).toBe(1)
                expect(u0.state.y).toBe(2)
                expect(u1).toBe(1)
            end
        )

        it(
            "should batch parent/child state updates together",
            function() -- Line: 156; upvalues: u10 (upval), u11 (upval), expect (upval)
                local u0 = nil
                local u6 = u10.Component:extend("Child")
                local u7 = 0
                local v1 = u10.Component:extend("Parent")

                function v1.init(a1) -- Line: 161; upvalues: u0 (ref)
                    u0 = a1
                    a1.state = {x = 0}
                end

                function v1.componentDidUpdate(a1) -- Line: 165; upvalues: u7 (ref)
                    u7 = u7 + 1
                end

                local u18 = u10.createRef()

                function v1.render(a1) -- Line: 173; upvalues: u10 (upval), u6 (val), u18 (val)
                    return u10.createElement(
                        "div",
                        nil,
                        u10.createElement(
                            u6,
                            {ref = u18, x = a1.state.x}
                        )
                    )
                end

                local u20 = 0

                function u6.init(a1) -- Line: 181
                    a1.state = {y = 0}
                end

                function u6.componentDidUpdate(a1) -- Line: 184; upvalues: u20 (ref)
                    u20 = u20 + 1
                end

                function u6.render(a1) -- Line: 191; upvalues: u10 (upval)
                    return u10.createElement("div", nil, (tostring(a1.props.x)) .. tostring(a1.state.y))
                end

                u11.create(u10.createElement(v1))

                local current = u18.current
                expect(u0.state.x).toBe(0)
                expect(current.state.y).toBe(0)

                u11.unstable_batchedUpdates(function()
                    -- Line: 202
                    -- upvalues: u0 (ref), current (val), expect (upval), u7 (ref), u20 (ref)
                    u0:setState({x = 1})
                    current:setState({y = 2})
                    expect(u0.state.x).toBe(0)
                    expect(current.state.y).toBe(0)
                    expect(u7).toBe(0)
                    expect(u20).toBe(0)
                end)

                expect(u0.state.x).toBe(1)
                expect(current.state.y).toBe(2)
                expect(u7).toBe(1)
                expect(u20).toBe(1)
            end
        )

        it(
            "should batch child/parent state updates together",
            function() -- Line: 215; upvalues: u10 (upval), u11 (upval), expect (upval)
                local u5 = u10.Component:extend("Child")
                local u6 = nil
                local u7 = 0
                local v1 = u10.Component:extend("Parent")

                function v1.init(a1) -- Line: 220; upvalues: u6 (ref)
                    u6 = a1
                    a1.state = {x = 0}
                end

                function v1.componentDidUpdate(a1) -- Line: 224; upvalues: u7 (ref)
                    u7 = u7 + 1
                end

                local u18 = u10.createRef()

                function v1.render(a1) -- Line: 232; upvalues: u10 (upval), u5 (val), u18 (val)
                    return u10.createElement(
                        "div",
                        nil,
                        u10.createElement(
                            u5,
                            {ref = u18, x = a1.state.x}
                        )
                    )
                end

                local u20 = 0

                function u5.init(a1) -- Line: 240
                    a1.state = {y = 0}
                end

                function u5.componentDidUpdate(a1) -- Line: 243; upvalues: u20 (ref)
                    u20 = u20 + 1
                end

                function u5.render(a1) -- Line: 250; upvalues: u10 (upval)
                    return u10.createElement("div", nil, (tostring(a1.props.x)) .. tostring(a1.state.y))
                end

                u11.create(u10.createElement(v1))

                local current = u18.current
                expect(u6.state.x).toBe(0)
                expect(current.state.y).toBe(0)

                u11.unstable_batchedUpdates(function()
                    -- Line: 261
                    -- upvalues: current (val), u6 (ref), expect (upval), u7 (ref), u20 (ref)
                    current:setState({y = 2})
                    u6:setState({x = 1})
                    expect(u6.state.x).toBe(0)
                    expect(current.state.y).toBe(0)
                    expect(u7).toBe(0)
                    expect(u20).toBe(0)
                end)

                expect(u6.state.x).toBe(1)
                expect(current.state.y).toBe(2)
                expect(u7).toBe(1)
                expect(u20).toBe(1)
            end
        )

        it(
            "should support chained state updates",
            function() -- Line: 277; upvalues: u10 (upval), u11 (upval), expect (upval)
                local u0 = nil
                local u1 = 0
                local v1 = u10.Component:extend("Component")

                function v1.init(a1) -- Line: 281; upvalues: u0 (ref)
                    u0 = a1
                    a1.state = {x = 0}
                end

                function v1.componentDidUpdate(a1) -- Line: 285; upvalues: u1 (ref)
                    u1 = u1 + 1
                end

                function v1.render(a1) -- Line: 292; upvalues: u10 (upval)
                    return u10.createElement("div", nil, a1.state.x)
                end

                u11.create(u10.createElement(v1))
                expect(u0.state.x).toBe(0)

                local u25 = false
                u11.unstable_batchedUpdates(function()
                    -- Line: 298
                    -- upvalues: u0 (ref), expect (upval), u25 (ref), u1 (ref)
                    u0:setState(
                        {x = 1},
                        function() -- Line: 299; upvalues: u0 (upval), expect (upval), u25 (upval), u1 (upval)
                            u0:setState(
                                {x = 2},
                                function(a1)
                                    -- Line: 300
                                    -- upvalues: expect (upval), u0 (upval), u25 (upval), u1 (upval)
                                    expect(a1).toBe(u0)

                                    u25 = true
                                    expect(u0.state.x).toBe(2)
                                    expect(u1).toBe(2)
                                end
                            )

                            expect(u0.state.x).toBe(1)
                            expect(u1).toBe(1)
                        end
                    )

                    expect(u0.state.x).toBe(0)
                    expect(u1).toBe(0)
                end)

                expect(u25).toBeTruthy()
                expect(u0.state.x).toBe(2)
                expect(u1).toBe(2)
            end
        )

        it(
            "should batch forceUpdate together",
            function() -- Line: 316; upvalues: u10 (upval), u11 (upval), expect (upval)
                local u0 = nil
                local u1 = 0
                local u2 = 0
                local v1 = u10.Component:extend("Component")

                function v1.init(a1) -- Line: 321; upvalues: u0 (ref)
                    u0 = a1
                    a1.state = {x = 0}
                end

                function v1.shouldComponentUpdate(a1) -- Line: 325; upvalues: u1 (ref)
                    u1 = u1 + 1
                    return false
                end

                function v1.componentDidUpdate(a1) -- Line: 333; upvalues: u2 (ref)
                    u2 = u2 + 1
                end

                function v1.render(a1) -- Line: 340; upvalues: u10 (upval)
                    return u10.createElement("div", nil, a1.state.x)
                end

                u11.create(u10.createElement(v1))
                expect(u0.state.x).toBe(0)

                local u27 = 0
                u11.unstable_batchedUpdates(function()
                    -- Line: 346
                    -- upvalues: u0 (ref), u27 (ref), expect (upval), u2 (ref)
                    u0:setState(
                        {x = 1},
                        function() -- Line: 347; upvalues: u27 (upval)
                            u27 = u27 + 1
                        end
                    )

                    u0:forceUpdate(function() -- Line: 354; upvalues: u27 (upval)
                        u27 = u27 + 1
                    end)

                    expect(u0.state.x).toBe(0)
                    expect(u2).toBe(0)
                end)

                expect(u27).toBe(2)
                expect(u1).toBe(0)
                expect(u0.state.x).toBe(1)
                expect(u2).toBe(1)
            end
        )

        it(
            "should update children even if parent blocks updates",
            function() -- Line: 372; upvalues: u10 (upval), expect (upval), u11 (upval)
                local u0 = nil
                local u6 = u10.Component:extend("Child")
                local u7 = 0
                local u8 = 0
                local v1 = u10.Component:extend("Parent")

                function v1.init(a1) -- Line: 378; upvalues: u0 (ref)
                    u0 = a1
                end

                function v1.shouldComponentUpdate(a1) -- Line: 381
                    return false
                end

                local u19 = u10.createRef()

                function v1.render(a1) -- Line: 385; upvalues: u7 (ref), u10 (upval), u6 (val), u19 (val)
                    u7 = u7 + 1
                    return u10.createElement(
                        u6,
                        {ref = u19}
                    )
                end

                function u6.render(a1) -- Line: 393; upvalues: u8 (ref), u10 (upval)
                    u8 = u8 + 1
                    return u10.createElement("div")
                end

                expect(u7).toBe(0)
                expect(u8).toBe(0)

                local v2 = u10.createElement(v1)
                u11.create(v2)
                expect(u7).toBe(1)
                expect(u8).toBe(1)

                u11.unstable_batchedUpdates(function() -- Line: 407; upvalues: u0 (ref)
                    u0:setState({x = 1})
                end)

                expect(u7).toBe(1)
                expect(u8).toBe(1)

                u11.unstable_batchedUpdates(function() -- Line: 412; upvalues: u19 (val)
                    u19.current:setState({x = 1})
                end)

                expect(u7).toBe(1)
                expect(u8).toBe(2)
            end
        )

        it(
            "should not reconcile children passed via props",
            function() -- Line: 418; upvalues: u10 (upval), u11 (upval), expect (upval)
                local u5 = u10.Component:extend("Bottom")
                local u11_2 = u10.Component:extend("Middle")
                local u12 = 0
                local u13 = 0
                local v1 = u10.Component:extend("Top")

                function v1.render(a1) -- Line: 424; upvalues: u10 (upval), u11_2 (val), u5 (val)
                    return u10.createElement(u11_2, nil, u10.createElement(u5))
                end

                function u11_2.componentDidMount(a1) -- Line: 427
                    a1:forceUpdate()
                end

                function u11_2.render(a1) -- Line: 430; upvalues: u12 (ref), u10 (upval)
                    u12 = u12 + 1
                    return u10.Children.only(a1.props.children)
                end

                function u5.render(a1) -- Line: 438; upvalues: u13 (ref)
                    u13 = u13 + 1
                    return nil
                end

                u11.create(u10.createElement(v1))
                expect(u12).toBe(2)
                expect(u13).toBe(1)
            end
        )

        it.skip(
            "should flow updates correctly",
            function() -- Line: 452
            end
        )

        it.skip(
            "should queue mount-ready handlers across different roots",
            function() -- Line: 559
            end
        )

        it(
            "should flush updates in the correct order",
            function() -- Line: 597; upvalues: u10 (upval), u11 (upval), expect (upval)
                local u0 = nil
                local u6 = u10.Component:extend("Inner")
                local u7 = {}
                local v1 = u10.Component:extend("Outer")

                function v1.init(a1) -- Line: 602; upvalues: u0 (ref)
                    u0 = a1
                    a1.state = {x = 0}
                end

                local u17 = u10.createRef()

                function v1.render(a1) -- Line: 607; upvalues: u7 (val), u10 (upval), u6 (val), u17 (val)
                    table.insert(u7, "Outer-render-" .. (tostring(a1.state.x)))
                    return u10.createElement(
                        "div",
                        nil,
                        u10.createElement(
                            u6,
                            {x = a1.state.x, ref = u17}
                        )
                    )
                end

                function v1.componentDidUpdate(a1) -- Line: 615; upvalues: u7 (val), u17 (val)
                    local x = a1.state.x
                    table.insert(u7, "Outer-didUpdate-" .. (tostring(x)))
                    table.insert(u7, "Inner-setState-" .. (tostring(x)))

                    u17.current:setState(
                        {x = x},
                        function() -- Line: 619; upvalues: u7 (upval), x (val)
                            table.insert(u7, "Inner-callback-" .. (tostring(x)))
                        end
                    )
                end

                function u6.init(a1) -- Line: 623
                    a1.state = {x = 0}
                end

                function u6.render(a1) -- Line: 626; upvalues: u7 (val), u10 (upval)
                    table.insert(u7, "Inner-render-" .. (tostring(a1.props.x)) .. "-" .. (tostring(a1.state.x)))
                    return u10.createElement("div")
                end

                function u6.componentDidUpdate(a1) -- Line: 633; upvalues: u7 (val)
                    table.insert(u7, "Inner-didUpdate-" .. (tostring(a1.props.x)) .. "-" .. (tostring(a1.state.x)))
                end

                u11.create(u10.createElement(v1))
                table.insert(u7, "Outer-setState-1")

                u0:setState(
                    {x = 1},
                    function() -- Line: 644; upvalues: u7 (val), u0 (ref)
                        table.insert(u7, "Outer-callback-1")
                        table.insert(u7, "Outer-setState-2")

                        u0:setState(
                            {x = 2},
                            function() -- Line: 647; upvalues: u7 (upval)
                                table.insert(u7, "Outer-callback-2")
                            end
                        )
                    end
                )

                ;(expect(u7)).toEqual({
                    "Outer-render-0",
                    "Inner-render-0-0",
                    "Outer-setState-1",
                    "Outer-render-1",
                    "Inner-render-1-0",
                    "Inner-didUpdate-1-0",
                    "Outer-didUpdate-1",
                    "Inner-setState-1",
                    "Outer-callback-1",
                    "Outer-setState-2",
                    "Outer-render-2",
                    "Inner-render-2-1",
                    "Inner-didUpdate-2-1",
                    "Inner-callback-1",
                    "Outer-didUpdate-2",
                    "Inner-setState-2",
                    "Outer-callback-2",
                    "Inner-render-2-2",
                    "Inner-didUpdate-2-2",
                    "Inner-callback-2",
                })
            end
        )

        it(
            "should flush updates in the correct order across roots",
            function() -- Line: 680; upvalues: u10 (upval), u11 (upval), expect (upval), Array (upval)
                local u0 = {}
                local u1 = {}
                local u7 = u10.Component:extend("MockComponent")

                function u7.render(a1) -- Line: 684; upvalues: u1 (val), u10 (upval)
                    table.insert(u1, a1.props.depth)
                    return u10.createElement("div")
                end

                function u7.componentDidMount(a1) -- Line: 688; upvalues: u0 (val), u11 (upval), u10 (upval), u7 (val)
                    table.insert(u0, a1)

                    if a1.props.depth < a1.props.count then
                        u11.create(
                            u10.createElement(
                                u7,
                                {
                                    depth = a1.props.depth + 1,
                                    count = a1.props.count,
                                }
                            )
                        )
                    end
                end

                u11.create(
                    u10.createElement(
                        u7,
                        {depth = 0, count = 2}
                    )
                )

                ;(expect(u1)).toEqual({0, 1, 2})

                u11.unstable_batchedUpdates(function() -- Line: 706; upvalues: Array (upval), u0 (val)
                    Array.forEach(
                        u0,
                        function(a1) -- Line: 708
                            a1:forceUpdate()
                        end
                    )
                end)

                ;(expect(u1)).toEqual({0, 1, 2, 0, 1, 2})
            end
        )

        it(
            "should queue nested updates",
            function() -- Line: 715; upvalues: u10 (upval), u11 (upval), expect (upval)
                local u0 = nil
                local u1 = nil
                local v1 = u10.Component:extend("Y")
                local u13 = u10.Component:extend("Z")
                local v2 = u10.Component:extend("X")

                function v2.init(a1) -- Line: 722; upvalues: u0 (ref)
                    u0 = a1
                    a1.state = {s = 0}
                end

                function v2.render(a1) -- Line: 726; upvalues: u10 (upval)
                    if a1.state.s == 0 then
                        return u10.createElement("div", nil, u10.createElement("span", nil, "0"))
                    end

                    return u10.createElement("div", nil, "1")
                end

                function v2:go() -- Line: 737
                    self:setState({s = 1})
                    self:setState({s = 0})
                    self:setState({s = 1})
                end

                function v1.render(a1) -- Line: 743; upvalues: u1 (ref), u10 (upval), u13 (val)
                    u1 = a1
                    return u10.createElement("div", nil, u10.createElement(u13))
                end

                function u13.render(a1) -- Line: 747; upvalues: u10 (upval)
                    return u10.createElement("div")
                end

                function u13.UNSAFE_componentWillUpdate(a1) -- Line: 750; upvalues: u0 (ref)
                    u0:go()
                end

                local v3 = u11.create(u10.createElement(v2))

                u11.create(u10.createElement(v1))
                expect(v3.toJSON().children[1].children[1]).toBe("0")
                u1:forceUpdate()
                expect(v3.toJSON().children[1]).toBe("1")
            end
        )

        it(
            "should queue updates from during mount",
            function() -- Line: 760; upvalues: u10 (upval), u11 (upval), expect (upval)
                local u0 = nil
                local u6 = u10.Component:extend("")

                function u6.init(a1) -- Line: 765
                    a1.state = {x = 0}
                end

                function u6.UNSAFE_componentWillMount(a1) -- Line: 768; upvalues: u0 (ref)
                    u0 = a1
                end

                function u6.render(a1) -- Line: 771; upvalues: u10 (upval)
                    return u10.createElement("div", nil, "A" .. tostring(a1.state.x))
                end

                local u15 = u10.Component:extend("")

                function u15.UNSAFE_componentWillMount(a1) -- Line: 775; upvalues: u0 (ref)
                    u0:setState({x = 1})
                end

                function u15.render(a1) -- Line: 778; upvalues: u10 (upval)
                    return u10.createElement("div")
                end

                local u18 = nil

                u11.unstable_batchedUpdates(function()
                    -- Line: 782
                    -- upvalues: u18 (ref), u11 (upval), u10 (upval), u6 (val), u15 (val)
                    u18 = u11.create(u10.createElement("div", nil, u10.createElement(u6), u10.createElement(u15)))
                end)

                expect(u0.state.x).toBe(1)
                expect(u18.toJSON().children[1].children[1]).toBe("A1")
            end
        )

        it.skip(
            "calls componentWillReceiveProps setState callback properly",
            function() -- Line: 797; upvalues: u10 (upval), expect (upval), u11 (upval)
                local u0 = 0
                local v1 = u10.Component:extend("")

                function v1.init(a1) -- Line: 800
                    a1.state = {x = a1.props.x}
                end

                function v1.UNSAFE_componentWillReceiveProps(a1, a2) -- Line: 803; upvalues: expect (upval), u0 (ref)
                    local x = a2.x
                    a1:setState(
                        {x = x},
                        function() -- Line: 805; upvalues: expect (upval), a1 (val), x (val), u0 (upval)
                            expect(a1.state.x).toBe(x)

                            u0 = u0 + 1
                        end
                    )
                end

                function v1.render(a1) -- Line: 815; upvalues: u10 (upval)
                    return u10.createElement("div", nil, a1.state.x)
                end

                u11.create(
                    u10.createElement(
                        v1,
                        {x = 1}
                    )
                )

                u11.create(
                    u10.createElement(
                        v1,
                        {x = 2}
                    )
                )

                expect(u0).toBe(1)
            end
        )

        it(
            "does not call render after a component as been deleted",
            function() -- Line: 822; upvalues: u10 (upval), Boolean (upval), u11 (upval), expect (upval)
                local u0 = 0
                local u1 = nil
                local u2 = nil
                local u8 = u10.Component:extend("")

                function u8.init(a1) -- Line: 827
                    a1.state = {updates = 0}
                end

                function u8.componentDidMount(a1) -- Line: 830; upvalues: u1 (ref)
                    u1 = a1
                end

                function u8.render(a1) -- Line: 833; upvalues: u0 (ref), u10 (upval)
                    u0 = u0 + 1
                    return u10.createElement("div")
                end

                local v1 = u10.Component:extend("")

                function v1.init(a1) -- Line: 842; upvalues: u2 (ref)
                    u2 = a1
                    a1.state = {showB = true}
                end

                function v1.render(a1) -- Line: 846; upvalues: Boolean (upval), u10 (upval), u8 (val)
                    return (function() -- Line: 847; upvalues: Boolean (upval), a1 (val), u10 (upval), u8 (upval)
                        if Boolean.toJSBoolean(a1.state.showB) then
                            return u10.createElement(u8)
                        end

                        return u10.createElement("div")
                    end)()
                end

                u11.create(u10.createElement(v1))

                u11.unstable_batchedUpdates(function() -- Line: 856; upvalues: u1 (ref), u2 (ref)
                    u1:setState({updates = 1})
                    u2:setState({showB = false})
                end)

                expect(u0).toBe(1)
            end
        )

        it(
            "throws in setState if the update callback is not a function",
            function() -- Line: 865; upvalues: u10 (upval), u11 (upval), expect (upval)
                local u0 = nil
                local v1 = u10.Component:extend("A")

                function v1.init(a1) -- Line: 870
                    a1.state = {}
                end

                function v1.render(a1) -- Line: 874; upvalues: u0 (ref), u10 (upval)
                    u0 = a1
                    return u10.createElement("div")
                end

                u11.create(u10.createElement(v1))

                expect(function() -- Line: 882; upvalues: expect (upval), u0 (ref)
                    expect(function() -- Line: 883; upvalues: u0 (upval)
                        u0:setState(
                            {},
                            "no"
                        )
                    end).toErrorDev(
                        "setState(...): Expected the last optional `callback` argument to be a function. Instead received: no.",
                        {withoutStack = true}
                    )
                end).toThrowError("Invalid argument passed as callback. Expected a function. Instead received: no")

                u11.create(u10.createElement(v1))

                local u29 = {foo = "bar"}
                expect(function() -- Line: 898; upvalues: expect (upval), u0 (ref), u29 (val)
                    expect(function() -- Line: 899; upvalues: u0 (upval), u29 (upval)
                        u0:setState(
                            {},
                            u29
                        )
                    end).toErrorDev("setState(...): Expected the last optional `callback` argument to be a function. Instead received: table.")
                end).toThrowError("Invalid argument passed as callback. Expected a function. Instead received: table")

                u11.create(u10.createElement(v1))

                expect(function() -- Line: 912; upvalues: u0 (ref), u29 (val)
                    u0:setState(
                        {},
                        u29
                    )
                end).toThrowError("Invalid argument passed as callback. Expected a function. Instead received: table")
            end
        )

        it(
            "throws in forceUpdate if the update callback is not a function",
            function() -- Line: 920; upvalues: u10 (upval), u11 (upval), expect (upval)
                local u0 = nil
                local v1 = u10.Component:extend("A")

                function v1.init(a1) -- Line: 925
                    a1.state = {}
                end

                function v1.render(a1) -- Line: 929; upvalues: u0 (ref), u10 (upval)
                    u0 = a1
                    return u10.createElement("div")
                end

                u11.create(u10.createElement(v1))

                expect(function() -- Line: 937; upvalues: expect (upval), u0 (ref)
                    expect(function() -- Line: 938; upvalues: u0 (upval)
                        u0:forceUpdate("no")
                    end).toErrorDev(
                        "forceUpdate(...): Expected the last optional `callback` argument to be a function. Instead received: no.",
                        {withoutStack = true}
                    )
                end).toThrowError("Invalid argument passed as callback. Expected a function. Instead received: no")

                u11.create(u10.createElement(v1))

                local u29 = {foo = "bar"}
                expect(function() -- Line: 953; upvalues: expect (upval), u0 (ref), u29 (val)
                    expect(function() -- Line: 954; upvalues: u0 (upval), u29 (upval)
                        u0:forceUpdate(u29)
                    end).toErrorDev("forceUpdate(...): Expected the last optional `callback` argument to be a function. Instead received: table.")
                end).toThrowError("Invalid argument passed as callback. Expected a function. Instead received: table")

                u11.create(u10.createElement(v1))

                expect(function() -- Line: 967; upvalues: u0 (ref), u29 (val)
                    u0:forceUpdate(u29)
                end).toThrowError("Invalid argument passed as callback. Expected a function. Instead received: table")
            end
        )

        it(
            "does not update one component twice in a batch (#2410)",
            function() -- Line: 975; upvalues: u10 (upval), Boolean (upval), expect (upval), u11 (upval)
                local u0 = nil
                local u6 = u10.Component:extend("Child")
                local u9 = u10.createRef()
                local v1 = u10.Component:extend("Parent")

                function v1.getChild(a1) -- Line: 980; upvalues: u9 (val)
                    return u9.current
                end

                function v1.render(a1) -- Line: 983; upvalues: u0 (ref), u10 (upval), u6 (val), u9 (val)
                    u0 = a1
                    return u10.createElement(
                        u6,
                        {ref = u9}
                    )
                end

                local u18 = 0
                local u19 = 0
                local u20 = false

                function u6.init(a1) -- Line: 990
                    a1.state = {updated = false}
                end

                function u6.UNSAFE_componentWillUpdate(a1) -- Line: 993; upvalues: Boolean (upval), u20 (ref)
                    if not Boolean.toJSBoolean(u20) then
                        u20 = true
                        a1:setState({updated = true})
                    end
                end

                function u6.componentDidMount(a1) -- Line: 999; upvalues: expect (upval), u18 (ref), u19 (ref)
                    expect(u18).toBe(u19 + 1)

                    u19 = u19 + 1
                end

                function u6.componentDidUpdate(a1) -- Line: 1007; upvalues: expect (upval), u18 (ref), u19 (ref)
                    expect(u18).toBe(u19 + 1)

                    u19 = u19 + 1
                end

                function u6.render(a1) -- Line: 1015; upvalues: expect (upval), u18 (ref), u19 (ref), u10 (upval)
                    expect(u18).toBe(u19)

                    u18 = u18 + 1

                    return u10.createElement("div")
                end

                u11.create(u10.createElement(v1))

                local u36 = u0:getChild()
                u11.unstable_batchedUpdates(function() -- Line: 1026; upvalues: u0 (ref), u36 (val)
                    u0:forceUpdate()
                    u36:forceUpdate()
                end)
            end
        )

        it(
            "unstable_batchedUpdates should return value from a callback",
            function() -- Line: 1093; upvalues: u11 (upval), expect (upval)
                local v1 = u11.unstable_batchedUpdates(function() -- Line: 1094
                    return 42
                end)
                expect(v1).toEqual(42)
            end
        )

        it.skip(
            "unmounts and remounts a root in the same batch",
            function() -- Line: 1099; upvalues: u11 (upval), u10 (upval), expect (upval)
                local u8 = u11.create(u10.createElement("span", nil, "a"))
                u11.unstable_batchedUpdates(function() -- Line: 1101; upvalues: u8 (val), u10 (upval)
                    u8:update((u10.createElement("span", nil, "b")))
                end)

                expect(u8.toJSON().children[1]).toBe("b")
            end
        )

        it(
            "uses correct base state for setState inside render phase",
            function() -- Line: 1257; upvalues: u10 (upval), expect (upval), u11 (upval)
                local u0 = {}
                local u6 = u10.Component:extend("Foo")

                function u6.init(a1) -- Line: 1260
                    a1.state = {step = 0}
                end

                function u6.render(a1) -- Line: 1263; upvalues: u0 (val)
                    local step = a1.state.step
                    a1:setState(function(a1) -- Line: 1265; upvalues: u0 (upval), step (val)
                        local step_2 = a1.step
                        table.insert(u0, (string.format("base: %s, memoized: %s", tostring(step_2), step)))

                        return not (step_2 ~= 0) and {step = 1} or nil
                    end)

                    return nil
                end

                expect(function() -- Line: 1279; upvalues: u11 (upval), u10 (upval), u6 (val)
                    u11.create(u10.createElement(u6))
                end).toErrorDev("Cannot update during an existing state transition")

                ;(expect(u0)).toEqual({"base: 0, memoized: 0", "base: 1, memoized: 1"})
            end
        )

        it(
            "does not re-render if state update is null",
            function() -- Line: 1284; upvalues: u10 (upval), u11 (upval), expect (upval)
                local u0 = nil
                local u1 = {}
                local v1 = u10.Component:extend("Foo")

                function v1.render(a1) -- Line: 1288; upvalues: u0 (ref), u1 (ref), u10 (upval)
                    u0 = a1
                    table.insert(u1, "render")

                    return u10.createElement("div")
                end

                u11.create(u10.createElement(v1))

                u1 = {}
                u0:setState(function() -- Line: 1295
                    return nil
                end)

                expect(u1).toEqual({})
            end
        )

        it(
            "synchronously renders hidden subtrees",
            function() -- Line: 1302; upvalues: u10 (upval), u11 (upval), expect (upval)
                local u0 = {}

                local function Baz() -- Line: 1304; upvalues: u0 (ref)
                    table.insert(u0, "Baz")
                    return nil
                end

                local function Bar() -- Line: 1308; upvalues: u0 (ref)
                    table.insert(u0, "Bar")
                    return nil
                end

                local function Foo() -- Line: 1312; upvalues: u0 (ref), u10 (upval), Bar (val), Baz (val)
                    table.insert(u0, "Foo")
                    return u10.createElement(
                        "div",
                        nil,
                        u10.createElement(
                            "div",
                            {hidden = true},
                            u10.createElement(Bar)
                        ),
                        u10.createElement(Baz)
                    )
                end

                u11.create(u10.createElement(Foo))

                local v1 = u0
                ;(expect(v1)).toEqual({"Foo", "Bar", "Baz"})

                u0 = {}
                u11.create(u10.createElement(Foo))

                v1 = u0
                ;(expect(v1)).toEqual({"Foo", "Bar", "Baz"})
            end
        )

        it(
            "does not fall into an infinite update loop with useLayoutEffect",
            function() -- Line: 1459; upvalues: u10 (upval), expect (upval), u11 (upval)
                local function NonTerminating() -- Line: 1460; upvalues: u10 (upval)
                    local v1, u4 = u10.useState(0)
                    u10.useLayoutEffect(function() -- Line: 1462; upvalues: u4 (val)
                        u4(function(a1) -- Line: 1463
                            return a1 + 1
                        end)
                    end)

                    return v1
                end

                expect(function() -- Line: 1469; upvalues: u11 (upval), u10 (upval), NonTerminating (val)
                    u11.create(u10.createElement(NonTerminating))
                end).toThrow("Maximum")
            end
        )

        it(
            "can recover after falling into an infinite update loop",
            function() -- Line: 1473; upvalues: u10 (upval), expect (upval), u11 (upval)
                local u5 = u10.Component:extend("NonTerminating")

                function u5.init(a1) -- Line: 1475
                    a1.state = {step = 0}
                end

                function u5.componentDidMount(a1) -- Line: 1478
                    a1:setState({step = 1})
                end

                function u5.componentDidUpdate(a1) -- Line: 1481
                    a1:setState({step = 2})
                end

                function u5.render(a1) -- Line: 1484
                    return a1.state.step
                end

                local v1 = u10.Component:extend("Terminating")

                function v1.init(a1) -- Line: 1488
                    a1.state = {step = 0}
                end

                function v1.componentDidMount(a1) -- Line: 1491
                    a1:setState({step = 1})
                end

                function v1.render(a1) -- Line: 1494
                    return a1.state.step
                end

                expect(function() -- Line: 1497; upvalues: u11 (upval), u10 (upval), u5 (val)
                    u11.create(u10.createElement(u5))
                end).toThrow("Maximum")

                local v2 = u11.create(u10.createElement(v1))
                expect(v2.toJSON()).toBe("1")

                expect(function() -- Line: 1502; upvalues: u11 (upval), u10 (upval), u5 (val)
                    u11.create(u10.createElement(u5))
                end).toThrow("Maximum")

                v2 = u11.create(u10.createElement(v1))
                expect(v2.toJSON()).toBe("1")
            end
        )

        it.skip(
            "does not fall into mutually recursive infinite update loop with same container",
            function() -- Line: 1511; upvalues: u10 (upval), u11 (upval), expect (upval)
                local u5 = u10.Component:extend("B")
                local u12 = u11.create(u10.createElement("div"))
                local u18 = u10.Component:extend("A")

                function u18.componentDidMount(a1) -- Line: 1516; upvalues: u12 (val), u10 (upval), u5 (val)
                    u12:update((u10.createElement(u5)))
                end

                function u18.render(a1) -- Line: 1519
                    return nil
                end

                function u5.componentDidMount(a1) -- Line: 1522; upvalues: u12 (val), u10 (upval), u18 (val)
                    u12:update((u10.createElement(u18)))
                end

                function u5.render(a1) -- Line: 1525
                    return nil
                end

                expect(function() -- Line: 1528; upvalues: u12 (val), u10 (upval), u18 (val)
                    u12:update((u10.createElement(u18)))
                end).toThrow("Maximum")
            end
        )

        it(
            "does not fall into an infinite error loop",
            function() -- Line: 1533; upvalues: Error (upval), u10 (upval), expect (upval), u11 (upval)
                local function BadRender() -- Line: 1534; upvalues: Error (upval)
                    error(Error.new("error"))
                end

                local u6 = u10.Component:extend("ErrorBoundary")

                function u6.componentDidCatch(a1) -- Line: 1538
                    a1:setState({})
                    a1.props.parent:remount()
                end

                function u6.render(a1) -- Line: 1543; upvalues: u10 (upval), BadRender (val)
                    return u10.createElement(BadRender)
                end

                local u14 = u10.Component:extend("NonTerminating")

                function u14.init(a1) -- Line: 1547
                    a1.state = {step = 0}
                end

                function u14:remount() -- Line: 1550
                    self:setState(function(a1) -- Line: 1551; types: a1: table
                        return {step = a1.step + 1}
                    end)
                end

                function u14.render(a1) -- Line: 1555; upvalues: u10 (upval), u6 (val)
                    return u10.createElement(
                        u6,
                        {key = a1.state.step, parent = a1}
                    )
                end

                expect(function() -- Line: 1561; upvalues: u11 (upval), u10 (upval), u14 (val)
                    u11.create(u10.createElement(u14))
                end).toThrow("Maximum")
            end
        )

        it(
            "can have nested updates if they do not cross the limit",
            function() -- Line: 1648; upvalues: u10 (upval), u12 (upval), u11 (upval), expect (upval)
                local u0 = nil

                local function Terminating() -- Line: 1651; upvalues: u10 (upval), u0 (ref), u12 (upval)
                    local u3, u4 = u10.useState(0)
                    u0 = u4

                    u10.useEffect(function() -- Line: 1654; upvalues: u3 (val), u4 (val)
                        if u3 < 50 then
                            u4(function(a1) -- Line: 1659
                                return a1 + 1
                            end)
                        end
                    end)

                    u12.unstable_yieldValue(u3)

                    return u3
                end

                local u2 = nil

                u11.act(function() -- Line: 1668; upvalues: u2 (ref), u11 (upval), u10 (upval), Terminating (val)
                    u2 = u11.create(u10.createElement(Terminating))
                end)

                expect(u2.toJSON()).toBe("50")

                u11.act(function() -- Line: 1672; upvalues: u0 (ref)
                    u0(0)
                end)

                expect(u2.toJSON()).toBe("50")
            end
        )

        it(
            "can have many updates inside useEffect without triggering a warning",
            function() -- Line: 1677; upvalues: u10 (upval), u12 (upval), u11 (upval), expect (upval)
                local function Terminating() -- Line: 1679; upvalues: u10 (upval), u12 (upval)
                    local v1, u4 = u10.useState(0)
                    u10.useEffect(
                        function() -- Line: 1681; upvalues: u4 (val), u12 (upval)
                            for i = 1, 10000 do
                                u4(function(a1) -- Line: 1683
                                    return a1 + 1
                                end)
                            end

                            u12.unstable_yieldValue("Done")
                        end,
                        {}
                    )

                    return v1
                end

                local u1 = nil

                u11.act(function() -- Line: 1692; upvalues: u1 (ref), u11 (upval), u10 (upval), Terminating (val)
                    u1 = u11.create(u10.createElement(Terminating))
                end)

                ;(expect(u12)).toHaveYielded({"Done"})
                expect(u1.toJSON()).toBe("10000")
            end
        )
    end
)