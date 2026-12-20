-- Script path: game:GetService("ReplicatedStorage").Packages._Index["roblox_react-roblox@17.3.13"]["react-roblox"].client.roblox.__tests__["getDefaultInstanceProperty.spec"]
-- Decompile time: 5.29 ms

local Parent_5 = script.Parent.Parent.Parent.Parent.Parent
local JestGlobals = require(Parent_5.Dev.JestGlobals)
local expect = JestGlobals.expect
local it = JestGlobals.it
local u18 = require(script.Parent.Parent.getDefaultInstanceProperty)

it(
    "should get default name string values",
    function() -- Line: 24; upvalues: u18 (val), expect (val)
        local v1
        _, v1 = u18("StringValue", "Name")

        expect(v1).toBe("Value")
    end
)

it(
    "should get default empty string values",
    function() -- Line: 30; upvalues: u18 (val), expect (val)
        local v1
        _, v1 = u18("StringValue", "Value")

        expect(v1).toBe("")
    end
)

it(
    "should get default number values",
    function() -- Line: 36; upvalues: u18 (val), expect (val)
        local v1
        _, v1 = u18("IntValue", "Value")

        expect(v1).toBe(0)
    end
)

it(
    "should get nil default values",
    function() -- Line: 42; upvalues: u18 (val), expect (val)
        local v1
        _, v1 = u18("ObjectValue", "Value")

        expect(v1).toBe(nil)
    end
)

it(
    "should get bool default values",
    function() -- Line: 48; upvalues: u18 (val), expect (val)
        local v1
        _, v1 = u18("BoolValue", "Value")

        expect(v1).toBe(false)
    end
)