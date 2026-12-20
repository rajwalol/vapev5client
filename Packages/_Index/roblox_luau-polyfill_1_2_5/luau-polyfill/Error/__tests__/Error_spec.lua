-- Script path: game:GetService("ReplicatedStorage").Packages._Index["roblox_luau-polyfill@1.2.5"]["luau-polyfill"].Error.__tests__["Error.spec"]
-- Decompile time: 33.60 ms

return function() -- Line: 1
    local Parent = script.Parent.Parent
    local u5 = require(Parent)
    local Parent_2 = Parent.Parent
    local Parent_3 = Parent_2.Parent
    local RegExp = require(Parent_3.Dev.RegExp)
    local extends = require(Parent_2).extends
    local instanceof = require(Parent_2).instanceof
    local Object = require(Parent_3.Collections).Object
    local expect = require(Parent_3.Dev.JestGlobals).expect
    local u34 = extends(
        u5,
        "MyError",
        function(a1, a2) -- Line: 15; upvalues: Object (val), u5 (val)
            Object.assign(a1, u5.new(a2))

            a1.name = "MyError"
        end
    )
    local u39 = extends(
        u34,
        "YourError",
        function(a1, a2) -- Line: 20; upvalues: Object (val), u5 (val)
            Object.assign(a1, u5.new(a2))

            a1.name = "YourError"
        end
    )

    it(
        "accepts a message value as an argument",
        function() -- Line: 25; upvalues: u5 (val), expect (val)
            expect((u5("Some message")).message).toEqual("Some message")
        end
    )

    it(
        "defaults the `name` field to 'Error'",
        function() -- Line: 31; upvalues: u5 (val), expect (val)
            expect((u5("")).name).toEqual("Error")
        end
    )

    it(
        "gets passed through the `error` builtin properly",
        function() -- Line: 37; upvalues: u5 (val), expect (val)
            local u2 = u5("Throwing an error")
            local success, err = pcall(function() -- Line: 39; upvalues: u2 (val)
                error(u2)
            end)

            expect(success).toEqual(false)
            expect(err).toEqual(u2)
        end
    )

    it(
        "checks that Error is a class according to our inheritance standard",
        function() -- Line: 47; upvalues: u5 (val), expect (val), instanceof (val)
            expect(instanceof(u5("Test"), u5)).toEqual(true)
        end
    )

    it(
        "checks the inheritance of Error",
        function() -- Line: 52; upvalues: u34 (val), expect (val), instanceof (val), u5 (val)
            local v1 = u34("my error message")
            expect(v1.message).toEqual("my error message")
            expect(v1.name).toEqual("MyError")
            expect(instanceof(v1, u34)).toEqual(true)
            expect(instanceof(v1, u5)).toEqual(true)
        end
    )

    it(
        "checks the inheritance of a sub error",
        function() -- Line: 63; upvalues: u39 (val), expect (val), instanceof (val), u34 (val), u5 (val)
            local v1 = u39("your error message")
            expect(v1.message).toEqual("your error message")
            expect(v1.name).toEqual("YourError")
            expect(instanceof(v1, u39))
            expect(instanceof(v1, u34)).toEqual(true)
            expect(instanceof(v1, u5)).toEqual(true)
        end
    )

    it(
        "evaluates both toString methods",
        function() -- Line: 75; upvalues: expect (val), u5 (val), u34 (val), u39 (val)
            expect((tostring(u5))).toEqual("Error")
            expect((tostring((u5("test"))))).toEqual("Error: test")
            expect((tostring(u34))).toEqual("MyError")
            expect((tostring((u34("my test"))))).toEqual("MyError: my test")
            expect((tostring(u39))).toEqual("YourError")
            expect((tostring((u39("your test"))))).toEqual("YourError: your test")
        end
    )

    it(
        "checks Error stack field",
        function() -- Line: 86; upvalues: u5 (val), RegExp (val), expect (val)
            local v1 = debug.info(1, "l") + 1
            local v2 = u5("test stack for Error()")

            expect((RegExp("Error.__tests__\\.Error\\.spec:" .. tostring(v1))):test(v2.stack)).toEqual(true)

            local v3 = debug.info(1, "l") + 1
            v2 = u5.new("test stack for Error.new()")

            expect((RegExp("Error.__tests__\\.Error\\.spec:" .. tostring(v3))):test(v2.stack)).toEqual(true)
        end
    )

    it(
        "checks Error stack field contains error message",
        function() -- Line: 100; upvalues: u5 (val), RegExp (val), expect (val)
            local v1 = u5("test stack for Error()")
            local v2 = u5.new("test stack for Error.new()")
            local v3 = RegExp("^.*test stack for Error()")
            local v4 = RegExp("^.*test stack for Error.new()")

            expect(v3:test(v1.stack)).toEqual(true)
            expect(v4:test(v2.stack)).toEqual(true)
        end
    )

    it(
        "checks Error stack field doesn't contains stack from callable table",
        function() -- Line: 111; upvalues: u5 (val), RegExp (val), expect (val)
            local v1 = u5("test stack for Error()")
            expect((RegExp("Error:\\d+ function __call")):test(v1.stack)).toEqual(false)
        end
    )

    it(
        "checks Error stack field doesn't contains stack from Error.new function",
        function() -- Line: 119; upvalues: u5 (val), RegExp (val), expect (val)
            local v1 = u5.new("test stack for Error.new()")
            expect((RegExp("Error:\\d+ function new")):test(v1.stack)).toEqual(false)
        end
    )

    it(
        "checks Error stack field contains error name at the beginning",
        function() -- Line: 127; upvalues: u5 (val), RegExp (val), expect (val)
            local v1 = u5("test stack for Error()")
            local v2 = u5.new("test stack for Error.new()")
            local v3 = RegExp("^Error: test stack for Error()")
            local v4 = RegExp("^Error: test stack for Error.new()")

            expect(v3:test(v1.stack)).toEqual(true)
            expect(v4:test(v2.stack)).toEqual(true)
        end
    )

    itSKIP(
        "checks Error stack field contains error name at the beginning if name is modified before accessing stack",
        function() -- Line: 140; upvalues: u5 (val), RegExp (val), expect (val)
            local v1 = u5("test stack for Error()")
            local v2 = u5.new("test stack for Error.new()")
            v1.name = "MyError"
            v2.name = "MyError"
            local v3 = RegExp("^MyError: test stack for Error()")
            local v4 = RegExp("^MyError: test stack for Error.new()")

            expect(v3:test(v1.stack)).toEqual(true)
            expect(v4:test(v2.stack)).toEqual(true)
        end
    )

    it(
        "checks default Error message field",
        function() -- Line: 154; upvalues: expect (val), u5 (val)
            expect(u5().message).toEqual("")
        end
    )

    it(
        "prints 'Error' for an empty Error",
        function() -- Line: 158; upvalues: expect (val), u5 (val)
            expect((tostring((u5())))).toEqual("Error")
        end
    )

    describe(
        "Error.captureStackTrace",
        function() -- Line: 162; upvalues: u5 (val), RegExp (val), expect (val)
            local function createErrorNew() -- Line: 163; upvalues: u5 (upval)
                return u5.new("error message new function")
            end

            local function createErrorCallable() -- Line: 167; upvalues: u5 (upval)
                return u5("error message callable table")
            end

            local function myCaptureStacktrace(a1) -- Line: 171; upvalues: u5 (upval)
                u5.captureStackTrace(a1)
            end

            local function myCaptureStacktraceNested0(a1) -- Line: 175; upvalues: u5 (upval)
                local function f1() -- Line: 176; upvalues: u5 (upval), a1 (val)
                    local function f2() -- Line: 177; upvalues: u5 (upval), a1 (upval)
                        u5.captureStackTrace(a1)
                    end

                    u5.captureStackTrace(a1)
                end

                local function f2() -- Line: 177; upvalues: u5 (upval), a1 (val)
                    u5.captureStackTrace(a1)
                end

                u5.captureStackTrace(a1)
            end

            local function myCaptureStacktraceNested1(a1) -- Line: 185; upvalues: u5 (upval)
                local f1

                function f1() -- Line: 186; upvalues: u5 (upval), a1 (val), f1 (val)
                    local function f2() -- Line: 187; upvalues: u5 (upval), a1 (upval), f1 (upval)
                        u5.captureStackTrace(a1, f1)
                    end

                    u5.captureStackTrace(a1, f1)
                end

                local function f2() -- Line: 187; upvalues: u5 (upval), a1 (val), f1 (val)
                    u5.captureStackTrace(a1, f1)
                end

                u5.captureStackTrace(a1, f1)
            end

            local function myCaptureStacktraceNested2(a1) -- Line: 195; upvalues: u5 (upval)
                local f2

                local function f1() -- Line: 196; upvalues: u5 (upval), a1 (val)
                    local f2

                    function f2() -- Line: 197; upvalues: u5 (upval), a1 (upval), f2 (val)
                        u5.captureStackTrace(a1, f2)
                    end

                    u5.captureStackTrace(a1, f2)
                end

                function f2() -- Line: 197; upvalues: u5 (upval), a1 (val), f2 (val)
                    u5.captureStackTrace(a1, f2)
                end

                u5.captureStackTrace(a1, f2)
            end

            it(
                "should capture functions stacktrace - Error.new",
                function() -- Line: 205; upvalues: u5 (upval), RegExp (upval), expect (upval)
                    local v1 = u5.new("error message new function")
                    local v2 = RegExp("function createErrorNew")
                    local v3 = RegExp("function createErrorCallable")
                    local v4 = RegExp("function myCaptureStacktrace")

                    expect(v2:test(v1.stack)).toEqual(true)
                    expect(v3:test(v1.stack)).toEqual(false)
                    expect(v4:test(v1.stack)).toEqual(false)
                    u5.captureStackTrace(v1)
                    expect(v2:test(v1.stack)).toEqual(false)
                    expect(v3:test(v1.stack)).toEqual(false)
                    expect(v4:test(v1.stack)).toEqual(true)
                end
            )

            it(
                "should capture functions stacktrace - Error",
                function() -- Line: 223; upvalues: u5 (upval), RegExp (upval), expect (upval)
                    local v1 = u5("error message callable table")
                    local v2 = RegExp("function createErrorNew")
                    local v3 = RegExp("function createErrorCallable")
                    local v4 = RegExp("function myCaptureStacktrace")

                    expect(v2:test(v1.stack)).toEqual(false)
                    expect(v3:test(v1.stack)).toEqual(true)
                    expect(v4:test(v1.stack)).toEqual(false)
                    u5.captureStackTrace(v1)
                    expect(v2:test(v1.stack)).toEqual(false)
                    expect(v3:test(v1.stack)).toEqual(false)
                    expect(v4:test(v1.stack)).toEqual(true)
                end
            )

            it(
                "should capture functions stacktrace with option - Error.new",
                function() -- Line: 241; upvalues: u5 (upval), RegExp (upval), expect (upval)
                    local f1, f2
                    local u3 = u5.new("error message new function")
                    local v1 = RegExp("function myCaptureStacktraceNested")
                    local v2 = RegExp("function f1")
                    local v3 = RegExp("function f2")

                    local function f1_2() -- Line: 176; upvalues: u5 (upval), u3 (val)
                        local function f2() -- Line: 177; upvalues: u5 (upval), u3 (upval)
                            u5.captureStackTrace(u3)
                        end

                        u5.captureStackTrace(u3)
                    end

                    local function f2_2() -- Line: 177; upvalues: u5 (upval), u3 (val)
                        u5.captureStackTrace(u3)
                    end

                    u5.captureStackTrace(u3)
                    expect(v1:test(u3.stack)).toEqual(true)
                    expect(v2:test(u3.stack)).toEqual(true)
                    expect(v3:test(u3.stack)).toEqual(true)

                    function f1() -- Line: 186; upvalues: u5 (upval), u3 (val), f1 (val)
                        local function f2() -- Line: 187; upvalues: u5 (upval), u3 (upval), f1 (upval)
                            u5.captureStackTrace(u3, f1)
                        end

                        u5.captureStackTrace(u3, f1)
                    end

                    local function f2_3() -- Line: 187; upvalues: u5 (upval), u3 (val), f1 (val)
                        u5.captureStackTrace(u3, f1)
                    end

                    u5.captureStackTrace(u3, f1)
                    expect(v1:test(u3.stack)).toEqual(true)
                    expect(v2:test(u3.stack)).toEqual(false)
                    expect(v3:test(u3.stack)).toEqual(false)

                    local function f1_3() -- Line: 196; upvalues: u5 (upval), u3 (val)
                        local f2

                        function f2() -- Line: 197; upvalues: u5 (upval), u3 (upval), f2 (val)
                            u5.captureStackTrace(u3, f2)
                        end

                        u5.captureStackTrace(u3, f2)
                    end

                    function f2() -- Line: 197; upvalues: u5 (upval), u3 (val), f2 (val)
                        u5.captureStackTrace(u3, f2)
                    end

                    u5.captureStackTrace(u3, f2)
                    expect(v1:test(u3.stack)).toEqual(true)
                    expect(v2:test(u3.stack)).toEqual(true)
                    expect(v3:test(u3.stack)).toEqual(false)
                end
            )

            it(
                "should capture functions stacktrace with option - Error",
                function() -- Line: 266; upvalues: u5 (upval), RegExp (upval), expect (upval)
                    local f1, f2
                    local u2 = u5("error message callable table")
                    local v1 = RegExp("function myCaptureStacktraceNested")
                    local v2 = RegExp("function f1")
                    local v3 = RegExp("function f2")

                    local function f1_2() -- Line: 176; upvalues: u5 (upval), u2 (val)
                        local function f2() -- Line: 177; upvalues: u5 (upval), u2 (upval)
                            u5.captureStackTrace(u2)
                        end

                        u5.captureStackTrace(u2)
                    end

                    local function f2_2() -- Line: 177; upvalues: u5 (upval), u2 (val)
                        u5.captureStackTrace(u2)
                    end

                    u5.captureStackTrace(u2)
                    expect(v1:test(u2.stack)).toEqual(true)
                    expect(v2:test(u2.stack)).toEqual(true)
                    expect(v3:test(u2.stack)).toEqual(true)

                    function f1() -- Line: 186; upvalues: u5 (upval), u2 (val), f1 (val)
                        local function f2() -- Line: 187; upvalues: u5 (upval), u2 (upval), f1 (upval)
                            u5.captureStackTrace(u2, f1)
                        end

                        u5.captureStackTrace(u2, f1)
                    end

                    local function f2_3() -- Line: 187; upvalues: u5 (upval), u2 (val), f1 (val)
                        u5.captureStackTrace(u2, f1)
                    end

                    u5.captureStackTrace(u2, f1)
                    expect(v1:test(u2.stack)).toEqual(true)
                    expect(v2:test(u2.stack)).toEqual(false)
                    expect(v3:test(u2.stack)).toEqual(false)

                    local function f1_3() -- Line: 196; upvalues: u5 (upval), u2 (val)
                        local f2

                        function f2() -- Line: 197; upvalues: u5 (upval), u2 (upval), f2 (val)
                            u5.captureStackTrace(u2, f2)
                        end

                        u5.captureStackTrace(u2, f2)
                    end

                    function f2() -- Line: 197; upvalues: u5 (upval), u2 (val), f2 (val)
                        u5.captureStackTrace(u2, f2)
                    end

                    u5.captureStackTrace(u2, f2)
                    expect(v1:test(u2.stack)).toEqual(true)
                    expect(v2:test(u2.stack)).toEqual(true)
                    expect(v3:test(u2.stack)).toEqual(false)
                end
            )
        end
    )

    describe(
        "stack",
        function() -- Line: 292; upvalues: u5 (val), expect (val)
            local u0 = ""

            local function createError() -- Line: 294; upvalues: u0 (ref), u5 (upval)
                u0 = tostring((debug.info(1, "l")) + 1)
                return (u5.new("initial message"))
            end

            itFIXME(
                "should include new message if stacktrace NOT accessed before",
                function() -- Line: 300; upvalues: u0 (ref), u5 (upval), expect (upval)
                    u0 = tostring((debug.info(1, "l")) + 1)
                    local v1 = u5.new("initial message")
                    v1.message = "new message"

                    assert(typeof(v1.stack) == "string", "stack should be defined")

                    local v2 = "LoadedCode%.LuauPolyfillTestModel%.Packages%._Workspace%.LuauPolyfill%-%d%.%d%.%d%.LuauPolyfill%.Error%.__tests__%.Error%.spec:"
                        .. u0 .. " function createError"
                    local v3 = v1.stack:find("Error: new message\n")
                    local v4 = v1.stack:find(v2, 1)

                    expect(v3).toBe(1)
                    expect(v4).toBe(20)
                end
            )

            it(
                "should include initial message if stacktrace IS accessed before",
                function() -- Line: 318; upvalues: u0 (ref), u5 (upval), expect (upval)
                    u0 = tostring((debug.info(1, "l")) + 1)
                    local v1 = u5.new("initial message")
                    local stack = v1.stack
                    v1.message = "new message"

                    assert(typeof(v1.stack) == "string", "stack should be defined")

                    local v2 = "LoadedCode%.LuauPolyfillTestModel%.Packages%._Workspace%.LuauPolyfill%-%d%.%d%.%d%.LuauPolyfill%.Error%.__tests__%.Error%.spec:"
                        .. u0 .. " function createError"
                    local v3 = v1.stack:find("Error: initial message\n")
                    local v4 = v1.stack:find(v2, 1)

                    expect(v3).toBe(1)
                    expect(v4).toBe(24)
                end
            )
        end
    )

    describe(
        "name",
        function() -- Line: 338; upvalues: u5 (val), expect (val)
            local u0 = ""

            local function createError() -- Line: 340; upvalues: u0 (ref), u5 (upval)
                u0 = tostring((debug.info(1, "l")) + 1)
                return (u5.new("initial message"))
            end

            itFIXME(
                "should include new name if stacktrace NOT accessed before",
                function() -- Line: 346; upvalues: u0 (ref), u5 (upval), expect (upval)
                    u0 = tostring((debug.info(1, "l")) + 1)
                    local v1 = u5.new("initial message")
                    v1.name = "MyCustomError"

                    assert(typeof(v1.stack) == "string", "stack should be defined")

                    local v2 = "LoadedCode%.LuauPolyfillTestModel%.Packages%._Workspace%.LuauPolyfill%-%d%.%d%.%d%.LuauPolyfill%.Error%.__tests__%.Error%.spec:"
                        .. u0 .. " function createError"
                    local v3 = v1.stack:find("MyCustomError: initial message\n")
                    local v4 = v1.stack:find(v2, 1)

                    expect(v3).toBe(1)
                    expect(v4).toBe(32)
                end
            )

            it(
                "should include initial name if stacktrace IS accessed before",
                function() -- Line: 364; upvalues: u0 (ref), u5 (upval), expect (upval)
                    u0 = tostring((debug.info(1, "l")) + 1)
                    local v1 = u5.new("initial message")
                    local stack = v1.stack
                    v1.name = "MyCustomError"

                    assert(typeof(v1.stack) == "string", "stack should be defined")

                    local v2 = "LoadedCode%.LuauPolyfillTestModel%.Packages%._Workspace%.LuauPolyfill%-%d%.%d%.%d%.LuauPolyfill%.Error%.__tests__%.Error%.spec:"
                        .. u0 .. " function createError"
                    local v3 = v1.stack:find("Error: initial message\n")
                    local v4 = v1.stack:find(v2, 1)

                    expect(v3).toBe(1)
                    expect(v4).toBe(24)
                end
            )
        end
    )

    describe(
        "__recalculateStacktrace",
        function() -- Line: 384; upvalues: u5 (val), expect (val)
            local u0 = ""

            local function createError() -- Line: 386; upvalues: u0 (ref), u5 (upval)
                u0 = tostring((debug.info(1, "l")) + 1)
                return (u5.new("initial message"))
            end

            it(
                "should include new message if __recalculateStacktrace is called",
                function() -- Line: 392; upvalues: u0 (ref), u5 (upval), expect (upval)
                    u0 = tostring((debug.info(1, "l")) + 1)
                    local v1 = u5.new("initial message")
                    v1.message = "new message"

                    u5.__recalculateStacktrace(v1)
                    assert(typeof(v1.stack) == "string", "stack should be defined")

                    local v2 = "LoadedCode%.LuauPolyfillTestModel%.Packages%._Workspace%.LuauPolyfill%-%d%.%d%.%d%.LuauPolyfill%.Error%.__tests__%.Error%.spec:"
                        .. u0 .. " function createError"
                    local v3 = v1.stack:find("Error: new message\n")
                    local v4 = v1.stack:find(v2, 1)

                    expect(v3).toBe(1)
                    expect(v4).toBe(20)
                end
            )

            it(
                "should include initial message if __recalculateStacktrace is NOT called",
                function() -- Line: 411; upvalues: u0 (ref), u5 (upval), expect (upval)
                    u0 = tostring((debug.info(1, "l")) + 1)
                    local v1 = u5.new("initial message")
                    v1.message = "new message"

                    assert(typeof(v1.stack) == "string", "stack should be defined")

                    local v2 = "LoadedCode%.LuauPolyfillTestModel%.Packages%._Workspace%.LuauPolyfill%-%d%.%d%.%d%.LuauPolyfill%.Error%.__tests__%.Error%.spec:"
                        .. u0 .. " function createError"
                    local v3 = v1.stack:find("Error: initial message\n", 1, true)
                    local v4 = v1.stack:find(v2, 1)

                    expect(v3).toBe(1)
                    expect(v4).toBe(24)
                end
            )
        end
    )

    describe(
        "extend Error",
        function() -- Line: 430; upvalues: u5 (val), u34 (val), expect (val), instanceof (val)
            local v1 = {__index = u5}
            local u6 = setmetatable(
                {},
                v1
            )
            u6.__index = u6

            function u6.new(a1) -- Line: 439; upvalues: u5 (upval), u6 (ref)
                local v1 = u5.new(a1)
                local v2 = u6
                local v3 = setmetatable(v1, v2)
                v3.name = "CustomError"

                return v3
            end

            it(
                "should have stack accessible from a subclass instance (using extends function)",
                function() -- Line: 445; upvalues: u34 (upval), expect (upval), instanceof (upval), u5 (upval)
                    local v1 = u34.new("some message")
                    expect(v1.stack).toBeDefined()
                    expect(instanceof(v1, u34)).toBe(true)
                    expect(instanceof(v1, u5)).toBe(true)
                end
            )

            it(
                "should have stack accessible from a subclass instance (manual)",
                function() -- Line: 453; upvalues: u6 (ref), expect (upval), instanceof (upval), u5 (upval)
                    local v1 = u6.new("some message")
                    expect(v1.stack).toBeDefined()
                    expect(instanceof(v1, u6)).toBe(true)
                    expect(instanceof(v1, u5)).toBe(true)
                end
            )
        end
    )
end