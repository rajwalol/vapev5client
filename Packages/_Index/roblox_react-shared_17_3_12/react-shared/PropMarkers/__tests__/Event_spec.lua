-- Script path: game:GetService("ReplicatedStorage").Packages._Index["roblox_react-shared@17.3.12"]["react-shared"].PropMarkers.__tests__["Event.spec"]
-- Decompile time: 4.42 ms

local Parent_4 = script.Parent.Parent.Parent.Parent
local JestGlobals = require(Parent_4.Dev.JestGlobals)
local expect = JestGlobals.expect
local it = JestGlobals.it
local u18 = require(script.Parent.Parent.Parent["Type.roblox"])
local Event = require(script.Parent.Parent.Event)

it(
    "should yield event objects when indexed",
    function() -- Line: 24; upvalues: expect (val), u18 (val), Event (val)
        expect(u18.of(Event.MouseButton1Click)).toBe(u18.HostEvent)
        expect(u18.of(Event.Touched)).toBe(u18.HostEvent)
    end
)

it(
    "should yield the same object when indexed again",
    function() -- Line: 29; upvalues: Event (val), expect (val)
        local MouseButton1Click = Event.MouseButton1Click
        local MouseButton1Click_2 = Event.MouseButton1Click
        local Touched = Event.Touched

        expect(MouseButton1Click).toBe(MouseButton1Click_2)
        expect(MouseButton1Click).never.toBe(Touched)
    end
)