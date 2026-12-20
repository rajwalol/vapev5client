-- Script path: game:GetService("ReplicatedStorage").Shared.Sounds
-- Decompile time: 18.99 ms

local ContentProvider = game:GetService("ContentProvider")
local RunService = game:GetService("RunService")
local SoundService = game:GetService("SoundService")
local SoundSheets = require(script.Parent.SoundSheets)
local u20 = {}

local function s(a1, a2, a3, a4, a5)
    -- Line: 29
    -- types: a1: number, a2: number?, a3: number?, a4: number?, a5: number?
    return {
        volume = a1,
        pitch = a2 or 1,
        spread = a3,
        reach = a4,
        duck = a5,
    }
end

local u22 = {
    place_stone = {volume = 0.65, pitch = 1, spread = 0.06},
    place_wood = {volume = 0.65, pitch = 1, spread = 0.06},
    place_grass = {volume = 0.6, pitch = 1, spread = 0.06},
    place_sand = {volume = 0.6, pitch = 1, spread = 0.06},
    place_cloth = {volume = 0.6, pitch = 1, spread = 0.06},
    place_glass = {volume = 0.6, pitch = 1, spread = 0.06},
    place_slime = {volume = 0.6, pitch = 1, spread = 0.08},
    place_water = {volume = 0.5, pitch = 1, spread = 0.06},
    break_stone = {volume = 0.7, pitch = 1, spread = 0.06},
    break_wood = {volume = 0.7, pitch = 1, spread = 0.06},
    break_grass = {volume = 0.65, pitch = 1, spread = 0.06},
    break_sand = {volume = 0.65, pitch = 1, spread = 0.06},
    break_cloth = {volume = 0.65, pitch = 1, spread = 0.06},
    break_glass = {volume = 0.6, pitch = 1, spread = 0.08},
    break_slime = {volume = 0.65, pitch = 1, spread = 0.08},
    break_water = {volume = 0.5, pitch = 1, spread = 0.06},
    dig_stone = {volume = 0.35, pitch = 1, spread = 0.1},
    dig_wood = {volume = 0.35, pitch = 1, spread = 0.1},
    dig_grass = {volume = 0.35, pitch = 1, spread = 0.1},
    dig_sand = {volume = 0.35, pitch = 1, spread = 0.1},
    dig_cloth = {volume = 0.35, pitch = 1, spread = 0.1},
    dig_glass = {volume = 0.3, pitch = 1, spread = 0.1},
    dig_slime = {volume = 0.3, pitch = 1, spread = 0.1},
    land = {volume = 0.35, pitch = 1, spread = 0.08},
    swing = {volume = 0.35, pitch = 1, spread = 0.08},
    hurt = {volume = 0.75, pitch = 1, spread = 0.06},
    crit = {volume = 0.5, pitch = 1, spread = 0.05},
    death = {volume = 0.7, pitch = 1, spread = 0},
    bow = {volume = 0.55, pitch = 1, spread = 0.05},
    arrowhit = {volume = 0.6, pitch = 1, spread = 0.08},
    arrow_ding = {volume = 0.5, pitch = 1, spread = 0.05},
    kill = {volume = 0.6, pitch = 1, spread = 0},
    final_kill = {volume = 0.6, pitch = 1, spread = 0},
    fuse = {volume = 0.55, pitch = 1, spread = 0},
    explode = {volume = 0.7, pitch = 1, spread = 0.06},
    fireball = {volume = 0.6, pitch = 1, spread = 0.05},
    teleport = {volume = 0.6, pitch = 1, spread = 0},
    splash = {volume = 0.6, pitch = 1, spread = 0.06},
    enter_water = {volume = 0.55, pitch = 1, spread = 0.08},
    swim = {volume = 0.3, pitch = 1, spread = 0.12},
    eat = {volume = 0.55, pitch = 1, spread = 0.1},
    drink = {volume = 0.5, pitch = 1, spread = 0.08},
    fire = {volume = 0.35, pitch = 1, spread = 0.1, reach = 48},
    fizz = {volume = 0.5, pitch = 1, spread = 0.08},
    chest_open = {volume = 0.55, pitch = 1, spread = 0.05},
    chest_close = {volume = 0.55, pitch = 1, spread = 0.05},
    bedbroken = {volume = 0.6, pitch = 1, spread = 0},
    bed_lost = {volume = 0.55, pitch = 1, spread = 0, duck = 3},
    bed_destroyed = {volume = 0.75, pitch = 1, spread = 0, duck = 2.5},
    click = {volume = 0.62, pitch = 1.06, spread = 0.03},
    hover = {volume = 0.22, pitch = 1, spread = 0.05},
    deny = {volume = 0.55, pitch = 1, spread = 0},
    purchase = {volume = 0.5, pitch = 1, spread = 0.04},
    pickup = {volume = 0.45, pitch = 1, spread = 0.08},
    pickup_gem = {volume = 0.5, pitch = 1, spread = 0.05},
    ding = {volume = 0.55, pitch = 1, spread = 0},
    generator = {volume = 0.45, pitch = 1, spread = 0.05},
    countdown = {volume = 0.55, pitch = 1, spread = 0},
    match_start = {volume = 0.6, pitch = 1, spread = 0, duck = 2},
    respawn = {volume = 0.45, pitch = 1, spread = 0},
    alarm = {volume = 0.6, pitch = 1, spread = 0},
    victory = {volume = 0.9, pitch = 1, spread = 0, duck = 4},
    defeat = {volume = 0.6, pitch = 1, spread = 0, duck = 3},
}
local u86 = {
    place_cloth = {"clickfast.wav", 0.6, 0.7},
    place_stone = {"snap.mp3", 0.6, 0.8},
    place_wood = {"snap.mp3", 0.6, 0.65},
    place_glass = {"snap.mp3", 0.5, 1.2},
    place_slime = {"splat.wav", 0.6, 1.2},
    place_grass = {"clickfast.wav", 0.6, 0.6},
    place_sand = {"clickfast.wav", 0.6, 0.55},
    place_water = {"impact_water.mp3", 0.5, 1.2},
    break_cloth = {"collide.wav", 0.5, 1.4},
    break_stone = {"collide.wav", 0.6, 1},
    break_wood = {"collide.wav", 0.6, 0.8},
    break_glass = {"glassbreak.wav", 0.6, 1},
    break_slime = {"splat.wav", 0.7, 0.9},
    break_grass = {"collide.wav", 0.5, 1.2},
    break_sand = {"collide.wav", 0.5, 1.2},
    break_water = {"impact_water.mp3", 0.4, 1},
    dig_stone = {"clickfast.wav", 0.35, 0.9},
    swing = {"swordslash.wav", 0.35, 1.3},
    hurt = {"hit.wav", 0.7, 1.15},
    crit = {"swordlunge.wav", 0.6, 1.4},
    death = {"uuhhh.mp3", 0.7, 1},
    bow = {"unsheath.wav", 0.6, 1.5},
    arrowhit = {"snap.mp3", 0.6, 1.6},
    arrow_ding = {"electronicpingshort.wav", 0.5, 1.6},
    kill = {"electronicpingshort.wav", 0.5, 1.6},
    final_kill = {"electronicpingshort.wav", 0.5, 1.6},
    ding = {"electronicpingshort.wav", 0.5, 1.6},
    fuse = {"flashbulb.wav", 0.6, 0.5},
    explode = {"impact_explosion_03.mp3", 0.9, 1},
    fireball = {"Launching rocket.wav", 0.5, 1.3},
    teleport = {"flashbulb.wav", 0.7, 0.8},
    splash = {"impact_water.mp3", 0.6, 1},
    enter_water = {"impact_water.mp3", 0.5, 0.9},
    swim = {"action_swim.mp3", 0.25, 1},
    eat = {"splat.wav", 0.5, 1.4},
    drink = {"splat.wav", 0.5, 0.8},
    chest_open = {"snap.mp3", 0.5, 0.55},
    chest_close = {"snap.mp3", 0.55, 0.7},
    pickup = {"electronicpingshort.wav", 0.35, 2},
    pickup_gem = {"electronicpingshort.wav", 0.35, 2},
    generator = {"electronicpingshort.wav", 0.5, 1.3},
    purchase = {"SWITCH3.wav", 0.6, 1.2},
    deny = {"switch.wav", 0.6, 0.6},
    bedbroken = {"bass.mp3", 0.9, 0.8},
    bed_lost = {"bass.mp3", 0.9, 0.8},
    bed_destroyed = {"bass.mp3", 0.9, 0.8},
    alarm = {"electronicpingshort.wav", 0.8, 0.7},
    victory = {"victory.wav", 0.8, 1},
    defeat = {"uuhhh.mp3", 0.8, 0.6},
    click = {"button.wav", 0.4, 1},
    countdown = {"electronicpingshort.wav", 0.4, 1},
    land = {"action_get_up.mp3", 0.4, 1},
}
local u295 = {dig = "dig_stone", dig_water = "dig_grass"}
local clips = SoundSheets.clips
local sheets = SoundSheets.sheets
local u298 = {}
local u299 = {}

local function assetNumber(a1) -- Line: 179; types: a1: string
    return string.match(a1, "%d+") or a1
end

local function resolve(a1) -- Line: 183; upvalues: u295 (val); types: a1: string
    return u295[a1] or a1
end

local function pick(a1, a2)
    -- Line: 188
    -- upvalues: clips (val), u298 (val), sheets (val), u299 (val)
    -- types: a1: string, a2: userdata?
    local v1 = clips[a1]

    if v1 and #v1 ~= 0 then
        local v2
        local v3 = 1

        if #v1 > 1 then
            v2 = u298[a1]

            if v2 then
                local v4 = if not a2 then
                    math.random(1, #v1 - 1)
                else
                    a2:NextInteger(1, #v1 - 1)
                v3 = if not (v2 <= v4) then v4 else v4 + 1
            else
                v3 = if not a2 then math.random(1, #v1) else a2:NextInteger(1, #v1)
            end

            u298[a1] = v3
        end

        v2 = v1[v3]
        v3 = sheets[v2.sheet]

        if v3 and v3.id ~= "" then
            local id = v3.id

            if u299[string.match(id, "%d+") or id] then
                return v3.id, v2.at, v2.len
            end
        end

        return nil, 0, 0
    end

    return nil, 0, 0
end

u20.ALL = u22
local u303 = {}

function u20.group(a1) -- Line: 215; upvalues: u303 (val), SoundService (val); types: a1: string
    local v1 = u303[a1]

    if v1 and v1.Parent then
        return v1
    end

    local v2 = SoundService:FindFirstChild(a1)

    if not v2 or not v2:IsA("SoundGroup") then
        local SoundGroup = Instance.new("SoundGroup")
        SoundGroup.Name = a1
        SoundGroup.Volume = 1
        SoundGroup.Parent = SoundService
        v1 = SoundGroup
    else
        v1 = v2
    end

    u303[a1] = v1

    return v1
end

u20.onDuck = nil

function u20.get(a1) -- Line: 236; upvalues: u22 (val), u295 (val); types: a1: string
    return u22[u295[a1] or a1]
end

function u20.make(a1, a2, a3)
    -- Line: 241
    -- upvalues: u295 (val), u22 (val), pick (val), u86 (val), RunService (val), u20 (val)
    -- types: a1: string, a2: number?, a3: userdata?
    local v1, v2, v3
    local v4 = a1
    local v5 = u295[v4] or v4
    v4 = u22[v5]

    if not v4 then
        return nil, 0
    end

    local v6 = if not a3 then math.random() else a3:NextNumber()
    local v7 = v6 * 2 - 1
    local Sound = Instance.new("Sound")
    v6, v1, v2 = pick(v5, a3)

    if v6 then
        Sound.SoundId = v6
        Sound.PlaybackRegionsEnabled = true
        Sound.PlaybackRegion = NumberRange.new(math.max(0, v1 - 0.015), v1 + v2 + 0.02)
        Sound.Volume = v4.volume
        v3 = v4.pitch * (a2 or 1) * (1 + v7 * (v4.spread or 0))
        Sound.PlaybackSpeed = v3

        if RunService:IsClient() then
            Sound.SoundGroup = u20.group("Effects")
        end

        return Sound, v2 / math.max(v3, 0.05)
    end

    local dig_stone = u86[v5]
        or (if string.sub(v5, 1, 4) ~= "dig_" then nil else u86.dig_stone)

    if not dig_stone then
        Sound:Destroy()
        return nil, 0
    end

    Sound.SoundId = "rbxasset://sounds/" .. dig_stone[1]
    Sound.Volume = dig_stone[2]
    v3 = dig_stone[3] * (a2 or 1) * (1 + v7 * (v4.spread or 0))
    Sound.PlaybackSpeed = v3

    if RunService:IsClient() then
        Sound.SoundGroup = u20.group("Effects")
    end

    return Sound, 10 / math.max(v3, 0.05)
end

local u308 = 0
u20.MAX_VOICES = 32

function u20.voices() -- Line: 286; upvalues: u308 (ref)
    return u308
end

function u20.play(a1, a2, a3)
    -- Line: 290
    -- upvalues: u22 (val), u295 (val), u308 (ref), u20 (val), SoundService (val)
    -- types: a1: string, a2: vector?, a3: number?
    local Attachment, u33, u34, u40, v1

    if not a2 then
        u33, u34 = u20.make(a1, a3)

        if not u33 then
            return
        end

        v1 = u22[u295[a1] or a1]
        u40 = u33

        if not a2 then
            u33.Parent = SoundService
        else
            u308 = u308 + 1
            Attachment = Instance.new("Attachment")
            Attachment.WorldPosition = a2
            Attachment.Parent = workspace.Terrain
            u33.RollOffMaxDistance = v1 and v1.reach or 120
            u33.RollOffMinDistance = 8
            u33.Parent = Attachment
            u40 = Attachment
        end

        u33:Play()

        if v1 and v1.duck and u20.onDuck then
            u20.onDuck(v1.duck)
        end

        task.spawn(function() -- Line: 323; upvalues: u33 (val), u34 (val), u40 (ref), a2 (val), u308 (upval)
            if not u33.IsLoaded then
                local BindableEvent = Instance.new("BindableEvent")
                local v1 = u33.Loaded:Connect(function() -- Line: 326; upvalues: BindableEvent (val)
                    BindableEvent:Fire()
                end)

                task.delay(
                    3,
                    function() -- Line: 329; upvalues: BindableEvent (val)
                        BindableEvent:Fire()
                    end
                )

                BindableEvent.Event:Wait()
                v1:Disconnect()
                BindableEvent:Destroy()
            end

            task.wait((math.min(u34 + 0.25, 10)))
            u40:Destroy()

            if a2 then
                u308 = u308 - 1
            end
        end)

        return
    end

    local v2 = u22[u295[a1] or a1]
    local CurrentCamera = workspace.CurrentCamera
    local reach = v2 and v2.reach or 120

    if u308 >= 32 then
        return
    end

    if CurrentCamera and reach < (a2 - CurrentCamera.CFrame.Position).Magnitude then
        return
    end

    u33, u34 = u20.make(a1, a3)

    if not u33 then
        return
    end

    v1 = u22[u295[a1] or a1]
    u40 = u33

    if not a2 then
        u33.Parent = SoundService
    else
        u308 = u308 + 1
        Attachment = Instance.new("Attachment")
        Attachment.WorldPosition = a2
        Attachment.Parent = workspace.Terrain
        u33.RollOffMaxDistance = v1 and v1.reach or 120
        u33.RollOffMinDistance = 8
        u33.Parent = Attachment
        u40 = Attachment
    end

    u33:Play()

    if v1 and v1.duck and u20.onDuck then
        u20.onDuck(v1.duck)
    end

    task.spawn(function() -- Line: 323; upvalues: u33 (val), u34 (val), u40 (ref), a2 (val), u308 (upval)
        if not u33.IsLoaded then
            local BindableEvent = Instance.new("BindableEvent")
            local v1 = u33.Loaded:Connect(function() -- Line: 326; upvalues: BindableEvent (val)
                BindableEvent:Fire()
            end)

            task.delay(
                3,
                function() -- Line: 329; upvalues: BindableEvent (val)
                    BindableEvent:Fire()
                end
            )

            BindableEvent.Event:Wait()
            v1:Disconnect()
            BindableEvent:Destroy()
        end

        task.wait((math.min(u34 + 0.25, 10)))
        u40:Destroy()

        if a2 then
            u308 = u308 - 1
        end
    end)
end

if RunService:IsClient() then
    task.spawn(function() -- Line: 346; upvalues: sheets (val), ContentProvider (val), u299 (val)
        local Sound
        local v1 = {}

        for i, j in sheets do
            if j.id ~= "" then
                Sound = Instance.new("Sound")
                Sound.SoundId = j.id

                table.insert(v1, Sound)
            end
        end

        if #v1 > 0 then
            pcall(
                ContentProvider.PreloadAsync,
                ContentProvider,
                v1,
                function(a1, a2) -- Line: 360; upvalues: u299 (upval); types: a1: string
                    if a2 == Enum.AssetFetchStatus.Success then
                        u299[string.match(a1, "%d+") or a1] = true
                        return
                    end

                    warn((("Sounds: the sheet %* didn't load (%*); its sounds play the old ones"):format(a1, a2.Name)))
                end
            )
        end
    end)
end

return u20