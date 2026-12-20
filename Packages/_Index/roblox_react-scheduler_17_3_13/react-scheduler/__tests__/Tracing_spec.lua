-- Script path: game:GetService("ReplicatedStorage").Packages._Index["roblox_react-scheduler@17.3.13"]["react-scheduler"].__tests__["Tracing.spec"]
-- Decompile time: 6.38 ms

local Parent = script.Parent.Parent.Parent
local JestGlobals = require(Parent.Dev.JestGlobals)
local beforeEach = JestGlobals.beforeEach
local describe = JestGlobals.describe
local it = JestGlobals.it
local jest = JestGlobals.jest

describe(
    "Tracing",
    function() -- Line: 18; upvalues: Parent (val), beforeEach (val), jest (val), it (val)
        local expect = require(Parent.Dev.JestGlobals).expect
        local u6 = nil

        beforeEach(function() -- Line: 24; upvalues: jest (upval), u6 (ref), Parent (upval)
            jest.resetModules()

            u6 = require(Parent.Scheduler).tracing
        end)

        it(
            "should return the value of a traced function",
            function() -- Line: 30; upvalues: expect (val), u6 (ref)
                expect(
                    u6.unstable_trace(
                        "arbitrary",
                        0,
                        function() -- Line: 31
                            return 123
                        end
                    )
                ).toBe(123)
            end
        )

        it(
            "should return the value of a wrapped function",
            function() -- Line: 36; upvalues: u6 (ref), expect (val)
                local u0 = nil
                u6.unstable_trace(
                    "arbitrary",
                    0,
                    function() -- Line: 38; upvalues: u0 (ref), u6 (upval)
                        u0 = u6.unstable_wrap(function() -- Line: 39
                            return 123
                        end)
                    end
                )

                expect(u0()).toBe(123)
            end
        )

        it(
            "should execute traced callbacks",
            function() -- Line: 46; upvalues: u6 (ref), expect (val)
                local u0 = false
                u6.unstable_trace(
                    "some event",
                    0,
                    function() -- Line: 49; upvalues: u0 (ref)
                        u0 = true
                    end
                )

                expect(u0).toBe(true)
            end
        )

        it(
            "should return the value of a clear function",
            function() -- Line: 56; upvalues: expect (val), u6 (ref)
                expect(
                    u6.unstable_clear(function() -- Line: 57
                        return 123
                    end)
                ).toBe(123)
            end
        )

        it(
            "should execute wrapped callbacks",
            function() -- Line: 62; upvalues: u6 (ref), expect (val)
                local u0 = false
                u6.unstable_wrap(function() -- Line: 64; upvalues: u0 (ref)
                    u0 = true
                end)()

                expect(u0).toBe(true)
            end
        )
    end
)