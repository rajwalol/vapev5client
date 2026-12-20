-- Script path: game:GetService("ReplicatedStorage").Packages._Index["roblox_react-reconciler@17.3.13"]["react-reconciler"].__tests__["ReactFiberContext-internal.spec"]
-- Decompile time: 4.49 ms

local Parent = script.Parent.Parent.Parent
local JestGlobals = require(Parent.Dev.JestGlobals)
local expect = JestGlobals.expect
local jest = JestGlobals.jest
local beforeEach = JestGlobals.beforeEach
local describe = JestGlobals.describe
local it = JestGlobals.it
local u13 = nil
local u14 = nil
local u15 = nil
local u16 = nil

beforeEach(function() -- Line: 25; upvalues: jest (val), u13 (ref), u14 (ref), u15 (ref), u16 (ref), Parent (val)
    jest.resetModules()

    u13 = require(script.Parent.Parent["ReactFiberContext.new"])
    u14 = require(script.Parent.Parent["ReactFiber.new"])
    u15 = require(script.Parent.Parent.ReactRootTags)
    u16 = require(Parent.Shared).ReactFeatureFlags
    u16.disableLegacyContext = false
end)

describe(
    "Context stack",
    function() -- Line: 35; upvalues: it (val), u14 (ref), u15 (ref), u13 (ref), expect (val)
        it(
            "should throw when pushing to top level of non-empty stack",
            function() -- Line: 36; upvalues: u14 (upval), u15 (upval), u13 (upval), expect (upval)
                local u4 = u14.createHostRootFiber(u15.BlockingRoot)
                u13.pushTopLevelContextObject(
                    u4,
                    {foo = 1},
                    true
                )

                expect(function() -- Line: 43; upvalues: u13 (upval), u4 (val)
                    u13.pushTopLevelContextObject(
                        u4,
                        {bar = 2},
                        true
                    )
                end).toThrow("Unexpected context found on stack.")
            end
        )

        it(
            "should throw if when invalidating a provider that isn't initialized",
            function() -- Line: 51; upvalues: u14 (upval), u15 (upval), expect (upval), u13 (upval)
                local u4 = u14.createHostRootFiber(u15.BlockingRoot)
                expect(function() -- Line: 53; upvalues: u13 (upval), u4 (val)
                    u13.invalidateContextProvider(u4, nil, true)
                end).toThrow("Expected to have an instance by this point.")
            end
        )
    end
)