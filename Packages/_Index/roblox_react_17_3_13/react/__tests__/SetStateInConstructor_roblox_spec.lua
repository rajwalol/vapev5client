-- Script path: game:GetService("ReplicatedStorage").Packages._Index["roblox_react@17.3.13"].react.__tests__["SetStateInConstructor.roblox.spec"]
-- Decompile time: 49.34 ms

local Parent = script.Parent.Parent.Parent
local u4 = nil
local u5 = nil
local u6 = nil
local JestGlobals = require(Parent.Dev.JestGlobals)
local jest = JestGlobals.jest
local expect = JestGlobals.expect
local describe = JestGlobals.describe
local it = JestGlobals.it
local beforeEach = JestGlobals.beforeEach

beforeEach(function() -- Line: 12; upvalues: jest (val), u6 (ref), Parent (val), u4 (ref), u5 (ref)
    jest.resetModules()

    u6 = require(Parent.Dev.ReactNoopRenderer)
    u4 = require(script.Parent.Parent)
    u5 = require(Parent.Shared)
end)

local function initTests(a1, a2)
    -- Line: 19
    -- upvalues: it (val), u4 (ref), u6 (ref), expect (val)
    -- types: a1: function
    it(
        "has correct state populated in render w/ " .. a2,
        function() -- Line: 20; upvalues: u4 (upval), a1 (val), u6 (upval), expect (upval)
            local u5 = u4.Component:extend("Component")
            a1(u5, "name", "Mike")

            local u11 = nil

            function u5.render(a1) -- Line: 27; upvalues: u11 (ref)
                u11 = a1.state
            end

            u6.act(function() -- Line: 31; upvalues: u6 (upval), u4 (upval), u5 (val)
                u6.render(u4.createElement(u5))
            end)

            expect(u11).toEqual({name = "Mike"})
        end
    )

    it(
        "has derived state populated in render w/ " .. a2,
        function() -- Line: 40; upvalues: u4 (upval), a1 (val), u6 (upval), expect (upval)
            local u5 = u4.Component:extend("Component")
            a1(u5, "name", "Mike")

            local u11 = nil

            function u5.render(a1) -- Line: 47; upvalues: u11 (ref)
                u11 = a1.state
            end

            function u5.getDerivedStateFromProps(a1, a2) -- Line: 51
                return {name = a2.name, surname = a1.surname}
            end

            u6.act(function() -- Line: 58; upvalues: u6 (upval), u4 (upval), u5 (val)
                u6.render(
                    u4.createElement(
                        u5,
                        {surname = "Smith"}
                    )
                )
            end)

            expect(u11).toEqual({name = "Mike", surname = "Smith"})
        end
    )

    it(
        "respects React.None in derived state w/ " .. a2,
        function() -- Line: 68; upvalues: u4 (upval), a1 (val), u6 (upval), expect (upval)
            local u5 = u4.Component:extend("Component")
            a1(u5, "name", "Mike")

            local u11 = nil

            function u5.render(a1) -- Line: 75; upvalues: u11 (ref)
                u11 = a1.state
            end

            function u5.getDerivedStateFromProps(a1, a2) -- Line: 79; upvalues: u4 (upval)
                return {name = u4.None, surname = a1.surname}
            end

            u6.act(function() -- Line: 86; upvalues: u6 (upval), u4 (upval), u5 (val)
                u6.render(
                    u4.createElement(
                        u5,
                        {surname = "Smith"}
                    )
                )
            end)

            expect(u11).toEqual({surname = "Smith"})
        end
    )

    it(
        "updates state correctly w/ " .. a2,
        function() -- Line: 95; upvalues: u4 (upval), a1 (val), u6 (upval), expect (upval)
            local u5 = u4.Component:extend("Component")
            a1(u5, "name", "Mike")

            local u11 = nil
            local u12 = nil

            function u5.render(a1) -- Line: 103; upvalues: u12 (ref), u11 (ref)
                function u12(...) -- Line: 104; upvalues: a1 (val)
                    a1:setState(...)
                end

                u11 = a1.state
            end

            u6.act(function() -- Line: 110; upvalues: u6 (upval), u4 (upval), u5 (val)
                u6.render(u4.createElement(u5))
            end)

            expect(u11).toEqual({name = "Mike"})

            u6.act(function() -- Line: 118; upvalues: u12 (ref)
                u12({surname = "Smith"})
            end)

            expect(u11).toEqual({name = "Mike", surname = "Smith"})
        end
    )

    it(
        "updates state correctly with functional setState w/ " .. a2,
        function() -- Line: 130; upvalues: u4 (upval), a1 (val), u6 (upval), expect (upval)
            local u5 = u4.Component:extend("Component")
            a1(u5, "count", 0)

            local u11 = nil
            local u12 = nil

            function u5.render(a1) -- Line: 138; upvalues: u12 (ref), u11 (ref)
                function u12(...) -- Line: 139; upvalues: a1 (val)
                    a1:setState(...)
                end

                u11 = a1.state
            end

            u6.act(function() -- Line: 145; upvalues: u6 (upval), u4 (upval), u5 (val)
                u6.render(u4.createElement(u5))
            end)

            expect(u11).toEqual({count = 0})

            u6.act(function() -- Line: 153; upvalues: u12 (ref)
                u12(function(a1, a2) -- Line: 154
                    return {count = a1.count + 1}
                end)
            end)

            expect(u11).toEqual({count = 1})
        end
    )

    it(
        "updates a pure component when state changes w/ " .. a2,
        function() -- Line: 165; upvalues: u4 (upval), a1 (val), u6 (upval), expect (upval)
            local u5 = u4.PureComponent:extend("Component")
            a1(u5, "name", "Mike")

            local u11 = nil
            local u12 = nil
            local u13 = 0

            function u5.render(a1) -- Line: 174; upvalues: u12 (ref), u11 (ref), u13 (ref)
                function u12(...) -- Line: 175; upvalues: a1 (val)
                    a1:setState(...)
                end

                u11 = a1.state
                u13 = u13 + 1
            end

            u6.act(function() -- Line: 182; upvalues: u6 (upval), u4 (upval), u5 (val)
                u6.render(u4.createElement(u5))
            end)

            expect(u11).toEqual({name = "Mike"})

            local v1 = u13
            u6.act(function() -- Line: 192; upvalues: u12 (ref)
                u12({name = "Bob"})
            end)

            expect(u11).toEqual({name = "Bob"})

            local v2 = expect
            v2(v1 < u13).toEqual(true)
        end
    )

    it(
        "does not update a pure component with a no-op setState w/ " .. a2,
        function() -- Line: 204; upvalues: u4 (upval), a1 (val), u6 (upval), expect (upval)
            local u5 = u4.PureComponent:extend("Component")
            a1(u5, "name", "Mike")

            local u11 = nil
            local u12 = nil
            local u13 = 0

            function u5.render(a1) -- Line: 213; upvalues: u12 (ref), u11 (ref), u13 (ref)
                function u12(...) -- Line: 214; upvalues: a1 (val)
                    a1:setState(...)
                end

                u11 = a1.state
                u13 = u13 + 1
            end

            u6.act(function() -- Line: 221; upvalues: u6 (upval), u4 (upval), u5 (val)
                u6.render(u4.createElement(u5))
            end)

            expect(u11).toEqual({name = "Mike"})

            local v1 = u13
            u6.act(function() -- Line: 231; upvalues: u12 (ref)
                u12({name = "Mike"})
            end)

            expect(u11).toEqual({name = "Mike"})
            expect(v1).toEqual(u13)
        end
    )
end

initTests(
    function(a1, a2, a3) -- Line: 246
        function a1.init(a1) -- Line: 247; upvalues: a2 (val), a3 (val)
            a1:setState({[a2] = a3})
        end
    end,
    "setState in constructor"
)

initTests(
    function(a1, a2, a3) -- Line: 255
        function a1.init(a1) -- Line: 256; upvalues: a2 (val), a3 (val)
            a1.state = {[a2] = a3}
        end
    end,
    "self.state in constructor"
)

describe(
    "setState-specific behavior",
    function()
        -- Line: 263
        -- upvalues: it (val), u4 (ref), u6 (ref), expect (val), describe (val), beforeEach (val), jest (val)
        -- upvalues: Parent (val), u5 (ref)
        it(
            "allows multiple setStates in sequence during init",
            function() -- Line: 264; upvalues: u4 (upval), u6 (upval), expect (upval)
                local u5 = u4.Component:extend("MyComponent")
                local u6_2 = nil

                function u5.init(a1) -- Line: 267
                    a1:setState({value = 1})
                    a1:setState({otherValue = 2})
                end

                function u5.render(a1) -- Line: 271
                    return nil
                end

                function u5.componentDidMount(a1) -- Line: 274; upvalues: u6_2 (ref)
                    u6_2 = a1.state
                end

                u6.act(function() -- Line: 278; upvalues: u6 (upval), u4 (upval), u5 (val)
                    u6.render(u4.createElement(u5))
                end)

                expect(u6_2).toEqual({value = 1, otherValue = 2})
            end
        )

        it(
            "accounts for `None` values",
            function() -- Line: 285; upvalues: u4 (upval), u6 (upval), expect (upval)
                local u5 = u4.Component:extend("MyComponent")
                local u6_2 = nil

                function u5.init(a1) -- Line: 288; upvalues: u4 (upval)
                    a1:setState({a = 1, b = 2})
                    a1:setState({a = u4.None})
                end

                function u5.render(a1) -- Line: 292
                    return nil
                end

                function u5.componentDidMount(a1) -- Line: 295; upvalues: u6_2 (ref)
                    u6_2 = a1.state
                end

                u6.act(function() -- Line: 299; upvalues: u6 (upval), u4 (upval), u5 (val)
                    u6.render(u4.createElement(u5))
                end)

                expect(u6_2).toEqual({b = 2})
            end
        )

        describe(
            "with ReactEnableAllocationTrims",
            function()
                -- Line: 306
                -- upvalues: beforeEach (upval), jest (upval), Parent (upval), u6 (upval), u4 (upval), it (upval)
                -- upvalues: expect (upval)
                beforeEach(function() -- Line: 307; upvalues: jest (upval), Parent (upval), u6 (upval), u4 (upval)
                    jest.resetModules()

                    require(Parent.Shared).ReactFeatureFlags.enableAllocationTrims = true
                    u6 = require(Parent.Dev.ReactNoopRenderer)
                    u4 = require(script.Parent.Parent)
                end)

                it(
                    "merges setState after mount without mutating the previous state",
                    function() -- Line: 314; upvalues: u4 (upval), u6 (upval), expect (upval)
                        local u5 = u4.Component:extend("MyComponent")
                        local u6_2 = nil

                        function u5.init(a1) -- Line: 317
                            a1.state = {a = 1, b = 2}
                        end

                        function u5.render(a1) -- Line: 320; upvalues: u6_2 (ref)
                            u6_2 = a1
                            return nil
                        end

                        u6.act(function() -- Line: 325; upvalues: u6 (upval), u4 (upval), u5 (val)
                            u6.render(u4.createElement(u5))
                        end)

                        local state = u6_2.state
                        u6.act(function() -- Line: 330; upvalues: u6_2 (ref), u4 (upval)
                            u6_2:setState({c = 3, a = u4.None})
                        end)

                        expect(u6_2.state).toEqual({b = 2, c = 3})
                        expect(u6_2.state).never.toBe(state)
                        expect(state).toEqual({a = 1, b = 2})
                    end
                )

                it(
                    "does not copy a metatable from the previous state",
                    function() -- Line: 339; upvalues: u4 (upval), u6 (upval), expect (upval)
                        local u5 = u4.Component:extend("MyComponent")
                        local u6_2 = nil

                        function u5.init(a1) -- Line: 342
                            local v1 = {
                                __index = function() -- Line: 344
                                    return "fallback"
                                end,
                            }
                            a1.state = setmetatable(
                                {a = 1},
                                v1
                            )
                        end

                        function u5.render(a1) -- Line: 349; upvalues: u6_2 (ref)
                            u6_2 = a1
                            return nil
                        end

                        u6.act(function() -- Line: 354; upvalues: u6 (upval), u4 (upval), u5 (val)
                            u6.render(u4.createElement(u5))
                        end)

                        u6.act(function() -- Line: 357; upvalues: u6_2 (ref)
                            u6_2:setState({b = 2})
                        end)

                        local v1 = expect
                        local state = u6_2.state

                        v1((getmetatable(state))).toBe(nil)
                        expect(u6_2.state).toEqual({a = 1, b = 2})
                    end
                )
            end
        )

        it(
            "provides an empty table to functional setState on first run",
            function() -- Line: 366; upvalues: u4 (upval), u6 (upval), u5 (upval), expect (upval)
                local u5_2 = u4.Component:extend("MyComponent")
                local u6_2 = nil
                local u7 = nil

                function u5_2.init(a1) -- Line: 369; upvalues: u7 (ref)
                    a1:setState(function(a1) -- Line: 370; upvalues: u7 (upval)
                        u7 = a1
                        return {value = 1}
                    end)
                end

                function u5_2.render(a1) -- Line: 375
                    return nil
                end

                function u5_2.componentDidMount(a1) -- Line: 378; upvalues: u6_2 (ref)
                    u6_2 = a1.state
                end

                u6.act(function() -- Line: 382; upvalues: u6 (upval), u4 (upval), u5_2 (val)
                    u6.render(u4.createElement(u5_2))
                end)

                assert(u7 == u5.UninitializedState, "captured previous state differs from UninitializedState placeholder")
                expect(u6_2).toEqual({value = 1})
            end
        )

        it(
            "warns on accessing the initial empty state table",
            function() -- Line: 399; upvalues: u4 (upval), expect (upval), u6 (upval)
                local u5 = u4.Component:extend("MyComponent")

                function u5.init(a1) -- Line: 401
                    a1:setState(function(a1) -- Line: 402
                        return {value = (a1.value or 0) + 1}
                    end)
                end

                function u5.render(a1) -- Line: 406
                    return nil
                end

                expect(function() -- Line: 410; upvalues: u6 (upval), u4 (upval), u5 (val)
                    u6.act(function() -- Line: 411; upvalues: u6 (upval), u4 (upval), u5 (upval)
                        u6.render(u4.createElement(u5))
                    end)
                end).toWarnDev("Attempted to access uninitialized state. Use setState to initialize state")
            end
        )

        it(
            "allows functional setState",
            function() -- Line: 419; upvalues: u4 (upval), u6 (upval), expect (upval)
                local u5 = u4.Component:extend("MyComponent")
                local u6_2 = nil

                function u5.init(a1) -- Line: 422
                    a1:setState({value = 1})

                    a1:setState(function(a1) -- Line: 424
                        return {value = a1.value + 1}
                    end)
                end

                function u5.render(a1) -- Line: 428
                    return nil
                end

                function u5.componentDidMount(a1) -- Line: 431; upvalues: u6_2 (ref)
                    u6_2 = a1.state
                end

                u6.act(function() -- Line: 435; upvalues: u6 (upval), u4 (upval), u5 (val)
                    u6.render(u4.createElement(u5))
                end)

                expect(u6_2).toEqual({value = 2})
            end
        )

        it(
            "warns when given a `callback` argument",
            function() -- Line: 442; upvalues: u4 (upval), expect (upval), u6 (upval)
                local u5 = u4.Component:extend("MyComponent")

                function u5.init(a1) -- Line: 444
                    a1:setState(
                        {value = 1},
                        function() -- Line: 445
                        end
                    )
                end

                function u5.render(a1) -- Line: 447
                    return nil
                end

                expect(function() -- Line: 451; upvalues: u6 (upval), u4 (upval), u5 (val)
                    u6.act(function() -- Line: 452; upvalues: u6 (upval), u4 (upval), u5 (upval)
                        u6.render(u4.createElement(u5))
                    end)
                end).toWarnDev("Received a `callback` argument to `setState` during initialization of \"MyComponent\". The callback behavior is not supported when using `setState` in `init`.\n\nConsider defining similar behavior in a `compontentDidMount` method instead.")
            end
        )

        it(
            "throws when given an invalid state payload",
            function() -- Line: 464; upvalues: u4 (upval), expect (upval), u6 (upval)
                local u5 = u4.Component:extend("MyComponent")

                function u5.init(a1) -- Line: 466
                    a1:setState(true)
                end

                function u5.render(a1) -- Line: 469
                    return nil
                end

                expect(function() -- Line: 473; upvalues: expect (upval), u6 (upval), u4 (upval), u5 (val)
                    expect(function() -- Line: 474; upvalues: u6 (upval), u4 (upval), u5 (upval)
                        u6.act(function() -- Line: 475; upvalues: u6 (upval), u4 (upval), u5 (upval)
                            u6.render(u4.createElement(u5))
                        end)
                    end).toErrorDev("The above error occurred in the <MyComponent> component")
                end).toThrow("setState(...): takes an object of state variables to update or a function which returns an object of state variables.")
            end
        )
    end
)