-- Script path: game:GetService("ReplicatedStorage").Packages._Index["roblox_luau-polyfill-number@1.2.5"]["luau-polyfill-number"].__tests__["toExponential.spec"]
-- Decompile time: 4.86 ms

return function() -- Line: 1
    local Parent = script.Parent.Parent
    local toExponential = require(Parent.toExponential)
    local Parent_2 = Parent.Parent
    local expect = require(Parent_2.Dev.JestGlobals).expect

    describe(
        "returns nil for invalid input",
        function() -- Line: 9; upvalues: expect (val), toExponential (val)
            itSKIP(
                "toExponential(nil)",
                function() -- Line: 11; upvalues: expect (upval), toExponential (upval)
                    expect(toExponential(nil)).toEqual("nan")
                end
            )

            itSKIP(
                "toExponential('abcd')",
                function() -- Line: 15; upvalues: expect (upval), toExponential (upval)
                    expect(toExponential("abcd")).toEqual("nan")
                end
            )
        end
    )

    describe(
        "throws for invalid values of fractionDigits",
        function() -- Line: 20; upvalues: expect (val), toExponential (val)
            it(
                "toExponential(77.1234, -1)",
                function() -- Line: 21; upvalues: expect (upval), toExponential (upval)
                    expect(function() -- Line: 22; upvalues: toExponential (upval)
                        toExponential(77.1234, -1)
                    end).toThrow()
                end
            )

            it(
                "toExponential(77.1234, 101)",
                function() -- Line: 27; upvalues: expect (upval), toExponential (upval)
                    expect(function() -- Line: 28; upvalues: toExponential (upval)
                        toExponential(77.1234, 101)
                    end).toThrow()
                end
            )

            it(
                "toExponential(77.1234, 'abcd')",
                function() -- Line: 33; upvalues: expect (upval), toExponential (upval)
                    expect(function() -- Line: 34; upvalues: toExponential (upval)
                        toExponential(77.1234, "abcd")
                    end).toThrow()
                end
            )
        end
    )

    it(
        "toExponential(77.1234)",
        function() -- Line: 40; upvalues: expect (val), toExponential (val)
            expect(toExponential(77.1234)).toEqual("7.71234e+1")
        end
    )

    it(
        "toExponential(77.1234, 0)",
        function() -- Line: 44; upvalues: expect (val), toExponential (val)
            expect(toExponential(77.1234, 0)).toEqual("8e+1")
        end
    )

    it(
        "toExponential(77.1234, 2)",
        function() -- Line: 48; upvalues: expect (val), toExponential (val)
            expect(toExponential(77.1234, 2)).toEqual("7.71e+1")
        end
    )

    it(
        "toExponential(77.1234, 4)",
        function() -- Line: 52; upvalues: expect (val), toExponential (val)
            expect(toExponential(77.1234, 4)).toEqual("7.7123e+1")
        end
    )

    it(
        "toExponential('77.1234')",
        function() -- Line: 56; upvalues: expect (val), toExponential (val)
            expect(toExponential(77.1234)).toEqual("7.71234e+1")
        end
    )

    it(
        "toExponential(77)",
        function() -- Line: 60; upvalues: expect (val), toExponential (val)
            expect(toExponential(77)).toEqual("7.7e+1")
        end
    )
end