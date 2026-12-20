-- Script path: game:GetService("ReplicatedStorage").Packages._Index["roblox_luau-polyfill-collections@1.2.5"]["luau-polyfill-collections"].Object.__tests__["entries.spec"]
-- Decompile time: 5.47 ms

return function() -- Line: 4
    local Parent = script.Parent.Parent
    local Parent_2 = Parent.Parent.Parent
    local entries = require(Parent.entries)

    require(Parent_2.ES7Types)

    local expect = require(Parent_2.Dev.JestGlobals).expect
    it(
        "returns an empty array for an empty table",
        function() -- Line: 16; upvalues: expect (val), entries (val)
            expect(
                entries({})
            ).toEqual({})
        end
    )

    it(
        "returns an array of key-value pairs",
        function() -- Line: 20; upvalues: entries (val), expect (val)
            local v1 = entries({foo = "bar", baz = 42})
            table.sort(
                v1,
                function(a1, a2) -- Line: 25
                    return a1[1] < a2[1]
                end
            )

            ;(expect(v1)).toEqual({{"baz", 42}, {"foo", "bar"}})
        end
    )

    itSKIP(
        "returns an array with the stringified indexes given an array",
        function() -- Line: 38; upvalues: expect (val), entries (val)
            (expect(
                (entries({true, false, "foo"}))
            )).toEqual({{"1", true}, {"2", false}, {"3", "foo"}})
        end
    )

    it(
        "coerces a string into an object and returns the list of pairs",
        function() -- Line: 46; upvalues: expect (val), entries (val)
            (expect((entries("bar")))).toEqual({{"1", "b"}, {"2", "a"}, {"3", "r"}})
        end
    )

    it(
        "returns an empty array for non-table and non-string values",
        function() -- Line: 54; upvalues: entries (val), expect (val)
            expect(entries(10)).toEqual({})
            expect(entries(true)).toEqual({})

            expect(
                entries(function() -- Line: 59
                end)
            ).toEqual({})
        end
    )

    it(
        "throws given a nil value",
        function() -- Line: 62; upvalues: expect (val), entries (val)
            expect(function() -- Line: 63; upvalues: entries (upval)
                entries(nil)
            end).toThrow("cannot get entries from a nil value")
        end
    )
end