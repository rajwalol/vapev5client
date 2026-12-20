-- Script path: game:GetService("ReplicatedStorage").Packages._Index["roblox_react-reconciler@17.3.13"]["react-reconciler"].__tests__["ReactIncrementalUpdatesMinimalism.spec"]
-- Decompile time: 9.96 ms

local u0 = nil
local u1 = nil
local Parent = script.Parent.Parent.Parent
local JestGlobals = require(Parent.Dev.JestGlobals)
local jest = JestGlobals.jest
local expect = JestGlobals.expect
local describe = JestGlobals.describe
local beforeEach = JestGlobals.beforeEach
local it = JestGlobals.it

describe(
    "ReactIncrementalUpdatesMinimalism",
    function()
        -- Line: 22
        -- upvalues: beforeEach (val), jest (val), u0 (ref), Parent (val), u1 (ref), it (val), expect (val)
        beforeEach(function() -- Line: 23; upvalues: jest (upval), u0 (upval), Parent (upval), u1 (upval)
            jest.resetModules()

            u0 = require(Parent.React)
            u1 = require(Parent.Dev.ReactNoopRenderer)
        end)

        it(
            "should render a simple component",
            function() -- Line: 28; upvalues: u0 (upval), u1 (upval), expect (upval)
                local function Child() -- Line: 29; upvalues: u0 (upval)
                    return u0.createElement("div", nil, "Hello World")
                end

                local function Parent() -- Line: 32; upvalues: u0 (upval), Child (val)
                    return u0.createElement(Child)
                end

                u1.render(u0.createElement(Parent))

                local v1 = u1.flushWithHostCounters()
                expect(v1).toEqual({hostDiffCounter = 0, hostUpdateCounter = 0})
                u1.render(u0.createElement(Parent))
                expect(u1.flushWithHostCounters()).toEqual({hostDiffCounter = 1, hostUpdateCounter = 1})
            end
        )

        it(
            "should not diff referentially equal host elements",
            function() -- Line: 48; upvalues: u0 (upval), u1 (upval), expect (upval)
                local u10 = u0.createElement(
                    "div",
                    nil,
                    u0.createElement(
                        function(a1) -- Line: 49; upvalues: u0 (upval)
                            return u0.createElement("span", nil, "hello", u0.createElement("b"), a1.name)
                        end,
                        {name = "world"}
                    )
                )

                local function Child() -- Line: 67; upvalues: u10 (val)
                    return u10
                end

                local function Parent() -- Line: 70; upvalues: u0 (upval), Child (val)
                    return u0.createElement(Child)
                end

                u1.render(u0.createElement(Parent))
                expect(u1.flushWithHostCounters()).toEqual({hostDiffCounter = 0, hostUpdateCounter = 0})
                u1.render(u0.createElement(Parent))
                expect(u1.flushWithHostCounters()).toEqual({hostDiffCounter = 0, hostUpdateCounter = 0})
            end
        )

        it(
            "should not diff parents of setState targets",
            function() -- Line: 85; upvalues: u0 (upval), u1 (upval), expect (upval)
                local u0_2 = nil

                local function Leaf(a1) -- Line: 88; upvalues: u0 (upval)
                    return u0.createElement("span", nil, "hello", u0.createElement("b"), a1.name)
                end

                local u7 = u0.Component:extend("Child")

                function u7.init(a1) -- Line: 99
                    a1.state = {name = "Batman"}
                end

                function u7.render(a1) -- Line: 102; upvalues: u0_2 (ref), u0 (upval), Leaf (val)
                    u0_2 = a1
                    return u0.createElement(
                        "div",
                        nil,
                        u0.createElement(
                            Leaf,
                            {name = a1.state.name}
                        )
                    )
                end

                local function Parent() -- Line: 111; upvalues: u0 (upval), Leaf (val), u7 (val)
                    return u0.createElement(
                        "section",
                        nil,
                        u0.createElement(
                            "div",
                            nil,
                            u0.createElement(
                                Leaf,
                                {name = "world"}
                            ),
                            u0.createElement(u7),
                            u0.createElement("hr"),
                            u0.createElement(
                                Leaf,
                                {name = "world"}
                            )
                        )
                    )
                end

                u1.render(u0.createElement(Parent))
                expect(u1.flushWithHostCounters()).toEqual({hostDiffCounter = 0, hostUpdateCounter = 0})
                u0_2:setState({name = "Robin"})
                expect(u1.flushWithHostCounters()).toEqual({hostDiffCounter = 3, hostUpdateCounter = 4})
                u1.render(u0.createElement(Parent))
                expect(u1.flushWithHostCounters()).toEqual({hostDiffCounter = 10, hostUpdateCounter = 10})
            end
        )
    end
)