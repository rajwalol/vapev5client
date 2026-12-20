-- Script path: game:GetService("ReplicatedStorage").Packages._Index["roblox_luau-polyfill-collections@1.2.5"]["luau-polyfill-collections"].Array.__tests__["includes.spec"]
-- Decompile time: 2.55 ms

return function() -- Line: 3
    local Parent = script.Parent.Parent
    local Parent_2 = Parent.Parent.Parent
    local includes = require(Parent.includes)
    local expect = require(Parent_2.Dev.JestGlobals).expect
    local u14 = {"ant", "bison", "camel", "duck", "bison"}

    it(
        "finds an element",
        function() -- Line: 14; upvalues: expect (val), includes (val), u14 (val)
            expect(includes(u14, "bison")).toBe(true)
        end
    )

    it(
        "does not find element when index after its position is provided",
        function() -- Line: 18; upvalues: expect (val), includes (val), u14 (val)
            expect(includes(u14, "ant", 3)).toBe(false)
        end
    )

    it(
        "returns false when the fromIndex is too large",
        function() -- Line: 22; upvalues: expect (val), includes (val), u14 (val)
            expect(includes(u14, "camel", 6)).toBe(false)
        end
    )

    it(
        "accepts a negative fromIndex, and subtracts it from the total length",
        function() -- Line: 26; upvalues: expect (val), includes (val), u14 (val)
            expect(includes(u14, "duck", -1)).toBe(true)
            expect(includes(u14, "camel", -2)).toBe(true)
            expect(includes(u14, "camel", -1)).toBe(false)
        end
    )

    it(
        "accepts a 0 fromIndex (special case for Lua's 1-index arrays) and starts at the end",
        function() -- Line: 32; upvalues: expect (val), includes (val), u14 (val)
            expect(includes(u14, "bison", 0)).toEqual(true)
        end
    )

    it(
        "starts at the beginning when it receives a too-large negative fromIndex",
        function() -- Line: 36; upvalues: expect (val), includes (val), u14 (val)
            expect(includes(u14, "bison", -10)).toBe(true)
            expect(includes(u14, "ant", -10)).toBe(true)
        end
    )
end