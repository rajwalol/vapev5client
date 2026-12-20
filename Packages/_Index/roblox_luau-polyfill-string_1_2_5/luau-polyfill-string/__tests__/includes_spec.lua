-- Script path: game:GetService("ReplicatedStorage").Packages._Index["roblox_luau-polyfill-string@1.2.5"]["luau-polyfill-string"].__tests__["includes.spec"]
-- Decompile time: 6.78 ms

return function() -- Line: 2
    local Parent = script.Parent.Parent
    local Parent_2 = Parent.Parent
    local includes = require(Parent.includes)
    local expect = require(Parent_2.Dev.JestGlobals).expect

    it(
        "returns true when substring is included",
        function() -- Line: 13; upvalues: expect (val), includes (val)
            expect(includes("To be, or not to be, that is the question.", "To be")).toEqual(true)
            expect(includes("To be, or not to be, that is the question.", "question")).toEqual(true)
            expect(includes("To be, or not to be, that is the question.", "that", 5)).toEqual(true)
            expect(includes("To be, or not to be, that is the question.", "that", "5")).toEqual(true)
            expect(includes("To be, or not to be, that is the question.", "To be", 0)).toEqual(true)
            expect(includes("To be, or not to be, that is the question.", "To be", -1)).toEqual(true)
        end
    )

    it(
        "returns false when substring is not included",
        function() -- Line: 22; upvalues: expect (val), includes (val)
            expect(includes("To be, or not to be, that is the question.", "TO BE")).toEqual(false)
            expect(includes("To be, or not to be, that is the question.", "foo")).toEqual(false)
        end
    )

    it(
        "returns false when position is beyond string length",
        function() -- Line: 27; upvalues: expect (val), includes (val)
            expect(includes("To be, or not to be, that is the question.", "n", 999)).toEqual(false)
            expect(includes("To be, or not to be, that is the question.", ".", 43)).toEqual(false)
        end
    )

    it(
        "returns true when position is exactly at string length",
        function() -- Line: 31; upvalues: expect (val), includes (val)
            expect(includes("To be, or not to be, that is the question.", "n", 41)).toEqual(true)
            expect(includes("To be, or not to be, that is the question.", ".", 42)).toEqual(true)
        end
    )

    it(
        "returns matched element when its a Lua pattern % character",
        function() -- Line: 36; upvalues: expect (val), includes (val)
            expect(includes("a%c", "%")).toEqual(true)
        end
    )

    it(
        "returns matched element when its a Lua pattern . character",
        function() -- Line: 42; upvalues: expect (val), includes (val)
            expect(includes("a.c", ".")).toEqual(true)
        end
    )

    it(
        "returns true when substring is not after (1-indexed) start position",
        function() -- Line: 48; upvalues: expect (val), includes (val)
            expect(includes("To be, or not to be, that is the question.", "To be", 1)).toEqual(true)
        end
    )

    it(
        "returns false when substring is not after (1-indexed) start position",
        function() -- Line: 52; upvalues: expect (val), includes (val)
            expect(includes("To be, or not to be, that is the question.", "To be", 4)).toEqual(false)
            expect(includes("To be, or not to be, that is the question.", "To be", 10000)).toEqual(false)
        end
    )

    it(
        "returns true when substring is blank",
        function() -- Line: 57; upvalues: expect (val), includes (val)
            expect(includes("To be, or not to be, that is the question.", "")).toEqual(true)
            expect(includes("To be, or not to be, that is the question.", "", -1)).toEqual(true)
            expect(includes("To be, or not to be, that is the question.", "", 99999)).toEqual(true)
        end
    )

    it(
        "returns true when multi-byte character present in the source string",
        function() -- Line: 63; upvalues: expect (val), includes (val)
            expect(includes("﻿abbbc", "b")).toEqual(true)
        end
    )

    it(
        "returns true after init index when multi-byte character present in the source string",
        function() -- Line: 69; upvalues: expect (val), includes (val)
            expect(includes("﻿ababc", "b", 4)).toEqual(true)
        end
    )

    it(
        "escapes Lua patterns for raw matching",
        function() -- Line: 75; upvalues: expect (val), includes (val)
            expect(includes("something", "%w")).toEqual(false)
            expect(includes("something%s", "%s")).toEqual(true)
        end
    )
end