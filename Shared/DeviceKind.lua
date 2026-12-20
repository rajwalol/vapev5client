-- Script path: game:GetService("ReplicatedStorage").Shared.DeviceKind
-- Decompile time: 4.14 ms

local GuiService = game:GetService("GuiService")
local UserInputService = game:GetService("UserInputService")
local VRService = game:GetService("VRService")
local u15 = {}

local function viewportSize() -- Line: 14
    local v1 = os.clock() + 3
    local CurrentCamera = workspace.CurrentCamera

    while true do
        if not CurrentCamera then
            if not (os.clock() < v1) then
                break
            end
        elseif not (CurrentCamera.ViewportSize.X <= 1) or not (os.clock() < v1) then
            break
        end

        task.wait(0.1)

        CurrentCamera = workspace.CurrentCamera
    end

    if CurrentCamera then
        return CurrentCamera.ViewportSize
    end

    return Vector2.zero
end

function u15.classify(a1, a2, a3, a4, a5)
    -- Line: 25
    -- types: a1: boolean, a2: boolean, a3: boolean, a4: boolean, a5: number
    if a1 then
        return "VR"
    end

    if a2 then
        return "Console"
    end

    if a3 and not a4 then
        if a5 >= 600 then
            return "Tablet"
        end

        return "Phone"
    end

    return "Computer"
end

function u15.detect()
    -- Line: 45
    -- upvalues: UserInputService (val), viewportSize (val), u15 (val), VRService (val), GuiService (val)
    local TouchEnabled = UserInputService.TouchEnabled
    local KeyboardEnabled = UserInputService.KeyboardEnabled
    local zero = if not TouchEnabled then
        Vector2.zero
    else
        if KeyboardEnabled then Vector2.zero else viewportSize()

    return u15.classify(VRService.VREnabled, GuiService:IsTenFootInterface(), TouchEnabled, KeyboardEnabled, (math.min(zero.X, zero.Y)))
end

return u15