-- Script path: game:GetService("ReplicatedStorage").Packages._Index["roblox_react-scheduler@17.3.13"]["react-scheduler"].__tests__["SchedulerNoDOM.spec"]
-- Decompile time: 9.44 ms

local Parent_3 = script.Parent.Parent.Parent
local JestGlobals = require(Parent_3.Dev.JestGlobals)
local beforeEach = JestGlobals.beforeEach
local expect = JestGlobals.expect
local it = JestGlobals.it
local jest = JestGlobals.jest
local u12 = nil
local u13 = nil
local u14 = nil
local u15 = nil
local u16 = nil
local u17 = nil

beforeEach(function()
    -- Line: 25
    -- upvalues: jest (val), u12 (ref), u13 (ref), u14 (ref), u15 (ref), u16 (ref), u17 (ref)
    jest.resetModules()
    jest.useFakeTimers()

    local v1 = require(script.Parent.Parent.Scheduler)()
    u12 = v1.unstable_scheduleCallback
    u13 = v1.unstable_setSchedulerFlags
    u14 = v1.unstable_getSchedulerFlags
    u15 = v1.unstable_ImmediatePriority
    u16 = v1.unstable_UserBlockingPriority
    u17 = v1.unstable_NormalPriority
end)

it(
    "runAllTimers flushes all scheduled callbacks",
    function() -- Line: 38; upvalues: u12 (ref), u17 (ref), expect (val), jest (val)
        local u0 = {}
        u12(
            u17,
            function() -- Line: 40; upvalues: u0 (val)
                table.insert(u0, "A")
            end
        )

        u12(
            u17,
            function() -- Line: 43; upvalues: u0 (val)
                table.insert(u0, "B")
            end
        )

        u12(
            u17,
            function() -- Line: 46; upvalues: u0 (val)
                table.insert(u0, "C")
            end
        )

        expect(u0).toEqual({})
        jest.runAllTimers()
        ;(expect(u0)).toEqual({"A", "B", "C"})
    end
)

it(
    "executes callbacks in order of priority",
    function() -- Line: 57; upvalues: u12 (ref), u17 (ref), u16 (ref), expect (val), jest (val)
        local u0 = {}
        u12(
            u17,
            function() -- Line: 60; upvalues: u0 (val)
                table.insert(u0, "A")
            end
        )

        u12(
            u17,
            function() -- Line: 63; upvalues: u0 (val)
                table.insert(u0, "B")
            end
        )

        u12(
            u16,
            function() -- Line: 66; upvalues: u0 (val)
                table.insert(u0, "C")
            end
        )

        u12(
            u16,
            function() -- Line: 69; upvalues: u0 (val)
                table.insert(u0, "D")
            end
        )

        expect(u0).toEqual({})
        jest.runAllTimers()
        ;(expect(u0)).toEqual({"C", "D", "A", "B"})
    end
)

it(
    "handles errors",
    function() -- Line: 78; upvalues: u12 (ref), u15 (ref), expect (val), jest (val)
        local u0 = {}
        u12(
            u15,
            function() -- Line: 81; upvalues: u0 (ref)
                table.insert(u0, "A")
                error("Oops A")
            end
        )

        u12(
            u15,
            function() -- Line: 85; upvalues: u0 (ref)
                table.insert(u0, "B")
            end
        )

        u12(
            u15,
            function() -- Line: 88; upvalues: u0 (ref)
                table.insert(u0, "C")
                error("Oops C")
            end
        )

        expect(jest.runAllTimers).toThrow("Oops A")
        ;(expect(u0)).toEqual({"A"})

        u0 = {}
        expect(function() -- Line: 100; upvalues: jest (upval)
            jest.runAllTimers()
        end).toThrow("Oops C")

        ;(expect(u0)).toEqual({"B", "C"})
    end
)

it(
    "updates scheduler frame-rate flags at runtime",
    function() -- Line: 106; upvalues: u13 (ref), u14 (ref), expect (val)
        u13({desiredFrameRate = 45, minimumFrameRate = 15})

        local v1 = u14()
        expect(v1.desiredFrameRate).toBe(45)
        expect(v1.minimumFrameRate).toBe(15)
    end
)