-- Script path: game:GetService("ReplicatedStorage").Packages._Index["roblox_react-reconciler@17.3.13"]["react-reconciler"].__tests__["SchedulerWithReactIntegration.roblox.spec"]
-- Decompile time: 4.48 ms

local Parent = script.Parent.Parent.Parent
local JestGlobals = require(Parent.Dev.JestGlobals)
local jest = JestGlobals.jest
local expect = JestGlobals.expect
local describe = JestGlobals.describe
local it = JestGlobals.it
local beforeEach = JestGlobals.beforeEach
local u13 = nil
local u14 = nil
local u15 = nil

beforeEach(function() -- Line: 13; upvalues: jest (val), u15 (ref), Parent (val), u13 (ref), u14 (ref)
    jest.resetModules()

    u15 = require(Parent.Shared).ReactFeatureFlags
    u13 = require(Parent.Scheduler)
    u14 = require(script.Parent.Parent["SchedulerWithReactIntegration.new"])
end)

describe(
    "flushSyncCallbackQueue",
    function() -- Line: 21; upvalues: it (val), u15 (ref), u14 (ref), expect (val), u13 (ref)
        it(
            "keeps the remaining sync callbacks queued when one throws (ReactKeepSyncQueueOnError)",
            function() -- Line: 24; upvalues: u15 (upval), u14 (upval), expect (upval), u13 (upval)
                u15.keepSyncQueueOnError = true
                local u2 = {}

                u14.scheduleSyncCallback(function() -- Line: 27; upvalues: u2 (val)
                    table.insert(u2, "first")
                    error("boom")
                end)

                u14.scheduleSyncCallback(function() -- Line: 31; upvalues: u2 (val)
                    table.insert(u2, "second")
                    return nil
                end)

                expect(function() -- Line: 36; upvalues: u14 (upval)
                    u14.flushSyncCallbackQueue()
                end).toThrow("boom")

                ;(expect(u2)).toEqual({"first"})
                u13.unstable_flushAllWithoutAsserting()
                ;(expect(u2)).toEqual({"first", "second"})
            end
        )
    end
)