-- Script path: game:GetService("ReplicatedStorage").Packages._Index["roblox_luau-polyfill-collections@1.2.5"]["luau-polyfill-collections"].Array.__tests__["isArray.spec"]
-- Decompile time: 6.56 ms

return function() -- Line: 3
    local Parent = script.Parent.Parent
    local Parent_2 = Parent.Parent
    local Parent_3 = Parent_2.Parent
    local Map = require(Parent_2).Map

    require(Parent_3.ES7Types)

    local u16 = require(Parent.isArray)
    local expect = require(Parent_3.Dev.JestGlobals).expect

    it(
        "returns false for non-tables",
        function() -- Line: 16; upvalues: expect (val), u16 (val)
            expect(u16(nil)).toEqual(false)
            expect(u16(1)).toEqual(false)
            expect(u16("hello")).toEqual(false)

            expect(
                u16(function() -- Line: 20
                end)
            ).toEqual(false)

            expect(u16(newproxy(false))).toEqual(false)
        end
    )

    it(
        "returns false for tables with non-number keys",
        function() -- Line: 24; upvalues: expect (val), u16 (val), Map (val)
            expect(
                u16({hello = 1})
            ).toEqual(false)

            expect(
                u16({
                    [function() -- Line: 26
                    end] = 1,
                })
            ).toEqual(false)

            expect(
                u16({[(newproxy(false))] = 1})
            ).toEqual(false)

            expect(u16(Map.new())).toEqual(false)
        end
    )

    it(
        "returns false for a table with non-integer key",
        function() -- Line: 31; upvalues: expect (val), u16 (val)
            expect(
                u16({[0.5] = true})
            ).toEqual(false)
        end
    )

    it(
        "returns false for a table with a key equal to zero",
        function() -- Line: 35; upvalues: expect (val), u16 (val)
            expect(
                u16({[0] = true})
            ).toEqual(false)
        end
    )

    it(
        "returns true for an empty table",
        function() -- Line: 39; upvalues: expect (val), u16 (val)
            expect(
                u16({})
            ).toEqual(true)
        end
    )

    it(
        "returns false for sparse arrays",
        function() -- Line: 43; upvalues: expect (val), u16 (val)
            expect(
                u16({"1", [3] = "3"})
            ).toEqual(false)

            expect(
                u16({[5] = "5", [3] = "3", "1", "2"})
            ).toEqual(false)

            expect(
                u16({[3] = "3", [2] = "2"})
            ).toEqual(false)
        end
    )

    it(
        "returns false for tables with non-positive-number keys",
        function() -- Line: 60; upvalues: expect (val), u16 (val)
            expect(
                u16({[-2] = "-2", [2] = "2", [3] = "3"})
            ).toEqual(false)
        end
    )

    it(
        "returns true for valid arrays",
        function() -- Line: 68; upvalues: expect (val), u16 (val)
            expect(
                u16({"a", "b", "c"})
            ).toEqual(true)

            expect(
                u16({1, 2, 3})
            ).toEqual(true)

            expect(
                u16({
                    1,
                    "b",
                    function() -- Line: 71
                    end,
                })
            ).toEqual(true)
        end
    )
end