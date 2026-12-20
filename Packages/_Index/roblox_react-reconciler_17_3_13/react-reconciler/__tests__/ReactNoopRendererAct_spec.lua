-- Script path: game:GetService("ReplicatedStorage").Packages._Index["roblox_react-reconciler@17.3.13"]["react-reconciler"].__tests__["ReactNoopRendererAct.spec"]
-- Decompile time: 8.07 ms

local Parent = script.Parent.Parent.Parent
local u4 = nil
local u5 = nil
local u6 = nil
local JestGlobals = require(Parent.Dev.JestGlobals)
local Promise = require(Parent.Promise)
local expect = JestGlobals.expect
local beforeEach = JestGlobals.beforeEach
local it = JestGlobals.it
local jest = JestGlobals.jest

beforeEach(function() -- Line: 25; upvalues: jest (val), u4 (ref), Parent (val), u5 (ref), u6 (ref)
    jest.resetModules()

    u4 = require(Parent.React)
    u5 = require(Parent.Dev.ReactNoopRenderer)
    u6 = require(Parent.Scheduler)
end)

it(
    "can use act to flush effects",
    function() -- Line: 33; upvalues: u4 (ref), u5 (ref), expect (val), u6 (ref)
        local function App(a1) -- Line: 34; upvalues: u4 (upval)
            u4.useEffect(a1.callback)
            return nil
        end

        local u1 = {}

        u5.act(function() -- Line: 40; upvalues: u5 (upval), u4 (upval), App (val), u1 (val)
            u5.render(
                u4.createElement(
                    App,
                    {
                        callback = function() -- Line: 42; upvalues: u1 (upval)
                            table.insert(u1, #u1)
                        end,
                    }
                )
            )
        end)

        expect(u6).toFlushWithoutYielding()
        ;(expect(u1)).toEqual({0})
    end
)

it(
    "should work with async/await",
    function() -- Line: 50; upvalues: u4 (ref), u6 (ref), Promise (val), u5 (ref), expect (val)
        local function App() -- Line: 51; upvalues: u4 (upval), u6 (upval)
            local v1, u4_2 = u4.useState(0)

            local function someAsyncFunction() -- Line: 53; upvalues: u6 (upval), u4_2 (val)
                u6.unstable_yieldValue("stage 1")
                u6.unstable_yieldValue("stage 2")
                u4_2(1)
            end

            u4.useEffect(
                function() -- Line: 58; upvalues: u6 (upval), u4_2 (val)
                    u6.unstable_yieldValue("stage 1")
                    u6.unstable_yieldValue("stage 2")
                    u4_2(1)
                end,
                {}
            )

            return v1
        end

        Promise.try(function() -- Line: 63; upvalues: u5 (upval), u4 (upval), App (val)
            u5.act(function() -- Line: 64; upvalues: u5 (upval), u4 (upval), App (upval)
                u5.render(u4.createElement(App))
            end)
        end):await()

        ;(expect(u6)).toHaveYielded({"stage 1", "stage 2"})
        expect(u6).toFlushWithoutYielding()
        ;(expect((u5.getChildren()))).toEqual({{text = "1", hidden = false}})
    end
)