-- Script path: game:GetService("ReplicatedStorage").Packages._Index["roblox_luau-polyfill-collections@1.2.5"]["luau-polyfill-collections"].Array.__tests__["splice.spec"]
-- Decompile time: 7.87 ms

return function() -- Line: 3
    local Parent = script.Parent.Parent
    local Parent_2 = Parent.Parent.Parent
    local splice = require(Parent.splice)
    local expect = require(Parent_2.Dev.JestGlobals).expect

    it(
        "Remove 0 (zero) elements before index 3, and insert \"drum\"",
        function() -- Line: 12; upvalues: splice (val), expect (val)
            local v1 = {"angel", "clown", "mandarin", "sturgeon"}
            local v2 = splice(v1, 3, 0, "drum")

            ;(expect(v1)).toEqual({"angel", "clown", "drum", "mandarin", "sturgeon"})
            expect(v2).toEqual({})
        end
    )

    it(
        "Remove 0 (zero) elements before index 3, and insert \"drum\" and \"guitar\"",
        function() -- Line: 26; upvalues: splice (val), expect (val)
            local v1 = {"angel", "clown", "mandarin", "sturgeon"}
            local v2 = splice(v1, 3, 0, "drum", "guitar")

            ;(expect(v1)).toEqual({"angel", "clown", "drum", "guitar", "mandarin", "sturgeon"})
            expect(v2).toEqual({})
        end
    )

    it(
        "Remove 1 element at index 4",
        function() -- Line: 41; upvalues: splice (val), expect (val)
            local v1 = {"angel", "clown", "drum", "mandarin", "sturgeon"}
            local v2 = splice(v1, 4, 1)

            ;(expect(v1)).toEqual({"angel", "clown", "drum", "sturgeon"})
            ;(expect(v2)).toEqual({"mandarin"})
        end
    )

    it(
        "Remove 1 element at index 3, and insert \"trumpet\"",
        function() -- Line: 49; upvalues: splice (val), expect (val)
            local v1 = {"angel", "clown", "drum", "sturgeon"}
            local v2 = splice(v1, 3, 1, "trumpet")

            ;(expect(v1)).toEqual({"angel", "clown", "trumpet", "sturgeon"})
            ;(expect(v2)).toEqual({"drum"})
        end
    )

    it(
        "Remove 2 elements from index 1, and insert \"parrot\", \"anemone\" and \"blue\"",
        function() -- Line: 57; upvalues: splice (val), expect (val)
            local v1 = {"angel", "clown", "trumpet", "sturgeon"}
            local v2 = splice(v1, 1, 2, "parrot", "anemone", "blue")

            ;(expect(v1)).toEqual({"parrot", "anemone", "blue", "trumpet", "sturgeon"})
            ;(expect(v2)).toEqual({"angel", "clown"})
        end
    )

    it(
        "Remove 2 elements from index 3",
        function() -- Line: 71; upvalues: splice (val), expect (val)
            local v1 = {"parrot", "anemone", "blue", "trumpet", "sturgeon"}
            local v2 = splice(v1, 3, 2)

            ;(expect(v1)).toEqual({"parrot", "anemone", "sturgeon"})
            ;(expect(v2)).toEqual({"blue", "trumpet"})
        end
    )

    it(
        "Remove 1 element from index -1",
        function() -- Line: 79; upvalues: splice (val), expect (val)
            local v1 = {"angel", "clown", "mandarin", "sturgeon"}
            local v2 = splice(v1, -1, 1)

            ;(expect(v1)).toEqual({"angel", "clown", "sturgeon"})
            ;(expect(v2)).toEqual({"mandarin"})
        end
    )

    it(
        "Remove all elements from index 3",
        function() -- Line: 87; upvalues: splice (val), expect (val)
            local v1 = {"angel", "clown", "mandarin", "sturgeon"}
            local v2 = splice(v1, 3)

            ;(expect(v1)).toEqual({"angel", "clown"})
            ;(expect(v2)).toEqual({"mandarin", "sturgeon"})
        end
    )
end