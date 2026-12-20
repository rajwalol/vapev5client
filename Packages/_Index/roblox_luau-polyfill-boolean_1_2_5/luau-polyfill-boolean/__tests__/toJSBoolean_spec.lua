-- Script path: game:GetService("ReplicatedStorage").Packages._Index["roblox_luau-polyfill-boolean@1.2.5"]["luau-polyfill-boolean"].__tests__["toJSBoolean.spec"]
-- Decompile time: 4.48 ms

return function() -- Line: 1
    local Parent = script.Parent.Parent
    local toJSBoolean = require(Parent.toJSBoolean)
    local Parent_2 = Parent.Parent
    local expect = require(Parent_2.Dev.JestGlobals).expect

    it(
        "tests javascript falsy values",
        function() -- Line: 10; upvalues: expect (val), toJSBoolean (val)
            expect(toJSBoolean(false)).toEqual(false)
            expect(toJSBoolean(0)).toEqual(false)
            expect(toJSBoolean(-0)).toEqual(false)
            expect(toJSBoolean("")).toEqual(false)
            expect(toJSBoolean(nil)).toEqual(false)
            expect(toJSBoolean((0 / 0))).toEqual(false)
        end
    )

    it(
        "tests javascript truthy values",
        function() -- Line: 20; upvalues: expect (val), toJSBoolean (val)
            expect(toJSBoolean(true)).toEqual(true)

            expect(
                toJSBoolean({})
            ).toEqual(true)

            expect(toJSBoolean(42)).toEqual(true)
            expect(toJSBoolean("0")).toEqual(true)
            expect(toJSBoolean("false")).toEqual(true)
            expect(toJSBoolean(DateTime.now())).toEqual(true)
            expect(toJSBoolean(-42)).toEqual(true)
            expect(toJSBoolean(3.14)).toEqual(true)
            expect(toJSBoolean(-3.14)).toEqual(true)
            expect(toJSBoolean((1 / 0))).toEqual(true)
            expect(toJSBoolean((-1 / 0))).toEqual(true)
        end
    )
end