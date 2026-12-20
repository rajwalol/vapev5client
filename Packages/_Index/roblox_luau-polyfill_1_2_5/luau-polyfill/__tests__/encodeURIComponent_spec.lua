-- Script path: game:GetService("ReplicatedStorage").Packages._Index["roblox_luau-polyfill@1.2.5"]["luau-polyfill"].__tests__["encodeURIComponent.spec"]
-- Decompile time: 3.65 ms

return function() -- Line: 1
    local Parent = script.Parent.Parent
    local Parent_2 = Parent.Parent
    local expect = require(Parent_2.Dev.JestGlobals).expect
    local encodeURIComponent = require(Parent.encodeURIComponent)

    describe(
        "encodeURIComponent",
        function() -- Line: 9; upvalues: expect (val), encodeURIComponent (val)
            it(
                "encodes characters like MDN example #1",
                function() -- Line: 10; upvalues: expect (upval), encodeURIComponent (upval)
                    expect(encodeURIComponent("test?")).toEqual("test%3F")
                end
            )

            it(
                "encodes characters like MDN example #2",
                function() -- Line: 14; upvalues: expect (upval), encodeURIComponent (upval)
                    expect(encodeURIComponent("ÑˆÐµÐ»Ð»Ñ‹")).toEqual("%D1%88%D0%B5%D0%BB%D0%BB%D1%8B")
                end
            )

            it(
                "encodes characters like MDN example #3",
                function() -- Line: 18; upvalues: expect (upval), encodeURIComponent (upval)
                    expect(encodeURIComponent(";,/?:@&=+$")).toEqual("%3B%2C%2F%3F%3A%40%26%3D%2B%24")
                    expect(encodeURIComponent("-_.!~*'()")).toEqual("-_.!~*'()")
                    expect(encodeURIComponent("#")).toEqual("%23")
                    expect(encodeURIComponent("ABC abc 123")).toEqual("ABC%20abc%20123")
                    expect(encodeURIComponent("#$&+,/:;=?@")).toEqual("%23%24%26%2B%2C%2F%3A%3B%3D%3F%40")
                end
            )

            itSKIP(
                "throws like MDN example for URIError",
                function() -- Line: 32; upvalues: expect (upval), encodeURIComponent (upval)
                    expect(function() -- Line: 34; upvalues: encodeURIComponent (upval)
                        encodeURIComponent("í €í¿¿")
                    end).never.toThrow()

                    expect(function() -- Line: 38; upvalues: encodeURIComponent (upval)
                        encodeURIComponent("í¿¿")
                    end).toThrow("URI malformed")

                    expect(function() -- Line: 42; upvalues: encodeURIComponent (upval)
                        encodeURIComponent("í €")
                    end).toThrow("URI malformed")

                    expect(function() -- Line: 46; upvalues: encodeURIComponent (upval)
                        encodeURIComponent("í¿¾")
                    end).toThrow("URI malformed")
                end
            )
        end
    )
end