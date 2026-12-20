-- Script path: game:GetService("ReplicatedStorage").Packages._Index["roblox_luau-polyfill@1.2.5"]["luau-polyfill"].__tests__["extends.spec"]
-- Decompile time: 3.97 ms

return function() -- Line: 2
    local Parent = script.Parent.Parent
    local v1 = require(Parent)
    local extends = v1.extends
    local instanceof = v1.instanceof
    local Error = v1.Error
    local Parent_2 = Parent.Parent
    local expect = require(Parent_2.Dev.JestGlobals).expect

    it(
        "extends the example from the Lua style guide",
        function() -- Line: 14; upvalues: extends (val), expect (val), instanceof (val)
            local u0 = {}
            u0.__index = u0

            function u0.new() -- Line: 17; upvalues: u0 (val)
                local v1 = {phrase = "bark"}
                setmetatable(v1, u0)

                return v1
            end

            local v1 = extends(
                u0,
                "MySubClass",
                function(a1, a2) -- Line: 28
                    a1.phrase = a2
                end
            )
            local meow = v1.new("meow")

            expect(meow.phrase).toEqual("meow")
            expect(instanceof(meow, v1)).toEqual(true)
            expect(instanceof(meow, u0)).toEqual(true)
        end
    )

    it(
        "extending the Error class",
        function() -- Line: 39; upvalues: extends (val), Error (val), expect (val), instanceof (val)
            local v1 = extends(
                Error,
                "SubError",
                function(a1, a2) -- Line: 40
                    a1.message = a2
                    a1.name = "SubError"
                end
            )
            local test2 = v1("test2")

            expect(test2.message).toEqual("test2")
            expect(test2.name).toEqual("SubError")
            expect(instanceof(test2, v1))
            expect(instanceof(test2, Error))
        end
    )

    it(
        "tests multiple extensions of error and their tostring methods",
        function() -- Line: 52; upvalues: extends (val), Error (val), expect (val)
            local v1 = extends(
                Error,
                "SubError",
                function(a1) -- Line: 53
                end
            )
            local v2 = v1()

            expect((tostring(v1))).toEqual("SubError")
            expect((tostring(v2))).toEqual("Error")

            local v3 = extends(
                v1,
                "SubSubError",
                function(a1, a2) -- Line: 60
                    a1.message = a2
                    a1.name = "SubSubError"
                end
            )
            expect((tostring((v3())))).toEqual("SubSubError")
            expect((tostring((v3("msg"))))).toEqual("SubSubError: msg")
        end
    )
end