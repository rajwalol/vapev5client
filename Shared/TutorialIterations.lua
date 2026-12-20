-- Script path: game:GetService("ReplicatedStorage").Shared.TutorialIterations
-- Decompile time: 6.87 ms

local u0 = {
    KEY = "tut_iter",
    FLAG = "ab-tut-iter",
    FREEPLAY_FORMAT = "freeplay",
    FREEPLAY_STARTER_WOOL = 32,
    SETTINGS_PREFIX = "settings:",
    DEFAULT_SETTINGS_ARM = "action_guided",
}
u0.ARMS = table.freeze({"control", "action_guided", "freeplay_sandbox", "direct_guided"})
local v1 = {
    {
        arm = "action_guided",
        shortLabel = "Action",
        label = "Action Tutorial",
        description = "Guided Action Tutorial into the Guided First Match.",
    },
    {
        arm = "action_no_shop",
        shortLabel = "No-Shop Tut",
        label = "No-Shop Tut",
        description = "5-step Action Tutorial (instant starter kit, no shop)",
    },
    {
        arm = "freeplay_sandbox",
        shortLabel = "Freeplay",
        label = "Freeplay Sandbox",
        description = "Open tutorial island with no step locks into the Guided First Match.",
    },
    {
        arm = "direct_guided",
        shortLabel = "Guided Match",
        label = "Guided First Match",
        description = "Skip the tutorial map and jump straight into the Guided First Match.",
    },
    {
        arm = "control",
        shortLabel = "Micro",
        label = "Micro Tutorial",
        description = "2-step micro tutorial into a normal Solo match.",
    },
}

for i, j in v1 do
    table.freeze(j)
end

u0.OPTIONS = table.freeze(v1)
local u35 = {}

for k, n in u0.ARMS do
    u35[n] = true
end

local u46 = {}

for m, i5 in u0.OPTIONS do
    u46[i5.arm] = i5
end

local u58 = {}
u58.control = table.freeze({kind = "micro", guidedFirstMatch = false})
u58.action_guided = table.freeze({kind = "action", noShop = false, guidedFirstMatch = true})
u58.action_no_shop = table.freeze({kind = "action", noShop = true, guidedFirstMatch = true})
u58.freeplay_sandbox = table.freeze({kind = "freeplay", guidedFirstMatch = true})
u58.direct_guided = table.freeze({kind = "direct_guided", guidedFirstMatch = true})

function u0.isArm(a1) -- Line: 97; upvalues: u35 (val)
    local v1 = false

    if type(a1) == "string" then
        v1 = u35[a1] == true
    end

    return v1
end

function u0.route(a1) -- Line: 101; upvalues: u58 (val)
    if type(a1) == "string" then
        local v1 = u58[a1]

        if v1 then
            return v1
        end
    end

    return u58.control
end

function u0.info(a1) -- Line: 111; upvalues: u46 (val)
    if type(a1) == "string" then
        local v1 = u46[a1]

        if v1 then
            return v1
        end
    end

    return u46.control
end

function u0.nextOption(a1) -- Line: 121; upvalues: u0 (val)
    for i, j in u0.OPTIONS do
        if j.arm == a1 then
            return u0.OPTIONS[i % #u0.OPTIONS + 1]
        end
    end

    return u0.OPTIONS[1]
end

function u0.settingsVia(a1) -- Line: 130; upvalues: u46 (val), u0 (val)
    if type(a1) == "string" and u46[a1] ~= nil then
        return u0.SETTINGS_PREFIX .. a1
    end

    return u0.SETTINGS_PREFIX .. u0.DEFAULT_SETTINGS_ARM
end

function u0.parseSettingsVia(a1) -- Line: 140; upvalues: u0 (val), u46 (val)
    if type(a1) ~= "string" then
        return nil
    end

    if a1 == "settings" then
        return u0.DEFAULT_SETTINGS_ARM
    end

    local v1 = #u0.SETTINGS_PREFIX
    local v2 = string.sub(a1, 1, v1)

    if v2 == u0.SETTINGS_PREFIX then
        v2 = string.sub(a1, v1 + 1)

        if u46[v2] ~= nil then
            return v2
        end
    end

    return nil
end

return table.freeze(u0)