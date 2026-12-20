-- Script path: game:GetService("ReplicatedStorage").Packages._Index["roblox_react@17.3.13"].react.__tests__["createSignal.spec"]
-- Decompile time: 16.37 ms

local u5 = require(script.Parent.Parent["createSignal.roblox"])
local Parent = script.Parent.Parent.Parent
local JestGlobals = require(Parent.Dev.JestGlobals)
local expect = JestGlobals.expect
local jest = JestGlobals.jest
local it = JestGlobals.it
local describe = JestGlobals.describe
local beforeEach = JestGlobals.beforeEach

it(
    "should fire subscribers and disconnect them",
    function() -- Line: 12; upvalues: u5 (val), jest (val), expect (val)
        local v1, v2 = u5()
        local u5_2 = jest.fn()
        local v3 = v1(function(...) -- Line: 16; upvalues: u5_2 (val)
            u5_2(...)
        end)

        expect(u5_2).never.toBeCalled()

        v1 = {}
        v2(1, v1, "hello")
        expect(u5_2).toBeCalledTimes(1)
        expect(u5_2).toBeCalledWith(1, v1, "hello")
        v3()
        v2()
        expect(u5_2).toBeCalledTimes(1)
    end
)

it(
    "should handle multiple subscribers",
    function() -- Line: 37; upvalues: u5 (val), jest (val), expect (val)
        local v1, v2 = u5()
        local u5_2 = jest.fn()
        local u8 = jest.fn()
        local v3 = v1(function(...) -- Line: 43; upvalues: u5_2 (val)
            u5_2(...)
        end)
        local v4 = v1(function(...) -- Line: 46; upvalues: u8 (val)
            u8(...)
        end)

        expect(u5_2).never.toBeCalled()
        expect(u8).never.toBeCalled()

        v1 = {}
        v2(v1, 67)
        expect(u5_2).toBeCalledTimes(1)
        expect(u5_2).toBeCalledWith(v1, 67)
        expect(u8).toBeCalledTimes(1)
        expect(u8).toBeCalledWith(v1, 67)
        v3()
        v2(67, v1)
        expect(u5_2).toBeCalledTimes(1)
        expect(u8).toBeCalledTimes(2)
        expect(u8).toBeCalledWith(67, v1)
        v4()
    end
)

it(
    "should stop firing a connection if disconnected mid-fire",
    function() -- Line: 75; upvalues: u5 (val), jest (val), expect (val)
        local v1, v2 = u5()
        local u3 = nil
        local u4 = nil
        local u8 = jest.fn(function() -- Line: 85; upvalues: u4 (ref)
            u4()
        end)
        local u12 = jest.fn(function() -- Line: 89; upvalues: u3 (ref)
            u3()
        end)
        u3 = (v1(function(...) -- Line: 93; upvalues: u8 (val)
            u8(...)
        end))
        u4 = (v1(function(...) -- Line: 96; upvalues: u12 (val)
            u12(...)
        end))

        v2()
        expect(#u8.mock.calls + #u12.mock.calls).toBe(1)
    end
)

describe(
    "with ReactReentrantSafeSignals",
    function() -- Line: 105; upvalues: beforeEach (val), jest (val), Parent (val), it (val), expect (val)
        local u0 = nil
        beforeEach(function() -- Line: 107; upvalues: jest (upval), Parent (upval), u0 (ref)
            jest.resetModules()

            require(Parent.Shared).ReactFeatureFlags.enableReentrantSafeSignals = true
            u0 = require(script.Parent.Parent["createSignal.roblox"])
        end)

        it(
            "defers subscribers added during a fire to the next fire",
            function() -- Line: 113; upvalues: u0 (ref), expect (upval)
                local u1, v1 = u0()
                local u3 = {}

                for i = 1, 20 do
                    u1(function(a1) -- Line: 117; upvalues: u3 (val), i (val), u1 (val)
                        table.insert(u3, "existing")

                        if a1 == 1 and i == 1 then
                            for i2 = 1, 50 do
                                u1(function() -- Line: 122; upvalues: u3 (upval)
                                    table.insert(u3, "added")
                                end)
                            end
                        end
                    end)
                end

                v1(1)

                local v2 = 0

                for j, k in u3 do
                    if k == "added" then
                        v2 = v2 + 1
                    end
                end

                expect(#u3).toBe(20)
                expect(v2).toBe(0)
                table.clear(u3)
                v1(2)
                expect(#u3).toBe(70)
            end
        )

        it(
            "keeps an outer fire going through a nested fire",
            function() -- Line: 145; upvalues: u0 (ref), jest (upval), expect (upval)
                local u1, u2 = u0()
                local u5 = jest.fn()
                local u6 = false

                u1(function() -- Line: 149; upvalues: u6 (ref), u1 (val), u5 (val), u2 (val)
                    if not u6 then
                        u6 = true
                        u1(function() -- Line: 152; upvalues: u5 (upval)
                            u5()
                        end)

                        u2()
                    end
                end)

                u2()
                expect(u5).never.toBeCalled()
                u2()
                expect(u5).toBeCalledTimes(1)
            end
        )
    end
)