-- Script path: game:GetService("ReplicatedStorage").Packages._Index["roblox_luau-polyfill-string@1.2.5"]["luau-polyfill-string"].__tests__["split.spec"]
-- Decompile time: 6.21 ms

return function() -- Line: 1
    local Parent = script.Parent.Parent
    local Parent_2 = Parent.Parent
    local split = require(Parent.split)
    local expect = require(Parent_2.Dev.JestGlobals).expect

    it(
        "should split with single split pattern",
        function() -- Line: 9; upvalues: expect (val), split (val)
            (expect((split("The quick brown fox jumps over the lazy dog.", " ")))).toEqual({"The", "quick", "brown", "fox", "jumps", "over", "the", "lazy", "dog."})
        end
    )

    it(
        "should split with table with single split pattern",
        function() -- Line: 24; upvalues: expect (val), split (val)
            (expect(
                (split(
                    "The quick brown fox jumps over the lazy dog.",
                    {" "}
                ))
            )).toEqual({"The", "quick", "brown", "fox", "jumps", "over", "the", "lazy", "dog."})
        end
    )

    it(
        "should split with table with multiple split pattern",
        function() -- Line: 39; upvalues: expect (val), split (val)
            (expect(
                (split(
                    "one\ntwo\rthree\r\nfour",
                    {"\r\n", "\r", "\n"}
                ))
            )).toEqual({"one", "two", "three", "four"})
        end
    )

    it(
        "should include empty string in the beginning",
        function() -- Line: 49; upvalues: expect (val), split (val)
            (expect(
                (split(
                    "babc",
                    {"b"}
                ))
            )).toEqual({"", "a", "c"})
        end
    )

    it(
        "should include empty string in the end",
        function() -- Line: 54; upvalues: expect (val), split (val)
            (expect(
                (split(
                    "abcb",
                    {"b"}
                ))
            )).toEqual({"a", "c", ""})
        end
    )

    it(
        "should not interpret Lua pattern matching characters",
        function() -- Line: 59; upvalues: expect (val), split (val)
            (expect((split("a.b.c", ".")))).toEqual({"a", "b", "c"})
            ;(expect((split("a%b%c", "%")))).toEqual({"a", "b", "c"})
        end
    )

    it(
        "should include whole string if no match",
        function() -- Line: 66; upvalues: expect (val), split (val)
            (expect(
                (split(
                    "abc",
                    {"d"}
                ))
            )).toEqual({"abc"})
        end
    )

    it(
        "should include whole string if pattern is nil",
        function() -- Line: 71; upvalues: expect (val), split (val)
            (expect((split("abc", nil)))).toEqual({"abc"})
        end
    )

    it(
        "should include whole string if pattern is an empty string",
        function() -- Line: 76; upvalues: expect (val), split (val)
            (expect((split("abc", "")))).toEqual({"a", "b", "c"})
        end
    )

    it(
        "should split the string containing multi-byte character",
        function() -- Line: 81; upvalues: split (val), expect (val)
            (expect(
                (split(
                    "﻿|# \"Comment\" string\n,|",
                    {"\r\n", "\n", "\r"}
                ))
            )).toEqual({"﻿|# \"Comment\" string", ",|"})
        end
    )

    it(
        "should return no splits when limit is 0",
        function() -- Line: 90; upvalues: split (val), expect (val)
            expect((split("And then Bob is your Uncle", " ", 0))).toEqual({})
        end
    )

    it(
        "should return one split when limit is 1",
        function() -- Line: 96; upvalues: split (val), expect (val)
            (expect((split("And then Bob is your Uncle", " ", 1)))).toEqual({"And"})
        end
    )

    it(
        "should return a limited number of splits",
        function() -- Line: 104; upvalues: split (val), expect (val)
            (expect((split("And then Bob is your Uncle", " ", 3)))).toEqual({"And", "then", "Bob"})
        end
    )

    it(
        "should return all splits when limit is negative",
        function() -- Line: 114; upvalues: split (val), expect (val)
            (expect((split("And then Bob is your Uncle", " ", -1)))).toEqual({"And", "then", "Bob", "is", "your", "Uncle"})
        end
    )
end