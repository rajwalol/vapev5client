-- Script path: game:GetService("ReplicatedStorage").Packages._Index["roblox_react@17.3.13"].react.__tests__["ReactBinding.spec"]
-- Decompile time: 45.59 ms

local Parent = script.Parent.Parent.Parent
local ReactGlobals = require(Parent.ReactGlobals)
local JestGlobals = require(Parent.Dev.JestGlobals)
local expect = JestGlobals.expect
local jest = JestGlobals.jest
local describe = JestGlobals.describe
local it = JestGlobals.it
local beforeEach = JestGlobals.beforeEach

require(Parent.Shared)

local u26 = require(script.Parent.Parent["ReactBinding.roblox"])
local ReactCreateRef = require(script.Parent.Parent.ReactCreateRef)

describe(
    "Binding.create",
    function() -- Line: 17; upvalues: it (val), u26 (val), expect (val), ReactGlobals (val)
        it(
            "should return a Binding object and an update function",
            function() -- Line: 18; upvalues: u26 (upval), expect (upval)
                local v1, v2 = u26.create(1)
                expect((typeof(v1))).toBe("table")
                expect(v2).toEqual(expect.any("function"))
            end
        )

        it(
            "should support tostring on bindings",
            function() -- Line: 25; upvalues: u26 (upval), expect (upval)
                local v1, v2 = u26.create(1)
                expect((tostring(v1))).toBe("RoactBinding(1)")
                v2("foo")
                expect((tostring(v1))).toBe("RoactBinding(foo)")
            end
        )

        it(
            "should allow mapping a mapped binding",
            function() -- Line: 33; upvalues: u26 (upval), expect (upval)
                local v1, v2 = u26.create(1)
                local v3 = (v1:map(function(a1) -- Line: 36; types: a1: number
                    return a1 * 100
                end)):map(function(a1) -- Line: 39
                    return (tostring(a1)) .. "%"
                end)

                expect(v3:getValue()).toEqual("100%")
                v2(0.3)
                expect(v3:getValue()).toEqual("30%")
            end
        )

        if ReactGlobals.__DEV__ then
            it(
                "should include a stack in DEV mode",
                function() -- Line: 50; upvalues: u26 (upval), expect (upval)
                    local v1 = (function(...) -- Line: 54; upvalues: u26 (upval)
                        return u26.create(...)
                    end)(1)
                    expect(v1._source).toContain(script.Name)
                    expect(v1._source).toContain("Binding created")
                end
            )
        end
    end
)

describe(
    "Binding object",
    function() -- Line: 64; upvalues: it (val), u26 (val), expect (val), jest (val)
        it(
            "should provide a getter and setter",
            function() -- Line: 65; upvalues: u26 (upval), expect (upval)
                local v1, v2 = u26.create(1)
                expect(v1:getValue()).toBe(1)
                v2(3)
                expect(v1:getValue()).toBe(3)
            end
        )

        it(
            "should let users subscribe and unsubscribe to its updates",
            function() -- Line: 75; upvalues: u26 (upval), jest (upval), expect (upval)
                local v1, v2 = u26.create(1)
                local u7 = jest.fn()
                local v3 = u26.subscribe(
                    v1,
                    function(...) -- Line: 79; upvalues: u7 (val)
                        u7(...)
                    end
                )

                expect(u7).never.toBeCalled()
                v2(2)
                expect(u7).toHaveBeenCalledTimes(1)
                expect(u7).toHaveBeenCalledWith(2)
                v3()
                v2(3)
                expect(u7).toHaveBeenCalledTimes(1)
            end
        )
    end
)

describe(
    "Mapped bindings",
    function() -- Line: 96; upvalues: it (val), u26 (val), expect (val), jest (val), ReactGlobals (val)
        it(
            "should be composable",
            function() -- Line: 97; upvalues: u26 (upval), expect (upval)
                local hi, hi_2 = u26.create("hi")
                local v1 = hi:map(string.len)
                local v2 = v1:map(function(a1) -- Line: 101; types: a1: number
                    return a1 % 2 == 0
                end)

                expect(hi:getValue()).toBe("hi")
                expect(v1:getValue()).toBe(2)
                expect(v2:getValue()).toBe(true)
                hi_2("sup")
                expect(hi:getValue()).toBe("sup")
                expect(v1:getValue()).toBe(3)
                expect(v2:getValue()).toBe(false)
            end
        )

        it(
            "should cascade updates when subscribed",
            function() -- Line: 116; upvalues: u26 (upval), jest (upval), expect (upval)
                local hi, hi_2 = u26.create("hi")
                local u7 = jest.fn()
                local v1 = u26.subscribe(
                    hi,
                    function(...) -- Line: 121; upvalues: u7 (val)
                        u7(...)
                    end
                )
                local v2 = hi:map(string.len)
                local u20 = jest.fn()
                local v3 = u26.subscribe(
                    v2,
                    function(...) -- Line: 129; upvalues: u20 (val)
                        u20(...)
                    end
                )
                local v4 = v2:map(function(a1) -- Line: 134; types: a1: number
                    return a1 % 2 == 0
                end)
                local u33 = jest.fn()
                local v5 = u26.subscribe(
                    v4,
                    function(...) -- Line: 139; upvalues: u33 (val)
                        u33(...)
                    end
                )

                expect(u7).never.toBeCalled()
                expect(u20).never.toBeCalled()
                expect(u33).never.toBeCalled()
                hi_2("nice")
                expect(u7).toBeCalledTimes(1)
                expect(u7).toBeCalledWith("nice")
                expect(u20).toBeCalledTimes(1)
                expect(u20).toBeCalledWith(4)
                expect(u33).toBeCalledTimes(1)
                expect(u33).toBeCalledWith(true)
                v1()
                v3()
                v5()
                hi_2("goodbye")
                expect(u7).toBeCalledTimes(1)
                expect(u33).toBeCalledTimes(1)
                expect(u20).toBeCalledTimes(1)
            end
        )

        it(
            "should throw when updated directly",
            function() -- Line: 169; upvalues: u26 (upval), expect (upval)
                local u7 = u26.create(1):map(function(a1) -- Line: 171
                    return a1
                end)
                expect(function() -- Line: 175; upvalues: u26 (upval), u7 (val)
                    u26.update(u7, 5)
                end).toThrow()
            end
        )

        if ReactGlobals.__DEV__ then
            it(
                "should include a stack in DEV mode",
                function() -- Line: 181; upvalues: u26 (upval), expect (upval)
                    local v1 = (u26.create(1)):map(function(a1) -- Line: 183
                        return a1
                    end)
                    expect(v1._source).toContain(script.Name)
                    expect(v1._source).toContain("Mapped binding created")
                end
            )
        end
    end
)

describe(
    "Binding.join",
    function() -- Line: 192; upvalues: it (val), u26 (val), expect (val), jest (val), ReactGlobals (val)
        it(
            "should have getValue",
            function() -- Line: 193; upvalues: u26 (upval), expect (upval)
                local v1 = u26.create(1)
                local v2 = u26.create(2)
                local v3 = u26.create(3)
                v3 = u26.join({v1, v2, foo = v3}):getValue()

                ;(expect(v3)).toEqual({1, 2, foo = 3})
            end
        )

        it(
            "should update when any one of the subscribed bindings updates",
            function() -- Line: 213; upvalues: u26 (upval), jest (upval), expect (upval)
                local v1, v2 = u26.create(1)
                local v3, v4 = u26.create(2)
                local v5, v6 = u26.create(3)
                local v7 = u26.join({v1, v3, foo = v5})
                local u24 = jest.fn()

                u26.subscribe(
                    v7,
                    function(...) -- Line: 226; upvalues: u24 (val)
                        u24(...)
                    end
                )

                expect(u24).never.toBeCalled()
                v2(3)
                expect(u24).toBeCalledTimes(1)
                ;(expect(u24)).toBeCalledWith({3, 2, foo = 3})
                v4(4)
                expect(u24).toBeCalledTimes(2)
                ;(expect(u24)).toBeCalledWith({3, 4, foo = 3})
                v6(8)
                expect(u24).toBeCalledTimes(3)
                ;(expect(u24)).toBeCalledWith({3, 4, foo = 8})
            end
        )

        it(
            "should disconnect from all upstream bindings",
            function() -- Line: 260; upvalues: u26 (upval), jest (upval), expect (upval)
                local v1, v2 = u26.create(1)
                local v3, v4 = u26.create(2)
                local v5 = u26.join({v1, v3})
                local u19 = jest.fn()
                v1 = u26.subscribe(
                    v5,
                    function(...) -- Line: 267; upvalues: u19 (val)
                        u19(...)
                    end
                )

                expect(u19).never.toBeCalled()
                v2(3)
                expect(u19).toBeCalledTimes(1)
                v4(3)
                expect(u19).toBeCalledTimes(2)
                v1()
                v2(4)
                expect(u19).toBeCalledTimes(2)
                v4(2)
                expect(u19).toBeCalledTimes(2)
                ;(expect((v5:getValue()))).toEqual({4, 2})
            end
        )

        it(
            "should be okay with calling disconnect multiple times",
            function() -- Line: 289; upvalues: u26 (upval)
                local v1 = u26.join({})
                local v2 = u26.subscribe(
                    v1,
                    function() -- Line: 292
                    end
                )

                v2()
                v2()
            end
        )

        it(
            "should throw if updated directly",
            function() -- Line: 298; upvalues: u26 (upval), expect (upval)
                local u3 = u26.join({})
                expect(function() -- Line: 301; upvalues: u26 (upval), u3 (val)
                    u26.update(u3, 0)
                end)
            end
        )

        if ReactGlobals.__DEV__ then
            it(
                "should throw when a non-table value is passed",
                function() -- Line: 307; upvalues: expect (upval), u26 (upval)
                    expect(function() -- Line: 308; upvalues: u26 (upval)
                        u26.join("hi")
                    end).toThrow()
                end
            )

            it(
                "should throw when a non-binding value is passed via table",
                function() -- Line: 313; upvalues: expect (upval), u26 (upval)
                    expect(function() -- Line: 314; upvalues: u26 (upval)
                        local v1 = u26.create(123)
                        u26.join({v1, "abcde"})
                    end).toThrow()
                end
            )

            it(
                "should include a stack in DEV mode",
                function() -- Line: 324; upvalues: u26 (upval), expect (upval)
                    local v1 = u26.create(1)
                    local v2 = u26.create(2)
                    local v3 = u26.join({v1, v2})

                    expect(v3._source).toContain(script.Name)
                    expect(v3._source).toContain("Joined binding created")
                end
            )
        end
    end
)

describe(
    "createRef",
    function() -- Line: 334; upvalues: it (val), ReactCreateRef (val), expect (val), ReactGlobals (val)
        it(
            "should print the contained value when coerced to a string",
            function() -- Line: 335; upvalues: ReactCreateRef (upval), expect (upval)
                local v1 = ReactCreateRef.createRef()
                expect((tostring(v1))).toBe("Ref(nil)")

                v1.current = "hello"
                expect((tostring(v1))).toBe("Ref(hello)")

                v1.current = 123
                expect((tostring(v1))).toBe("Ref(123)")

                v1.current = Instance.new("Folder")
                expect((tostring(v1))).toBe("Ref(Folder)")
            end
        )

        if ReactGlobals.__DEV__ then
            it(
                "should include a stack in DEV mode",
                function() -- Line: 347; upvalues: ReactCreateRef (upval), expect (upval)
                    local v1 = ReactCreateRef.createRef()
                    expect(v1._source).toContain(script.Name)
                    expect(v1._source).toContain("Ref created")
                end
            )
        end
    end
)

describe(
    "with ReactEnableAllocationTrims",
    function() -- Line: 355; upvalues: beforeEach (val), jest (val), Parent (val), it (val), expect (val)
        local u0 = nil
        local u1 = nil

        beforeEach(function() -- Line: 357; upvalues: jest (upval), Parent (upval), u0 (ref), u1 (ref)
            jest.resetModules()

            require(Parent.Shared).ReactFeatureFlags.enableAllocationTrims = true
            u0 = require(script.Parent.Parent["ReactBinding.roblox"])
            u1 = require(script.Parent.Parent.ReactCreateRef)
        end)

        it(
            "should notify subscribers added after earlier updates",
            function() -- Line: 364; upvalues: u0 (ref), expect (upval), jest (upval)
                local v1, v2 = u0.create(1)
                v2(2)
                expect(v1:getValue()).toBe(2)

                local u19 = jest.fn()
                local u22 = jest.fn()
                local v3 = u0.subscribe(
                    v1,
                    function(...) -- Line: 370; upvalues: u19 (val)
                        u19(...)
                    end
                )

                u0.subscribe(
                    v1,
                    function(...) -- Line: 373; upvalues: u22 (val)
                        u22(...)
                    end
                )

                v2(3)
                expect(u19).toHaveBeenCalledTimes(1)
                expect(u19).toHaveBeenCalledWith(3)
                expect(u22).toHaveBeenCalledWith(3)
                v3()
                v2(4)
                expect(u19).toHaveBeenCalledTimes(1)
                expect(u22).toHaveBeenCalledTimes(2)
                expect(v1:getValue()).toBe(4)
            end
        )

        it(
            "should behave as a binding of its current value",
            function() -- Line: 389; upvalues: u1 (ref), expect (upval), u0 (ref)
                local u2 = u1.createRef()
                u2.current = 1

                expect(u2["$$typeof"]).toBe(u0.create(1)["$$typeof"])
                expect(u2:getValue()).toBe(1)
                expect(u2:map(tostring):getValue()).toBe("1")

                local u34 = {}
                local v1 = u0.subscribe(
                    u2,
                    function(a1) -- Line: 397; upvalues: u34 (val), u2 (val)
                        table.insert(
                            u34,
                            {a1, u2.current}
                        )
                    end
                )
                u2.current = 2

                v1()

                u2.current = 3
                ;(expect(u34)).toEqual({{2, 2}})
                expect(u2:getValue()).toBe(3)
            end
        )
    end
)