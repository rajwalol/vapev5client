-- Script path: game:GetService("ReplicatedStorage").Packages._Index["roblox_luau-polyfill-collections@1.2.5"]["luau-polyfill-collections"].Object.__tests__["keys.spec"]
-- Decompile time: 3.42 ms

return function() -- Line: 1
    local Parent = script.Parent.Parent
    local Parent_2 = Parent.Parent
    local Parent_3 = Parent_2.Parent
    local keys = require(Parent.keys)
    local u11 = require(Parent_2.Set)
    local expect = require(Parent_3.Dev.JestGlobals).expect

    it(
        "returns an empty array for an empty table",
        function() -- Line: 11; upvalues: expect (val), keys (val)
            local v1 = {}
            expect(#keys(v1)).toEqual(0)
        end
    )

    it(
        "returns an empty array for Sets",
        function() -- Line: 15; upvalues: expect (val), keys (val), u11 (val)
            expect(
                keys(
                    u11.new({1, 2, 3})
                )
            ).toEqual({})
        end
    )

    it(
        "returns an array with the table keys",
        function() -- Line: 19; upvalues: keys (val), expect (val)
            local v1 = keys({foo = true, bar = false})
            expect(#v1).toEqual(2)
            table.sort(v1)
            ;(expect(v1)).toEqual({"bar", "foo"})
        end
    )

    it(
        "returns an array of indices when given a string",
        function() -- Line: 27; upvalues: keys (val), expect (val)
            local Roblox = keys("Roblox")
            expect(#Roblox).toEqual(6)
            ;(expect(Roblox)).toEqual({"1", "2", "3", "4", "5", "6"})
        end
    )

    itSKIP(
        "returns an empty array given a number",
        function() -- Line: 35
        end
    )

    itSKIP(
        "returns an empty array given boolean",
        function() -- Line: 40
        end
    )

    itSKIP(
        "throws when given nil",
        function() -- Line: 46; upvalues: expect (val)
            expect(function() -- Line: 47
            end).toThrow("cannot extract keys from a nil value")
        end
    )

    itSKIP(
        "returns an array of stringified index given an array",
        function() -- Line: 55; upvalues: expect (val), keys (val)
            (expect(
                (keys({true, false, true}))
            )).toEqual({"1", "2", "3"})
        end
    )
end