-- Script path: game:GetService("ReplicatedStorage").Packages._Index["roblox_react-roblox@17.3.13"]["react-roblox"].client.__tests__["ReactRobloxBindings.roblox.spec"]
-- Decompile time: 46.45 ms

local Parent = script.Parent.Parent.Parent.Parent
local JestGlobals = require(Parent.Dev.JestGlobals)
local expect = JestGlobals.expect
local jest = JestGlobals.jest
local beforeEach = JestGlobals.beforeEach
local it = JestGlobals.it
local describe = JestGlobals.describe
local u14 = nil
local u15 = nil
local u16 = nil
local u17 = nil

beforeEach(function() -- Line: 30; upvalues: jest (val), Parent (val), u14 (ref), u15 (ref), u17 (ref), u16 (ref)
    jest.resetModules()
    jest.useFakeTimers()

    require(Parent.Shared).ReactFeatureFlags.debugRenderPhaseSideEffectsForStrictMode = false
    u14 = require(Parent.React)
    u15 = require(Parent.ReactRoblox)
    u17 = Instance.new("Folder")
    u16 = u15.createRoot(u17)
end)

it(
    "should update a value without re-rendering",
    function() -- Line: 42; upvalues: u14 (ref), u15 (ref), u16 (ref), expect (val), u17 (ref)
        local hello, hello_2 = u14.createBinding("hello")
        local u5 = 0

        local function Component(a1) -- Line: 45; upvalues: u5 (ref), u14 (upval), hello (val)
            u5 = u5 + 1
            return u14.createElement(
                "TextLabel",
                {Name = "Label", Text = hello}
            )
        end

        u15.act(function() -- Line: 53; upvalues: u16 (upval), u14 (upval), Component (val)
            u16:render((u14.createElement(Component)))
        end)

        expect(u5).toBe(1)
        expect(u17.Label.Text).toBe("hello")
        hello_2("world")
        expect(u5).toBe(1)
        expect(u17.Label.Text).toBe("world")
    end
)

it(
    "subscribe to updates when used as a ref",
    function() -- Line: 66; upvalues: u14 (ref), u15 (ref), u16 (ref), expect (val)
        local u2 = u14.createRef()
        local u5 = u14.createRef()

        local function Component(a1) -- Line: 70; upvalues: u14 (upval), u2 (val), u5 (val)
            return u14.createElement(
                u14.Fragment,
                nil,
                {
                    Left = u14.createElement(
                        "TextButton",
                        {ref = u2, NextSelectionRight = u5}
                    ),
                    Right = u14.createElement(
                        "TextButton",
                        {ref = u5, NextSelectionRight = u2}
                    ),
                }
            )
        end

        u15.act(function() -- Line: 83; upvalues: u16 (upval), u14 (upval), Component (val)
            u16:render((u14.createElement(Component)))
        end)

        expect(u2.current).never.toBeNil()
        expect(u5.current).never.toBeNil()
        expect(u2.current.NextSelectionRight).toBe(u5.current)
        expect(u5.current.NextSelectionRight).toBe(u2.current)
    end
)

it(
    "should not return the same root twice",
    function() -- Line: 94; upvalues: u15 (ref), expect (val), u16 (ref)
        local Folder = Instance.new("Folder")
        local v1 = u15.createRoot(Folder)

        expect(u16).never.toBe(v1)
    end
)

it(
    "should unsubscribe from bindings when unmounted",
    function() -- Line: 101; upvalues: u14 (ref), u15 (ref), u16 (ref), expect (val)
        local u3, v1 = u14.createBinding(0)
        local u5 = 0

        local function Component() -- Line: 105; upvalues: u14 (upval), u3 (val), u5 (ref)
            return u14.createElement(
                "TextLabel",
                {
                    Text = u3:map(function(a1) -- Line: 107; upvalues: u5 (upval)
                        u5 = u5 + 1
                        return (tostring(a1))
                    end),
                }
            )
        end

        u15.act(function() -- Line: 114; upvalues: u16 (upval), u14 (upval), Component (val)
            u16:render((u14.createElement(Component)))
        end)

        expect(u5).toBe(1)

        u15.act(function() -- Line: 120; upvalues: u16 (upval), u14 (upval), Component (val)
            u16:render((u14.createElement(Component)))
        end)

        expect(u5).toBe(2)
        v1(1)
        expect(u5).toBe(3)

        u15.act(function() -- Line: 128; upvalues: u16 (upval)
            u16:unmount()
        end)

        v1(2)
        expect(u5).toBe(3)
    end
)

describe(
    "useBinding hook",
    function() -- Line: 136; upvalues: it (val), jest (val), u14 (ref), u15 (ref), u16 (ref), expect (val), u17 (ref)
        it(
            "returns the same binding object each time",
            function()
                -- Line: 137
                -- upvalues: jest (upval), u14 (upval), u15 (upval), u16 (upval), expect (upval), u17 (upval)
                local u2 = jest.fn()
                local u3 = nil

                local function Component(a1) -- Line: 140; upvalues: u14 (upval), u2 (val), u3 (ref)
                    local hello, hello_2 = u14.useBinding("hello")
                    local v1, u10 = u14.useState(1)

                    u2(hello, hello_2)

                    function u3() -- Line: 144; upvalues: u10 (val)
                        u10(function(a1) -- Line: 145
                            return a1 + 1
                        end)
                    end

                    return u14.createElement(
                        "TextLabel",
                        {Name = "Label", LayoutOrder = v1, Text = hello}
                    )
                end

                u15.act(function() -- Line: 157; upvalues: u16 (upval), u14 (upval), Component (val)
                    u16:render((u14.createElement(Component)))
                end)

                expect(u2).toHaveBeenCalledTimes(1)
                expect(u17.Label.Text).toBe("hello")
                expect(u17.Label.LayoutOrder).toBe(1)

                u15.act(function() -- Line: 165; upvalues: u3 (ref)
                    u3()
                end)

                expect(u2).toHaveBeenCalledTimes(2)

                local calls = u2.mock.calls
                expect(calls[1]).toEqual(calls[2])
                expect(u17.Label.Text).toBe("hello")
                expect(u17.Label.LayoutOrder).toBe(2)
            end
        )

        it(
            "updates the relevant property without re-rendering",
            function() -- Line: 176; upvalues: u14 (upval), u15 (upval), u16 (upval), expect (upval), u17 (upval)
                local u0 = nil
                local u1 = 0

                local function Component(a1) -- Line: 179; upvalues: u14 (upval), u0 (ref), u1 (ref)
                    local hello, hello_2 = u14.useBinding("hello")
                    u0 = hello_2
                    u1 = u1 + 1

                    return u14.createElement(
                        "TextLabel",
                        {Name = "Label", Text = hello}
                    )
                end

                u15.act(function() -- Line: 189; upvalues: u16 (upval), u14 (upval), Component (val)
                    u16:render((u14.createElement(Component)))
                end)

                expect(u1).toBe(1)
                expect(u17.Label.Text).toBe("hello")
                u0("world")
                expect(u1).toBe(1)
                expect(u17.Label.Text).toBe("world")
            end
        )

        it(
            "can be used with mapped bindings",
            function() -- Line: 202; upvalues: u14 (upval), u15 (upval), u16 (upval), expect (upval), u17 (upval)
                local u0 = nil
                local u1 = 0

                local function Component(a1) -- Line: 205; upvalues: u14 (upval), u0 (ref), u1 (ref)
                    local hello, hello_2 = u14.useBinding("hello")
                    u0 = hello_2
                    u1 = u1 + 1

                    return u14.createElement(
                        "TextLabel",
                        {
                            Name = "Label",
                            Text = hello:map(function(a1) -- Line: 211
                                return string.reverse(a1)
                            end),
                        }
                    )
                end

                u15.act(function() -- Line: 217; upvalues: u16 (upval), u14 (upval), Component (val)
                    u16:render((u14.createElement(Component)))
                end)

                expect(u1).toBe(1)
                expect(u17.Label.Text).toBe("olleh")
                u0("world")
                expect(u1).toBe(1)
                expect(u17.Label.Text).toBe("dlrow")
            end
        )

        it(
            "mapped bindings can be re-mapped",
            function() -- Line: 230; upvalues: u14 (upval), u15 (upval), u16 (upval), expect (upval), u17 (upval)
                local function Remap(a1) -- Line: 232; upvalues: u14 (upval)
                    return u14.createElement(
                        "TextLabel",
                        {
                            Name = "LabelLength",
                            Text = a1.length:map(function(a1) -- Line: 235
                                return "Length: " .. tostring(a1)
                            end),
                        }
                    )
                end

                local u1 = nil
                local u2 = 0

                local function Component(a1) -- Line: 243; upvalues: u14 (upval), u1 (ref), u2 (ref), Remap (val)
                    local hello, hello_2 = u14.useBinding("hello")
                    u1 = hello_2
                    u2 = u2 + 1

                    return u14.createElement(
                        u14.Fragment,
                        nil,
                        u14.createElement(
                            "TextLabel",
                            {Name = "Label", Text = hello:map(string.reverse)}
                        ),
                        u14.createElement(
                            Remap,
                            {length = hello:map(string.len)}
                        )
                    )
                end

                u15.act(function() -- Line: 260; upvalues: u16 (upval), u14 (upval), Component (val)
                    u16:render((u14.createElement(Component)))
                end)

                expect(u2).toBe(1)
                expect(u17.Label.Text).toBe("olleh")
                expect(u17.LabelLength.Text).toBe("Length: 5")
                u1("friends")
                expect(u2).toBe(1)
                expect(u17.Label.Text).toBe("sdneirf")
                expect(u17.LabelLength.Text).toBe("Length: 7")
            end
        )

        it(
            "can be used with joined bindings",
            function() -- Line: 275; upvalues: u14 (upval), u15 (upval), u16 (upval), expect (upval), u17 (upval)
                local u0 = nil
                local u1 = nil
                local u2 = 0

                local function Component(a1) -- Line: 278; upvalues: u14 (upval), u0 (ref), u1 (ref), u2 (ref)
                    local v1, v2 = u14.useBinding("Greeting:")
                    local hello, hello_2 = u14.useBinding("hello")
                    u0 = v2
                    u1 = hello_2
                    u2 = u2 + 1

                    return u14.createElement(
                        "TextLabel",
                        {
                            Name = "Label",
                            Text = (u14.joinBindings({v1, hello})):map(function(a1) -- Line: 288
                                return table.concat(a1, " ")
                            end),
                        }
                    )
                end

                u15.act(function() -- Line: 294; upvalues: u16 (upval), u14 (upval), Component (val)
                    u16:render((u14.createElement(Component)))
                end)

                expect(u2).toBe(1)
                expect(u17.Label.Text).toBe("Greeting: hello")
                u0("Salutation:")
                expect(u2).toBe(1)
                expect(u17.Label.Text).toBe("Salutation: hello")
                u1("sup")
                expect(u2).toBe(1)
                expect(u17.Label.Text).toBe("Salutation: sup")
            end
        )
    end
)