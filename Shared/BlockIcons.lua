-- Script path: game:GetService("ReplicatedStorage").Shared.BlockIcons
-- Decompile time: 9.32 ms

local Assets = require(script.Parent.Assets)
local Blocks = require(script.Parent.Blocks)
local u10 = {
    wool = "wool",
    mapwool = "wool",
    clay = "clay",
    mapclay = "clay",
    mapclaytint = "clay",
    glass = "glass",
    mapglass = "glass",
    blastglass = "blastglass",
    endstone = "endstone",
    mapendstone = "endstone",
    stonebrick = "stonebrick",
    mapstonebrick = "stonebrick",
    planks = "planks",
    mapplanks = "planks",
    obsidian = "obsidian",
    mapobsidian = "obsidian",
    slime = "slime",
    sponge = "sponge",
    popup_tower = "chest",
    tnt = "tnt",
    grass = "grass",
    dirt = "dirt",
    stone = "stone",
    cobble = "cobble",
    log = "log",
    sand = "sand",
}
local u11 = {
    wool = "wool",
    clay = "clay",
    glass = "glass",
    blastglass = "blastglass",
    endstone = "endstone",
    planks = "planks",
    stonebrick = "stonebrick",
    obsidian = "obsidian",
    slime = "slime",
    sponge = "sponge",
    popup_tower = "popup_tower",
    tnt = "tnt",
}
local u12 = {wool = true, clay = true}

local function uploaded(a1) -- Line: 60; upvalues: Assets (val); types: a1: string
    if Assets.image(a1) ~= "" then
        return a1
    end

    return nil
end

local u14 = {}

function u14.forBlock(a1, a2)
    -- Line: 68
    -- upvalues: u10 (val), u12 (val), Blocks (val), Assets (val)
    -- types: a1: string, a2: userdata?
    local v1
    local v2 = u10[a1]

    if not v2 then
        return nil
    end

    if u12[v2] and a2 then
        local v3 = Blocks.dye(a2)
        v1 = v3

        if v1 then
            local v4 = ("icon3d_%*_%*"):format(v2, v3)
            v1 = if Assets.image(v4) == "" then nil else v4
        end

        if v1 then
            return v1
        end
    end

    v1 = ("icon3d_%*"):format(v2)

    if Assets.image(v1) ~= "" then
        return v1
    end

    return nil
end

function u14.forItem(a1, a2) -- Line: 84; upvalues: u11 (val), u14 (val); types: a1: string, a2: userdata?
    local v1 = u11[a1]

    if v1 then
        return (u14.forBlock(v1, a2))
    end

    return nil
end

return table.freeze(u14)