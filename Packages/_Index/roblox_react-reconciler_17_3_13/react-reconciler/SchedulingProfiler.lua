-- Script path: game:GetService("ReplicatedStorage").Packages._Index["roblox_react-reconciler@17.3.13"]["react-reconciler"].SchedulingProfiler
-- Decompile time: 26.56 ms

local v1 = {}
local Parent = script.Parent.Parent
local WeakMap = require(Parent.LuauPolyfill).WeakMap

require(script.Parent.ReactFiberLane)
require(script.Parent.ReactInternalTypes)
require(Parent.Shared)

local enableSchedulingProfiler = require(Parent.Shared).ReactFeatureFlags.enableSchedulingProfiler
local ReactVersion = require(Parent.Shared).ReactVersion
local getComponentName = require(Parent.Shared).getComponentName
local u42 = _G.performance ~= nil
local performance = _G.performance

if not performance then
    performance = {}

    function performance.mark(a1) -- Line: 41
        debug.profilebegin(a1)
        debug.profileend()
    end
end

function formatLanes(a1) -- Line: 47
    return (tostring(a1))
end

local u48 = nil
local u49 = {
    CommitStart = 0,
    CommitStop = 1,
    LayoutEffectsStart = 2,
    LayoutEffectsStop = 3,
    PassiveEffectsStart = 4,
    PassiveEffectsStop = 5,
    RenderStart = 6,
    RenderYield = 7,
    RenderStop = 8,
}

if enableSchedulingProfiler and u42 then
    performance.mark("--react-init-" .. tostring(ReactVersion))
end

function v1.markCommitStarted(a1)
    -- Line: 75
    -- upvalues: enableSchedulingProfiler (val), u42 (val), performance (val), u48 (ref), u49 (val)
    if enableSchedulingProfiler then
        if u42 then
            performance.mark("--commit-start-" .. formatLanes(a1))
        end

        if u48 then
            u48(u49.CommitStart)
        end
    end
end

function v1.markCommitStopped(a1)
    -- Line: 87
    -- upvalues: enableSchedulingProfiler (val), u42 (val), performance (val), u48 (ref), u49 (val)
    if enableSchedulingProfiler then
        if u42 then
            performance.mark("--commit-stop")
        end

        if u48 then
            u48(u49.CommitStop, a1)
        end
    end
end

local u79 = WeakMap.new()
local u80 = 0

function getWakeableID(a1) -- Line: 105; upvalues: u79 (val), u80 (ref)
    if not u79:has(a1) then
        u79:set(a1, u80)

        u80 = u80 + 1
    end

    return u79:get(a1)
end

function v1.markComponentSuspended(a1, a2)
    -- Line: 113
    -- upvalues: enableSchedulingProfiler (val), u42 (val), getComponentName (val), performance (val)
    if enableSchedulingProfiler and u42 then
        local u6 = getWakeableID(a2)
        local u10 = getComponentName(a1.type) or "Unknown"

        performance.mark("--suspense-suspend-" .. (tostring(u6)) .. "-" .. u10)

        a2:andThen(
            function() -- Line: 122; upvalues: performance (upval), u6 (val), u10 (val)
                performance.mark("--suspense-resolved-" .. (tostring(u6)) .. "-" .. u10)
            end,
            function() -- Line: 126; upvalues: performance (upval), u6 (val), u10 (val)
                performance.mark("--suspense-rejected-" .. (tostring(u6)) .. "-" .. u10)
            end
        )
    end
end

function v1.markLayoutEffectsStarted(a1)
    -- Line: 135
    -- upvalues: enableSchedulingProfiler (val), u42 (val), performance (val), u48 (ref), u49 (val)
    if enableSchedulingProfiler then
        if u42 then
            performance.mark("--layout-effects-start-" .. formatLanes(a1))
        end

        if u48 then
            u48(u49.LayoutEffectsStart)
        end
    end
end

function v1.markLayoutEffectsStopped()
    -- Line: 147
    -- upvalues: enableSchedulingProfiler (val), u42 (val), performance (val), u48 (ref), u49 (val)
    if enableSchedulingProfiler then
        if u42 then
            performance.mark("--layout-effects-stop")
        end

        if u48 then
            u48(u49.LayoutEffectsStop)
        end
    end
end

function v1.markPassiveEffectsStarted(a1)
    -- Line: 159
    -- upvalues: enableSchedulingProfiler (val), u42 (val), performance (val), u48 (ref), u49 (val)
    if enableSchedulingProfiler then
        if u42 then
            performance.mark("--passive-effects-start-" .. formatLanes(a1))
        end

        if u48 then
            u48(u49.PassiveEffectsStart)
        end
    end
end

function v1.markPassiveEffectsStopped(a1)
    -- Line: 171
    -- upvalues: enableSchedulingProfiler (val), u42 (val), performance (val), u48 (ref), u49 (val)
    if enableSchedulingProfiler then
        if u42 then
            performance.mark("--passive-effects-stop")
        end

        if u48 then
            u48(u49.PassiveEffectsStop, a1)
        end
    end
end

function v1.markRenderStarted(a1)
    -- Line: 183
    -- upvalues: enableSchedulingProfiler (val), u42 (val), performance (val), u48 (ref), u49 (val)
    if enableSchedulingProfiler then
        if u42 then
            performance.mark("--render-start-" .. formatLanes(a1))
        end

        if u48 then
            u48(u49.RenderStart)
        end
    end
end

function v1.markRenderYielded()
    -- Line: 195
    -- upvalues: enableSchedulingProfiler (val), u42 (val), performance (val), u48 (ref), u49 (val)
    if enableSchedulingProfiler then
        if u42 then
            performance.mark("--render-yield")
        end

        if u48 then
            u48(u49.RenderYield)
        end
    end
end

function v1.markRenderStopped()
    -- Line: 207
    -- upvalues: enableSchedulingProfiler (val), u42 (val), performance (val), u48 (ref), u49 (val)
    if enableSchedulingProfiler then
        if u42 then
            performance.mark("--render-stop")
        end

        if u48 then
            u48(u49.RenderStop)
        end
    end
end

function v1.markRenderScheduled(a1)
    -- Line: 219
    -- upvalues: enableSchedulingProfiler (val), u42 (val), performance (val)
    if enableSchedulingProfiler and u42 then
        performance.mark("--schedule-render-" .. formatLanes(a1))
    end
end

function v1.markForceUpdateScheduled(a1, a2)
    -- Line: 227
    -- upvalues: enableSchedulingProfiler (val), u42 (val), getComponentName (val), performance (val)
    if enableSchedulingProfiler and u42 then
        performance.mark("--schedule-forced-update-" .. (formatLanes(a2)) .. "-" .. (getComponentName(a1.type) or "Unknown"))
    end
end

function v1.markStateUpdateScheduled(a1, a2)
    -- Line: 239
    -- upvalues: enableSchedulingProfiler (val), u42 (val), getComponentName (val), performance (val)
    if enableSchedulingProfiler and u42 then
        performance.mark("--schedule-state-update-" .. (formatLanes(a2)) .. "-" .. (getComponentName(a1.type) or "Unknown"))
    end
end

v1.profilerEventTypes = u49

function v1.registerProfilerEventCallback(a1) -- Line: 254; upvalues: u48 (ref); types: a1: function
    if u48 then
        warn("SchedulingProfiler: Another event callback was already registered.")
    end

    u48 = a1
end

return v1