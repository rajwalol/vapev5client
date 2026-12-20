-- Script path: game:GetService("ReplicatedStorage").Packages._Index["roblox_react-scheduler@17.3.13"]["react-scheduler"].__tests__["TracingSubscriptions-internal.spec"]
-- Decompile time: 65.75 ms

local Parent = script.Parent.Parent.Parent
local JestGlobals = require(Parent.Dev.JestGlobals)
local beforeEach = JestGlobals.beforeEach
local expect = JestGlobals.expect
local describe = JestGlobals.describe
local it = JestGlobals.it
local jest = JestGlobals.jest
local Set = (require(Parent.LuauPolyfill)).Set

describe(
    "TracingSubscriptions",
    function()
        -- Line: 21
        -- upvalues: jest (val), Parent (val), describe (val), beforeEach (val), it (val), expect (val), Set (val)
        local u0 = nil
        local u1 = nil
        local u2 = nil
        local u3 = nil
        local u4 = nil
        local u5 = nil
        local u6 = nil
        local u7 = nil
        local u8 = nil
        local u9 = nil
        local u10 = nil
        local u11 = nil
        local u12 = nil
        local u13 = nil
        local u14 = nil
        local u15 = nil
        local u16 = nil
        local u17 = {id = 0, name = "first", timestamp = 0}
        local u18 = {id = 1, name = "second", timestamp = 0}

        local function loadModules(a1)
            -- Line: 42
            -- upvalues: jest (upval), u2 (ref), u1 (ref), Parent (upval), u0 (ref), u9 (ref), u10 (ref), u11 (ref)
            -- upvalues: u12 (ref), u13 (ref), u14 (ref), u3 (ref), u4 (ref), u5 (ref), u6 (ref), u7 (ref), u8 (ref)
            -- upvalues: u15 (ref), u16 (ref)
            local enableSchedulerTracing = a1.enableSchedulerTracing
            local autoSubscribe = if a1.autoSubscribe ~= nil then a1.autoSubscribe else true

            jest.resetModules()
            jest.useFakeTimers()

            u2 = 0
            u1 = require(Parent.Shared).ReactFeatureFlags
            u1.enableSchedulerTracing = enableSchedulerTracing
            u0 = require(Parent.Scheduler).tracing
            u9 = false
            u10 = false
            u11 = false
            u12 = false
            u13 = false
            u14 = false
            u3 = jest.fn(function() -- Line: 68; upvalues: u9 (upval)
                if u9 then
                    error("Expected error onInteractionScheduledWorkCompleted")
                end
            end)
            u4 = jest.fn(function() -- Line: 73; upvalues: u10 (upval)
                if u10 then
                    error("Expected error onInteractionTraced")
                end
            end)
            u5 = jest.fn(function() -- Line: 78; upvalues: u11 (upval)
                if u11 then
                    error("Expected error onWorkCanceled")
                end
            end)
            u6 = jest.fn(function() -- Line: 83; upvalues: u12 (upval)
                if u12 then
                    error("Expected error onWorkScheduled")
                end
            end)
            u7 = jest.fn(function() -- Line: 88; upvalues: u13 (upval)
                if u13 then
                    error("Expected error onWorkStarted")
                end
            end)
            u8 = jest.fn(function() -- Line: 93; upvalues: u14 (upval)
                if u14 then
                    error("Expected error onWorkStopped")
                end
            end)
            u15 = {
                onInteractionScheduledWorkCompleted = u3,
                onInteractionTraced = u4,
                onWorkCanceled = u5,
                onWorkScheduled = u6,
                onWorkStarted = u7,
                onWorkStopped = u8,
            }
            u16 = {
                onInteractionScheduledWorkCompleted = jest.fn(),
                onInteractionTraced = jest.fn(),
                onWorkCanceled = jest.fn(),
                onWorkScheduled = jest.fn(),
                onWorkStarted = jest.fn(),
                onWorkStopped = jest.fn(),
            }

            if autoSubscribe then
                u0.unstable_subscribe(u15)
                u0.unstable_subscribe(u16)
            end
        end

        describe(
            "enabled",
            function()
                -- Line: 121
                -- upvalues: beforeEach (upval), loadModules (val), it (upval), expect (upval), u0 (ref), u15 (ref)
                -- upvalues: u16 (ref), describe (upval), u17 (val), u2 (ref), jest (upval), u10 (ref), u18 (val)
                -- upvalues: u13 (ref), u14 (ref), u9 (ref), u7 (ref), u8 (ref), u12 (ref), u11 (ref), u5 (ref)
                -- upvalues: u3 (ref), u4 (ref), Set (upval), u6 (ref)
                beforeEach(function() -- Line: 122; upvalues: loadModules (upval)
                    return loadModules({enableSchedulerTracing = true})
                end)

                it(
                    "should lazily subscribe to tracing and unsubscribe again if there are no external subscribers",
                    function()
                        -- Line: 127
                        -- upvalues: loadModules (upval), expect (upval), u0 (upval), u15 (upval), u16 (upval)
                        loadModules({enableSchedulerTracing = true, autoSubscribe = false})
                        expect(u0.__subscriberRef.current).toBe(nil)
                        u0.unstable_subscribe(u15)
                        expect(u0.__subscriberRef.current).toBeDefined()
                        u0.unstable_subscribe(u16)
                        expect(u0.__subscriberRef.current).toBeDefined()
                        u0.unstable_unsubscribe(u16)
                        expect(u0.__subscriberRef.current).toBeDefined()
                        u0.unstable_unsubscribe(u15)
                        expect(u0.__subscriberRef.current).toBe(nil)
                    end
                )

                describe(
                    "error handling",
                    function()
                        -- Line: 140
                        -- upvalues: it (upval), u0 (upval), u17 (upval), u2 (upval), jest (upval), u10 (upval)
                        -- upvalues: expect (upval), u18 (upval), u13 (upval), u16 (upval), u14 (upval), u9 (upval)
                        -- upvalues: u7 (upval), u8 (upval), u12 (upval), u11 (upval), u5 (upval), u3 (upval)
                        it(
                            "should cover onInteractionTraced/onWorkStarted within",
                            function()
                                -- Line: 141
                                -- upvalues: u0 (upval), u17 (upval), u2 (upval), jest (upval), u10 (upval)
                                -- upvalues: expect (upval), u18 (upval), u13 (upval), u16 (upval)
                                local v1 = u2
                                u0.unstable_trace(
                                    u17.name,
                                    v1,
                                    function()
                                        -- Line: 142
                                        -- upvalues: jest (upval), u10 (upval), expect (upval), u0 (upval), u18 (upval)
                                        -- upvalues: u2 (upval), u13 (upval), u17 (upval), u16 (upval)
                                        local u2_2 = jest.fn()
                                        u10 = true

                                        expect(function()
                                            -- Line: 147
                                            -- upvalues: u0 (upval), u18 (upval), u2 (upval), u2_2 (val)
                                            return u0.unstable_trace(u18.name, u2, u2_2, 123)
                                        end).toThrow("Expected error onInteractionTraced")

                                        u10 = false
                                        expect(u2_2).toHaveBeenCalledTimes(1)

                                        u13 = true
                                        expect(function()
                                            -- Line: 158
                                            -- upvalues: u0 (upval), u18 (upval), u2 (upval), u2_2 (val)
                                            return u0.unstable_trace(u18.name, u2, u2_2, 123)
                                        end).toThrow("Expected error onWorkStarted")

                                        expect(u2_2).toHaveBeenCalledTimes(2)
                                        ;(expect((u0.unstable_getCurrent()))).toMatchInteractions({u17})
                                        expect(u16.onInteractionTraced).toHaveBeenCalledTimes(3)
                                        expect(u16.onWorkStarted).toHaveBeenCalledTimes(3)
                                    end
                                )
                            end
                        )

                        it(
                            "should cover onWorkStopped within trace",
                            function()
                                -- Line: 180
                                -- upvalues: u0 (upval), u17 (upval), u2 (upval), jest (upval), u14 (upval)
                                -- upvalues: expect (upval), u18 (upval), u16 (upval)
                                local v1 = u2
                                u0.unstable_trace(
                                    u17.name,
                                    v1,
                                    function()
                                        -- Line: 181
                                        -- upvalues: jest (upval), u0 (upval), u14 (upval), expect (upval), u18 (upval)
                                        -- upvalues: u2 (upval), u17 (upval), u16 (upval)
                                        local u0_2 = nil
                                        local u4 = jest.fn(function() -- Line: 183; upvalues: u0_2 (ref), u0 (upval)
                                            u0_2 = u0.unstable_getCurrent()._array[2]
                                        end)
                                        u14 = true

                                        expect(function()
                                            -- Line: 190
                                            -- upvalues: u0 (upval), u18 (upval), u2 (upval), u4 (val)
                                            return u0.unstable_trace(u18.name, u2, u4)
                                        end).toThrow("Expected error onWorkStopped")

                                        u14 = false
                                        ;(expect((u0.unstable_getCurrent()))).toMatchInteractions({u17})
                                        expect(u0_2.__count).toBe(0)
                                        expect(u16.onWorkStopped).toHaveBeenCalledTimes(1)
                                    end
                                )
                            end
                        )

                        it(
                            "should cover onInteractionScheduledWorkCompleted within trace",
                            function()
                                -- Line: 211
                                -- upvalues: u0 (upval), u17 (upval), u2 (upval), jest (upval), u9 (upval)
                                -- upvalues: expect (upval), u18 (upval), u16 (upval)
                                local v1 = u2
                                u0.unstable_trace(
                                    u17.name,
                                    v1,
                                    function()
                                        -- Line: 212
                                        -- upvalues: jest (upval), u9 (upval), expect (upval), u0 (upval), u18 (upval)
                                        -- upvalues: u2 (upval), u17 (upval), u16 (upval)
                                        local u2_2 = jest.fn()
                                        u9 = true

                                        expect(function()
                                            -- Line: 215
                                            -- upvalues: u0 (upval), u18 (upval), u2 (upval), u2_2 (val)
                                            return u0.unstable_trace(u18.name, u2, u2_2)
                                        end).toThrow("Expected error onInteractionScheduledWorkCompleted")

                                        u9 = false
                                        ;(expect((u0.unstable_getCurrent()))).toMatchInteractions({u17})
                                        expect(u16.onInteractionScheduledWorkCompleted).toHaveBeenCalledTimes(1)
                                    end
                                )
                            end
                        )

                        it(
                            "should cover the callback within trace",
                            function()
                                -- Line: 233
                                -- upvalues: expect (upval), u7 (upval), u8 (upval), u0 (upval), u17 (upval), u2 (upval)
                                expect(u7).never.toHaveBeenCalled()
                                expect(u8).never.toHaveBeenCalled()

                                expect(function() -- Line: 236; upvalues: u0 (upval), u17 (upval), u2 (upval)
                                    u0.unstable_trace(
                                        u17.name,
                                        u2,
                                        function() -- Line: 240
                                            error("Expected error callback")
                                        end
                                    )
                                end).toThrow("Expected error callback")

                                expect(u7).toHaveBeenCalledTimes(1)
                                expect(u8).toHaveBeenCalledTimes(1)
                            end
                        )

                        it(
                            "should cover onWorkScheduled within wrap",
                            function()
                                -- Line: 248
                                -- upvalues: u0 (upval), u17 (upval), u2 (upval), u12 (upval), expect (upval)
                                -- upvalues: u16 (upval)
                                local v1 = u2
                                u0.unstable_trace(
                                    u17.name,
                                    v1,
                                    function()
                                        -- Line: 249
                                        -- upvalues: u0 (upval), u12 (upval), expect (upval), u16 (upval)
                                        local v1 = u0.unstable_getCurrent()._array[1]
                                        local __count = v1.__count
                                        u12 = true

                                        expect(function() -- Line: 254; upvalues: u0 (upval)
                                            return u0.unstable_wrap(function() -- Line: 255
                                            end)
                                        end).toThrow("Expected error onWorkScheduled")

                                        expect(v1.__count).toBe(__count)
                                        expect(u16.onWorkScheduled).toHaveBeenCalledTimes(1)
                                    end
                                )
                            end
                        )

                        it(
                            "should cover onWorkStarted within wrap",
                            function()
                                -- Line: 261
                                -- upvalues: jest (upval), u0 (upval), u17 (upval), u2 (upval), expect (upval)
                                -- upvalues: u13 (upval), u16 (upval)
                                local u2_2 = jest.fn()
                                local u3 = nil
                                local u4 = nil
                                local v1 = u2

                                u0.unstable_trace(
                                    u17.name,
                                    v1,
                                    function() -- Line: 264; upvalues: u3 (ref), u0 (upval), u4 (ref), u2_2 (val)
                                        u3 = u0.unstable_getCurrent()._array[1]
                                        u4 = u0.unstable_wrap(u2_2)
                                    end
                                )

                                expect(u3.__count).toBe(1)

                                u13 = true
                                expect(function() -- Line: 271; upvalues: u4 (ref)
                                    u4()
                                end).toThrow("Expected error onWorkStarted")

                                expect(u2_2).toHaveBeenCalledTimes(1)
                                expect(u3.__count).toBe(0)
                                expect(u16.onWorkStarted).toHaveBeenCalledTimes(2)
                            end
                        )

                        it(
                            "should cover onWorkStopped within wrap",
                            function()
                                -- Line: 278
                                -- upvalues: u0 (upval), u17 (upval), u2 (upval), expect (upval), u18 (upval)
                                -- upvalues: jest (upval), u14 (upval), u16 (upval)
                                local v1 = u2
                                u0.unstable_trace(
                                    u17.name,
                                    v1,
                                    function()
                                        -- Line: 279
                                        -- upvalues: u0 (upval), expect (upval), u18 (upval), u2 (upval), jest (upval)
                                        -- upvalues: u14 (upval), u16 (upval)
                                        local u4 = u0.unstable_getCurrent()._array[1]
                                        expect(u4.__count).toBe(1)

                                        local u11 = nil
                                        local u12 = nil
                                        local v1 = u2

                                        u0.unstable_trace(
                                            u18.name,
                                            v1,
                                            function()
                                                -- Line: 289
                                                -- upvalues: u12 (ref), u0 (upval), expect (upval), u4 (val), u11 (ref)
                                                -- upvalues: jest (upval)
                                                u12 = u0.unstable_getCurrent()._array[2]
                                                expect(u4.__count).toBe(1)
                                                expect(u12.__count).toBe(1)

                                                u11 = u0.unstable_wrap(jest.fn())
                                                expect(u4.__count).toBe(2)
                                                expect(u12.__count).toBe(2)
                                            end
                                        )

                                        expect(u4.__count).toBe(2)
                                        expect(u12.__count).toBe(1)

                                        u14 = true
                                        expect(function() -- Line: 303; upvalues: u11 (ref)
                                            u11()
                                        end).toThrow("Expected error onWorkStopped")

                                        u14 = false
                                        ;(expect((u0.unstable_getCurrent()))).toMatchInteractions({u4})
                                        expect(u4.__count).toBe(1)
                                        expect(u12.__count).toBe(0)
                                        expect(u16.onWorkStopped).toHaveBeenCalledTimes(2)
                                    end
                                )
                            end
                        )

                        it(
                            "should cover the callback within wrap",
                            function()
                                -- Line: 316
                                -- upvalues: expect (upval), u7 (upval), u8 (upval), u0 (upval), u17 (upval), u2 (upval)
                                expect(u7).never.toHaveBeenCalled()
                                expect(u8).never.toHaveBeenCalled()

                                local u12 = nil
                                local u13 = nil
                                local v1 = u2

                                u0.unstable_trace(
                                    u17.name,
                                    v1,
                                    function() -- Line: 322; upvalues: u13 (ref), u0 (upval), u12 (ref)
                                        u13 = u0.unstable_getCurrent()._array[1]
                                        u12 = u0.unstable_wrap(function() -- Line: 325
                                            error("Expected error wrap")
                                        end)
                                    end
                                )

                                expect(u7).toHaveBeenCalledTimes(1)
                                expect(u8).toHaveBeenCalledTimes(1)

                                expect(function() -- Line: 333; upvalues: u12 (ref)
                                    u12()
                                end).toThrow("Expected error wrap")

                                expect(u7).toHaveBeenCalledTimes(2)
                                expect(u8).toHaveBeenCalledTimes(2)
                                ;(expect(u8)).toHaveBeenLastNotifiedOfWork({u13})
                            end
                        )

                        it(
                            "should cover onWorkCanceled within wrap",
                            function()
                                -- Line: 342
                                -- upvalues: u0 (upval), u17 (upval), u2 (upval), jest (upval), expect (upval)
                                -- upvalues: u11 (upval), u5 (upval), u3 (upval), u16 (upval)
                                local u0_2 = nil
                                local u1 = nil
                                local v1 = u2

                                u0.unstable_trace(
                                    u17.name,
                                    v1,
                                    function() -- Line: 344; upvalues: u0_2 (ref), u0 (upval), u1 (ref), jest (upval)
                                        u0_2 = u0.unstable_getCurrent()._array[1]
                                        u1 = u0.unstable_wrap(jest.fn())
                                    end
                                )

                                expect(u0_2.__count).toBe(1)

                                u11 = true
                                expect(function() -- Line: 351; upvalues: u1 (ref)
                                    u1.cancel()
                                end).toThrow("Expected error onWorkCanceled")

                                expect(u5).toHaveBeenCalledTimes(1)
                                expect(u0_2.__count).toBe(0)
                                expect(u3).toHaveBeenLastNotifiedOfInteraction(u17)
                                expect(u16.onWorkCanceled).toHaveBeenCalledTimes(1)
                            end
                        )
                    end
                )

                it(
                    "calls lifecycle methods for trace",
                    function()
                        -- Line: 362
                        -- upvalues: expect (upval), u4 (upval), u3 (upval), u0 (upval), u17 (upval), u2 (upval)
                        -- upvalues: u7 (upval), Set (upval), u8 (upval), u18 (upval), u6 (upval), u5 (upval)
                        expect(u4).never.toHaveBeenCalled()
                        expect(u3).never.toHaveBeenCalled()

                        local v1 = u2
                        u0.unstable_trace(
                            u17.name,
                            v1,
                            function()
                                -- Line: 365
                                -- upvalues: expect (upval), u4 (upval), u17 (upval), u3 (upval), u7 (upval)
                                -- upvalues: Set (upval), u8 (upval), u0 (upval), u18 (upval), u2 (upval)
                                expect(u4).toHaveBeenCalledTimes(1)
                                expect(u4).toHaveBeenLastNotifiedOfInteraction(u17)
                                expect(u3).never.toHaveBeenCalled()
                                expect(u7).toHaveBeenCalledTimes(1)

                                ;(expect(u7)).toHaveBeenLastNotifiedOfWork(
                                    Set.new({u17}),
                                    123
                                )

                                expect(u8).never.toHaveBeenCalled()

                                local v1 = u2
                                u0.unstable_trace(
                                    u18.name,
                                    v1,
                                    function()
                                        -- Line: 378
                                        -- upvalues: expect (upval), u4 (upval), u18 (upval), u3 (upval), u7 (upval)
                                        -- upvalues: Set (upval), u17 (upval), u8 (upval)
                                        expect(u4).toHaveBeenCalledTimes(2)
                                        expect(u4).toHaveBeenLastNotifiedOfInteraction(u18)
                                        expect(u3).never.toHaveBeenCalled()
                                        expect(u7).toHaveBeenCalledTimes(2)

                                        ;(expect(u7)).toHaveBeenLastNotifiedOfWork(
                                            Set.new({u17, u18}),
                                            123
                                        )

                                        expect(u8).never.toHaveBeenCalled()
                                    end,
                                    123
                                )

                                expect(u3).toHaveBeenCalledTimes(1)
                                expect(u3).toHaveBeenLastNotifiedOfInteraction(u18)
                                expect(u8).toHaveBeenCalledTimes(1)

                                ;(expect(u8)).toHaveBeenLastNotifiedOfWork(
                                    Set.new({u17, u18}),
                                    123
                                )
                            end,
                            123
                        )

                        expect(u3).toHaveBeenCalledTimes(2)
                        expect(u3).toHaveBeenLastNotifiedOfInteraction(u17)
                        expect(u6).never.toHaveBeenCalled()
                        expect(u5).never.toHaveBeenCalled()
                        expect(u7).toHaveBeenCalledTimes(2)
                        expect(u8).toHaveBeenCalledTimes(2)

                        ;(expect(u8)).toHaveBeenLastNotifiedOfWork(
                            Set.new({u17}),
                            123
                        )
                    end
                )

                it(
                    "calls lifecycle methods for wrap",
                    function()
                        -- Line: 414
                        -- upvalues: jest (upval), u0 (upval), u17 (upval), u2 (upval), expect (upval), u4 (upval)
                        -- upvalues: u18 (upval), u6 (upval), Set (upval), u3 (upval), u5 (upval), u7 (upval)
                        -- upvalues: u8 (upval)
                        local u2_2 = jest.fn()
                        local u3_2 = nil
                        local v1 = u2

                        u0.unstable_trace(
                            u17.name,
                            v1,
                            function()
                                -- Line: 417
                                -- upvalues: expect (upval), u4 (upval), u17 (upval), u0 (upval), u18 (upval)
                                -- upvalues: u2 (upval), u3_2 (ref), u2_2 (val), u6 (upval), Set (upval)
                                expect(u4).toHaveBeenCalledTimes(1)
                                expect(u4).toHaveBeenLastNotifiedOfInteraction(u17)

                                local v1 = u2
                                u0.unstable_trace(
                                    u18.name,
                                    v1,
                                    function()
                                        -- Line: 422
                                        -- upvalues: expect (upval), u4 (upval), u18 (upval), u3_2 (upval), u0 (upval)
                                        -- upvalues: u2_2 (upval), u6 (upval), Set (upval), u17 (upval)
                                        expect(u4).toHaveBeenCalledTimes(2)
                                        expect(u4).toHaveBeenLastNotifiedOfInteraction(u18)

                                        u3_2 = u0.unstable_wrap(u2_2, 123)
                                        expect(u6).toHaveBeenCalledTimes(1)

                                        ;(expect(u6)).toHaveBeenLastNotifiedOfWork(
                                            Set.new({u17, u18}),
                                            123
                                        )
                                    end
                                )
                            end
                        )

                        expect(u4).toHaveBeenCalledTimes(2)
                        expect(u3).never.toHaveBeenCalled()
                        u3_2()
                        expect(u2_2).toHaveBeenCalled()
                        expect(u6).toHaveBeenCalledTimes(1)
                        expect(u5).never.toHaveBeenCalled()
                        expect(u7).toHaveBeenCalledTimes(3)

                        ;(expect(u7)).toHaveBeenLastNotifiedOfWork(
                            Set.new({u17, u18}),
                            123
                        )

                        expect(u8).toHaveBeenCalledTimes(3)

                        ;(expect(u8)).toHaveBeenLastNotifiedOfWork(
                            Set.new({u17, u18}),
                            123
                        )

                        expect(u3.mock.calls[1][1]).toMatchInteraction(u17)
                        expect(u3.mock.calls[2][1]).toMatchInteraction(u18)
                    end
                )

                it(
                    "should call the correct interaction subscriber methods when a wrapped callback is canceled",
                    function()
                        -- Line: 468
                        -- upvalues: jest (upval), u0 (upval), u17 (upval), u2 (upval), u18 (upval), expect (upval)
                        -- upvalues: u4 (upval), u3 (upval), u5 (upval), u7 (upval), u8 (upval), Set (upval)
                        local u2_2 = jest.fn()
                        local u5_2 = jest.fn()
                        local u6 = nil
                        local u7_2 = nil
                        local v1 = u2

                        u0.unstable_trace(
                            u17.name,
                            v1,
                            function()
                                -- Line: 472
                                -- upvalues: u6 (ref), u0 (upval), u2_2 (val), u18 (upval), u2 (upval), u7_2 (ref)
                                -- upvalues: u5_2 (val)
                                u6 = u0.unstable_wrap(u2_2, 123)
                                local v1 = u2

                                u0.unstable_trace(
                                    u18.name,
                                    v1,
                                    function() -- Line: 477; upvalues: u7_2 (upval), u0 (upval), u5_2 (upval)
                                        u7_2 = u0.unstable_wrap(u5_2, 123)
                                    end
                                )
                            end
                        )

                        expect(u4).toHaveBeenCalledTimes(2)
                        expect(u3).never.toHaveBeenCalled()
                        expect(u5).never.toHaveBeenCalled()
                        expect(u7).toHaveBeenCalledTimes(2)
                        expect(u8).toHaveBeenCalledTimes(2)
                        u7_2:cancel()
                        expect(u3).toHaveBeenCalledTimes(1)
                        expect(u3).toHaveBeenLastNotifiedOfInteraction(u18)
                        expect(u5).toHaveBeenCalledTimes(1)

                        ;(expect(u5)).toHaveBeenLastNotifiedOfWork(
                            Set.new({u17, u18}),
                            123
                        )

                        u6:cancel()
                        expect(u3).toHaveBeenCalledTimes(2)
                        expect(u3).toHaveBeenLastNotifiedOfInteraction(u17)
                        expect(u5).toHaveBeenCalledTimes(2)

                        ;(expect(u5)).toHaveBeenLastNotifiedOfWork(
                            Set.new({u17}),
                            123
                        )

                        expect(u2_2).never.toHaveBeenCalled()
                        expect(u5_2).never.toHaveBeenCalled()
                    end
                )

                it(
                    "should not end an interaction twice if wrap is used to schedule follow up work within another wrap",
                    function()
                        -- Line: 513
                        -- upvalues: jest (upval), u0 (upval), u17 (upval), u2 (upval), expect (upval), u4 (upval)
                        -- upvalues: u3 (upval)
                        local u0_2 = nil
                        local u1 = nil
                        local u4_2 = jest.fn()
                        local u8 = jest.fn(function() -- Line: 516; upvalues: u1 (ref), u0 (upval), u4_2 (val)
                            u1 = u0.unstable_wrap(u4_2, 123)
                        end)
                        local v1 = u2

                        u0.unstable_trace(
                            u17.name,
                            v1,
                            function() -- Line: 519; upvalues: u0_2 (ref), u0 (upval), u8 (val)
                                u0_2 = u0.unstable_wrap(u8, 123)
                            end
                        )

                        expect(u4).toHaveBeenCalledTimes(1)
                        expect(u3).never.toHaveBeenCalled()
                        u0_2()
                        expect(u4).toHaveBeenCalledTimes(1)
                        expect(u3).never.toHaveBeenCalled()
                        u1()
                        expect(u4).toHaveBeenCalledTimes(1)
                        expect(u3).toHaveBeenCalledTimes(1)
                        expect(u3).toHaveBeenLastNotifiedOfInteraction(u17)
                    end
                )

                it(
                    "should not decrement the interaction count twice if a wrapped function is run twice",
                    function()
                        -- Line: 537
                        -- upvalues: jest (upval), u0 (upval), u17 (upval), u2 (upval), expect (upval), u4 (upval)
                        -- upvalues: u3 (upval)
                        local u2_2 = jest.fn()
                        local u5 = jest.fn()
                        local u6 = nil
                        local u7 = nil
                        local v1 = u2

                        u0.unstable_trace(
                            u17.name,
                            v1,
                            function() -- Line: 541; upvalues: u6 (ref), u0 (upval), u2_2 (val), u7 (ref), u5 (val)
                                u6 = u0.unstable_wrap(u2_2, 123)
                                u7 = u0.unstable_wrap(u5, 123)
                            end
                        )

                        expect(u4).toHaveBeenCalledTimes(1)
                        expect(u3).never.toHaveBeenCalled()
                        u6()
                        expect(u2_2).toHaveBeenCalledTimes(1)
                        expect(u4).toHaveBeenCalledTimes(1)
                        expect(u3).never.toHaveBeenCalled()
                        u6()
                        expect(u2_2).toHaveBeenCalledTimes(2)
                        expect(u4).toHaveBeenCalledTimes(1)
                        expect(u3).never.toHaveBeenCalled()
                        u7()
                        expect(u4).toHaveBeenCalledTimes(1)
                        expect(u3).toHaveBeenCalledTimes(1)
                        expect(u3).toHaveBeenLastNotifiedOfInteraction(u17)
                    end
                )

                it(
                    "should unsubscribe",
                    function()
                        -- Line: 563
                        -- upvalues: u0 (upval), u15 (upval), u17 (upval), u2 (upval), expect (upval), u4 (upval)
                        u0.unstable_unsubscribe(u15)

                        u0.unstable_trace(
                            u17.name,
                            u2,
                            function() -- Line: 565
                            end
                        )

                        expect(u4).never.toHaveBeenCalled()
                    end
                )
            end
        )

        describe(
            "disabled",
            function() -- Line: 569; upvalues: beforeEach (upval), loadModules (val), it (upval)
                beforeEach(function() -- Line: 570; upvalues: loadModules (upval)
                    return loadModules({enableSchedulerTracing = false})
                end)

                it(
                    "TODO - we need at least one test for JestRoblox not to throw",
                    function() -- Line: 574
                    end
                )
            end
        )
    end
)