-- Script path: game:GetService("ReplicatedStorage").Packages._Index["roblox_luau-polyfill-collections@1.2.5"]["luau-polyfill-collections"].Object.__tests__["is.spec"]
-- Decompile time: 2.72 ms

return function() -- Line: 3
    local Parent = script.Parent.Parent
    local Parent_2 = Parent.Parent.Parent
    local is = require(Parent.is)
    local expect = require(Parent_2.Dev.JestGlobals).expect

    it(
        "returns true when given ('foo', 'foo')",
        function() -- Line: 12; upvalues: expect (val), is (val)
            expect(is("foo", "foo")).toEqual(true)
        end
    )

    it(
        "returns false when given ('foo', 'bar')",
        function() -- Line: 16; upvalues: expect (val), is (val)
            expect(is("foo", "bar")).toEqual(false)
        end
    )

    it(
        "returns false when given ({}, {})",
        function() -- Line: 20; upvalues: expect (val), is (val)
            expect(
                is(
                    {},
                    {}
                )
            ).toEqual(false)
        end
    )

    local u26 = {a = 1}
    local u27 = {a = 1}

    it(
        "returns true when given (foo, foo)",
        function() -- Line: 27; upvalues: expect (val), is (val), u26 (val)
            expect(is(u26, u26)).toEqual(true)
        end
    )

    it(
        "returns false when given (foo, bar)",
        function() -- Line: 31; upvalues: expect (val), is (val), u26 (val), u27 (val)
            expect(is(u26, u27)).toEqual(false)
        end
    )

    it(
        "returns true when given (nil, nil)",
        function() -- Line: 35; upvalues: expect (val), is (val)
            expect(is(nil, nil)).toEqual(true)
        end
    )

    it(
        "returns false when given (0, -0)",
        function() -- Line: 39; upvalues: expect (val), is (val)
            expect(is(0, -0)).toEqual(false)
        end
    )

    it(
        "returns true when given (-0, -0)",
        function() -- Line: 43; upvalues: expect (val), is (val)
            expect(is(-0, -0)).toEqual(true)
        end
    )

    it(
        "returns true when given (0 / 0, 0 / 0)",
        function() -- Line: 47; upvalues: expect (val), is (val)
            expect(is((0 / 0), (0 / 0))).toEqual(true)
        end
    )
end