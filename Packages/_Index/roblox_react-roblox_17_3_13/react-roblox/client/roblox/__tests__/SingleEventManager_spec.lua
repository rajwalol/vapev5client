-- Script path: game:GetService("ReplicatedStorage").Packages._Index["roblox_react-roblox@17.3.13"]["react-roblox"].client.roblox.__tests__["SingleEventManager.spec"]
-- Decompile time: 21.89 ms

local Parent_5 = script.Parent.Parent.Parent.Parent.Parent
local JestGlobals = require(Parent_5.Dev.JestGlobals)
local expect = JestGlobals.expect
local jest = JestGlobals.jest
local it = JestGlobals.it
local describe = JestGlobals.describe
local u20 = require(script.Parent.Parent.SingleEventManager)
local waitForEvents = require(script.Parent.waitForEvents)

describe(
    "new",
    function() -- Line: 29; upvalues: it (val), u20 (val), expect (val)
        it(
            "should create a SingleEventManager",
            function() -- Line: 30; upvalues: u20 (upval), expect (upval)
                local BindableEvent = Instance.new("BindableEvent")
                local v1 = u20.new(BindableEvent)

                expect(v1).never.toBeNil()
            end
        )
    end
)

describe(
    "connectEvent",
    function() -- Line: 38; upvalues: it (val), u20 (val), jest (val), waitForEvents (val), expect (val)
        it(
            "should connect to events",
            function() -- Line: 39; upvalues: u20 (upval), jest (upval), waitForEvents (upval), expect (upval)
                local BindableEvent = Instance.new("BindableEvent")
                local v1 = u20.new(BindableEvent)
                local u9 = jest.fn()

                v1:connectEvent(
                    "Event",
                    function(...) -- Line: 44; upvalues: u9 (val)
                        u9(...)
                    end
                )

                v1:resume()
                BindableEvent:Fire("foo")
                waitForEvents()
                expect(u9).toBeCalledTimes(1)
                expect(u9).toBeCalledWith(BindableEvent, "foo")
                BindableEvent:Fire("bar")
                waitForEvents()
                expect(u9).toBeCalledTimes(2)
                expect(u9).toBeCalledWith(BindableEvent, "bar")
                v1:connectEvent("Event")
                BindableEvent:Fire("baz")
                waitForEvents()
                expect(u9).toBeCalledTimes(2)
            end
        )

        it(
            "should drop events until resumed initially",
            function() -- Line: 69; upvalues: u20 (upval), jest (upval), waitForEvents (upval), expect (upval)
                local BindableEvent = Instance.new("BindableEvent")
                local v1 = u20.new(BindableEvent)
                local u9 = jest.fn()

                v1:connectEvent(
                    "Event",
                    function(...) -- Line: 74; upvalues: u9 (val)
                        u9(...)
                    end
                )

                BindableEvent:Fire("foo")
                waitForEvents()
                expect(u9).never.toBeCalled()
                v1:resume()
                BindableEvent:Fire("bar")
                waitForEvents()
                expect(u9).toBeCalledTimes(1)
                expect(u9).toBeCalledWith(BindableEvent, "bar")
            end
        )

        it(
            "should invoke suspended events when resumed",
            function() -- Line: 92; upvalues: u20 (upval), jest (upval), waitForEvents (upval), expect (upval)
                local BindableEvent = Instance.new("BindableEvent")
                local v1 = u20.new(BindableEvent)
                local u9 = jest.fn()

                v1:connectEvent(
                    "Event",
                    function(...) -- Line: 97; upvalues: u9 (val)
                        u9(...)
                    end
                )

                v1:resume()
                BindableEvent:Fire("foo")
                waitForEvents()
                expect(u9).toBeCalledTimes(1)
                expect(u9).toBeCalledWith(BindableEvent, "foo")
                v1:suspend()
                BindableEvent:Fire("bar")
                waitForEvents()
                expect(u9).toBeCalledTimes(1)
                v1:resume()
                expect(u9).toBeCalledTimes(2)
                expect(u9).toBeCalledWith(BindableEvent, "bar")
            end
        )

        it(
            "should invoke events triggered during resumption in the correct order",
            function() -- Line: 120; upvalues: u20 (upval), jest (upval), waitForEvents (upval), expect (upval)
                local BindableEvent = Instance.new("BindableEvent")
                local v1 = u20.new(BindableEvent)
                local u7 = {}
                local u11 = jest.fn(function(a1, a2) -- Line: 125; upvalues: u7 (val), BindableEvent (val)
                    table.insert(u7, a2)

                    if a2 == 2 then
                        BindableEvent:Fire(3)
                        return
                    end

                    if a2 == 3 then
                        BindableEvent:Fire(4)
                    end
                end)

                v1:connectEvent(
                    "Event",
                    function(...) -- Line: 135; upvalues: u11 (val)
                        u11(...)
                    end
                )

                v1:suspend()
                BindableEvent:Fire(1)
                BindableEvent:Fire(2)
                waitForEvents()
                v1:resume()
                waitForEvents()
                waitForEvents()
                expect(u11).toBeCalledTimes(4)
                ;(expect(u7)).toEqual({1, 2, 3, 4})
            end
        )

        it(
            "should not invoke events fired during suspension but disconnected before resumption",
            function() -- Line: 154; upvalues: u20 (upval), jest (upval), waitForEvents (upval), expect (upval)
                local BindableEvent = Instance.new("BindableEvent")
                local v1 = u20.new(BindableEvent)
                local u9 = jest.fn()

                v1:connectEvent(
                    "Event",
                    function(...) -- Line: 159; upvalues: u9 (val)
                        u9(...)
                    end
                )

                v1:suspend()
                BindableEvent:Fire(1)
                waitForEvents()
                v1:connectEvent("Event")
                v1:resume()
                expect(u9).never.toBeCalled()
            end
        )

        it(
            "should not yield events through the SingleEventManager when resuming",
            function() -- Line: 174; upvalues: u20 (upval), waitForEvents (upval), expect (upval)
                local BindableEvent = Instance.new("BindableEvent")
                local u6 = u20.new(BindableEvent)

                u6:connectEvent(
                    "Event",
                    function() -- Line: 178
                        coroutine.yield()
                    end
                )

                u6:resume()

                local v1 = coroutine.create(function()
                    -- Line: 184
                    -- upvalues: BindableEvent (val), waitForEvents (upval)
                    BindableEvent:Fire(5)
                    waitForEvents()
                end)
                assert((coroutine.resume(v1)))
                waitForEvents()
                expect(coroutine.status(v1)).toBe("dead")
                u6:suspend()
                BindableEvent:Fire(5)
                waitForEvents()

                v1 = coroutine.create(function() -- Line: 198; upvalues: u6 (val)
                    u6:resume()
                end)
                assert((coroutine.resume(v1)))
                expect(coroutine.status(v1)).toBe("dead")
            end
        )

        it(
            "should not throw errors through SingleEventManager when resuming",
            function() -- Line: 206; upvalues: u20 (upval)
                local BindableEvent = Instance.new("BindableEvent")
                local v1 = u20.new(BindableEvent)

                v1:connectEvent(
                    "Event",
                    function() -- Line: 212
                        error("Error from SingleEventManager test")
                    end
                )

                v1:resume()
                v1:suspend()
                BindableEvent:Fire(5)
            end
        )

        it(
            "should not overflow with events if manager:resume() is invoked when resuming a suspended event",
            function() -- Line: 238; upvalues: u20 (upval), jest (upval), waitForEvents (upval), expect (upval)
                local BindableEvent = Instance.new("BindableEvent")
                local u6 = u20.new(BindableEvent)
                local u10 = jest.fn(function(a1, a2) -- Line: 246; upvalues: u6 (val), BindableEvent (val)
                    if a2 == 1 then
                        u6:suspend()
                        BindableEvent:Fire(2)
                        u6:resume()
                    end
                end)

                u6:connectEvent(
                    "Event",
                    function(...) -- Line: 254; upvalues: u10 (val)
                        u10(...)
                    end
                )

                u6:suspend()
                BindableEvent:Fire(1)
                u6:resume()
                waitForEvents()
                waitForEvents()
                expect(u10).toBeCalledTimes(2)
            end
        )
    end
)

describe(
    "connectPropertyChange",
    function() -- Line: 269; upvalues: it (val), u20 (val), jest (val), waitForEvents (val), expect (val)
        it(
            "should connect to property changes",
            function() -- Line: 273; upvalues: u20 (upval), jest (upval), waitForEvents (upval), expect (upval)
                local Folder = Instance.new("Folder")
                local v1 = u20.new(Folder)
                local u9 = jest.fn()

                v1:connectPropertyChange(
                    "Name",
                    function(...) -- Line: 278; upvalues: u9 (val)
                        u9(...)
                    end
                )

                v1:resume()

                Folder.Name = "foo"
                waitForEvents()
                expect(u9).toBeCalledTimes(1)
                expect(u9).toBeCalledWith(Folder)

                Folder.Name = "bar"
                waitForEvents()
                expect(u9).toBeCalledTimes(2)
                expect(u9).toBeCalledWith(Folder)
                v1:connectPropertyChange("Name")

                Folder.Name = "baz"
                waitForEvents()
                expect(u9).toBeCalledTimes(2)
            end
        )

        it(
            "should throw an error if the property is invalid",
            function() -- Line: 303; upvalues: u20 (upval), expect (upval)
                local Folder = Instance.new("Folder")
                local u6 = u20.new(Folder)

                expect(function() -- Line: 307; upvalues: u6 (val)
                    u6:connectPropertyChange(
                        "foo",
                        function() -- Line: 308
                        end
                    )
                end).toThrow()
            end
        )
    end
)