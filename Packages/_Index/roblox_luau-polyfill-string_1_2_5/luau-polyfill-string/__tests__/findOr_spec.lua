-- Script path: game:GetService("ReplicatedStorage").Packages._Index["roblox_luau-polyfill-string@1.2.5"]["luau-polyfill-string"].__tests__["findOr.spec"]
-- Decompile time: 4.56 ms

return function() -- Line: 1
    local Parent = script.Parent.Parent
    local Parent_2 = Parent.Parent
    local findOr = require(Parent.findOr)
    local expect = require(Parent_2.Dev.JestGlobals).expect

    it(
        "returns nil when not found",
        function() -- Line: 9; upvalues: findOr (val), expect (val)
            expect(
                (findOr(
                    "abc",
                    {"d"}
                ))
            ).toEqual(nil)
        end
    )

    it(
        "returns matched element",
        function() -- Line: 17; upvalues: findOr (val), expect (val)
            expect(
                (findOr(
                    "abc",
                    {"b"}
                ))
            ).toEqual({index = 2, match = "b"})
        end
    )

    it(
        "returns matched element when its a Lua pattern % character",
        function() -- Line: 28; upvalues: findOr (val), expect (val)
            expect(
                (findOr(
                    "a%c",
                    {"%"}
                ))
            ).toEqual({index = 2, match = "%"})
        end
    )

    it(
        "returns matched element when its a Lua pattern . character",
        function() -- Line: 39; upvalues: findOr (val), expect (val)
            expect(
                (findOr(
                    "a.c",
                    {"."}
                ))
            ).toEqual({index = 2, match = "."})
        end
    )

    it(
        "returns 2nd instance of matched element after start position",
        function() -- Line: 50; upvalues: findOr (val), expect (val)
            expect(
                (findOr(
                    "abcb",
                    {"b"},
                    3
                ))
            ).toEqual({index = 4, match = "b"})
        end
    )

    it(
        "returns if any items match",
        function() -- Line: 61; upvalues: findOr (val), expect (val)
            expect(
                (findOr(
                    "_rn_r_n",
                    {"rn", "r", "n"}
                ))
            ).toEqual({index = 2, match = "rn"})
        end
    )

    it(
        "returns 2nd instance if any items match after start position",
        function() -- Line: 72; upvalues: findOr (val), expect (val)
            expect(
                (findOr(
                    "_rn_r_n",
                    {"rn", "r", "n"},
                    4
                ))
            ).toEqual({index = 5, match = "r"})
        end
    )

    it(
        "returns matched multiple characters",
        function() -- Line: 83; upvalues: findOr (val), expect (val)
            expect(
                (findOr(
                    "abbbc",
                    {"b+"}
                ))
            ).toEqual({index = 2, match = "bbb"})
        end
    )

    it(
        "returns matched element when multi-byte character present in the source string",
        function() -- Line: 94; upvalues: findOr (val), expect (val)
            expect(
                (findOr(
                    "﻿abbbc",
                    {"b"}
                ))
            ).toEqual({index = 3, match = "b"})
        end
    )

    it(
        "returns matched element after init index when multi-byte character present in the source string",
        function() -- Line: 105; upvalues: findOr (val), expect (val)
            expect(
                (findOr(
                    "﻿ababc",
                    {"b"},
                    4
                ))
            ).toEqual({index = 5, match = "b"})
        end
    )
end