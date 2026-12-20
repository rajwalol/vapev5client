-- Script path: game:GetService("ReplicatedStorage").Packages._Index["roblox_luau-polyfill-collections@1.2.5"]["luau-polyfill-collections"].Object.__tests__["values.spec"]
-- Decompile time: 2.63 ms

return function() -- Line: 1
    local Parent = script.Parent.Parent
    local Parent_2 = Parent.Parent.Parent
    local values = require(Parent.values)
    local expect = require(Parent_2.Dev.JestGlobals).expect

    it(
        "returns the values of a table",
        function() -- Line: 10; upvalues: values (val), expect (val)
            local v1 = values({foo = "bar", baz = "zoo"})
            table.sort(v1)
            ;(expect(v1)).toEqual({"bar", "zoo"})
        end
    )

    it(
        "returns the values of an array-like table",
        function() -- Line: 19; upvalues: values (val), expect (val)
            local v1 = values({"bar", "foo"})
            table.sort(v1)
            ;(expect(v1)).toEqual({"bar", "foo"})
        end
    )

    it(
        "returns an array of character given a string",
        function() -- Line: 25; upvalues: expect (val), values (val)
            (expect((values("bar")))).toEqual({"b", "a", "r"})
        end
    )

    itSKIP(
        "throws given nil",
        function() -- Line: 30; upvalues: expect (val)
            expect(function() -- Line: 31
            end).toThrow("cannot extract values from a nil value")
        end
    )
end