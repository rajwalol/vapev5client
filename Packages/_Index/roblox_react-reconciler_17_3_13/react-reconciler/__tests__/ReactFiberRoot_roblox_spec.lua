-- Script path: game:GetService("ReplicatedStorage").Packages._Index["roblox_react-reconciler@17.3.13"]["react-reconciler"].__tests__["ReactFiberRoot.roblox.spec"]
-- Decompile time: 2.25 ms

local Parent_3 = script.Parent.Parent.Parent
local JestGlobals = require(Parent_3.Dev.JestGlobals)
local expect = JestGlobals.expect
local jest = JestGlobals.jest
local beforeEach = JestGlobals.beforeEach
local it = JestGlobals.it
local u12 = nil
local u13 = nil

beforeEach(function() -- Line: 22; upvalues: jest (val), u12 (ref), u13 (ref)
    jest.resetModules()

    u12 = require(script.Parent.Parent["ReactFiberRoot.new"])
    u13 = require(script.Parent.Parent.ReactRootTags)
end)

it(
    "should properly initialize a fiber created with createFiberRoot",
    function() -- Line: 29; upvalues: u12 (ref), u13 (ref), expect (val)
        local v1 = u12.createFiberRoot(
            {},
            u13.BlockingRoot,
            false
        )
        expect(v1.current).toBeDefined()
        expect(v1.current.updateQueue).toBeDefined()
    end
)