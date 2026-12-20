-- Script path: game:GetService("ReplicatedStorage").Packages._Index["roblox_react-scheduler@17.3.13"]["react-scheduler"].__tests__["SchedulerProfiling.spec"]
-- Decompile time: 39.74 ms

local Parent_3 = script.Parent.Parent.Parent
local JestGlobals = require(Parent_3.Dev.JestGlobals)
local beforeEach = JestGlobals.beforeEach
local expect = JestGlobals.expect
local describe = JestGlobals.describe
local it = JestGlobals.it
local jest = JestGlobals.jest
local u13 = nil
local u14 = nil
local u15 = nil
local u16 = nil
local u17 = nil
local u18 = nil
local u19 = nil
local u20 = nil

local function priorityLevelToString(a1) -- Line: 28; upvalues: u14 (ref), u15 (ref), u16 (ref), u17 (ref), u18 (ref)
    if a1 == u14 then
        return "Immediate"
    end

    if a1 == u15 then
        return "User-blocking"
    end

    if a1 == u16 then
        return "Normal"
    end

    if a1 == u17 then
        return "Low"
    end

    if a1 == u18 then
        return "Idle"
    end

    return nil
end

describe(
    "Scheduler",
    function()
        -- Line: 43
        -- upvalues: it (val), u13 (ref), expect (val), beforeEach (val), jest (val), u14 (ref), u15 (ref), u16 (ref)
        -- upvalues: u17 (ref), u18 (ref), u19 (ref), u20 (ref)
        it(
            "profiling APIs are not available",
            function() -- Line: 44; upvalues: u13 (upval), expect (upval)
                local SchedulerFeatureFlags = require(script.Parent.Parent.SchedulerFeatureFlags)
                SchedulerFeatureFlags.enableProfiling = false
                u13 = require(script.Parent.Parent.Scheduler)()

                expect(u13.unstable_Profiling).toBe(nil)
            end
        )

        beforeEach(function()
            -- Line: 51
            -- upvalues: jest (upval), u13 (upval), u14 (upval), u15 (upval), u16 (upval), u17 (upval), u18 (upval)
            -- upvalues: u19 (upval), u20 (upval)
            jest.resetModules()
            jest.useFakeTimers()

            local SchedulerFeatureFlags = require(script.Parent.Parent.SchedulerFeatureFlags)
            SchedulerFeatureFlags.enableProfiling = true
            u13 = require(script.Parent.Parent.unstable_mock)
            u14 = u13.unstable_ImmediatePriority
            u15 = u13.unstable_UserBlockingPriority
            u16 = u13.unstable_NormalPriority
            u17 = u13.unstable_LowPriority
            u18 = u13.unstable_IdlePriority
            u19 = u13.unstable_scheduleCallback
            u20 = u13.unstable_cancelCallback
        end)

        local function stopProfilingAndPrintFlamegraph()
            -- Line: 79
            -- upvalues: u13 (upval), u14 (upval), u15 (upval), u16 (upval), u17 (upval), u18 (upval)
            local format, id, priorityLevel, v1, v2, v3, v4, v5, v6, v7, v8
            local v9 = u13.unstable_Profiling.stopLoggingProfilingEvents()

            if v9 == nil then
                return "(empty profile)"
            end

            local v10 = {table.unpack(v9)}
            v9 = {}
            local v11 = {}
            local v12 = true
            local v13 = 1

            while v13 <= #v10 do
                v5 = v10[v13][1]
                v6 = v10[v13][2]

                if v5 == 0 then
                    break
                end

                if v5 == 1 then
                    v7 = v10[v13][3]
                    v9[v7] = {
                        end_ = -1,
                        id = v7,
                        priorityLevel = v10[v13][4],
                        start = v6,
                        runs = {},
                    }
                    v13 = v13 + 1
                elseif v5 == 2 then
                    if v12 then
                        error("Task cannot Complete outside the work loop.")
                    end

                    v8 = v9[v10[v13][3]]

                    if v8 == nil then
                        error("Task does not exist.")
                    end

                    v8.end_ = v6
                    v8.exitStatus = "completed"
                    v13 = v13 + 1
                elseif v5 == 3 then
                    if v12 then
                        error("Task cannot Error outside the work loop.")
                    end

                    v8 = v9[v10[v13][3]]

                    if v8 == nil then
                        error("Task does not exist.")
                    end

                    v8.end_ = v6
                    v8.exitStatus = "errored"
                    v13 = v13 + 1
                elseif v5 == 4 then
                    v8 = v9[v10[v13][3]]

                    if v8 == nil then
                        error("Task does not exist.")
                    end

                    v8.end_ = v6
                    v8.exitStatus = "canceled"
                    v13 = v13 + 1
                elseif v5 == 5 or v5 == 6 then
                    if v12 then
                        error("Task cannot Run or Yield outside the work loop.")
                    end

                    v8 = v9[v10[v13][3]]

                    if v8 == nil then
                        error("Task does not exist.")
                    end

                    table.insert(v8.runs, v6)

                    v13 = v13 + 1
                elseif v5 == 7 then
                    if v12 then
                        error("Scheduler cannot Suspend outside the work loop.")
                    end

                    v12 = true
                    table.insert(v11, v6)

                    v13 = v13 + 1
                elseif v5 ~= 8 then
                    error("Unknown instruction type: " + v5)
                else
                    if not v12 then
                        error("Scheduler cannot Resume inside the work loop.")
                    end

                    v12 = false
                    table.insert(v11, v6)

                    v13 = v13 + 1
                end
            end

            v13 = ""
            v12 = ""
            v5 = true
            v7 = nil
            v8 = nil

            for i, j in v11, v7, v8 do
                v1 = j / 50000 - string.len(v12)

                for k = 1, v1 do
                    v12 = v12 .. (if not v5 then "_" else "X")
                end

                v5 = not v5
            end

            v13 = v13 .. "!!! Main thread              " .. "│" .. v12 .. "\n"
            v12 = {}

            for n, m in v9 do
                table.insert(v12, m)
            end

            table.sort(
                v12,
                function(a1, a2) -- Line: 193
                    return a1.priorityLevel < a2.priorityLevel
                end
            )

            v7 = nil
            v8 = nil

            for i5, i6 in v12, v7, v8 do
                if i6.label ~= nil then end

                format = string.format
                id = i6.id
                priorityLevel = i6.priorityLevel
                v11 = format("Task %d [%s]", id, if priorityLevel ~= u14 then if priorityLevel ~= u15 then if priorityLevel ~= u16 then if priorityLevel ~= u17 then if priorityLevel ~= u18 then nil else "Idle" else "Low" else "Normal" else "User-blocking" else "Immediate")
                v1 = 30 - string.len(v11) - 1

                for i7 = 1, v1 do
                    v11 = v11 .. " "
                end

                v9 = ""
                v1 = i6.start / 50000

                for i8 = 1, v1 do
                    v9 = v9 .. " "
                end

                v1 = false
                v2 = nil
                v3 = nil

                for i9, i10 in i6.runs, v2, v3 do
                    v4 = i10 / 50000 - string.len(v9)

                    for i11 = 1, v4 do
                        v9 = v9 .. (if not v1 then "_" else "X")
                    end

                    v1 = not v1
                end

                v2 = i6.end_ / 50000 - string.len(v9)

                for i12 = 1, v2 do
                    v9 = v9 .. (if not v1 then "_" else "X")
                end

                if i6.exitStatus ~= "completed" then
                    v9 = v9 .. "O " .. (i6.exitStatus or "")
                end

                v13 = v13 .. v11 .. "│" .. v9 .. "\n"
            end

            return "\n" .. v13
        end

        it(
            "creates a basic flamegraph",
            function()
                -- Line: 250
                -- upvalues: u13 (upval), u19 (upval), u16 (upval), u15 (upval), expect (upval)
                -- upvalues: stopProfilingAndPrintFlamegraph (val)
                u13.unstable_Profiling.startLoggingProfilingEvents()
                u13.unstable_advanceTime(100)

                u19(
                    u16,
                    function() -- Line: 253; upvalues: u13 (upval), u19 (upval), u15 (upval)
                        u13.unstable_advanceTime(300)
                        u13.unstable_yieldValue("Yield 1")

                        u19(
                            u15,
                            function() -- Line: 256; upvalues: u13 (upval)
                                u13.unstable_yieldValue("Yield 2")
                                u13.unstable_advanceTime(300)
                            end,
                            {label = "Bar"}
                        )

                        u13.unstable_advanceTime(100)
                        u13.unstable_yieldValue("Yield 3")

                        return function() -- Line: 264; upvalues: u13 (upval)
                            u13.unstable_yieldValue("Yield 4")
                            u13.unstable_advanceTime(300)
                        end
                    end,
                    {label = "Foo"}
                )

                ;(expect(u13)).toFlushAndYieldThrough({"Yield 1", "Yield 3"})
                u13.unstable_advanceTime(100)
                ;(expect(u13)).toFlushAndYield({"Yield 2", "Yield 4"})
                expect((stopProfilingAndPrintFlamegraph())).toEqual("\n!!! Main thread              │XX________XX____________\nTask 2 [User-blocking]       │        ____XXXXXX\nTask 1 [Normal]              │  XXXXXXXX________XXXXXX\n")
            end
        )

        it(
            "marks when a Task is canceled",
            function()
                -- Line: 281
                -- upvalues: u13 (upval), u19 (upval), u16 (upval), expect (upval), u20 (upval)
                -- upvalues: stopProfilingAndPrintFlamegraph (val)
                u13.unstable_Profiling.startLoggingProfilingEvents()

                local v1 = u19(
                    u16,
                    function() -- Line: 283; upvalues: u13 (upval)
                        u13.unstable_yieldValue("Yield 1")
                        u13.unstable_advanceTime(300)
                        u13.unstable_yieldValue("Yield 2")

                        return function() -- Line: 287; upvalues: u13 (upval)
                            u13.unstable_yieldValue("Continuation")
                            u13.unstable_advanceTime(200)
                        end
                    end
                )
                ;(expect(u13)).toFlushAndYieldThrough({"Yield 1", "Yield 2"})
                u13.unstable_advanceTime(100)
                u20(v1)
                u13.unstable_advanceTime(1000)
                expect(u13).toFlushWithoutYielding()
                expect((stopProfilingAndPrintFlamegraph())).toEqual("\n!!! Main thread              │______XXXXXXXXXXXXXXXXXXXXXX\nTask 1 [Normal]              │XXXXXX__O canceled\n")
            end
        )

        it(
            "marks when a task errors",
            function()
                -- Line: 303
                -- upvalues: u13 (upval), u19 (upval), u16 (upval), expect (upval)
                -- upvalues: stopProfilingAndPrintFlamegraph (val)
                u13.unstable_Profiling.startLoggingProfilingEvents()

                u19(
                    u16,
                    function() -- Line: 305; upvalues: u13 (upval)
                        u13.unstable_advanceTime(300)
                        error("Oops")
                    end
                )

                expect(u13).toFlushAndThrow("Oops")
                u13.unstable_advanceTime(100)
                u13.unstable_advanceTime(1000)
                expect(u13).toFlushWithoutYielding()
                expect((stopProfilingAndPrintFlamegraph())).toEqual("\n!!! Main thread              │______XXXXXXXXXXXXXXXXXXXXXX\nTask 1 [Normal]              │XXXXXXO errored\n")
            end
        )

        it(
            "marks when multiple tasks are canceled",
            function()
                -- Line: 320
                -- upvalues: u13 (upval), u19 (upval), u16 (upval), expect (upval), u20 (upval)
                -- upvalues: stopProfilingAndPrintFlamegraph (val)
                u13.unstable_Profiling.startLoggingProfilingEvents()

                local v1 = u19(
                    u16,
                    function() -- Line: 322; upvalues: u13 (upval)
                        u13.unstable_yieldValue("Yield 1")
                        u13.unstable_advanceTime(300)
                        u13.unstable_yieldValue("Yield 2")

                        return function() -- Line: 326; upvalues: u13 (upval)
                            u13.unstable_yieldValue("Continuation")
                            u13.unstable_advanceTime(200)
                        end
                    end
                )
                local v2 = u19(
                    u16,
                    function() -- Line: 331; upvalues: u13 (upval)
                        u13.unstable_yieldValue("Yield 3")
                        u13.unstable_advanceTime(300)
                        u13.unstable_yieldValue("Yield 4")

                        return function() -- Line: 335; upvalues: u13 (upval)
                            u13.unstable_yieldValue("Continuation")
                            u13.unstable_advanceTime(200)
                        end
                    end
                )

                ;(expect(u13)).toFlushAndYieldThrough({"Yield 1", "Yield 2"})
                u13.unstable_advanceTime(100)
                u20(v1)
                u20(v2)
                u13.unstable_advanceTime(1000)
                expect(u13).toFlushWithoutYielding()
                expect((stopProfilingAndPrintFlamegraph())).toEqual("\n!!! Main thread              │______XXXXXXXXXXXXXXXXXXXXXX\nTask 1 [Normal]              │XXXXXX__O canceled\nTask 2 [Normal]              │________O canceled\n")
            end
        )

        it(
            "handles cancelling a task_ that already finished",
            function()
                -- Line: 353
                -- upvalues: u13 (upval), u19 (upval), u16 (upval), expect (upval), u20 (upval)
                -- upvalues: stopProfilingAndPrintFlamegraph (val)
                u13.unstable_Profiling.startLoggingProfilingEvents()

                local v1 = u19(
                    u16,
                    function() -- Line: 355; upvalues: u13 (upval)
                        u13.unstable_yieldValue("A")
                        u13.unstable_advanceTime(1000)
                    end
                )
                ;(expect(u13)).toFlushAndYield({"A"})
                u20(v1)
                expect((stopProfilingAndPrintFlamegraph())).toEqual("\n!!! Main thread              │____________________\nTask 1 [Normal]              │XXXXXXXXXXXXXXXXXXXX\n")
            end
        )

        it(
            "handles cancelling a task multiple times",
            function()
                -- Line: 368
                -- upvalues: u13 (upval), u19 (upval), u16 (upval), u20 (upval), expect (upval)
                -- upvalues: stopProfilingAndPrintFlamegraph (val)
                u13.unstable_Profiling.startLoggingProfilingEvents()

                u19(
                    u16,
                    function() -- Line: 370; upvalues: u13 (upval)
                        u13.unstable_yieldValue("A")
                        u13.unstable_advanceTime(1000)
                    end,
                    {label = "A"}
                )

                u13.unstable_advanceTime(200)

                local v1 = u19(
                    u16,
                    function() -- Line: 377; upvalues: u13 (upval)
                        u13.unstable_yieldValue("B")
                        u13.unstable_advanceTime(1000)
                    end,
                    {label = "B"}
                )
                u13.unstable_advanceTime(400)
                u20(v1)
                u20(v1)
                u20(v1)
                ;(expect(u13)).toFlushAndYield({"A"})
                expect((stopProfilingAndPrintFlamegraph())).toEqual("\n!!! Main thread              │XXXXXXXXXXXX____________________\nTask 1 [Normal]              │____________XXXXXXXXXXXXXXXXXXXX\nTask 2 [Normal]              │    ________O canceled\n")
            end
        )

        it(
            "handles delayed tasks",
            function()
                -- Line: 395
                -- upvalues: u13 (upval), u19 (upval), u16 (upval), expect (upval)
                -- upvalues: stopProfilingAndPrintFlamegraph (val)
                u13.unstable_Profiling.startLoggingProfilingEvents()

                u19(
                    u16,
                    function() -- Line: 397; upvalues: u13 (upval)
                        u13.unstable_advanceTime(1000)
                        u13.unstable_yieldValue("A")
                    end,
                    {delay = 1000}
                )

                expect(u13).toFlushWithoutYielding()
                u13.unstable_advanceTime(1000)
                ;(expect(u13)).toFlushAndYield({"A"})
                expect((stopProfilingAndPrintFlamegraph())).toEqual("\n!!! Main thread              │XXXXXXXXXXXXXXXXXXXX____________________\nTask 1 [Normal]              │                    XXXXXXXXXXXXXXXXXXXX\n")
            end
        )

        it(
            "handles cancelling a delayed Task",
            function()
                -- Line: 412
                -- upvalues: u13 (upval), u19 (upval), u16 (upval), u20 (upval), expect (upval)
                -- upvalues: stopProfilingAndPrintFlamegraph (val)
                u13.unstable_Profiling.startLoggingProfilingEvents()

                local v1 = u19(
                    u16,
                    function() -- Line: 414; upvalues: u13 (upval)
                        return u13.unstable_yieldValue("A")
                    end,
                    {delay = 1000}
                )
                u20(v1)
                expect(u13).toFlushWithoutYielding()
                expect((stopProfilingAndPrintFlamegraph())).toEqual("\n!!! Main thread              │\n")
            end
        )

        it(
            "automatically stops profiling and warns if event log gets too big",
            function()
                -- Line: 426
                -- upvalues: u13 (upval), expect (upval), u19 (upval), u16 (upval), u20 (upval)
                -- upvalues: stopProfilingAndPrintFlamegraph (val)
                u13.unstable_Profiling.startLoggingProfilingEvents()

                local u4 = 1
                expect(function()
                    -- Line: 433
                    -- upvalues: u4 (ref), u19 (upval), u16 (upval), u20 (upval), expect (upval), u13 (upval)
                    local v1

                    while u4 < 41000 do
                        u4 = u4 + 1
                        v1 = u19(
                            u16,
                            function() -- Line: 436
                                return {}
                            end
                        )

                        u20(v1)
                        expect(u13).toFlushAndYield({})
                    end
                end).toErrorDev(
                    "Event log exceeded maximum size",
                    {withoutStack = true}
                )

                expect((stopProfilingAndPrintFlamegraph())).toEqual("(empty profile)")
                u13.unstable_Profiling.startLoggingProfilingEvents()

                u19(
                    u16,
                    function() -- Line: 445; upvalues: u13 (upval)
                        u13.unstable_advanceTime(1000)
                    end
                )

                expect(u13).toFlushAndYield({})
                expect((stopProfilingAndPrintFlamegraph())).toEqual("\n!!! Main thread              │____________________\nTask 41000 [Normal]          │XXXXXXXXXXXXXXXXXXXX\n")
            end
        )
    end
)