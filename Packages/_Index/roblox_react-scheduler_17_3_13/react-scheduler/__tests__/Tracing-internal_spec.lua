-- Script path: game:GetService("ReplicatedStorage").Packages._Index["roblox_react-scheduler@17.3.13"]["react-scheduler"].__tests__["Tracing-internal.spec"]
-- Decompile time: 47.43 ms

local Parent = script.Parent.Parent.Parent
local JestGlobals = require(Parent.Dev.JestGlobals)
local beforeEach = JestGlobals.beforeEach
local expect = JestGlobals.expect
local describe = JestGlobals.describe
local it = JestGlobals.it
local jest = JestGlobals.jest
local Set = (require(Parent.LuauPolyfill)).Set

describe(
    "Tracing",
    function()
        -- Line: 21
        -- upvalues: jest (val), Parent (val), describe (val), beforeEach (val), it (val), expect (val), Set (val)
        local u0 = nil
        local u1 = nil
        local u2 = nil
        local u3 = nil

        local function loadModules(a1)
            -- Line: 28
            -- upvalues: jest (upval), u3 (ref), u2 (ref), u1 (ref), Parent (upval), u0 (ref)
            local enableSchedulerTracing = a1.enableSchedulerTracing
            jest.resetModules()
            jest.useFakeTimers()

            u3 = os.time
            u2 = jest.advanceTimersByTime
            u1 = require(Parent.Shared).ReactFeatureFlags
            u1.enableSchedulerTracing = enableSchedulerTracing
            u0 = require(Parent.Scheduler).tracing
        end

        describe(
            "enableSchedulerTracing enabled",
            function()
                -- Line: 43
                -- upvalues: beforeEach (upval), jest (upval), u3 (ref), u2 (ref), u1 (ref), Parent (upval), u0 (ref)
                -- upvalues: it (upval), expect (upval), describe (upval), Set (upval)
                beforeEach(function()
                    -- Line: 44
                    -- upvalues: jest (upval), u3 (upval), u2 (upval), u1 (upval), Parent (upval), u0 (upval)
                    local v1 = {enableSchedulerTracing = true}
                    local enableSchedulerTracing = v1.enableSchedulerTracing

                    jest.resetModules()
                    jest.useFakeTimers()

                    u3 = os.time
                    u2 = jest.advanceTimersByTime
                    u1 = require(Parent.Shared).ReactFeatureFlags
                    u1.enableSchedulerTracing = enableSchedulerTracing
                    u0 = require(Parent.Scheduler).tracing
                end)

                it(
                    "should return the value of a traced function",
                    function() -- Line: 48; upvalues: expect (upval), u0 (upval), u3 (upval)
                        expect(
                            u0.unstable_trace(
                                "arbitrary",
                                u3(),
                                function() -- Line: 50
                                    return 123
                                end
                            )
                        ).toBe(123)
                    end
                )

                it(
                    "should return the value of a clear function",
                    function() -- Line: 56; upvalues: expect (upval), u0 (upval)
                        expect(
                            u0.unstable_clear(function() -- Line: 57
                                return 123
                            end)
                        ).toBe(123)
                    end
                )

                it(
                    "should return the value of a wrapped function",
                    function() -- Line: 62; upvalues: u0 (upval), u3 (upval), jest (upval), expect (upval)
                        local u0_2 = nil
                        u0.unstable_trace(
                            "arbitrary",
                            u3(),
                            function() -- Line: 64; upvalues: u0_2 (ref), u0 (upval)
                                u0_2 = u0.unstable_wrap(function() -- Line: 65
                                    return 123
                                end)
                            end
                        )

                        jest.runAllTimers()
                        expect(u0_2()).toBe(123)
                    end
                )

                it(
                    "should pass arguments through to a wrapped function",
                    function() -- Line: 74; upvalues: u0 (upval), u3 (upval), expect (upval), jest (upval)
                        local u0_2 = nil
                        local u1 = false

                        u0.unstable_trace(
                            "arbitrary",
                            u3(),
                            function() -- Line: 77; upvalues: u0_2 (ref), u0 (upval), expect (upval), u1 (ref)
                                u0_2 = u0.unstable_wrap(function(a1, a2)
                                    -- Line: 78
                                    -- upvalues: expect (upval), u1 (upval)
                                    expect(a1).toBe("foo")
                                    expect(a2).toBe("bar")

                                    u1 = true
                                end)
                            end
                        )

                        u0_2("foo", "bar")
                        jest.runAllTimers()
                        expect(u1).toBe(true)
                    end
                )

                it(
                    "should return an empty set when outside of a traced event",
                    function() -- Line: 89; upvalues: expect (upval), u0 (upval)
                        expect(u0.unstable_getCurrent()).toContainNoInteractions()
                    end
                )

                it(
                    "should report the traced interaction from within the trace callback",
                    function() -- Line: 95; upvalues: u2 (upval), u0 (upval), u3 (upval), expect (upval)
                        local u0_2 = false
                        u2(100)

                        u0.unstable_trace(
                            "some event",
                            u3(),
                            function() -- Line: 99; upvalues: u0 (upval), expect (upval), u0_2 (ref)
                                local v1 = u0.unstable_getCurrent()
                                ;(expect(v1)).toMatchInteractions({{name = "some event", timestamp = 100}})

                                u0_2 = true
                            end
                        )

                        expect(u0_2).toBe(true)
                    end
                )

                it(
                    "should report the traced interaction from within wrapped callbacks",
                    function() -- Line: 114; upvalues: u0 (upval), expect (upval), u2 (upval), u3 (upval)
                        local u0_2 = false
                        local u1 = nil

                        local function indirection() -- Line: 118; upvalues: u0 (upval), expect (upval), u0_2 (ref)
                            local v1 = u0.unstable_getCurrent()
                            ;(expect(v1)).toMatchInteractions({{name = "some event", timestamp = 100}})

                            u0_2 = true
                        end

                        u2(100)

                        u0.unstable_trace(
                            "some event",
                            u3(),
                            function() -- Line: 129; upvalues: u1 (ref), u0 (upval), indirection (val)
                                u1 = u0.unstable_wrap(indirection)
                            end
                        )

                        u2(50)
                        u1()
                        expect(u0_2).toBe(true)
                    end
                )

                it(
                    "should clear the interaction stack for traced callbacks",
                    function() -- Line: 140; upvalues: u0 (upval), u3 (upval), expect (upval)
                        local u0_2 = false
                        u0.unstable_trace(
                            "outer event",
                            u3(),
                            function() -- Line: 143; upvalues: expect (upval), u0 (upval), u3 (upval), u0_2 (ref)
                                (expect((u0.unstable_getCurrent()))).toMatchInteractions({{name = "outer event"}})

                                u0.unstable_clear(function()
                                    -- Line: 148
                                    -- upvalues: expect (upval), u0 (upval), u3 (upval), u0_2 (upval)
                                    expect(u0.unstable_getCurrent()).toMatchInteractions({})

                                    u0.unstable_trace(
                                        "inner event",
                                        u3(),
                                        function() -- Line: 154; upvalues: expect (upval), u0 (upval), u0_2 (upval)
                                            (expect((u0.unstable_getCurrent()))).toMatchInteractions({{name = "inner event"}})

                                            u0_2 = true
                                        end
                                    )
                                end)

                                ;(expect((u0.unstable_getCurrent()))).toMatchInteractions({{name = "outer event"}})
                            end
                        )

                        expect(u0_2).toBe(true)
                    end
                )

                it(
                    "should clear the interaction stack for wrapped callbacks",
                    function() -- Line: 172; upvalues: jest (upval), expect (upval), u0 (upval), u3 (upval)
                        local u0_2 = false
                        local u1 = nil
                        local u5 = jest.fn(function()
                            -- Line: 176
                            -- upvalues: expect (upval), u0 (upval), u3 (upval), u0_2 (ref)
                            (expect((u0.unstable_getCurrent()))).toMatchInteractions({{name = "outer event"}})

                            u0.unstable_clear(function()
                                -- Line: 181
                                -- upvalues: expect (upval), u0 (upval), u3 (upval), u0_2 (upval)
                                expect(u0.unstable_getCurrent()).toMatchInteractions({})

                                u0.unstable_trace(
                                    "inner event",
                                    u3(),
                                    function() -- Line: 187; upvalues: expect (upval), u0 (upval), u0_2 (upval)
                                        (expect((u0.unstable_getCurrent()))).toMatchInteractions({{name = "inner event"}})

                                        u0_2 = true
                                    end
                                )
                            end)

                            ;(expect((u0.unstable_getCurrent()))).toMatchInteractions({{name = "outer event"}})
                        end)

                        u0.unstable_trace(
                            "outer event",
                            u3(),
                            function() -- Line: 202; upvalues: u1 (ref), u0 (upval), u5 (val)
                                u1 = u0.unstable_wrap(u5)
                            end
                        )

                        u1()
                        expect(u0_2).toBe(true)
                    end
                )

                it(
                    "should support nested traced events",
                    function() -- Line: 211; upvalues: u2 (upval), u0 (upval), expect (upval), u3 (upval)
                        local u0_2 = false
                        u2(100)

                        local u4 = false
                        local u5 = false

                        local function innerIndirection() -- Line: 218; upvalues: u0 (upval), expect (upval), u4 (ref)
                            local v1 = u0.unstable_getCurrent()
                            ;(expect(v1)).toMatchInteractions({
                                {name = "outer event", timestamp = 100},
                                {name = "inner event", timestamp = 150},
                            })

                            u4 = true
                        end

                        local function outerIndirection() -- Line: 228; upvalues: u0 (upval), expect (upval), u5 (ref)
                            local v1 = u0.unstable_getCurrent()
                            ;(expect(v1)).toMatchInteractions({{name = "outer event", timestamp = 100}})

                            u5 = true
                        end

                        u0.unstable_trace(
                            "outer event",
                            u3(),
                            function()
                                -- Line: 237
                                -- upvalues: u0 (upval), expect (upval), u2 (upval), outerIndirection (val), u3 (upval)
                                -- upvalues: u5 (ref), innerIndirection (val), u4 (ref), u0_2 (ref)
                                local u2_2 = u0.unstable_getCurrent()
                                local v1 = u2_2

                                ;(expect(v1)).toMatchInteractions({{name = "outer event", timestamp = 100}})
                                u2(50)

                                local u16 = u0.unstable_wrap(outerIndirection)
                                local u17 = nil
                                local u18 = false

                                u0.unstable_trace(
                                    "inner event",
                                    u3(),
                                    function()
                                        -- Line: 253
                                        -- upvalues: u2_2 (ref), u0 (upval), expect (upval), u16 (val), u5 (upval)
                                        -- upvalues: u17 (ref), innerIndirection (upval), u18 (ref)
                                        u2_2 = u0.unstable_getCurrent()
                                        ;(expect(u2_2)).toMatchInteractions({
                                            {name = "outer event", timestamp = 100},
                                            {name = "inner event", timestamp = 150},
                                        })

                                        u16()
                                        expect(u5).toBe(true)

                                        u17 = u0.unstable_wrap(innerIndirection)
                                        u18 = true
                                    end
                                )

                                expect(u18).toBe(true)

                                u2_2 = u0.unstable_getCurrent()
                                local v2 = u2_2

                                ;(expect(v2)).toMatchInteractions({{name = "outer event", timestamp = 100}})
                                u17()
                                expect(u4).toBe(true)

                                u0_2 = true
                            end
                        )

                        expect(u0_2).toBe(true)
                    end
                )

                describe(
                    "error handling",
                    function() -- Line: 287; upvalues: it (upval), u2 (upval), u0 (upval), u3 (upval), expect (upval)
                        it(
                            "should reset state appropriately when an error occurs in a trace callback",
                            function() -- Line: 290; upvalues: u2 (upval), u0 (upval), u3 (upval), expect (upval)
                                local u0_2 = false
                                u2(100)

                                u0.unstable_trace(
                                    "outer event",
                                    u3(),
                                    function()
                                        -- Line: 297
                                        -- upvalues: expect (upval), u0 (upval), u3 (upval), u0_2 (ref)
                                        expect(function() -- Line: 298; upvalues: u0 (upval), u3 (upval)
                                            u0.unstable_trace(
                                                "inner event",
                                                u3(),
                                                function() -- Line: 302
                                                    error("intentional")
                                                end
                                            )
                                        end).toThrow()

                                        ;(expect((u0.unstable_getCurrent()))).toMatchInteractions({{name = "outer event", timestamp = 100}})

                                        u0_2 = true
                                    end
                                )

                                expect(u0_2).toBe(true)
                            end
                        )

                        it(
                            "should reset state appropriately when an error occurs in a wrapped callback",
                            function() -- Line: 321; upvalues: u2 (upval), u0 (upval), u3 (upval), expect (upval)
                                local u0_2 = false
                                u2(100)

                                u0.unstable_trace(
                                    "outer event",
                                    u3(),
                                    function()
                                        -- Line: 328
                                        -- upvalues: u0 (upval), u3 (upval), expect (upval), u0_2 (ref)
                                        local u0_3 = nil
                                        u0.unstable_trace(
                                            "inner event",
                                            u3(),
                                            function() -- Line: 334; upvalues: u0_3 (ref), u0 (upval)
                                                u0_3 = u0.unstable_wrap(function() -- Line: 336
                                                    error("intentional")
                                                end)
                                            end
                                        )

                                        expect(function() -- Line: 344; upvalues: u0_3 (ref)
                                            u0_3()
                                        end).toThrow()

                                        ;(expect((u0.unstable_getCurrent()))).toMatchInteractions({{name = "outer event", timestamp = 100}})

                                        u0_2 = true
                                    end
                                )

                                expect(u0_2).toBe(true)
                            end
                        )
                    end
                )

                describe(
                    "advanced integration",
                    function() -- Line: 360; upvalues: it (upval), expect (upval), u0 (upval), u3 (upval), Set (upval)
                        it(
                            "should return a unique threadID per request",
                            function() -- Line: 361; upvalues: expect (upval), u0 (upval)
                                expect(u0.unstable_getThreadID()).never.toBe(u0.unstable_getThreadID())
                            end
                        )

                        it(
                            "should expose the current set of interactions to be externally manipulated",
                            function() -- Line: 369; upvalues: u0 (upval), u3 (upval), expect (upval), Set (upval)
                                u0.unstable_trace(
                                    "outer event",
                                    u3(),
                                    function() -- Line: 373; upvalues: expect (upval), u0 (upval), Set (upval)
                                        expect(u0.__interactionsRef.current).toBe(u0.unstable_getCurrent())

                                        u0.__interactionsRef.current = Set.new({{name = "override event"}})
                                        ;(expect((u0.unstable_getCurrent()))).toMatchInteractions({{name = "override event"}})
                                    end
                                )
                            end
                        )

                        it(
                            "should expose a subscriber ref to be externally manipulated",
                            function() -- Line: 390; upvalues: u0 (upval), u3 (upval), expect (upval)
                                u0.unstable_trace(
                                    "outer event",
                                    u3(),
                                    function() -- Line: 391; upvalues: expect (upval), u0 (upval)
                                        expect(u0.__subscriberRef).toEqual({})
                                    end
                                )
                            end
                        )
                    end
                )
            end
        )

        describe(
            "enableSchedulerTracing disabled",
            function()
                -- Line: 400
                -- upvalues: beforeEach (upval), jest (upval), u3 (ref), u2 (ref), u1 (ref), Parent (upval), u0 (ref)
                -- upvalues: it (upval), expect (upval), describe (upval)
                beforeEach(function()
                    -- Line: 401
                    -- upvalues: jest (upval), u3 (upval), u2 (upval), u1 (upval), Parent (upval), u0 (upval)
                    local v1 = {enableSchedulerTracing = false}
                    local enableSchedulerTracing = v1.enableSchedulerTracing

                    jest.resetModules()
                    jest.useFakeTimers()

                    u3 = os.time
                    u2 = jest.advanceTimersByTime
                    u1 = require(Parent.Shared).ReactFeatureFlags
                    u1.enableSchedulerTracing = enableSchedulerTracing
                    u0 = require(Parent.Scheduler).tracing
                end)

                it(
                    "should return the value of a traced function",
                    function() -- Line: 405; upvalues: expect (upval), u0 (upval), u3 (upval)
                        expect(
                            u0.unstable_trace(
                                "arbitrary",
                                u3(),
                                function() -- Line: 407
                                    return 123
                                end
                            )
                        ).toBe(123)
                    end
                )

                it(
                    "should return the value of a wrapped function",
                    function() -- Line: 413; upvalues: u0 (upval), u3 (upval), expect (upval)
                        local u0_2 = nil
                        u0.unstable_trace(
                            "arbitrary",
                            u3(),
                            function() -- Line: 415; upvalues: u0_2 (ref), u0 (upval)
                                u0_2 = u0.unstable_wrap(function() -- Line: 416
                                    return 123
                                end)
                            end
                        )

                        expect(u0_2()).toBe(123)
                    end
                )

                it(
                    "should return nil for traced interactions",
                    function() -- Line: 423; upvalues: expect (upval), u0 (upval)
                        expect(u0.unstable_getCurrent()).toBe(nil)
                    end
                )

                it(
                    "should execute traced callbacks",
                    function() -- Line: 427; upvalues: u0 (upval), u3 (upval), expect (upval)
                        local u0_2 = false
                        u0.unstable_trace(
                            "some event",
                            u3(),
                            function() -- Line: 429; upvalues: expect (upval), u0 (upval), u0_2 (ref)
                                expect(u0.unstable_getCurrent()).toBe(nil)

                                u0_2 = true
                            end
                        )

                        expect(u0_2).toBe(true)
                    end
                )

                it(
                    "should return the value of a clear function",
                    function() -- Line: 437; upvalues: expect (upval), u0 (upval)
                        expect(
                            u0.unstable_clear(function() -- Line: 438
                                return 123
                            end)
                        ).toBe(123)
                    end
                )

                it(
                    "should execute wrapped callbacks",
                    function() -- Line: 443; upvalues: u0 (upval), expect (upval)
                        local u0_2 = false
                        u0.unstable_wrap(function() -- Line: 445; upvalues: expect (upval), u0 (upval), u0_2 (ref)
                            expect(u0.unstable_getCurrent()).toBe(nil)

                            u0_2 = true
                        end)()

                        expect(u0_2).toBe(true)
                    end
                )

                describe(
                    "advanced integration",
                    function() -- Line: 455; upvalues: it (upval), expect (upval), u0 (upval)
                        it(
                            "should not create unnecessary objects",
                            function() -- Line: 456; upvalues: expect (upval), u0 (upval)
                                expect(u0.__interactionsRef).toBe(nil)
                            end
                        )
                    end
                )
            end
        )
    end
)