-- Script path: game:GetService("ReplicatedStorage").Packages._Index["roblox_luau-polyfill-collections@1.2.5"]["luau-polyfill-collections"].Array.__tests__["slice.spec"]
-- Decompile time: 9.46 ms

return function() -- Line: 3
    local Parent = script.Parent.Parent
    local Parent_2 = Parent.Parent.Parent

    require(Parent_2.ES7Types)

    local slice = require(Parent.slice)
    local expect = require(Parent_2.Dev.JestGlobals).expect

    it(
        "Invalid argument",
        function() -- Line: 14; upvalues: expect (val), slice (val)
            expect(function() -- Line: 15; upvalues: slice (upval)
                slice(nil, 1)
            end).toThrow()
        end
    )

    it(
        "Return the whole array",
        function() -- Line: 21; upvalues: slice (val), expect (val)
            (expect(
                (slice({"ant", "bison", "camel", "duck", "elephant"}))
            )).toEqual({"ant", "bison", "camel", "duck", "elephant"})
        end
    )

    it(
        "Return from index 3 to end",
        function() -- Line: 33; upvalues: slice (val), expect (val)
            (expect(
                (slice(
                    {"ant", "bison", "camel", "duck", "elephant"},
                    3
                ))
            )).toEqual({"camel", "duck", "elephant"})
        end
    )

    it(
        "Return from index 3 to 5",
        function() -- Line: 39; upvalues: slice (val), expect (val)
            (expect(
                (slice(
                    {"ant", "bison", "camel", "duck", "elephant"},
                    3,
                    5
                ))
            )).toEqual({"camel", "duck"})
        end
    )

    it(
        "Return from index 2 to index 6 (out of bounds)",
        function() -- Line: 45; upvalues: slice (val), expect (val)
            (expect(
                (slice(
                    {"ant", "bison", "camel", "duck", "elephant"},
                    2,
                    6
                ))
            )).toEqual({"bison", "camel", "duck", "elephant"})
        end
    )

    describe(
        "Negative indices",
        function() -- Line: 51; upvalues: slice (val), expect (val)
            it(
                "Return from index 0 to end",
                function() -- Line: 52; upvalues: slice (upval), expect (upval)
                    local v1 = slice(
                        {"ant", "bison", "camel", "duck", "elephant"},
                        0
                    )
                    ;(expect(v1)).toEqual({"elephant"})
                end
            )

            it(
                "Return from index -1 to 0",
                function() -- Line: 58; upvalues: slice (upval), expect (upval)
                    local v1 = slice(
                        {"ant", "bison", "camel", "duck", "elephant"},
                        -1,
                        0
                    )
                    ;(expect(v1)).toEqual({"duck"})
                end
            )
        end
    )

    describe(
        "Return empty array",
        function() -- Line: 65; upvalues: slice (val), expect (val)
            it(
                "Start index out of bounds",
                function() -- Line: 66; upvalues: slice (upval), expect (upval)
                    local v1 = slice(
                        {"ant", "bison", "camel", "duck", "elephant"},
                        10
                    )
                    expect(v1).toEqual({})
                end
            )

            it(
                "Start index after end index",
                function() -- Line: 72; upvalues: slice (upval), expect (upval)
                    local v1 = slice(
                        {"ant", "bison", "camel", "duck", "elephant"},
                        2,
                        1
                    )
                    expect(v1).toEqual({})
                end
            )
        end
    )
end