-- Script path: game:GetService("ReplicatedStorage").Packages._Index["roblox_luau-polyfill-timers@1.2.5"]["luau-polyfill-timers"].__tests__["Timers.spec"]
-- Decompile time: 24.36 ms

return function() -- Line: 1
    local Parent_2 = script.Parent.Parent
    local Parent = Parent_2.Parent
    local makeTimerImpl = require(Parent_2.makeTimerImpl)
    local makeIntervalImpl = require(Parent_2.makeIntervalImpl)
    local v1 = require(Parent.Dev.JestGlobals)
    local expect = v1.expect
    local jest = v1.jest
    local u21 = require(Parent.Dev.Promise)
    local u22 = nil
    local u23 = nil
    local u24 = nil
    local u25 = nil

    describe(
        "with fake delay",
        function()
            -- Line: 20
            -- upvalues: u24 (ref), u25 (ref), u22 (ref), makeTimerImpl (val), u23 (ref), makeIntervalImpl (val)
            -- upvalues: jest (val), expect (val)
            local function advanceTime(a1) -- Line: 21; upvalues: u24 (upval), u25 (upval); types: a1: number
                u24 = u24 + a1 / 1000

                for k, v in pairs(u25) do
                    v(u24)
                end
            end

            local function mockDelay(a1, a2) -- Line: 30; upvalues: u24 (upval), u25 (upval); types: a1: number
                local u3 = u24 + a1

                u25[a2] = function(a1) -- Line: 32; upvalues: u3 (val), a2 (val), u25 (upval)
                    if u3 <= a1 then
                        a2()

                        u25[a2] = nil
                    end
                end
            end

            beforeEach(function()
                -- Line: 40
                -- upvalues: u24 (upval), u25 (upval), u22 (upval), makeTimerImpl (upval), mockDelay (val), u23 (upval)
                -- upvalues: makeIntervalImpl (upval)
                u24 = 0
                u25 = {}
                u22 = makeTimerImpl(mockDelay)
                u23 = makeIntervalImpl(mockDelay)
            end)

            describe(
                "Delay override logic",
                function() -- Line: 47; upvalues: jest (upval), u22 (upval), expect (upval), u24 (upval), u25 (upval)
                    it(
                        "should not run delayed callbacks immediately",
                        function() -- Line: 48; upvalues: jest (upval), u22 (upval), expect (upval)
                            local v1 = jest.fn()
                            u22.setTimeout(v1, 50)
                            expect(v1).never.toHaveBeenCalled()
                        end
                    )

                    it(
                        "should run callbacks after timers have been advanced sufficiently",
                        function()
                            -- Line: 55
                            -- upvalues: jest (upval), u22 (upval), expect (upval), u24 (upval), u25 (upval)
                            local v1 = jest.fn()
                            u22.setTimeout(v1, 100)
                            expect(v1).never.toHaveBeenCalled()

                            u24 = u24 + 0.05

                            for k, v in pairs(u25) do
                                v(u24)
                            end

                            expect(v1).never.toHaveBeenCalled()

                            u24 = u24 + 0.05

                            for k2, i in pairs(u25) do
                                i(u24)
                            end

                            expect(v1).toHaveBeenCalledTimes(1)
                        end
                    )
                end
            )

            describe(
                "Timeout",
                function() -- Line: 68; upvalues: jest (upval), u22 (upval), expect (upval), u24 (upval), u25 (upval)
                    it(
                        "should run exactly once",
                        function()
                            -- Line: 69
                            -- upvalues: jest (upval), u22 (upval), expect (upval), u24 (upval), u25 (upval)
                            local v1 = jest.fn()
                            u22.setTimeout(v1, 100)
                            expect(v1).never.toHaveBeenCalled()

                            u24 = u24 + 0.1

                            for k, v in pairs(u25) do
                                v(u24)
                            end

                            expect(v1).toHaveBeenCalledTimes(1)

                            u24 = u24 + 0.1

                            for k2, i in pairs(u25) do
                                i(u24)
                            end

                            expect(v1).toHaveBeenCalledTimes(1)

                            u24 = u24 + 0.001

                            for k3, j in pairs(u25) do
                                j(u24)
                            end

                            expect(v1).toHaveBeenCalledTimes(1)
                        end
                    )

                    it(
                        "should be called with the given args",
                        function()
                            -- Line: 84
                            -- upvalues: jest (upval), u22 (upval), u24 (upval), u25 (upval), expect (upval)
                            local v1 = jest.fn()
                            u22.setTimeout(v1, 100, "hello", "world")

                            u24 = u24 + 0.1

                            for k, v in pairs(u25) do
                                v(u24)
                            end

                            expect(v1).toHaveBeenCalledTimes(1)
                            expect(v1).toHaveBeenCalledWith("hello", "world")
                        end
                    )

                    it(
                        "should not run if cancelled before it is scheduled to run",
                        function()
                            -- Line: 93
                            -- upvalues: jest (upval), u22 (upval), expect (upval), u24 (upval), u25 (upval)
                            local v1 = jest.fn()
                            local v2 = u22.setTimeout(v1, 100)

                            expect(v1).never.toHaveBeenCalled()
                            u22.clearTimeout(v2)

                            u24 = u24 + 0.1

                            for k, v in pairs(u25) do
                                v(u24)
                            end

                            expect(v1).never.toHaveBeenCalled()
                        end
                    )

                    it(
                        "should not throw if clearTimeout is given nil",
                        function() -- Line: 104; upvalues: expect (upval), u22 (upval)
                            expect(function() -- Line: 105; upvalues: u22 (upval)
                                u22.clearTimeout(nil)
                            end).never.toThrow()
                        end
                    )
                end
            )

            describe(
                "Interval",
                function() -- Line: 112; upvalues: u23 (upval), jest (upval), expect (upval), u24 (upval), u25 (upval)
                    local u0 = nil
                    afterEach(function() -- Line: 115; upvalues: u0 (ref), u23 (upval)
                        if u0 then
                            u23.clearInterval(u0)
                        end

                        u0 = nil
                    end)

                    it(
                        "should not run immediately",
                        function() -- Line: 122; upvalues: jest (upval), u0 (ref), u23 (upval), expect (upval)
                            local v1 = jest.fn()
                            u0 = u23.setInterval(v1, 100)

                            expect(v1).never.toHaveBeenCalled()
                        end
                    )

                    it(
                        "should run once every delay",
                        function()
                            -- Line: 129
                            -- upvalues: jest (upval), u23 (upval), expect (upval), u24 (upval), u25 (upval)
                            local v1 = jest.fn()
                            u23.setInterval(v1, 100)
                            expect(v1).never.toHaveBeenCalled()

                            u24 = u24 + 0.1

                            for k, v in pairs(u25) do
                                v(u24)
                            end

                            expect(v1).toHaveBeenCalledTimes(1)

                            u24 = u24 + 0.1

                            for k2, i in pairs(u25) do
                                i(u24)
                            end

                            expect(v1).toHaveBeenCalledTimes(2)

                            u24 = u24 + 0.001

                            for k3, j in pairs(u25) do
                                j(u24)
                            end

                            expect(v1).toHaveBeenCalledTimes(2)

                            u24 = u24 + 0.1

                            for k4, k5 in pairs(u25) do
                                k5(u24)
                            end

                            expect(v1).toHaveBeenCalledTimes(3)
                        end
                    )

                    it(
                        "should be called with the given args",
                        function()
                            -- Line: 147
                            -- upvalues: jest (upval), u23 (upval), u24 (upval), u25 (upval), expect (upval)
                            local v1 = jest.fn()
                            u23.setInterval(v1, 100, "hello", "world")

                            u24 = u24 + 0.1

                            for k, v in pairs(u25) do
                                v(u24)
                            end

                            expect(v1).toHaveBeenCalledTimes(1)
                            expect(v1).toHaveBeenCalledWith("hello", "world")
                        end
                    )

                    it(
                        "should not run if cancelled before it is scheduled to run",
                        function()
                            -- Line: 156
                            -- upvalues: jest (upval), u0 (ref), u23 (upval), expect (upval), u24 (upval), u25 (upval)
                            local v1 = jest.fn()
                            u0 = u23.setInterval(v1, 100)

                            expect(v1).never.toHaveBeenCalled()
                            u23.clearInterval(u0)

                            u24 = u24 + 0.1

                            for k, v in pairs(u25) do
                                v(u24)
                            end

                            expect(v1).never.toHaveBeenCalled()
                        end
                    )
                end
            )
        end
    )

    describe(
        "with real delay",
        function()
            -- Line: 169
            -- upvalues: u21 (val), u22 (ref), makeTimerImpl (val), u23 (ref), makeIntervalImpl (val), jest (val)
            -- upvalues: expect (val)
            local function advanceTime(a1) -- Line: 170; upvalues: u21 (upval); types: a1: number
                u21.delay(a1 / 1000):expect()
            end

            beforeEach(function()
                -- Line: 175
                -- upvalues: u22 (upval), makeTimerImpl (upval), u23 (upval), makeIntervalImpl (upval)
                u22 = makeTimerImpl(task.delay)
                u23 = makeIntervalImpl(task.delay)
            end)

            describe(
                "Timeout",
                function() -- Line: 180; upvalues: jest (upval), u22 (upval), expect (upval), u21 (upval)
                    it(
                        "should not run delayed callbacks immediately",
                        function() -- Line: 181; upvalues: jest (upval), u22 (upval), expect (upval)
                            local v1 = jest.fn()
                            u22.setTimeout(v1, 50)
                            expect(v1).never.toHaveBeenCalled()
                        end
                    )

                    it(
                        "should run exactly once",
                        function() -- Line: 187; upvalues: jest (upval), u22 (upval), expect (upval), u21 (upval)
                            local v1 = jest.fn()
                            u22.setTimeout(v1, 100)
                            expect(v1).never.toHaveBeenCalled()
                            u21.delay(0.1):expect()
                            expect(v1).toHaveBeenCalledTimes(1)
                            u21.delay(0.1):expect()
                            expect(v1).toHaveBeenCalledTimes(1)
                            u21.delay(0.001):expect()
                            expect(v1).toHaveBeenCalledTimes(1)
                        end
                    )

                    it(
                        "should be called with the given args",
                        function() -- Line: 202; upvalues: jest (upval), u22 (upval), u21 (upval), expect (upval)
                            local v1 = jest.fn()
                            u22.setTimeout(v1, 100, "hello", "world")
                            u21.delay(0.1):expect()
                            expect(v1).toHaveBeenCalledTimes(1)
                            expect(v1).toHaveBeenCalledWith("hello", "world")
                        end
                    )

                    it(
                        "should not run if cancelled before it is scheduled to run",
                        function() -- Line: 211; upvalues: jest (upval), u22 (upval), expect (upval), u21 (upval)
                            local v1 = jest.fn()
                            local v2 = u22.setTimeout(v1, 50)

                            expect(v1).never.toHaveBeenCalled()
                            u22.clearTimeout(v2)
                            u21.delay(0.1):expect()
                            expect(v1).never.toHaveBeenCalled()
                        end
                    )
                end
            )

            describe(
                "Interval",
                function() -- Line: 223; upvalues: u23 (upval), jest (upval), expect (upval), u21 (upval)
                    local u0 = nil
                    afterEach(function() -- Line: 226; upvalues: u0 (ref), u23 (upval)
                        if u0 then
                            u23.clearInterval(u0)
                        end

                        u0 = nil
                    end)

                    it(
                        "should not run delayed callbacks immediately",
                        function() -- Line: 233; upvalues: jest (upval), u0 (ref), u23 (upval), expect (upval)
                            local v1 = jest.fn()
                            u0 = u23.setInterval(v1, 50)

                            expect(v1).never.toHaveBeenCalled()
                        end
                    )

                    it(
                        "should run once every delay",
                        function()
                            -- Line: 239
                            -- upvalues: jest (upval), u0 (ref), u23 (upval), expect (upval), u21 (upval)
                            local v1 = jest.fn()
                            u0 = u23.setInterval(v1, 100)

                            expect(v1).never.toHaveBeenCalled()
                            u21.delay(0.1):expect()
                            expect(v1).toHaveBeenCalledTimes(1)
                            u21.delay(0.1):expect()
                            expect(v1).toHaveBeenCalledTimes(2)
                            u21.delay(0.001):expect()
                            expect(v1).toHaveBeenCalledTimes(2)
                            u21.delay(0.1):expect()
                            expect(v1).toHaveBeenCalledTimes(3)
                        end
                    )

                    it(
                        "should be called with the given args",
                        function()
                            -- Line: 257
                            -- upvalues: jest (upval), u0 (ref), u23 (upval), u21 (upval), expect (upval)
                            local v1 = jest.fn()
                            u0 = u23.setInterval(v1, 100, "hello", "world")

                            u21.delay(0.1):expect()
                            expect(v1).toHaveBeenCalledTimes(1)
                            expect(v1).toHaveBeenCalledWith("hello", "world")
                        end
                    )

                    it(
                        "should not run if cancelled before it is scheduled to run",
                        function()
                            -- Line: 266
                            -- upvalues: jest (upval), u0 (ref), u23 (upval), expect (upval), u21 (upval)
                            local v1 = jest.fn()
                            u0 = u23.setInterval(v1, 50)

                            expect(v1).never.toHaveBeenCalled()
                            u23.clearInterval(u0)
                            u21.delay(0.1):expect()
                            expect(v1).never.toHaveBeenCalled()
                        end
                    )

                    it(
                        "should not throw if clearInterval is given nil",
                        function() -- Line: 277; upvalues: expect (upval), u23 (upval)
                            expect(function() -- Line: 278; upvalues: u23 (upval)
                                u23.clearInterval(nil)
                            end).never.toThrow()
                        end
                    )
                end
            )
        end
    )
end