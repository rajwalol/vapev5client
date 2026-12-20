-- Script path: game:GetService("ReplicatedStorage").Packages._Index["roblox_react-reconciler@17.3.13"]["react-reconciler"].__tests__["ReactIncrementalErrorReplay.spec"]
-- Decompile time: 3.73 ms

local Parent = script.Parent.Parent.Parent
local u4 = nil
local u5 = nil
local u6 = nil
local JestGlobals = require(Parent.Dev.JestGlobals)
local expect = JestGlobals.expect
local beforeEach = JestGlobals.beforeEach
local jest = JestGlobals.jest
local it = JestGlobals.it

beforeEach(function() -- Line: 24; upvalues: jest (val), u4 (ref), Parent (val), u5 (ref), u6 (ref)
    jest.resetModules()

    u4 = require(Parent.React)
    u5 = require(Parent.Dev.ReactNoopRenderer)
    u6 = require(Parent.Scheduler)
end)

it(
    "should ignore error if it doesn't throw on retry",
    function() -- Line: 38; upvalues: u4 (ref), u5 (ref), expect (val), u6 (ref)
        local u0 = false

        local function badLazyInit() -- Line: 41; upvalues: u0 (ref)
            local v1 = not u0
            u0 = true

            if v1 then
                error("Hi")
            end
        end

        local v1 = u4.Component:extend("App")

        function v1.render(a1) -- Line: 50; upvalues: u0 (ref), u4 (upval)
            local v1 = not u0
            u0 = true

            if v1 then
                error("Hi")
            end

            return u4.createElement(
                "TextLabel",
                {Text = "Hello"}
            )
        end

        u5.render(u4.createElement(v1))
        expect(u6).toFlushWithoutYielding()
    end
)