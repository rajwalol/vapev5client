-- Script path: game:GetService("ReplicatedStorage").Packages._Index["roblox_luau-polyfill-string@1.2.5"]["luau-polyfill-string"].__tests__["indexOf.spec"]
-- Decompile time: 4.04 ms

return function() -- Line: 3
    local Parent = script.Parent.Parent
    local Parent_2 = Parent.Parent
    local indexOf = require(Parent.indexOf)
    local expect = require(Parent_2.Dev.JestGlobals).expect

    it(
        "returns the fromIndex when search term is empty string",
        function() -- Line: 12; upvalues: expect (val), indexOf (val)
            expect(indexOf("hello world", "")).toEqual(1)
            expect(indexOf("hello world", "", 1)).toEqual(1)
            expect(indexOf("hello world", "", 3)).toEqual(3)
            expect(indexOf("hello world", "", 6)).toEqual(6)
        end
    )

    it(
        "returns the string length when search term is empty string and fromIndex > length",
        function() -- Line: 19; upvalues: expect (val), indexOf (val)
            expect(indexOf("hello world", "", 11)).toEqual(11)
            expect(indexOf("hello world", "", 13)).toEqual(11)
            expect(indexOf("hello world", "", 16)).toEqual(11)
        end
    )

    it(
        "returns the index of the first occurrence of an element",
        function() -- Line: 25; upvalues: expect (val), indexOf (val)
            expect(indexOf("Blue Whale", "Blue")).toEqual(1)
        end
    )

    it(
        "begins at the start index when provided",
        function() -- Line: 29; upvalues: expect (val), indexOf (val)
            expect(indexOf("Blue Whale", "Whale", 5)).toEqual(6)
        end
    )

    it(
        "returns -1 when the value isn't present",
        function() -- Line: 33; upvalues: expect (val), indexOf (val)
            expect(indexOf("Blue Whale", "Blute")).toEqual(-1)
        end
    )

    it(
        "returns -1 when the fromIndex is too large",
        function() -- Line: 37; upvalues: expect (val), indexOf (val)
            expect(indexOf("Blue Whale", "Blue", 16)).toEqual(-1)
        end
    )

    it(
        "accepts a negative fromIndex",
        function() -- Line: 41; upvalues: expect (val), indexOf (val)
            expect(indexOf("Blue Whale", "Whale", -5)).toEqual(6)
        end
    )

    it(
        "accepts a 0 fromIndex (special case for Lua's 1-index arrays) and starts at the beginning",
        function() -- Line: 45; upvalues: expect (val), indexOf (val)
            expect(indexOf("Blue Whale", "Whale", 0)).toEqual(6)
        end
    )
end