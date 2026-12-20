-- Script path: game:GetService("ReplicatedStorage").Packages._Index["roblox_react-reconciler@17.3.13"]["react-reconciler"].RobloxReactProfiling
-- Decompile time: 10.19 ms

local u45
local Parent_2 = script.Parent.Parent
local getComponentName = require(Parent_2.Shared).getComponentName
local u12 = require(script.Parent.ReactWorkTags)

require(script.Parent.ReactInternalTypes)

local success, err = pcall(function() -- Line: 29
    return game:DefineFastInt("ReactMicroprofilerLevel5", 0)
end)

if not success then
    err = 0
end

function noop(...) -- Line: 43
end

local u24 = false
local u25 = nil
local u26 = 0

if err >= 5 then
    (game:GetService("RunService")).Heartbeat:Connect(function() -- Line: 52; upvalues: u26 (ref)
        u26 = 0
    end)
end

if not (err >= 5) then
    u45 = {}
    u45.profilebegin = noop
    u45.profileend = noop
else
    u45 = {}

    function u45.profilebegin(...) -- Line: 59; upvalues: u26 (ref)
        debug.profilebegin(...)

        u26 = u26 + 1
    end

    function u45.profileend() -- Line: 63; upvalues: u26 (ref)
        if u26 > 0 then
            debug.profileend()

            u26 = u26 - 1
        end
    end
end

function startTimerSampling(a1) -- Line: 75; upvalues: u24 (ref), u25 (ref); types: a1: function
    if u24 then
        warn("RobloxReactProfiling Timer Sampling already running.")
    end

    u24 = true
    u25 = a1
end

function endTimerSampling() -- Line: 83; upvalues: u24 (ref), u25 (ref)
    u24 = false
    u25 = nil
end

function getFirstStringKey(a1) -- Line: 88; types: a1: table
    for i, j in a1 do
        if type(i) == "string" then
            return i
        end
    end

    return nil
end

function startTimer(a1) -- Line: 97; upvalues: u24 (ref); types: a1: table
    if u24 then
        a1.startTime = os.clock()
    end
end

function endTimer(a1) -- Line: 102; upvalues: u24 (ref), u25 (ref); types: a1: table
    if u24 then
        a1.endTime = os.clock()

        if u25 then
            u25(a1)
        end
    end
end

function profileRootBeforeUnitOfWork(a1) -- Line: 111; upvalues: u45 (val)
    local current = a1.current
    local Name = nil

    if current then
        if current.memoizedProps then
            Name = getFirstStringKey(current.memoizedProps)
        end

        if Name == nil and current.stateNode and current.stateNode.containerInfo then
            Name = current.stateNode.containerInfo.Name
        end
    end

    if Name == "Folder" and current.child then
        local child = current.child
        local Name_2 = nil

        if child.memoizedProps then
            Name_2 = getFirstStringKey(child.memoizedProps)
        end

        if Name_2 == nil and child.stateNode and child.stateNode.containerInfo then
            Name_2 = child.stateNode.containerInfo.Name
        end

        if Name_2 ~= nil then
            Name = Name_2
        end
    end

    if Name == nil then
        return nil
    end

    local v1 = {startTime = 0, endTime = 0, id = Name}
    startTimer(v1)
    u45.profilebegin(Name)

    return v1
end

function profileRootAfterYielding(a1) -- Line: 165; upvalues: u45 (val); types: a1: table?
    if a1 then
        endTimer(a1)
        u45.profileend()
    end
end

function profileUnitOfWorkBefore(a1) -- Line: 172; upvalues: getComponentName (val), u12 (val), u45 (val)
    local v1 = getComponentName(a1.type)

    if a1.key then
        v1 = (tostring(a1.key)) .. "=" .. (v1 or "?")
    end

    local v2 = nil

    if a1.stateNode then
        if a1.tag == u12.HostComponent or a1.tag == u12.HostText then
            local v3 = a1.stateNode:FindFirstAncestorWhichIsA("LayerCollector")

            if v3 then
                v2 = "[" .. (v3:GetFullName()) .. "] "
            end
        end
    end

    if v2 then
        v1 = v2 .. " : " .. (v1 or "?")
    end

    if v1 == nil then
        return false
    end

    u45.profilebegin(v1)

    return true
end

function profileUnitOfWorkAfter(a1) -- Line: 205; upvalues: u45 (val); types: a1: boolean
    if a1 then
        u45.profileend()
    end
end

function profileCommitBefore() -- Line: 211; upvalues: u45 (val)
    u45.profilebegin("Commit")
end

function profileCommitAfter() -- Line: 214; upvalues: u45 (val)
    u45.profileend()
end

return {
    startTimerSampling = startTimerSampling,
    endTimerSampling = endTimerSampling,
    profileRootBeforeUnitOfWork = if not (err >= 1) then noop else profileRootBeforeUnitOfWork,
    profileRootAfterYielding = if not (err >= 1) then noop else profileRootAfterYielding,
    enableUnitOfWorkProfiling = err >= 10,
    profileUnitOfWorkBefore = if not (err >= 10) then noop else profileUnitOfWorkBefore,
    profileUnitOfWorkAfter = if not (err >= 10) then noop else profileUnitOfWorkAfter,
    profileCommitBefore = if not (err >= 5) then noop else profileCommitBefore,
    profileCommitAfter = if not (err >= 5) then noop else profileCommitAfter,
}