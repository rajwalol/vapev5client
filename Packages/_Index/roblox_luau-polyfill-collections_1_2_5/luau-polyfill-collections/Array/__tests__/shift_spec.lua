-- Script path: game:GetService("ReplicatedStorage").Packages._Index["roblox_luau-polyfill-collections@1.2.5"]["luau-polyfill-collections"].Array.__tests__["shift.spec"]
-- Decompile time: 6.86 ms

return function() -- Line: 3
    local __DEV__ = _G.__DEV__
    local Parent = script.Parent.Parent
    local Parent_2 = Parent.Parent.Parent
    local shift = require(Parent.shift)
    local expect = require(Parent_2.Dev.JestGlobals).expect

    it(
        "shifts three element array",
        function() -- Line: 13; upvalues: shift (val), expect (val)
            local v1 = {1, 2, 3}
            local v2 = shift(v1)

            ;(expect(v1)).toEqual({2, 3})
            expect(v2).toEqual(1)
        end
    )

    it(
        "removes an element from an array",
        function() -- Line: 21; upvalues: shift (val), expect (val)
            local v1 = {"angel", "clown", "mandarin", "surgeon"}
            local v2 = shift(v1)

            ;(expect(v1)).toEqual({"clown", "mandarin", "surgeon"})
            expect(v2).toEqual("angel")
        end
    )

    it(
        "shifts in a loop",
        function() -- Line: 29; upvalues: shift (val), expect (val)
            local v1 = {"Andrew", "Edward", "Paul", "Chris", "John"}
            local v2 = ""
            local v3 = shift(v1)

            while v3 do
                v2 = v2 .. " " .. v3
                v3 = shift(v1)
            end

            expect(v2).toEqual(" Andrew Edward Paul Chris John")
        end
    )

    it(
        "shifts empty array",
        function() -- Line: 42; upvalues: shift (val), expect (val)
            local v1 = {}
            local v2 = shift(v1)

            expect(v1).toEqual({})
            expect(v2).toEqual(nil)
        end
    )

    if __DEV__ then
        it(
            "throws error on non-array",
            function() -- Line: 51; upvalues: shift (val), expect (val)
                local u0 = shift
                expect(function() -- Line: 55; upvalues: u0 (val)
                    u0("abc")
                end).toThrow("Array.shift called on non-array string")
            end
        )
    end
end