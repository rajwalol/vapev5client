-- Script path: game:GetService("ReplicatedStorage").Packages._Index["roblox_react-shared@17.3.12"]["react-shared"].__tests__["ErrorHandling.roblox.spec"]
-- Decompile time: 19.64 ms

local Parent = script.Parent.Parent.Parent
local JestGlobals = require(Parent.Dev.JestGlobals)
local expect = JestGlobals.expect
local describe = JestGlobals.describe
local it = JestGlobals.it
local u14 = require(Parent.LuauPolyfill)
local Error = u14.Error
local inspect = u14.util.inspect
local u23 = require(script.Parent.Parent["ErrorHandling.roblox"])
local describeError = u23.describeError
local errorToString = u23.errorToString
local parseReactError = u23.parseReactError

describe(
    "describeError",
    function() -- Line: 16; upvalues: it (val), describeError (val), expect (val), Error (val), u14 (val)
        it(
            "preserves original stack from string error when rethrown",
            function() -- Line: 17; upvalues: describeError (upval), expect (upval)
                local v1 = describeError
                local success, result = xpcall(
                    function() -- Line: 19
                        error("preserve stack from string error")
                    end,
                    v1
                )

                expect(success).toBe(false)
                expect(result.message).toBe("preserve stack from string error")

                local stack = result.stack
                local v2 = describeError
                local success_2, result_2 = xpcall(
                    function() -- Line: 29; upvalues: result (val)
                        error(result)
                    end,
                    v2
                )

                expect(success_2).toBe(false)
                expect(result_2.message).toBe("preserve stack from string error")
                expect(result_2.stack).toBe(stack)
            end
        )

        it(
            "preserves original stack from Error when rethrown",
            function() -- Line: 38; upvalues: Error (upval), describeError (upval), expect (upval)
                local v1 = describeError
                local success, result = xpcall(
                    function() -- Line: 40; upvalues: Error (upval)
                        error(Error.new("preserve stack from Error"))
                    end,
                    v1
                )

                expect(success).toBe(false)
                expect(result.message).toBe("preserve stack from Error")

                local stack = result.stack
                local v2 = describeError
                local success_2, result_2 = xpcall(
                    function() -- Line: 50; upvalues: result (val)
                        error(result)
                    end,
                    v2
                )

                expect(success_2).toBe(false)
                expect(result_2.message).toBe("preserve stack from Error")
                expect(result_2.stack).toBe(stack)
            end
        )

        it(
            "transforms string errors into Error objects",
            function() -- Line: 59; upvalues: describeError (upval), expect (upval), u14 (upval), Error (upval)
                local v1 = describeError
                local success, result = xpcall(
                    function() -- Line: 61
                        error("transform string into Error")
                    end,
                    v1
                )

                expect(success).toBe(false)
                expect(u14.instanceof(result, Error)).toBe(true)
                expect(result.message).toBe("transform string into Error")
                expect(result.stack).toContain(script:GetFullName())
            end
        )

        it(
            "rethrows Error objects without changing them",
            function() -- Line: 73; upvalues: Error (upval), describeError (upval), expect (upval)
                local u3 = Error.new("rethrow Error without changes")
                local v1 = describeError
                local success, result = xpcall(
                    function() -- Line: 75; upvalues: u3 (val)
                        error(u3)
                    end,
                    v1
                )

                expect(success).toBe(false)
                expect(result).toBe(u3)
            end
        )
    end
)

describe(
    "errorToString",
    function() -- Line: 86; upvalues: it (val), errorToString (val), Error (val), expect (val)
        it(
            "gives stack trace for Error",
            function() -- Line: 87; upvalues: errorToString (upval), Error (upval), expect (upval)
                local v1 = errorToString(Error.new("h0wdy"))
                expect(v1).toContain(script.Name)
                expect(v1).toContain("h0wdy")
            end
        )

        it(
            "prints random tables",
            function() -- Line: 93; upvalues: errorToString (upval), expect (upval)
                local v1 = errorToString({["$$h0wdy\n"] = 31337})
                expect(v1).toContain("$$h0wdy")
                expect(v1).toContain("31337")
            end
        )

        it(
            "prints arrays",
            function() -- Line: 99; upvalues: errorToString (upval), expect (upval)
                local v1 = errorToString({foo = 1, 2, 3})
                expect(v1).toContain("foo: 1")
            end
        )
    end
)

describe(
    "parseReactError",
    function()
        -- Line: 107
        -- upvalues: it (val), inspect (val), Error (val), parseReactError (val), expect (val), u23 (val)
        -- upvalues: errorToString (val)
        it(
            "returns the whole message if not formatted as expected",
            function() -- Line: 108; upvalues: inspect (upval), Error (upval), parseReactError (upval), expect (upval)
                local v1 = inspect(Error.new("not formatted for split"))
                local v2, v3 = parseReactError(v1)

                expect(v2.message).toBe(v1)
                expect(v2.stack).toBeNil()
                expect(v3).toBe("")
            end
        )

        it(
            "does not split errors with the wrong number of sections",
            function() -- Line: 120; upvalues: u23 (upval), parseReactError (upval), expect (upval)
                local v1 = table.concat(
                    {"a", "b", "c", "d"},
                    u23.__ERROR_DIVIDER
                )
                local v2, v3 = parseReactError(v1)

                expect(v2.message).toBe(v1)
                expect(v2.stack).toBeNil()
                expect(v3).toBe("")
            end
        )

        it(
            "parses errors created by errorToString",
            function()
                -- Line: 133
                -- upvalues: errorToString (upval), Error (upval), parseReactError (upval), expect (upval)
                local v1 = errorToString(Error.new("foo"))
                local v2 = debug.info(1, "l") - 1
                local v3 = string.format("%s:%d", debug.info(1, "s"), v2)
                local v4, v5 = parseReactError(v1)

                expect(v4.message).toBe("foo")
                expect(v4.stack).toContain(v3)
                expect(v5).toBe("")
            end
        )

        it(
            "separates the stack frame from the rethrow",
            function()
                -- Line: 146
                -- upvalues: Error (upval), errorToString (upval), expect (upval), parseReactError (upval)
                local bar = Error.new("bar")
                local v1 = debug.info(1, "l") - 1
                local v2 = string.format("%s:%d", debug.info(1, "s"), v1)
                local v3 = errorToString
                local success, result = xpcall(
                    function() -- Line: 151; upvalues: bar (val)
                        error(bar)
                    end,
                    v3
                )

                expect(success).toBe(false)

                local success_2, err = pcall(function() -- Line: 158; upvalues: result (val)
                    error(result)
                end)
                v1 = debug.info(1, "l") - 2
                local v4 = string.format("%s:%d", debug.info(1, "s"), v1)

                expect(success_2).toBe(false)

                local v5, v6 = parseReactError(err)
                expect(v5.message).toBe("bar")
                expect(v5.stack).toContain(v2)
                expect(v6).toContain(v4)
            end
        )
    end
)