-- Script path: game:GetService("ReplicatedStorage").Packages._Index["roblox_luau-polyfill-console@1.2.5"]["luau-polyfill-console"].__tests__["console.spec"]
-- Decompile time: 10.44 ms

return function() -- Line: 1
    local Parent = script.Parent.Parent
    local Parent_2 = Parent.Parent
    local makeConsoleImpl = require(Parent.makeConsoleImpl)
    local expect = require(Parent_2.Dev.JestGlobals).expect
    local u13 = nil
    local u14 = nil
    local u15 = nil

    local function capturePrint(...) -- Line: 13; upvalues: u14 (ref)
        table.insert(
            u14,
            (table.concat(
                {...},
                " "
            ))
        )
    end

    local function overridePrint(a1, ...) -- Line: 18; upvalues: capturePrint (val); types: a1: function
        local print = (getfenv(a1)).print
        local v1 = getfenv(a1)
        v1.print = capturePrint

        a1(...)

        getfenv(a1).print = print
    end

    local function captureWarn(...) -- Line: 25; upvalues: u15 (ref)
        table.insert(
            u15,
            (table.concat(
                {...},
                " "
            ))
        )
    end

    local function overrideWarn(a1, ...) -- Line: 30; upvalues: captureWarn (val); types: a1: function
        local warn = (getfenv(a1)).warn
        local v1 = getfenv(a1)
        v1.warn = captureWarn

        a1(...)

        getfenv(a1).warn = warn
    end

    beforeEach(function() -- Line: 37; upvalues: u14 (ref), u15 (ref), u13 (ref), makeConsoleImpl (val)
        u14 = {}
        u15 = {}
        u13 = makeConsoleImpl()
    end)

    describe(
        "log",
        function() -- Line: 43; upvalues: overridePrint (val), u13 (ref), expect (val), u14 (ref)
            it(
                "should print a given message",
                function() -- Line: 44; upvalues: overridePrint (upval), u13 (upval), expect (upval), u14 (upval)
                    overridePrint(u13.log, "This is a message")
                    expect(#u14).toEqual(1)
                    expect(u14[1]).toEqual("This is a message")
                end
            )

            it(
                "should print a message with formatting",
                function() -- Line: 51; upvalues: overridePrint (upval), u13 (upval), expect (upval), u14 (upval)
                    overridePrint(u13.log, "%d bottles", 99)
                    overridePrint(u13.log, "of %s on the wall", "soda")
                    expect(#u14).toEqual(2)
                    expect(u14[1]).toEqual("99 bottles")
                    expect(u14[2]).toEqual("of soda on the wall")
                end
            )
        end
    )

    describe(
        "info",
        function() -- Line: 62; upvalues: overridePrint (val), u13 (ref), expect (val), u14 (ref)
            it(
                "should print a given message",
                function() -- Line: 63; upvalues: overridePrint (upval), u13 (upval), expect (upval), u14 (upval)
                    overridePrint(u13.info, "This is a message")
                    expect(#u14).toEqual(1)
                    expect(u14[1]).toEqual("This is a message")
                end
            )

            it(
                "should print a message with formatting",
                function() -- Line: 70; upvalues: overridePrint (upval), u13 (upval), expect (upval), u14 (upval)
                    overridePrint(u13.info, "%d bottles", 99)
                    overridePrint(u13.info, "of %s on the wall", "soda")
                    expect(#u14).toEqual(2)
                    expect(u14[1]).toEqual("99 bottles")
                    expect(u14[2]).toEqual("of soda on the wall")
                end
            )
        end
    )

    describe(
        "warn",
        function() -- Line: 80; upvalues: overrideWarn (val), u13 (ref), expect (val), u15 (ref)
            it(
                "should use the 'warn' builtin",
                function() -- Line: 81; upvalues: overrideWarn (upval), u13 (upval), expect (upval), u15 (upval)
                    overrideWarn(u13.warn, "This is a warning")
                    expect(#u15).toEqual(1)
                    expect(u15[1]).toEqual("This is a warning")
                end
            )

            it(
                "should print a warning with formatting",
                function() -- Line: 88; upvalues: overrideWarn (upval), u13 (upval), expect (upval), u15 (upval)
                    overrideWarn(u13.warn, "%d bottles", 99)
                    overrideWarn(u13.warn, "of %s on the wall", "soda")
                    expect(#u15).toEqual(2)
                    expect(u15[1]).toEqual("99 bottles")
                    expect(u15[2]).toEqual("of soda on the wall")
                end
            )
        end
    )

    describe(
        "error",
        function() -- Line: 99; upvalues: overrideWarn (val), u13 (ref), expect (val), u15 (ref)
            it(
                "should use the 'warn' builtin",
                function() -- Line: 100; upvalues: overrideWarn (upval), u13 (upval), expect (upval), u15 (upval)
                    overrideWarn(u13.error, "This is an error")
                    expect(#u15).toEqual(1)
                    expect(u15[1]).toEqual("This is an error")
                end
            )

            it(
                "should print an error with formatting",
                function() -- Line: 107; upvalues: overrideWarn (upval), u13 (upval), expect (upval), u15 (upval)
                    overrideWarn(u13.error, "%d bottles", 99)
                    overrideWarn(u13.error, "of %s on the wall", "soda")
                    expect(#u15).toEqual(2)
                    expect(u15[1]).toEqual("99 bottles")
                    expect(u15[2]).toEqual("of soda on the wall")
                end
            )
        end
    )

    describe(
        "groups",
        function() -- Line: 117; upvalues: overridePrint (val), u13 (ref), expect (val), u14 (ref)
            it(
                "adds indentation to subsequent logs",
                function() -- Line: 118; upvalues: overridePrint (upval), u13 (upval), expect (upval), u14 (upval)
                    overridePrint(u13.group, "begin group")
                    overridePrint(u13.log, "some log")
                    u13.groupEnd()
                    overridePrint(u13.log, "no more group")
                    expect(#u14).toEqual(3)
                    expect(u14[1]).toEqual("begin group")
                    expect(u14[2]).toEqual("  some log")
                    expect(u14[3]).toEqual("no more group")
                end
            )

            it(
                "nests several layers deep",
                function() -- Line: 130; upvalues: overridePrint (upval), u13 (upval), expect (upval), u14 (upval)
                    overridePrint(u13.group, "begin group 1")
                    overridePrint(u13.log, "once indented")
                    overridePrint(u13.group, "begin group 2")
                    overridePrint(u13.log, "twice indented")
                    u13.groupEnd()
                    overridePrint(u13.log, "once indented")
                    u13.groupEnd()
                    overridePrint(u13.log, "not indented")
                    expect(#u14).toEqual(6)
                    expect(u14[1]).toEqual("begin group 1")
                    expect(u14[2]).toEqual("  once indented")
                    expect(u14[3]).toEqual("  begin group 2")
                    expect(u14[4]).toEqual("    twice indented")
                    expect(u14[5]).toEqual("  once indented")
                    expect(u14[6]).toEqual("not indented")
                end
            )

            it(
                "does not print anything when ending a group",
                function() -- Line: 149; upvalues: overridePrint (upval), u13 (upval), expect (upval), u14 (upval)
                    overridePrint(u13.group, "begin group")
                    overridePrint(u13.groupEnd)
                    expect(#u14).toEqual(1)
                    expect(u14[1]).toEqual("begin group")
                end
            )

            it(
                "does nothing when 'ending' a non-existent group",
                function() -- Line: 157; upvalues: expect (upval), u13 (upval)
                    expect(function() -- Line: 158; upvalues: u13 (upval)
                        u13.groupEnd()
                    end).never.toThrow()
                end
            )

            it(
                "works correctly after 'ending' a non-existent group",
                function() -- Line: 163; upvalues: u13 (upval), overridePrint (upval), expect (upval), u14 (upval)
                    u13.groupEnd()
                    overridePrint(u13.log, "top-level message")
                    overridePrint(u13.group, "begin group")
                    overridePrint(u13.log, "group 1 message")
                    u13.groupEnd()
                    overridePrint(u13.log, "top-level message")
                    expect(#u14).toEqual(4)
                    expect(u14[1]).toEqual("top-level message")
                    expect(u14[2]).toEqual("begin group")
                    expect(u14[3]).toEqual("  group 1 message")
                    expect(u14[4]).toEqual("top-level message")
                end
            )
        end
    )
end