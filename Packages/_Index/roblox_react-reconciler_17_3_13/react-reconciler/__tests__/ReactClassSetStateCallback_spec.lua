-- Script path: game:GetService("ReplicatedStorage").Packages._Index["roblox_react-reconciler@17.3.13"]["react-reconciler"].__tests__["ReactClassSetStateCallback.spec"]
-- Decompile time: 7.20 ms

local Parent = script.Parent.Parent.Parent
local u4 = nil
local u5 = nil
local u6 = nil
local JestGlobals = require(Parent.Dev.JestGlobals)
local expect = JestGlobals.expect
local beforeEach = JestGlobals.beforeEach
local it = JestGlobals.it
local jest = JestGlobals.jest

beforeEach(function() -- Line: 25; upvalues: jest (val), u4 (ref), Parent (val), u5 (ref), u6 (ref)
    jest.resetModules()
    jest.useFakeTimers()

    u4 = require(Parent.React)
    u5 = require(Parent.Dev.ReactNoopRenderer)
    u6 = require(Parent.Scheduler)
end)

local function Text(a1) -- Line: 34; upvalues: u6 (ref), u4 (ref)
    u6.unstable_yieldValue(a1.text)
    return u4.createElement(
        "span",
        {prop = a1.text}
    )
end

it(
    "regression: setState callback (2nd arg) should only fire once, even after a rebase",
    function() -- Line: 43; upvalues: u4 (ref), Text (val), u5 (ref), expect (val), u6 (ref)
        local u0 = nil
        local u6_2 = u4.Component:extend("App")

        function u6_2.init(a1) -- Line: 46
            a1:setState({step = 0})
        end

        function u6_2.render(a1) -- Line: 49; upvalues: u0 (ref), u4 (upval), Text (upval)
            u0 = a1
            return u4.createElement(
                Text,
                {text = a1.state.step}
            )
        end

        local u11 = u5.createRoot()

        u5.act(function() -- Line: 55; upvalues: u11 (val), u4 (upval), u6_2 (val)
            u11.render(u4.createElement(u6_2))
        end)

        ;(expect(u6)).toHaveYielded({0})

        u5.act(function() -- Line: 60; upvalues: u0 (ref), u6 (upval), u5 (upval)
            u0:setState(
                {step = 1},
                function() -- Line: 61; upvalues: u6 (upval)
                    return u6.unstable_yieldValue("Callback 1")
                end
            )

            u5.flushSync(function() -- Line: 65; upvalues: u0 (upval), u6 (upval)
                u0:setState(
                    {step = 2},
                    function() -- Line: 66; upvalues: u6 (upval)
                        return u6.unstable_yieldValue("Callback 2")
                    end
                )
            end)
        end)

        ;(expect(u6)).toHaveYielded({2, "Callback 2", 2, "Callback 1"})
    end
)