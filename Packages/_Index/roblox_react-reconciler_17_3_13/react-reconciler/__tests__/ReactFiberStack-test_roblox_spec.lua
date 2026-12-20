-- Script path: game:GetService("ReplicatedStorage").Packages._Index["roblox_react-reconciler@17.3.13"]["react-reconciler"].__tests__["ReactFiberStack-test.roblox.spec"]
-- Decompile time: 7.19 ms

local Parent_3 = script.Parent.Parent.Parent
local JestGlobals = require(Parent_3.Dev.JestGlobals)
local expect = JestGlobals.expect
local describe = JestGlobals.describe
local beforeEach = JestGlobals.beforeEach
local jest = JestGlobals.jest
local it = JestGlobals.it
local u13 = nil

describe(
    "ReactFiberStack",
    function() -- Line: 11; upvalues: beforeEach (val), jest (val), u13 (ref), it (val), expect (val), describe (val)
        beforeEach(function() -- Line: 12; upvalues: jest (upval), u13 (upval)
            jest.resetModules()

            u13 = require(script.Parent.Parent["ReactFiberStack.new"])
        end)

        it(
            "creates a cursor with the given default value",
            function() -- Line: 17; upvalues: expect (upval), u13 (upval)
                local v1 = {foo = 3}
                ;(expect((u13.createCursor(v1)))).toEqual({current = v1})
            end
        )

        it(
            "initializes the stack empty",
            function() -- Line: 24; upvalues: expect (upval), u13 (upval)
                expect(u13.isEmpty()).toBe(true)
            end
        )

        describe(
            "stack manipulations",
            function() -- Line: 28; upvalues: beforeEach (upval), u13 (upval), it (upval), expect (upval)
                local u0 = nil
                local u1 = nil

                beforeEach(function() -- Line: 32; upvalues: u0 (ref), u13 (upval), u1 (ref)
                    u0 = u13.createCursor(nil)
                    u1 = {}
                end)

                it(
                    "pushes an element and the stack is not empty",
                    function() -- Line: 37; upvalues: u13 (upval), u0 (ref), u1 (ref), expect (upval)
                        u13.push(u0, true, u1)
                        expect(u13.isEmpty()).toBe(false)
                    end
                )

                it(
                    "pushes an element and assigns the value to the cursor",
                    function() -- Line: 42; upvalues: u13 (upval), u0 (ref), u1 (ref), expect (upval)
                        local v1 = {foo = 3}
                        u13.push(u0, v1, u1)
                        expect(u0.current).toEqual(v1)
                    end
                )

                it(
                    "pushes an element, pops it back and the stack is empty",
                    function() -- Line: 48; upvalues: u13 (upval), u0 (ref), u1 (ref), expect (upval)
                        u13.push(u0, true, u1)
                        u13.pop(u0, u1)
                        expect(u13.isEmpty()).toBe(true)
                    end
                )

                it(
                    "pushes an element, pops it back and the cursor has its initial value",
                    function() -- Line: 56; upvalues: u0 (ref), u13 (upval), u1 (ref), expect (upval)
                        u0.current = "foo"
                        u13.push(u0, true, u1)
                        u13.pop(u0, u1)
                        expect(u0.current).toBe("foo")
                    end
                )
            end
        )
    end
)