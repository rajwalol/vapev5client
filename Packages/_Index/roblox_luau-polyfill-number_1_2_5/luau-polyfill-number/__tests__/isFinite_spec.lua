-- Script path: game:GetService("ReplicatedStorage").Packages._Index["roblox_luau-polyfill-number@1.2.5"]["luau-polyfill-number"].__tests__["isFinite.spec"]
-- Decompile time: 2.35 ms

return function() -- Line: 1
    local Parent = script.Parent.Parent
    local isFinite = require(Parent.isFinite)
    local Parent_2 = Parent.Parent
    local expect = require(Parent_2.Dev.JestGlobals).expect

    for i, j in {0, 2e+64} do
        it(
            ("returns true for %s"):format((tostring(j))),
            function() -- Line: 20; upvalues: expect (val), isFinite (val), j (val)
                expect(isFinite(j)).toEqual(true)
            end
        )
    end

    for k, n in {(1 / 0), (0 / 0), (-1 / 0), "0"} do
        it(
            ("returns false for %s"):format((tostring(n))),
            function() -- Line: 26; upvalues: expect (val), isFinite (val), n (val)
                expect(isFinite(n)).toEqual(false)
            end
        )
    end

    it(
        "returns false for nil",
        function() -- Line: 31; upvalues: expect (val), isFinite (val)
            expect(isFinite(nil)).toEqual(false)
        end
    )
end