-- Script path: game:GetService("ReplicatedStorage").Packages._Index["roblox_react-reconciler@17.3.13"]["react-reconciler"].__tests__["ReactFiberSuspenseContext.roblox.spec"]
-- Decompile time: 6.68 ms

local Parent_3 = script.Parent.Parent.Parent
local JestGlobals = require(Parent_3.Dev.JestGlobals)
local expect = JestGlobals.expect
local jest = JestGlobals.jest
local beforeEach = JestGlobals.beforeEach
local describe = JestGlobals.describe
local it = JestGlobals.it
local u19 = require(script.Parent.Parent["ReactFiber.new"])
local u20 = nil

describe(
    "ReactFiberSuspenseContext",
    function()
        -- Line: 12
        -- upvalues: beforeEach (val), jest (val), u20 (ref), describe (val), u19 (val), it (val), expect (val)
        beforeEach(function() -- Line: 13; upvalues: jest (upval), u20 (upval)
            jest.resetModules()

            u20 = require(script.Parent.Parent["ReactFiberSuspenseContext.new"])
        end)

        describe(
            "suspense context stack",
            function() -- Line: 19; upvalues: beforeEach (upval), u19 (upval), u20 (upval), it (upval), expect (upval)
                local u0 = nil
                local u1 = nil
                local u2 = nil

                beforeEach(function() -- Line: 24; upvalues: u0 (ref), u1 (ref), u19 (upval), u2 (ref), u20 (upval)
                    u0 = 8
                    u1 = u19.createFiberFromText("", 0, 0)
                    u2 = u20.suspenseStackCursor
                end)

                it(
                    "pushes the context and assigns the value to the cursor",
                    function() -- Line: 30; upvalues: u20 (upval), u1 (ref), u0 (ref), expect (upval), u2 (ref)
                        u20.pushSuspenseContext(u1, u0)
                        ;(expect(u2)).toEqual({current = u0})
                    end
                )

                it(
                    "pushes and pops and sets the cursor to its initial value",
                    function() -- Line: 35; upvalues: u2 (ref), u20 (upval), u1 (ref), u0 (ref), expect (upval)
                        local current = u2.current
                        u20.pushSuspenseContext(u1, u0)
                        u20.popSuspenseContext(u1)
                        ;(expect(u2)).toEqual({current = current})
                    end
                )
            end
        )

        describe(
            "hasSuspenseContext",
            function() -- Line: 44; upvalues: it (upval), u20 (upval), expect (upval)
                it(
                    "is true for parent context and its subtree context",
                    function() -- Line: 45; upvalues: u20 (upval), expect (upval)
                        local v1 = u20.addSubtreeSuspenseContext(10000, 8)
                        expect(u20.hasSuspenseContext(v1, 8)).toBe(true)
                    end
                )

                it(
                    "is false for two different context",
                    function() -- Line: 55; upvalues: expect (upval), u20 (upval)
                        expect(u20.hasSuspenseContext(8, 16)).toBe(false)
                    end
                )
            end
        )
    end
)