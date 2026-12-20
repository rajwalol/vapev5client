-- Script path: game:GetService("ReplicatedStorage").Packages._Index["roblox_react-shared@17.3.12"]["react-shared"].PropMarkers.__tests__["Change.spec"]
-- Decompile time: 2.64 ms

local Parent_4 = script.Parent.Parent.Parent.Parent
local JestGlobals = require(Parent_4.Dev.JestGlobals)
local expect = JestGlobals.expect
local it = JestGlobals.it
local u18 = require(script.Parent.Parent.Parent["Type.roblox"])
local Change = require(script.Parent.Parent.Change)

it(
    "should yield change listener objects when indexed",
    function() -- Line: 24; upvalues: expect (val), u18 (val), Change (val)
        expect(u18.of(Change.Text)).toBe(u18.HostChangeEvent)
        expect(u18.of(Change.Selected)).toBe(u18.HostChangeEvent)
    end
)

it(
    "should yield the same object when indexed again",
    function() -- Line: 29; upvalues: Change (val), expect (val)
        local Text = Change.Text
        local Text_2 = Change.Text
        local Selected = Change.Selected

        expect(Text).toBe(Text_2)
        expect(Text).never.toBe(Selected)
    end
)