-- Script path: game:GetService("ReplicatedStorage").Packages._Index["roblox_luau-polyfill-string@1.2.5"]["luau-polyfill-string"].__tests__["charCodeAt.spec"]
-- Decompile time: 4.00 ms

return function() -- Line: 1
    local Parent = script.Parent.Parent
    local Parent_2 = Parent.Parent
    local charCodeAt = require(Parent.charCodeAt)
    local u10 = require(Parent_2.Number)
    local expect = (require(Parent_2.Dev.JestGlobals)).expect

    describe(
        "charCodeAt",
        function() -- Line: 11; upvalues: charCodeAt (val), expect (val), u10 (val)
            it(
                "returns 97 for a",
                function() -- Line: 12; upvalues: charCodeAt (upval), expect (upval)
                    local v1 = charCodeAt("apple", 1)
                    expect(v1).toBe(97)
                end
            )

            it(
                "returns 97 for a when not the first character",
                function() -- Line: 18; upvalues: charCodeAt (upval), expect (upval)
                    local v1 = charCodeAt("_apple", 2)
                    expect(v1).toBe(97)
                end
            )

            it(
                "returns 97 for a when not the first character and is the last character",
                function() -- Line: 24; upvalues: charCodeAt (upval), expect (upval)
                    local v1 = charCodeAt("_a", 2)
                    expect(v1).toBe(97)
                end
            )

            it(
                "returns special characters",
                function() -- Line: 30; upvalues: expect (upval), charCodeAt (upval)
                    expect(charCodeAt(" ", 1)).toBe(32)
                    expect(charCodeAt(",", 1)).toBe(44)
                    expect(charCodeAt("\t", 1)).toBe(9)
                    expect(charCodeAt("\n", 1)).toBe(10)
                    expect(65279).toBe(65279)

                    local v1 = utf8.char(65279)
                    expect(charCodeAt(v1, 1)).toBe(65279)
                    expect(charCodeAt("﻿", 1)).toBe(65279)
                end
            )

            it(
                "handle chars above 7-bit ascii",
                function() -- Line: 49; upvalues: expect (upval), charCodeAt (upval)
                    expect(charCodeAt("脣a", 1)).toBe(33059)
                    expect(charCodeAt("脣a", 2)).toBe(97)
                end
            )

            it(
                "returns NaN when position is out of bounds",
                function() -- Line: 61; upvalues: expect (upval), charCodeAt (upval), u10 (upval)
                    expect(charCodeAt("脣a", 0)).toBe(u10.NaN)
                    expect(charCodeAt("脣a", 3)).toBe(u10.NaN)
                    expect(charCodeAt("脣a", 100)).toBe(u10.NaN)
                end
            )

            it(
                "accepts a non-number index as an index of 1",
                function() -- Line: 69; upvalues: charCodeAt (upval), expect (upval)
                    local v1 = charCodeAt
                    expect(v1("脣a", "a")).toBe(33059)
                    expect(v1("脣a", nil)).toBe(33059)
                end
            )
        end
    )
end