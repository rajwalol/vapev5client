-- Script path: game:GetService("ReplicatedStorage").Packages._Index["roblox_luau-polyfill-collections@1.2.5"]["luau-polyfill-collections"].Array.__tests__["some.spec"]
-- Decompile time: 6.91 ms

return function() -- Line: 3
    local Parent = script.Parent.Parent
    local Parent_2 = Parent.Parent.Parent
    local some = require(Parent.some)
    local expect = require(Parent_2.Dev.JestGlobals).expect

    it(
        "Invalid argument",
        function() -- Line: 12; upvalues: some (val), expect (val)
            local u0 = some
            expect(function() -- Line: 16; upvalues: u0 (val)
                u0(
                    nil,
                    function() -- Line: 17
                    end
                )
            end).toThrow()

            expect(function() -- Line: 19; upvalues: u0 (val)
                u0(
                    {0, 1},
                    nil
                )
            end).toThrow()
        end
    )

    it(
        "Testing value of array elements",
        function() -- Line: 24; upvalues: expect (val), some (val)
            local function v1(a1, a2, a3) -- Line: 25
                return a1 > 10
            end

            expect(
                some(
                    {2, 5, 8, 1, 4},
                    v1
                )
            ).toEqual(false)

            expect(
                some(
                    {12, 5, 8, 1, 4},
                    v1
                )
            ).toEqual(true)
        end
    )

    it(
        "Checking whether a value exists in an array",
        function() -- Line: 32; upvalues: some (val), expect (val)
            local v1 = {"apple", "banana", "mango", "guava"}

            local function v2(a1, a2) -- Line: 34; upvalues: some (upval)
                return some(
                    a1,
                    function(a1) -- Line: 35; upvalues: a2 (val)
                        return a2 == a1
                    end
                )
            end

            expect(v2(v1, "kela")).toEqual(false)
            expect(v2(v1, "banana")).toEqual(true)
        end
    )

    it(
        "Converting any value to Boolean",
        function() -- Line: 43; upvalues: some (val), expect (val)
            local u0 = {true, "true", 1}

            local function v1(a1) -- Line: 45; upvalues: some (upval), u0 (val)
                return some(
                    u0,
                    function(a1_2) -- Line: 46; upvalues: a1 (val)
                        return a1_2 == a1
                    end
                )
            end

            expect(v1(false)).toEqual(false)
            expect(v1("false")).toEqual(false)
            expect(v1(1)).toEqual(true)
            expect(v1("true")).toEqual(true)
        end
    )
end