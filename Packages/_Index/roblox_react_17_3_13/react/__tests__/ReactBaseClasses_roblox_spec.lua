-- Script path: game:GetService("ReplicatedStorage").Packages._Index["roblox_react@17.3.13"].react.__tests__["ReactBaseClasses.roblox.spec"]
-- Decompile time: 3.52 ms

local Parent = script.Parent.Parent.Parent
local ReactBaseClasses = require(script.Parent.Parent.ReactBaseClasses)
local JestGlobals = require(Parent.Dev.JestGlobals)
local expect = JestGlobals.expect
local describe = JestGlobals.describe
local it = JestGlobals.it
local Component = ReactBaseClasses.Component
local Component_2 = ReactBaseClasses.Component
local u19 = nil

describe(
    "Component",
    function() -- Line: 12; upvalues: it (val), u19 (ref), Component (val), expect (val)
        it(
            "should prevent extending a second time",
            function() -- Line: 13; upvalues: u19 (upval), Component (upval), expect (upval)
                u19 = Component:extend("Sheev")
                expect(function() -- Line: 16; upvalues: u19 (upval)
                    u19:extend("Frank")
                end).toThrow()
            end
        )

        it(
            "should use a given name",
            function() -- Line: 21; upvalues: u19 (upval), Component (upval), expect (upval)
                u19 = Component:extend("FooBar")
                local v1 = tostring(u19)

                expect(v1).toEqual(expect.any("string"))
                expect(v1).toContain("FooBar")
            end
        )
    end
)

describe(
    "PureComponent",
    function() -- Line: 31; upvalues: it (val), u19 (ref), Component_2 (val), expect (val)
        it(
            "should prevent extending a second time",
            function() -- Line: 32; upvalues: u19 (upval), Component_2 (upval), expect (upval)
                u19 = Component_2:extend("Sheev")
                expect(function() -- Line: 35; upvalues: u19 (upval)
                    u19:extend("Frank")
                end).toThrow()
            end
        )

        it(
            "should use a given name",
            function() -- Line: 40; upvalues: u19 (upval), Component_2 (upval), expect (upval)
                u19 = Component_2:extend("FooBar")
                local v1 = tostring(u19)

                expect(v1).toEqual(expect.any("string"))
                expect(v1).toContain("FooBar")
            end
        )
    end
)