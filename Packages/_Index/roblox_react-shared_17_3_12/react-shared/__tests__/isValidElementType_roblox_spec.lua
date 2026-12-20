-- Script path: game:GetService("ReplicatedStorage").Packages._Index["roblox_react-shared@17.3.12"]["react-shared"].__tests__["isValidElementType.roblox.spec"]
-- Decompile time: 5.14 ms

local Parent = script.Parent.Parent.Parent
local JestGlobals = require(Parent.Dev.JestGlobals)
local expect = JestGlobals.expect
local describe = JestGlobals.describe
local it = JestGlobals.it
local isValidElementType = require(Parent.Shared).isValidElementType
local ReactSymbols = require(Parent.Shared).ReactSymbols
local u20 = nil

describe(
    "accept element primitives",
    function() -- Line: 11; upvalues: it (val), u20 (ref), expect (val), isValidElementType (val), ReactSymbols (val)
        it(
            "from strings",
            function() -- Line: 12; upvalues: u20 (upval), expect (upval), isValidElementType (upval)
                u20 = "TextLabel"
                expect(isValidElementType(u20)).toBe(true)
            end
        )

        it(
            "from functions",
            function() -- Line: 17; upvalues: u20 (upval), expect (upval), isValidElementType (upval)
                function u20() -- Line: 18
                end

                expect(isValidElementType(u20)).toBe(true)
            end
        )

        it(
            "from tables",
            function()
                -- Line: 22
                -- upvalues: u20 (upval), ReactSymbols (upval), expect (upval), isValidElementType (upval)
                u20 = {}
                u20["$$typeof"] = ReactSymbols.REACT_CONTEXT_TYPE

                expect(isValidElementType(u20)).toBe(true)
            end
        )
    end
)

describe(
    "does not accept",
    function() -- Line: 29; upvalues: it (val), u20 (ref), ReactSymbols (val), expect (val), isValidElementType (val)
        it(
            "REACT_ELEMENT_TYPE",
            function()
                -- Line: 30
                -- upvalues: u20 (upval), ReactSymbols (upval), expect (upval), isValidElementType (upval)
                u20 = {}
                u20["$$typeof"] = ReactSymbols.REACT_ELEMENT_TYPE

                expect(isValidElementType(u20)).toBe(false)
            end
        )
    end
)