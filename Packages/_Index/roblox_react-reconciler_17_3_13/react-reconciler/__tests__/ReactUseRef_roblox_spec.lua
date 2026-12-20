-- Script path: game:GetService("ReplicatedStorage").Packages._Index["roblox_react-reconciler@17.3.13"]["react-reconciler"].__tests__["ReactUseRef.roblox.spec"]
-- Decompile time: 16.65 ms

local Parent = script.Parent.Parent.Parent
local u4 = nil
local u5 = nil
local u6 = nil
local JestGlobals = require(Parent.Dev.JestGlobals)
local expect = JestGlobals.expect
local beforeEach = JestGlobals.beforeEach
local it = JestGlobals.it
local jest = JestGlobals.jest
local describe = JestGlobals.describe
local u16 = nil

describe(
    "useRef",
    function()
        -- Line: 15
        -- upvalues: beforeEach (val), jest (val), u4 (ref), Parent (val), u5 (ref), u6 (ref), u16 (ref), it (val)
        -- upvalues: expect (val)
        beforeEach(function()
            -- Line: 16
            -- upvalues: jest (upval), u4 (upval), Parent (upval), u5 (upval), u6 (upval), u16 (upval)
            jest.resetModules()

            u4 = require(Parent.React)
            u5 = require(Parent.Dev.ReactRoblox)
            u6 = require(Parent.Scheduler)
            u16 = u4.useRef
        end)

        it(
            "should assign initial value to the ref",
            function() -- Line: 25; upvalues: u16 (upval), u5 (upval), u4 (upval), u6 (upval), expect (upval)
                local u0 = nil
                local u1 = nil
                local Folder = Instance.new("Folder")
                local v1 = u5.createRoot(Folder)

                v1:render(
                    (u4.createElement(function() -- Line: 28; upvalues: u0 (ref), u16 (upval), u1 (ref)
                        u0 = u16(123)
                        u1 = u16("HelloRef")

                        return nil
                    end))
                )

                u6.unstable_flushAll()
                expect(u0).toBeDefined()
                expect(u0.current).toBe(123)
                expect(u1).toBeDefined()
                expect(u1.current).toBe("HelloRef")
                v1:unmount()
            end
        )

        it(
            "should allow current value to be updated",
            function() -- Line: 49; upvalues: u16 (upval), u4 (upval), u5 (upval), u6 (upval), expect (upval)
                local u0 = nil
                local Folder = Instance.new("Folder")

                ;(u5.createRoot(Folder)):render(
                    (u4.createElement(function() -- Line: 51; upvalues: u0 (ref), u16 (upval), u4 (upval)
                        u0 = u16(123)
                        u4.useEffect(
                            function() -- Line: 54; upvalues: u0 (upval)
                                u0.current = 456
                            end,
                            {}
                        )

                        return nil
                    end))
                )

                u6.unstable_flushAll()
                expect(u0).toBeDefined()
                expect(u0.current).toBe(456)
            end
        )

        it(
            "should remember current value between renders",
            function() -- Line: 74; upvalues: u16 (upval), u5 (upval), u4 (upval), u6 (upval), expect (upval)
                local u0 = nil

                local function component() -- Line: 76; upvalues: u0 (ref), u16 (upval)
                    u0 = u16(0)
                    local v1 = u0
                    v1.current = v1.current + 1

                    return nil
                end

                local Folder = Instance.new("Folder")
                local v1 = u5.createRoot(Folder)

                v1:render((u4.createElement(component)))
                u6.unstable_flushAll()
                expect(u0).toBeDefined()

                local current = u0.current
                expect(current).toBeGreaterThan(0)
                v1:render((u4.createElement(component)))
                u6.unstable_flushAll()

                local current_2 = u0.current
                expect(current_2).toBeGreaterThan(current)
                v1:render((u4.createElement(component)))
                u6.unstable_flushAll()

                local current_3 = u0.current
                expect(current_3).toBeGreaterThan(current_2)
                v1:unmount()
            end
        )

        it(
            "should bind to NextSelection props without error",
            function() -- Line: 110; upvalues: u16 (upval), u4 (upval), u5 (upval), u6 (upval), expect (upval)
                local u0 = nil
                local Folder = Instance.new("Folder")
                local v1 = u5.createRoot(Folder)

                v1:render(
                    (u4.createElement(function() -- Line: 112; upvalues: u0 (ref), u16 (upval), u4 (upval)
                        u0 = u16(nil)
                        return u4.createElement(
                            u4.Fragment,
                            {},
                            {
                                Top = u4.createElement(
                                    "Frame",
                                    {
                                        Size = UDim2.fromScale(1, 0.5),
                                        NextSelectionUp = u0,
                                        NextSelectionDown = u0,
                                        NextSelectionLeft = u0,
                                        NextSelectionRight = u0,
                                    }
                                ),
                                Bottom = u4.createElement(
                                    "Frame",
                                    {
                                        Size = UDim2.fromScale(1, 0.5),
                                        Position = UDim2.fromScale(0, 0.5),
                                        ref = u0,
                                    }
                                ),
                            }
                        )
                    end))
                )

                u6.unstable_flushAll()
                expect(u0).toBeDefined()
                expect(u0.current).toMatchInstance({Name = "Bottom"})
                v1:unmount()
            end
        )

        it(
            "should stringify refs correctly",
            function() -- Line: 146; upvalues: u16 (upval), u4 (upval), u5 (upval), u6 (upval), expect (upval)
                local u0 = nil
                local Folder = Instance.new("Folder")
                local v1 = u5.createRoot(Folder)

                v1:render(
                    (u4.createElement(function() -- Line: 148; upvalues: u0 (ref), u16 (upval), u4 (upval)
                        u0 = u16(nil)
                        return u4.createElement(
                            "Frame",
                            {Size = UDim2.new(1, 0, 1, 0), ref = u0}
                        )
                    end))
                )

                u6.unstable_flushAll()
                expect(u0).toBeDefined()

                local v2 = u0
                expect((tostring(v2))).toEqual("Ref(Frame)")
                v1:unmount()
            end
        )
    end
)