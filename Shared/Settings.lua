-- Script path: game:GetService("ReplicatedStorage").Shared.Settings
-- Decompile time: 43.24 ms

local Name
local Crosshair = require(script.Parent.Crosshair)
local HudMods = require(script.Parent.HudMods)
local ShopPrefs = require(script.Parent.ShopPrefs)
local u15 = {}
u15.SENSITIVITY = table.freeze({min = 0.1, max = 3, step = 0.05})
u15.FOV = table.freeze({min = 70, max = 110, step = 1})
u15.LOOK_SENSITIVITY = table.freeze({min = 0.25, max = 3, step = 0.05})
u15.VOLUME = table.freeze({min = 0, max = 1, step = 0.05})
u15.GRAPHICS = table.freeze({"auto", "high", "low"})
u15.HURT_CAM = table.freeze({min = 0, max = 1, step = 0.05})
u15.BRIGHTNESS = table.freeze({min = 0, max = 1, step = 0.05})
u15.OUTLINE_WIDTH = table.freeze({min = 1, max = 5, step = 1})
u15.OUTLINE_FILL = table.freeze({min = 0, max = 0.6, step = 0.05})
u15.PARTICLES = table.freeze({"all", "reduced", "minimal"})

function u15.fovLabel(a1) -- Line: 104; upvalues: u15 (val); types: a1: number
    if a1 <= u15.FOV.min then
        return "Normal"
    end

    if u15.FOV.max <= a1 then
        return "Quake Pro"
    end

    return (tostring((math.round(a1))))
end

u15.KEYS_VERSION = 2
u15.GROUPS = table.freeze({
    table.freeze({id = "movement", label = "Movement"}),
    table.freeze({id = "inventory", label = "Inventory"}),
    table.freeze({id = "hotbar", label = "Hotbar"}),
    table.freeze({id = "camera", label = "Camera"}),
    table.freeze({id = "interface", label = "Interface"}),
    (table.freeze({id = "hud", label = "HUD mods"})),
})
u15.ACTIONS = {
    table.freeze({id = "sprint", label = "Sprint", default = "R", group = "movement"}),
    table.freeze({id = "sneak", label = "Sneak", default = "LeftShift", group = "movement"}),
    table.freeze({id = "inventory", label = "Inventory", default = "E", group = "inventory"}),
    table.freeze({id = "drop", label = "Drop item", default = "Q", group = "inventory"}),
    table.freeze({id = "camera", label = "Change view", default = "V", group = "camera"}),
    table.freeze({id = "zoom", label = "Zoom", default = "C", group = "camera"}),
    table.freeze({id = "players", label = "Player list", default = "Tab", group = "interface"}),
    table.freeze({id = "menu", label = "Game menu", default = "M", group = "interface"}),
    table.freeze({id = "freeCursor", label = "Free cursor", default = "LeftAlt", group = "interface"}),
    table.freeze({
        id = "hotbar1",
        label = "Slot 1",
        default = "One",
        group = "hotbar",
        match = true,
    }),
    table.freeze({
        id = "hotbar2",
        label = "Slot 2",
        default = "Two",
        group = "hotbar",
        match = true,
    }),
    table.freeze({
        id = "hotbar3",
        label = "Slot 3",
        default = "Three",
        group = "hotbar",
        match = true,
    }),
    table.freeze({
        id = "hotbar4",
        label = "Slot 4",
        default = "Four",
        group = "hotbar",
        match = true,
    }),
    table.freeze({
        id = "hotbar5",
        label = "Slot 5",
        default = "Five",
        group = "hotbar",
        match = true,
    }),
    table.freeze({
        id = "hotbar6",
        label = "Slot 6",
        default = "Six",
        group = "hotbar",
        match = true,
    }),
    table.freeze({
        id = "hotbar7",
        label = "Slot 7",
        default = "Seven",
        group = "hotbar",
        match = true,
    }),
    table.freeze({
        id = "hotbar8",
        label = "Slot 8",
        default = "Eight",
        group = "hotbar",
        match = true,
    }),
    table.freeze({
        id = "hotbar9",
        label = "Slot 9",
        default = "Nine",
        group = "hotbar",
        match = true,
    }),
    table.freeze({
        id = "dropStack",
        label = "Drop stack",
        default = "",
        group = "inventory",
        match = true,
    }),
    table.freeze({
        id = "callouts",
        label = "Quick callouts",
        default = "G",
        group = "interface",
        match = true,
    }),
    table.freeze({
        id = "freelook",
        label = "Freelook",
        default = "F",
        group = "camera",
        match = true,
    }),
    table.freeze({id = "hideHud", label = "Hide HUD", default = "RightBracket", group = "interface"}),
    (table.freeze({id = "settings", label = "Settings", default = "RightShift", group = "interface"})),
}
local u145 = {callouts = {"V", "G", "B"}}

local function defaultKeys() -- Line: 172; upvalues: u15 (val)
    local v1 = {}

    for i, j in u15.ACTIONS do
        v1[j.id] = j.default
    end

    return v1
end

local freeze_4 = table.freeze
local v1 = {
    sensitivity = 1,
    fov = 70,
    viewBob = true,
    hurtCam = 1,
    dynamicFov = true,
    brightness = 0,
    particles = "all",
    zoomScroll = true,
    outlineColor = "000000",
    outlineWidth = 1,
    outlineFill = 0,
    hitColor = "FF1E1E",
    reducedMotion = false,
    toggleSprint = true,
    toggleSneak = false,
    autoSprint = true,
    aimAssist = true,
    edgeGuard = true,
    touchSensitivity = 1,
    padSensitivity = 1,
    music = 0.5,
    effects = 1,
    graphics = "auto",
    lowEnd = false,
    crosshair = Crosshair.DEFAULTS,
}
local v2 = {}

for i, j in u15.ACTIONS do
    v2[j.id] = j.default
end

v1.keys = v2
v1.keysVersion = u15.KEYS_VERSION
v1.hud = HudMods.DEFAULTS
v1.shop = ShopPrefs.DEFAULTS
v1.touchLayout = table.freeze({})
u15.DEFAULTS = freeze_4(v1)
local u178 = {
    W = true,
    A = true,
    S = true,
    D = true,
    Up = true,
    Down = true,
    Left = true,
    Right = true,
    Space = true,
    Escape = true,
    Slash = true,
    Return = true,
    T = true,
    F5 = true,
    I = true,
    O = true,
    F9 = true,
    F11 = true,
    F12 = true,
    Unknown = true,
}
local u179 = {}

for k, n in Enum.KeyCode:GetEnumItems() do
    Name = n.Name

    if not string.match(Name, "^Button")
        and not string.match(Name, "^DPad")
        and not string.match(Name, "^Thumbstick")
        and 0 < n.Value
        and n.Value < 1000 then
        u179[Name] = true
    end
end

u15.MOUSE = table.freeze({MouseButton3 = true})

function u15.bindable(a1) -- Line: 259; upvalues: u179 (val), u15 (val), u178 (val); types: a1: string
    local v1

    if u179[a1] == true then
        v1 = not u178[a1]
    else
        v1 = false

        if u15.MOUSE[a1] == true then
            v1 = not u178[a1]
        end
    end

    return v1
end

u15.GAME_KEYS = table.freeze({
    Y = {what = "match offers"},
    X = {what = "dismissing offers"},
    B = {what = "the boosts store"},
    L = {what = "the Lobby button"},
    P = {what = "the lobby's Pass", lobby = true},
    J = {what = "the lobby's Quests", lobby = true},
    Z = {what = "the lobby's Daily", lobby = true},
    N = {what = "the lobby's Badges", lobby = true},
    H = {what = "a lobby hotkey", lobby = true},
    U = {what = "a lobby hotkey", lobby = true},
    G = {what = "a lobby hotkey", lobby = true},
})
local u215 = {}

for m, i5 in u15.ACTIONS do
    u215[i5.id] = i5
end

function u15.action(a1) -- Line: 286; upvalues: u215 (val); types: a1: string
    return u215[a1]
end

function u15.conflict(a1, a2) -- Line: 292; upvalues: u15 (val), u215 (val); types: a1: string, a2: string
    local v1 = u15.GAME_KEYS[a2]

    if not v1 then
        return nil
    end

    local v2 = u215[a1]

    if v1.lobby and v2 and v2.match then
        return nil
    end

    return v1.what
end

function u15.registerActions(a1) -- Line: 309; upvalues: u15 (val), u215 (val); types: a1: table
    local default_2, freeze, label_2, v1, v2
    local v3 = {}

    for i, j in u15.DEFAULTS.keys do
        if j ~= "" then
            v3[j] = true
        end
    end

    local v4 = nil
    local v5 = nil

    for k, n in a1, v4, v5 do
        if type(n) == "table" and type(n.id) == "string" and not u215[n.id] then
            default_2 = if type(n.default) ~= "string" then "" else n.default

            if default_2 ~= "" then
                if v3[default_2] or not u15.bindable(default_2) then
                    default_2 = ""
                end
            end

            freeze = table.freeze
            v2 = {id = n.id}
            label_2 = if type(n.label) ~= "string" then n.id else n.label
            v2.label = label_2
            v2.default = default_2
            v2.group = if type(n.group) ~= "string" then "hud" else n.group
            v2.match = if n.match ~= true then nil else true
            v1 = freeze(v2)

            table.insert(u15.ACTIONS, v1)

            u215[n.id] = v1
            u15.DEFAULTS.keys[n.id] = default_2

            if default_2 ~= "" then
                v3[default_2] = true
            end
        end
    end
end

local function number(a1, a2, a3) -- Line: 341; types: a2: table, a3: number
    if type(a1) == "number" and a1 == a1 and a1 ~= (1 / 0) and a1 ~= (-1 / 0) then
        return (math.clamp(math.floor((a2.min + (math.floor((a1 - a2.min) / a2.step + 0.5)) * a2.step) * 100 + 0.5) / 100, a2.min, a2.max))
    end

    return a3
end

local function choice(a1, a2, a3) -- Line: 350; types: a2: table, a3: string
    if type(a1) == "string" and table.find(a2, a1) then
        return a1
    end

    return a3
end

local function bool(a1, a2) -- Line: 357; types: a2: boolean
    if type(a1) == "boolean" then
        return a1
    end

    return a2
end

function u15.sanitizeHud(a1) -- Line: 365; upvalues: HudMods (val)
    return HudMods.sanitize(a1)
end

u15.TOUCH_BUTTONS = table.freeze({"stick", "attack", "use", "jump", "sneak", "sprint"})

function u15.sanitizeTouchLayout(a1) -- Line: 371; upvalues: u15 (val)
    local v1, v2, v3
    local v4 = {}

    if type(a1) ~= "table" then
        return v4
    end

    local v5 = nil
    local v6 = nil

    for i, j in u15.TOUCH_BUTTONS, v5, v6 do
        v1 = a1[j]

        if type(v1) == "table" then
            v2 = {}

            if type(v1.x) == "number"
                and v1.x == v1.x
                and type(v1.y) == "number"
                and v1.y == v1.y then
                v2.x = math.round((math.clamp(v1.x, 0, 1)) * 10000) / 10000
                v2.y = math.round((math.clamp(v1.y, 0, 1)) * 10000) / 10000
            end

            if type(v1.scale) == "number" and v1.scale == v1.scale then
                v3 = math.round((math.clamp(v1.scale, 0.65, 1.5)) * 100) / 100

                if 0.01 <= (math.abs(v3 - 1)) then
                    v2.scale = v3
                end
            end

            if v2.x ~= nil or v2.scale ~= nil then
                v4[j] = v2
            end
        end
    end

    return v4
end

function u15.sanitize(a1)
    -- Line: 401
    -- upvalues: u15 (val), u145 (val), number (val), Crosshair (val), ShopPrefs (val)
    local v1
    local v2 = if type(a1) ~= "table" then {} else a1
    local DEFAULTS = u15.DEFAULTS
    local keys_2 = if type(v2.keys) ~= "table" then {} else v2.keys
    local keysVersion_2 = if type(v2.keysVersion) ~= "number" then 1 else v2.keysVersion
    local v3 = {}
    local v4 = {}
    local v5 = nil
    local v6 = nil

    for i, j in u15.ACTIONS, v5, v6 do
        v1 = keys_2[j.id]

        if v1 == "" then
            v3[j.id] = ""
        elseif type(v1) ~= "string" or not u15.bindable(v1) or v4[v1] then
            v3[j.id] = "?"
        else
            v3[j.id] = v1
            v4[v1] = true
        end
    end

    v5 = nil
    v6 = nil

    for k, n in u15.ACTIONS, v5, v6 do
        if v3[n.id] == "?" then
            v1 = if not (keysVersion_2 < 2) then
                nil
            else
                if keys_2[n.id] ~= nil then nil else u145[n.id]
            v3[n.id] = ""

            for m, i5 in v1 or {n.default} do
                if i5 ~= "" and not v4[i5] then
                    v3[n.id] = i5
                    v4[i5] = true
                    break
                end
            end
        end
    end

    local hurtCam = v2.hurtCam

    if hurtCam == nil and v2.damageTilt == false then
        hurtCam = 0
    end

    local v7 = {
        sensitivity = number(v2.sensitivity, u15.SENSITIVITY, DEFAULTS.sensitivity),
        fov = number(v2.fov, u15.FOV, DEFAULTS.fov),
    }
    local viewBob = v2.viewBob
    local viewBob_2 = DEFAULTS.viewBob
    v7.viewBob = if type(viewBob) ~= "boolean" then viewBob_2 else viewBob
    v7.hurtCam = number(hurtCam, u15.HURT_CAM, DEFAULTS.hurtCam)
    local dynamicFov = v2.dynamicFov
    local dynamicFov_2 = DEFAULTS.dynamicFov
    v7.dynamicFov = if type(dynamicFov) ~= "boolean" then dynamicFov_2 else dynamicFov
    v7.brightness = number(v2.brightness, u15.BRIGHTNESS, DEFAULTS.brightness)
    local particles = v2.particles
    local PARTICLES = u15.PARTICLES
    local particles_2 = DEFAULTS.particles
    v7.particles = if type(particles) ~= "string" then
        particles_2
    else
        if not table.find(PARTICLES, particles) then particles_2 else particles
    local zoomScroll = v2.zoomScroll
    local zoomScroll_2 = DEFAULTS.zoomScroll
    v7.zoomScroll = if type(zoomScroll) ~= "boolean" then zoomScroll_2 else zoomScroll
    v7.outlineColor = Crosshair.hexOr(v2.outlineColor, DEFAULTS.outlineColor)
    v7.outlineWidth = number(v2.outlineWidth, u15.OUTLINE_WIDTH, DEFAULTS.outlineWidth)
    v7.outlineFill = number(v2.outlineFill, u15.OUTLINE_FILL, DEFAULTS.outlineFill)
    v7.hitColor = Crosshair.hexOr(v2.hitColor, DEFAULTS.hitColor)
    v7.crosshair = Crosshair.sanitize(v2.crosshair)
    local reducedMotion = v2.reducedMotion
    local reducedMotion_2 = DEFAULTS.reducedMotion
    v7.reducedMotion = if type(reducedMotion) ~= "boolean" then reducedMotion_2 else reducedMotion
    local toggleSprint = v2.toggleSprint
    local toggleSprint_2 = DEFAULTS.toggleSprint
    v7.toggleSprint = if type(toggleSprint) ~= "boolean" then toggleSprint_2 else toggleSprint
    local toggleSneak = v2.toggleSneak
    local toggleSneak_2 = DEFAULTS.toggleSneak
    v7.toggleSneak = if type(toggleSneak) ~= "boolean" then toggleSneak_2 else toggleSneak
    local autoSprint = v2.autoSprint
    local autoSprint_2 = DEFAULTS.autoSprint
    v7.autoSprint = if type(autoSprint) ~= "boolean" then autoSprint_2 else autoSprint
    local aimAssist = v2.aimAssist
    local aimAssist_2 = DEFAULTS.aimAssist
    v7.aimAssist = if type(aimAssist) ~= "boolean" then aimAssist_2 else aimAssist
    local edgeGuard = v2.edgeGuard
    local edgeGuard_2 = DEFAULTS.edgeGuard
    v7.edgeGuard = if type(edgeGuard) ~= "boolean" then edgeGuard_2 else edgeGuard
    v7.touchSensitivity = number(v2.touchSensitivity, u15.LOOK_SENSITIVITY, DEFAULTS.touchSensitivity)
    v7.padSensitivity = number(v2.padSensitivity, u15.LOOK_SENSITIVITY, DEFAULTS.padSensitivity)
    v7.music = number(v2.music, u15.VOLUME, DEFAULTS.music)
    v7.effects = number(v2.effects, u15.VOLUME, DEFAULTS.effects)
    local graphics = v2.graphics
    local GRAPHICS = u15.GRAPHICS
    local graphics_2 = DEFAULTS.graphics
    v7.graphics = if type(graphics) ~= "string" then
        graphics_2
    else
        if not table.find(GRAPHICS, graphics) then graphics_2 else graphics
    local lowEnd = v2.lowEnd
    local lowEnd_2 = DEFAULTS.lowEnd
    v7.lowEnd = if type(lowEnd) ~= "boolean" then lowEnd_2 else lowEnd
    v7.keys = v3
    v7.keysVersion = u15.KEYS_VERSION
    v7.hud = u15.sanitizeHud(v2.hud)
    v7.shop = ShopPrefs.sanitize(v2.shop)
    v7.touchLayout = u15.sanitizeTouchLayout(v2.touchLayout)

    return v7
end

local function differs(a1, a2) -- Line: 479
    local v1 = false

    if type(a2) == "number" then
        v1 = true

        if type(a1) == "number" then
            v1 = 1e-06 < (math.abs(a1 - a2))
        end
    end

    return v1
end

function u15.fromSave(a1, a2, a3) -- Line: 483; upvalues: u15 (val)
    local v1
    local v2 = table.clone(
        if type(a1) ~= "table" then {} else a1
    )

    if v2.sensitivity == nil then
        v2.sensitivity = a2
    else
        local sensitivity = v2.sensitivity
        v1 = false

        if type(a2) == "number" then
            v1 = true

            if type(sensitivity) == "number" then
                v1 = 1e-06 < (math.abs(sensitivity - a2))
            end
        end

        if v1 then
            v2.sensitivity = a2
        end
    end

    if v2.fov == nil then
        v2.fov = a3
    else
        local fov = v2.fov
        v1 = false

        if type(a3) == "number" then
            v1 = true

            if type(fov) == "number" then
                v1 = 1e-06 < (math.abs(fov - a3))
            end
        end

        if v1 then
            v2.fov = a3
        end
    end

    return u15.sanitize(v2)
end

function u15.bind(a1, a2, a3) -- Line: 496; types: a1: table, a2: string, a3: string
    local v1 = table.clone(a1)
    local v2 = v1[a2] or ""

    for i, j in v1 do
        if a3 ~= "" and j == a3 and i ~= a2 then
            v1[i] = v2
        end
    end

    v1[a2] = a3

    return v1
end

function u15.actionFor(a1, a2, a3) -- Line: 510; upvalues: u215 (val); types: a1: table, a2: string, a3: boolean?
    local v1

    if a2 == "" then
        return nil
    end

    for i, j in a1 do
        if j == a2 then
            v1 = u215[i]

            if a3 and v1 and v1.match then
                continue
            end

            return i
        end
    end

    return nil
end

local u254 = {
    LeftControl = "L-CTRL",
    RightControl = "R-CTRL",
    LeftShift = "L-SHIFT",
    RightShift = "R-SHIFT",
    LeftAlt = "L-ALT",
    RightAlt = "R-ALT",
    LeftSuper = "L-WIN",
    RightSuper = "R-WIN",
    CapsLock = "CAPS",
    Backspace = "BKSP",
    Backquote = "`",
    Minus = "-",
    Equals = "=",
    LeftBracket = "[",
    RightBracket = "]",
    BackSlash = "\\",
    Semicolon = ";",
    Quote = "'",
    Comma = ",",
    Period = ".",
    Zero = "0",
    One = "1",
    Two = "2",
    Three = "3",
    Four = "4",
    Five = "5",
    Six = "6",
    Seven = "7",
    Eight = "8",
    Nine = "9",
    Insert = "INS",
    Delete = "DEL",
    PageUp = "PG UP",
    PageDown = "PG DN",
    MouseButton3 = "MOUSE 3",
}

function u15.keyLabel(a1) -- Line: 563; upvalues: u254 (val); types: a1: string
    if a1 == "" then
        return "NONE"
    end

    local v1 = u254[a1]

    if v1 then
        return v1
    end

    v1 = string.match(a1, "^Keypad(.*)$")

    if v1 and v1 ~= "" then
        return "NUM " .. string.upper(v1)
    end

    return string.upper(a1)
end

local HudModActions = if typeof(script) ~= "Instance" then
    nil
else
    if not script.Parent then nil else script.Parent:FindFirstChild("HudModActions")

if HudModActions and HudModActions:IsA("ModuleScript") then
    local success, err = pcall(require, HudModActions)

    if success and type(err) == "table" then
        u15.registerActions(err)
    end
end

return u15