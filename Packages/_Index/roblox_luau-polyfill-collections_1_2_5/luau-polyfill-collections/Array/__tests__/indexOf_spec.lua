-- Script path: game:GetService("ReplicatedStorage").Packages._Index["roblox_luau-polyfill-collections@1.2.5"]["luau-polyfill-collections"].Array.__tests__["indexOf.spec"]
-- Decompile time: 4.16 ms

return function() -- Line: 3
    local Parent = script.Parent.Parent
    local Parent_2 = Parent.Parent.Parent
    local indexOf = require(Parent.indexOf)
    local expect = require(Parent_2.Dev.JestGlobals).expect
    local u14 = {"ant", "bison", "camel", "duck", "bison"}

    it(
        "returns the index of the first occurrence of an element",
        function() -- Line: 14; upvalues: expect (val), indexOf (val), u14 (val)
            expect(indexOf(u14, "bison")).toEqual(2)
        end
    )

    it(
        "begins at the start index when provided",
        function() -- Line: 18; upvalues: expect (val), indexOf (val), u14 (val)
            expect(indexOf(u14, "bison", 3)).toEqual(5)
        end
    )

    it(
        "returns -1 when the value isn't present",
        function() -- Line: 22; upvalues: expect (val), indexOf (val), u14 (val)
            expect(indexOf(u14, "giraffe")).toEqual(-1)
        end
    )

    it(
        "returns -1 when the fromIndex is too large",
        function() -- Line: 26; upvalues: expect (val), indexOf (val), u14 (val)
            expect(indexOf(u14, "camel", 6)).toEqual(-1)
        end
    )

    it(
        "accepts a negative fromIndex, and subtracts it from the total length",
        function() -- Line: 30; upvalues: expect (val), indexOf (val), u14 (val)
            expect(indexOf(u14, "bison", -4)).toEqual(2)
            expect(indexOf(u14, "bison", -2)).toEqual(5)
            expect(indexOf(u14, "ant", -2)).toEqual(-1)
        end
    )

    it(
        "accepts a 0 fromIndex (special case for Lua's 1-index arrays) and starts at the end",
        function() -- Line: 36; upvalues: expect (val), indexOf (val), u14 (val)
            expect(indexOf(u14, "bison", 0)).toEqual(5)
        end
    )

    it(
        "starts at the beginning when it receives a too-large negative fromIndex",
        function() -- Line: 40; upvalues: expect (val), indexOf (val), u14 (val)
            expect(indexOf(u14, "bison", -10)).toEqual(2)
            expect(indexOf(u14, "ant", -10)).toEqual(1)
        end
    )

    it(
        "uses strict equality",
        function() -- Line: 45; upvalues: expect (val), indexOf (val)
            local v1 = {x = 1}
            local v2 = {v1, {x = 2}, {x = 3}}

            expect(
                indexOf(
                    v2,
                    {x = 2}
                )
            ).toEqual(-1)

            expect(indexOf(v2, v1)).toEqual(1)
        end
    )
end