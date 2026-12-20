-- Script path: game:GetService("ReplicatedStorage").Packages._Index["roblox_react-scheduler@17.3.13"]["react-scheduler"].__tests__["Scheduler.spec"]
-- Decompile time: 80.17 ms

local Parent = script.Parent.Parent.Parent
local Error = require(Parent.LuauPolyfill).Error
local u11 = require(Parent.ReactGlobals)
local JestGlobals = require(Parent.Dev.JestGlobals)
local beforeEach = JestGlobals.beforeEach
local expect = JestGlobals.expect
local describe = JestGlobals.describe
local it = JestGlobals.it
local jest = JestGlobals.jest
local u21 = nil
local u22 = nil
local u23 = nil
local u24 = nil
local u25 = nil
local u26 = nil
local u27 = nil
local u28 = nil
local u29 = nil
local u30 = nil
local u31 = nil

local function shift(a1) -- Line: 38
    local v1 = a1[1]
    local v2 = #a1 - 1

    for i = 1, v2 do
        a1[i] = a1[i + 1]
    end

    a1[v2 + 1] = nil

    return v1
end

beforeEach(function()
    -- Line: 52
    -- upvalues: jest (val), u21 (ref), Parent (val), u22 (ref), u23 (ref), u24 (ref), u25 (ref), u26 (ref), u27 (ref)
    -- upvalues: u28 (ref), u29 (ref), u30 (ref), u31 (ref)
    jest.resetModules()

    u21 = require(Parent.Shared)
    u22 = require(script.Parent.Parent.unstable_mock)
    u23 = u22.unstable_runWithPriority
    u24 = u22.unstable_ImmediatePriority
    u25 = u22.unstable_UserBlockingPriority
    u26 = u22.unstable_NormalPriority
    u27 = u22.unstable_scheduleCallback
    u28 = u22.unstable_cancelCallback
    u29 = u22.unstable_wrapCallback
    u30 = u22.unstable_getCurrentPriorityLevel
    u31 = u22.unstable_shouldYield
end)

it(
    "flushes work incrementally",
    function() -- Line: 76; upvalues: u27 (ref), u26 (ref), u22 (ref), expect (val)
        u27(
            u26,
            function() -- Line: 77; upvalues: u22 (upval)
                u22.unstable_yieldValue("A")
            end
        )

        u27(
            u26,
            function() -- Line: 80; upvalues: u22 (upval)
                u22.unstable_yieldValue("B")
            end
        )

        u27(
            u26,
            function() -- Line: 83; upvalues: u22 (upval)
                u22.unstable_yieldValue("C")
            end
        )

        u27(
            u26,
            function() -- Line: 86; upvalues: u22 (upval)
                u22.unstable_yieldValue("D")
            end
        )

        ;(expect(u22)).toFlushAndYieldThrough({"A", "B"})
        ;(expect(u22)).toFlushAndYieldThrough({"C"})
        ;(expect(u22)).toFlushAndYield({"D"})
    end
)

it(
    "cancels work",
    function() -- Line: 95; upvalues: u27 (ref), u26 (ref), u22 (ref), u28 (ref), expect (val)
        u27(
            u26,
            function() -- Line: 96; upvalues: u22 (upval)
                u22.unstable_yieldValue("A")
            end
        )

        local v1 = u27(
            u26,
            function() -- Line: 99; upvalues: u22 (upval)
                u22.unstable_yieldValue("B")
            end
        )
        u27(
            u26,
            function() -- Line: 102; upvalues: u22 (upval)
                u22.unstable_yieldValue("C")
            end
        )

        u28(v1)
        ;(expect(u22)).toFlushAndYield({"A", "C"})
    end
)

it(
    "executes the highest priority callbacks first",
    function() -- Line: 115; upvalues: u27 (ref), u26 (ref), u22 (ref), expect (val), u25 (ref)
        u27(
            u26,
            function() -- Line: 116; upvalues: u22 (upval)
                u22.unstable_yieldValue("A")
            end
        )

        u27(
            u26,
            function() -- Line: 119; upvalues: u22 (upval)
                u22.unstable_yieldValue("B")
            end
        )

        ;(expect(u22)).toFlushAndYieldThrough({"A"})

        u27(
            u25,
            function() -- Line: 126; upvalues: u22 (upval)
                u22.unstable_yieldValue("C")
            end
        )

        u27(
            u25,
            function() -- Line: 129; upvalues: u22 (upval)
                u22.unstable_yieldValue("D")
            end
        )

        ;(expect(u22)).toFlushAndYield({"C", "D", "B"})
    end
)

it(
    "expires work",
    function() -- Line: 137; upvalues: u27 (ref), u26 (ref), u22 (ref), u25 (ref), expect (val)
        u27(
            u26,
            function(a1) -- Line: 138; upvalues: u22 (upval)
                u22.unstable_advanceTime(100)
                u22.unstable_yieldValue(string.format("A (did timeout: %s)", (tostring(a1))))
            end
        )

        u27(
            u25,
            function(a1) -- Line: 144; upvalues: u22 (upval)
                u22.unstable_advanceTime(100)
                u22.unstable_yieldValue(string.format("B (did timeout: %s)", (tostring(a1))))
            end
        )

        u27(
            u25,
            function(a1) -- Line: 150; upvalues: u22 (upval)
                u22.unstable_advanceTime(100)
                u22.unstable_yieldValue(string.format("C (did timeout: %s)", (tostring(a1))))
            end
        )

        u22.unstable_advanceTime(249)
        expect(u22).toHaveYielded({})

        u27(
            u26,
            function(a1) -- Line: 162; upvalues: u22 (upval)
                u22.unstable_advanceTime(100)
                u22.unstable_yieldValue(string.format("D (did timeout: %s)", (tostring(a1))))
            end
        )

        u27(
            u26,
            function(a1) -- Line: 168; upvalues: u22 (upval)
                u22.unstable_advanceTime(100)
                u22.unstable_yieldValue(string.format("E (did timeout: %s)", (tostring(a1))))
            end
        )

        u22.unstable_advanceTime(1)
        ;(expect(u22)).toFlushExpired({"B (did timeout: true)", "C (did timeout: true)"})
        u22.unstable_advanceTime(4600)
        ;(expect(u22)).toFlushExpired({"A (did timeout: true)"})
        ;(expect(u22)).toFlushAndYield({"D (did timeout: false)", "E (did timeout: true)"})
    end
)

it(
    "has a default expiration of ~5 seconds",
    function() -- Line: 193; upvalues: u27 (ref), u26 (ref), u22 (ref), expect (val)
        u27(
            u26,
            function() -- Line: 194; upvalues: u22 (upval)
                u22.unstable_yieldValue("A")
            end
        )

        u22.unstable_advanceTime(4999)
        expect(u22).toHaveYielded({})
        u22.unstable_advanceTime(1)
        ;(expect(u22)).toFlushExpired({"A"})
    end
)

it(
    "continues working on same task after yielding",
    function() -- Line: 205; upvalues: u27 (ref), u26 (ref), u22 (ref), u31 (ref), expect (val)
        local C
        u27(
            u26,
            function() -- Line: 206; upvalues: u22 (upval)
                u22.unstable_advanceTime(100)
                u22.unstable_yieldValue("A")
            end
        )

        u27(
            u26,
            function() -- Line: 210; upvalues: u22 (upval)
                u22.unstable_advanceTime(100)
                u22.unstable_yieldValue("B")
            end
        )

        local u8 = false
        local u9 = {{"C1", 100}, {"C2", 100}, {"C3", 100}}

        function C() -- Line: 221; upvalues: u9 (val), u22 (upval), u31 (upval), u8 (ref), C (val)
            local v1, v2, v3, v4

            while true do
                if not (#u9 > 0) then
                    break
                end

                v3 = u9
                v2 = v3[1]
                v4 = #v3 - 1

                for i = 1, v4 do
                    v3[i] = v3[i + 1]
                end

                v3[v4 + 1] = nil
                v1, v2 = unpack(v2)

                u22.unstable_advanceTime(v2)
                u22.unstable_yieldValue(v1)

                if u31() then
                    u8 = true
                    return C
                end
            end

            return nil
        end

        u27(u26, C)

        u27(
            u26,
            function() -- Line: 237; upvalues: u22 (upval)
                u22.unstable_advanceTime(100)
                u22.unstable_yieldValue("D")
            end
        )

        u27(
            u26,
            function() -- Line: 241; upvalues: u22 (upval)
                u22.unstable_advanceTime(100)
                u22.unstable_yieldValue("E")
            end
        )

        expect(u8).toBe(false)
        ;(expect(u22)).toFlushAndYieldThrough({"A", "B", "C1"})
        expect(u8).toBe(true)
        ;(expect(u22)).toFlushAndYield({"C2", "C3", "D", "E"})
    end
)

it(
    "continuation callbacks inherit the expiration of the previous callback",
    function() -- Line: 255; upvalues: u22 (ref), u31 (ref), u27 (ref), u25 (ref), expect (val)
        local work
        local u0 = {{"A", 125}, {"B", 124}, {"C", 100}, {"D", 100}}

        function work() -- Line: 262; upvalues: u0 (val), u22 (upval), u31 (upval), work (val)
            local v1, v2, v3, v4

            while true do
                if not (#u0 > 0) then
                    break
                end

                v3 = u0
                v2 = v3[1]
                v4 = #v3 - 1

                for i = 1, v4 do
                    v3[i] = v3[i + 1]
                end

                v3[v4 + 1] = nil
                v1, v2 = unpack(v2)

                u22.unstable_advanceTime(v2)
                u22.unstable_yieldValue(v1)

                if u31() then
                    return work
                end
            end

            return nil
        end

        u27(u25, work)
        ;(expect(u22)).toFlushAndYieldThrough({"A", "B"})
        u22.unstable_advanceTime(1)
        ;(expect(u22)).toFlushExpired({"C", "D"})
    end
)

it(
    "continuations are interrupted by higher priority work",
    function() -- Line: 286; upvalues: u22 (ref), u31 (ref), u27 (ref), u26 (ref), expect (val), u25 (ref)
        local work
        local u0 = {{"A", 100}, {"B", 100}, {"C", 100}, {"D", 100}}

        function work() -- Line: 293; upvalues: u0 (val), u22 (upval), u31 (upval), work (val)
            local v1, v2, v3, v4

            while true do
                if not (#u0 > 0) then
                    break
                end

                v3 = u0
                v2 = v3[1]
                v4 = #v3 - 1

                for i = 1, v4 do
                    v3[i] = v3[i + 1]
                end

                v3[v4 + 1] = nil
                v1, v2 = unpack(v2)

                u22.unstable_advanceTime(v2)
                u22.unstable_yieldValue(v1)

                if #u0 > 0 and u31() then
                    return work
                end
            end

            return nil
        end

        u27(u26, work)
        ;(expect(u22)).toFlushAndYieldThrough({"A"})

        u27(
            u25,
            function() -- Line: 308; upvalues: u22 (upval)
                u22.unstable_advanceTime(100)
                u22.unstable_yieldValue("High pri")
            end
        )

        ;(expect(u22)).toFlushAndYield({"High pri", "B", "C", "D"})
    end
)

it(
    "continuations do not block higher priority work scheduled inside an executing callback",
    function() -- Line: 319; upvalues: u22 (ref), u27 (ref), u25 (ref), u26 (ref), expect (val)
        local work
        local u0 = {{"A", 100}, {"B", 100}, {"C", 100}, {"D", 100}}

        function work() -- Line: 326; upvalues: u0 (val), u22 (upval), u27 (upval), u25 (upval), work (val)
            local v1, v2, v3

            while true do
                if not (#u0 > 0) then
                    break
                end

                v2 = u0
                v1 = v2[1]
                v3 = #v2 - 1

                for i = 1, v3 do
                    v2[i] = v2[i + 1]
                end

                v2[v3 + 1] = nil
                v2, v3 = unpack(v1)

                u22.unstable_advanceTime(v3)
                u22.unstable_yieldValue(v2)

                if v2 == "B" then
                    u22.unstable_yieldValue("Schedule high pri")

                    u27(
                        u25,
                        function() -- Line: 335; upvalues: u22 (upval)
                            u22.unstable_advanceTime(100)
                            u22.unstable_yieldValue("High pri")
                        end
                    )
                end

                if #u0 > 0 then
                    return work
                end
            end

            return nil
        end

        u27(u26, work)
        ;(expect(u22)).toFlushAndYield({"A", "B", "Schedule high pri", "High pri", "C", "D"})
    end
)

it(
    "cancelling a continuation",
    function() -- Line: 363; upvalues: u27 (ref), u26 (ref), u22 (ref), expect (val), u28 (ref)
        local v1 = u27(
            u26,
            function() -- Line: 364; upvalues: u22 (upval)
                u22.unstable_yieldValue("Yield")
                return function() -- Line: 366; upvalues: u22 (upval)
                    u22.unstable_yieldValue("Continuation")
                end
            end
        )
        ;(expect(u22)).toFlushAndYieldThrough({"Yield"})
        u28(v1)
        expect(u22).toFlushWithoutYielding()
    end
)

it(
    "top-level immediate callbacks fire in a subsequent task",
    function() -- Line: 376; upvalues: u27 (ref), u24 (ref), u22 (ref), expect (val)
        u27(
            u24,
            function() -- Line: 377; upvalues: u22 (upval)
                u22.unstable_yieldValue("A")
            end
        )

        u27(
            u24,
            function() -- Line: 380; upvalues: u22 (upval)
                u22.unstable_yieldValue("B")
            end
        )

        u27(
            u24,
            function() -- Line: 383; upvalues: u22 (upval)
                u22.unstable_yieldValue("C")
            end
        )

        u27(
            u24,
            function() -- Line: 386; upvalues: u22 (upval)
                u22.unstable_yieldValue("D")
            end
        )

        expect(u22).toHaveYielded({})
        ;(expect(u22)).toFlushExpired({"A", "B", "C", "D"})
    end
)

it(
    "nested immediate callbacks are added to the queue of immediate callbacks",
    function() -- Line: 395; upvalues: u27 (ref), u24 (ref), u22 (ref), expect (val)
        u27(
            u24,
            function() -- Line: 396; upvalues: u22 (upval)
                u22.unstable_yieldValue("A")
            end
        )

        u27(
            u24,
            function() -- Line: 399; upvalues: u22 (upval), u27 (upval), u24 (upval)
                u22.unstable_yieldValue("B")

                u27(
                    u24,
                    function() -- Line: 402; upvalues: u22 (upval)
                        u22.unstable_yieldValue("C")
                    end
                )
            end
        )

        u27(
            u24,
            function() -- Line: 406; upvalues: u22 (upval)
                u22.unstable_yieldValue("D")
            end
        )

        expect(u22).toHaveYielded({})
        ;(expect(u22)).toFlushExpired({"A", "B", "D", "C"})
    end
)

it(
    "wrapped callbacks have same signature as original callback",
    function() -- Line: 414; upvalues: u29 (ref), expect (val)
        local v1 = u29(function(...) -- Line: 415
            return {args = {...}}
        end)("a", "b")
        expect(#v1.args).toBe(2)
        ;(expect(v1.args)).toEqual({"a", "b"})
    end
)

it(
    "wrapped callbacks inherit the current priority",
    function() -- Line: 425; upvalues: u23 (ref), u26 (ref), u29 (ref), u22 (ref), u30 (ref), u25 (ref), expect (val)
        local v1 = u23(
            u26,
            function() -- Line: 426; upvalues: u29 (upval), u22 (upval), u30 (upval)
                return u29(function() -- Line: 427; upvalues: u22 (upval), u30 (upval)
                    u22.unstable_yieldValue(u30())
                end)
            end
        )
        local v2 = u23(
            u25,
            function() -- Line: 432; upvalues: u29 (upval), u22 (upval), u30 (upval)
                return u29(function() -- Line: 433; upvalues: u22 (upval), u30 (upval)
                    u22.unstable_yieldValue(u30())
                end)
            end
        )

        v1()
        ;(expect(u22)).toHaveYielded({u26})
        v2()
        ;(expect(u22)).toHaveYielded({u25})
    end
)

it(
    "wrapped callbacks inherit the current priority even when nested",
    function() -- Line: 445; upvalues: u23 (ref), u26 (ref), u29 (ref), u22 (ref), u30 (ref), u25 (ref), expect (val)
        local u0 = nil
        local u1 = nil

        u23(
            u26,
            function()
                -- Line: 449
                -- upvalues: u0 (ref), u29 (upval), u22 (upval), u30 (upval), u1 (ref), u23 (upval), u25 (upval)
                u0 = u29(function() -- Line: 450; upvalues: u22 (upval), u30 (upval)
                    u22.unstable_yieldValue(u30())
                end)
                u1 = u23(
                    u25,
                    function() -- Line: 453; upvalues: u29 (upval), u22 (upval), u30 (upval)
                        return u29(function() -- Line: 454; upvalues: u22 (upval), u30 (upval)
                            u22.unstable_yieldValue(u30())
                        end)
                    end
                )
            end
        )

        u0()
        ;(expect(u22)).toHaveYielded({u26})
        u1()
        ;(expect(u22)).toHaveYielded({u25})
    end
)

it(
    "immediate callbacks fire even if there's an error",
    function() -- Line: 467; upvalues: u27 (ref), u24 (ref), u22 (ref), Error (val), expect (val)
        u27(
            u24,
            function() -- Line: 468; upvalues: u22 (upval)
                u22.unstable_yieldValue("A")
                error("Oops A")
            end
        )

        u27(
            u24,
            function() -- Line: 472; upvalues: u22 (upval)
                u22.unstable_yieldValue("B")
            end
        )

        u27(
            u24,
            function() -- Line: 475; upvalues: u22 (upval), Error (upval)
                u22.unstable_yieldValue("C")
                error(Error.new("Oops C"))
            end
        )

        expect(function() -- Line: 480; upvalues: expect (upval), u22 (upval)
            expect(u22).toFlushExpired()
        end).toThrow("Oops A")

        ;(expect(u22)).toHaveYielded({"A"})

        expect(function() -- Line: 487; upvalues: expect (upval), u22 (upval)
            expect(u22).toFlushExpired()
        end).toThrow("Oops C")

        ;(expect(u22)).toHaveYielded({"B", "C"})
    end
)

it(
    "multiple immediate callbacks can throw and there will be an error for each one",
    function() -- Line: 495; upvalues: u27 (ref), u24 (ref), expect (val), u22 (ref)
        u27(
            u24,
            function() -- Line: 496
                error("First error")
            end
        )

        u27(
            u24,
            function() -- Line: 499
                error("Second error")
            end
        )

        expect(function() -- Line: 502; upvalues: u22 (upval)
            u22.unstable_flushAll()
        end).toThrow("First error")

        expect(function() -- Line: 506; upvalues: u22 (upval)
            u22.unstable_flushAll()
        end).toThrow("Second error")
    end
)

it(
    "exposes the current priority level",
    function() -- Line: 512; upvalues: u22 (ref), u30 (ref), u23 (ref), u24 (ref), u26 (ref), u25 (ref), expect (val)
        u22.unstable_yieldValue(u30())

        u23(
            u24,
            function() -- Line: 514; upvalues: u22 (upval), u30 (upval), u23 (upval), u26 (upval), u25 (upval)
                u22.unstable_yieldValue(u30())

                u23(
                    u26,
                    function() -- Line: 516; upvalues: u22 (upval), u30 (upval), u23 (upval), u25 (upval)
                        u22.unstable_yieldValue(u30())

                        u23(
                            u25,
                            function() -- Line: 518; upvalues: u22 (upval), u30 (upval)
                                u22.unstable_yieldValue(u30())
                            end
                        )
                    end
                )

                u22.unstable_yieldValue(u30())
            end
        )

        ;(expect(u22)).toHaveYielded({u26, u24, u26, u25, u24})
    end
)

describe(
    "delayed tasks",
    function()
        -- Line: 605
        -- upvalues: it (val), u27 (ref), u26 (ref), u22 (ref), expect (val), u25 (ref), u28 (ref), u24 (ref)
        -- upvalues: Error (val)
        it(
            "schedules a delayed task",
            function() -- Line: 606; upvalues: u27 (upval), u26 (upval), u22 (upval), expect (upval)
                u27(
                    u26,
                    function() -- Line: 607; upvalues: u22 (upval)
                        u22.unstable_yieldValue("A")
                    end,
                    {delay = 1000}
                )

                expect(u22).toFlushAndYield({})
                u22.unstable_advanceTime(999)
                expect(u22).toFlushAndYield({})
                u22.unstable_advanceTime(1)
                ;(expect(u22)).toFlushAndYield({"A"})
            end
        )

        it(
            "schedules multiple delayed tasks",
            function() -- Line: 628; upvalues: u27 (upval), u26 (upval), u22 (upval), expect (upval)
                u27(
                    u26,
                    function() -- Line: 629; upvalues: u22 (upval)
                        u22.unstable_yieldValue("C")
                    end,
                    {delay = 300}
                )

                u27(
                    u26,
                    function() -- Line: 635; upvalues: u22 (upval)
                        u22.unstable_yieldValue("B")
                    end,
                    {delay = 200}
                )

                u27(
                    u26,
                    function() -- Line: 641; upvalues: u22 (upval)
                        u22.unstable_yieldValue("D")
                    end,
                    {delay = 400}
                )

                u27(
                    u26,
                    function() -- Line: 647; upvalues: u22 (upval)
                        u22.unstable_yieldValue("A")
                    end,
                    {delay = 100}
                )

                expect(u22).toFlushAndYield({})
                u22.unstable_advanceTime(200)
                ;(expect(u22)).toFlushAndYieldThrough({"A"})
                ;(expect(u22)).toFlushAndYield({"B"})
                u22.unstable_advanceTime(200)
                ;(expect(u22)).toFlushAndYield({"C", "D"})
            end
        )

        it(
            "interleaves normal tasks and delayed tasks",
            function() -- Line: 667; upvalues: u27 (upval), u25 (upval), u22 (upval), u26 (upval), expect (upval)
                u27(
                    u25,
                    function() -- Line: 670; upvalues: u22 (upval)
                        u22.unstable_yieldValue("Timer 2")
                    end,
                    {delay = 300}
                )

                u27(
                    u25,
                    function() -- Line: 675; upvalues: u22 (upval)
                        u22.unstable_yieldValue("Timer 1")
                    end,
                    {delay = 100}
                )

                u27(
                    u26,
                    function() -- Line: 682; upvalues: u22 (upval)
                        u22.unstable_yieldValue("A")
                        u22.unstable_advanceTime(100)
                    end
                )

                u27(
                    u26,
                    function() -- Line: 686; upvalues: u22 (upval)
                        u22.unstable_yieldValue("B")
                        u22.unstable_advanceTime(100)
                    end
                )

                u27(
                    u26,
                    function() -- Line: 690; upvalues: u22 (upval)
                        u22.unstable_yieldValue("C")
                        u22.unstable_advanceTime(100)
                    end
                )

                u27(
                    u26,
                    function() -- Line: 694; upvalues: u22 (upval)
                        u22.unstable_yieldValue("D")
                        u22.unstable_advanceTime(100)
                    end
                )

                ;(expect(u22)).toFlushAndYield({"A", "Timer 1", "B", "C", "Timer 2", "D"})
            end
        )

        it(
            "interleaves delayed tasks with time-sliced tasks",
            function() -- Line: 711; upvalues: u27 (upval), u25 (upval), u22 (upval), u26 (upval), expect (upval)
                local work
                u27(
                    u25,
                    function() -- Line: 714; upvalues: u22 (upval)
                        u22.unstable_yieldValue("Timer 2")
                    end,
                    {delay = 300}
                )

                u27(
                    u25,
                    function() -- Line: 719; upvalues: u22 (upval)
                        u22.unstable_yieldValue("Timer 1")
                    end,
                    {delay = 100}
                )

                local u10 = {{"A", 100}, {"B", 100}, {"C", 100}, {"D", 100}}

                function work() -- Line: 732; upvalues: u10 (val), u22 (upval), work (val)
                    local v1, v2, v3

                    while true do
                        if not (#u10 > 0) then
                            break
                        end

                        v2 = u10
                        v1 = v2[1]
                        v3 = #v2 - 1

                        for i = 1, v3 do
                            v2[i] = v2[i + 1]
                        end

                        v2[v3 + 1] = nil
                        v2, v3 = unpack(v1)

                        u22.unstable_advanceTime(v3)
                        u22.unstable_yieldValue(v2)

                        if #u10 > 0 then
                            return work
                        end
                    end

                    return nil
                end

                u27(u26, work)
                ;(expect(u22)).toFlushAndYield({"A", "Timer 1", "B", "C", "Timer 2", "D"})
            end
        )

        it(
            "cancels a delayed task",
            function() -- Line: 759; upvalues: u27 (upval), u26 (upval), u22 (upval), expect (upval), u28 (upval)
                local v1 = {delay = 100}
                u27(
                    u26,
                    function() -- Line: 765; upvalues: u22 (upval)
                        u22.unstable_yieldValue("A")
                    end,
                    v1
                )

                local v2 = u27(
                    u26,
                    function() -- Line: 768; upvalues: u22 (upval)
                        u22.unstable_yieldValue("B")
                    end,
                    v1
                )
                local v3 = u27(
                    u26,
                    function() -- Line: 771; upvalues: u22 (upval)
                        u22.unstable_yieldValue("C")
                    end,
                    v1
                )

                expect(u22).toFlushAndYield({})
                u28(v2)
                u22.unstable_advanceTime(500)
                u28(v3)
                ;(expect(u22)).toFlushAndYield({"A"})
            end
        )

        it(
            "gracefully handles scheduled tasks that are not a function",
            function() -- Line: 787; upvalues: u27 (upval), u24 (upval), expect (upval), u22 (upval)
                u27(u24)
                expect(u22).toFlushWithoutYielding()

                u27(
                    u24,
                    {}
                )

                expect(u22).toFlushWithoutYielding()
                u27(u24, 42)
                expect(u22).toFlushWithoutYielding()
            end
        )

        it(
            "delayed tasks stringify their error",
            function() -- Line: 798; upvalues: u27 (upval), u26 (upval), u22 (upval), Error (upval), expect (upval)
                u27(
                    u26,
                    function() -- Line: 799; upvalues: u22 (upval), Error (upval)
                        u22.unstable_yieldValue("A")
                        error(Error.new("Oops A"))
                    end,
                    {delay = 100}
                )

                u22.unstable_advanceTime(100)
                expect(u22).toFlushAndThrow("Oops A")
            end
        )
    end
)

describe(
    "yield catching",
    function()
        -- Line: 811
        -- upvalues: u11 (val), describe (val), beforeEach (val), u21 (ref), it (val), u27 (ref), u26 (ref)
        -- upvalues: expect (val), u22 (ref)
        if u11.__DEV__ then
            describe(
                "when enabled",
                function()
                    -- Line: 814
                    -- upvalues: beforeEach (upval), u21 (upval), it (upval), u27 (upval), u26 (upval), expect (upval)
                    -- upvalues: u22 (upval)
                    beforeEach(function() -- Line: 815; upvalues: u21 (upval)
                        u21.ReactFeatureFlags.catchYieldingInDEV = true
                    end)

                    it(
                        "throws if a callback yields",
                        function() -- Line: 819; upvalues: u27 (upval), u26 (upval), expect (upval), u22 (upval)
                            u27(
                                u26,
                                function() -- Line: 820
                                    task.wait()
                                end
                            )

                            expect(function() -- Line: 824; upvalues: expect (upval), u22 (upval)
                                expect(u22).toFlushWithoutYielding()
                            end).toThrow("Yielding is not allowed inside components or hooks.")
                        end
                    )

                    it(
                        "throws if a continuation yields",
                        function() -- Line: 829; upvalues: u27 (upval), u26 (upval), u22 (upval), expect (upval)
                            u27(
                                u26,
                                function() -- Line: 830; upvalues: u22 (upval)
                                    u22.unstable_yieldValue("A")
                                    return function() -- Line: 832
                                        task.wait()
                                    end
                                end
                            )

                            ;(expect(u22)).toFlushAndYieldThrough({"A"})

                            expect(function() -- Line: 838; upvalues: expect (upval), u22 (upval)
                                expect(u22).toFlushWithoutYielding()
                            end).toThrow("Yielding is not allowed inside components or hooks.")
                        end
                    )
                end
            )
        end

        describe(
            "when disabled",
            function()
                -- Line: 845
                -- upvalues: beforeEach (upval), u21 (upval), it (upval), u27 (upval), u26 (upval), u22 (upval)
                -- upvalues: expect (upval)
                beforeEach(function() -- Line: 846; upvalues: u21 (upval)
                    u21.ReactFeatureFlags.catchYieldingInDEV = false
                end)

                it(
                    "does not throw if a callback yields",
                    function() -- Line: 850; upvalues: u27 (upval), u26 (upval), u22 (upval), expect (upval)
                        u27(
                            u26,
                            function() -- Line: 851; upvalues: u22 (upval)
                                task.wait()
                                u22.unstable_yieldValue("A")
                            end
                        )

                        ;(expect(u22)).toFlushAndYield({"A"})
                    end
                )

                it(
                    "does not throw if a continuation yields",
                    function() -- Line: 859; upvalues: u27 (upval), u26 (upval), u22 (upval), expect (upval)
                        u27(
                            u26,
                            function() -- Line: 860; upvalues: u22 (upval)
                                u22.unstable_yieldValue("A")
                                return function() -- Line: 862; upvalues: u22 (upval)
                                    task.wait()
                                    u22.unstable_yieldValue("B")
                                end
                            end
                        )

                        ;(expect(u22)).toFlushAndYieldThrough({"A"})
                        ;(expect(u22)).toFlushAndYield({"B"})
                    end
                )
            end
        )
    end
)