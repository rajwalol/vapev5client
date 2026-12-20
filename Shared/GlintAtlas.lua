-- Script path: game:GetService("ReplicatedStorage").Shared.GlintAtlas
-- Decompile time: 4.35 ms

local u0 = {FRAME_SIZE = 32, FRAMES = 64, PER_ROW = 32, FPS = 20}
u0.ICONS = table.freeze({
    icon_sword_wood = table.freeze({image = "glint_ui_1", row = 0}),
    icon_sword_stone = table.freeze({image = "glint_ui_1", row = 0}),
    icon_sword_iron = table.freeze({image = "glint_ui_1", row = 0}),
    icon_sword_diamond = table.freeze({image = "glint_ui_1", row = 2}),
    icon_sword_netherite = table.freeze({image = "glint_ui_1", row = 4}),
    icon_pickaxe_wood = table.freeze({image = "glint_ui_1", row = 6}),
    icon_pickaxe_iron = table.freeze({image = "glint_ui_1", row = 8}),
    icon_pickaxe_gold = table.freeze({image = "glint_ui_1", row = 10}),
    icon_pickaxe_diamond = table.freeze({image = "glint_ui_1", row = 12}),
    icon_pickaxe_netherite = table.freeze({image = "glint_ui_1", row = 14}),
    icon_axe_wood = table.freeze({image = "glint_ui_1", row = 16}),
    icon_axe_stone = table.freeze({image = "glint_ui_1", row = 18}),
    icon_axe_iron = table.freeze({image = "glint_ui_1", row = 20}),
    icon_axe_diamond = table.freeze({image = "glint_ui_1", row = 22}),
    icon_axe_netherite = table.freeze({image = "glint_ui_1", row = 24}),
    icon_bow = table.freeze({image = "glint_ui_1", row = 26}),
    icon_bow_pulling_0 = table.freeze({image = "glint_ui_1", row = 28}),
    icon_bow_pulling_1 = table.freeze({image = "glint_ui_1", row = 30}),
    icon_bow_pulling_2 = table.freeze({image = "glint_ui_2", row = 0}),
    icon_stick = table.freeze({image = "glint_ui_2", row = 2}),
    icon_armor_chain = table.freeze({image = "glint_ui_2", row = 4}),
    icon_armor_iron = table.freeze({image = "glint_ui_2", row = 6}),
    icon_armor_diamond = table.freeze({image = "glint_ui_2", row = 8}),
})

function u0.rect(a1, a2) -- Line: 49; upvalues: u0 (val); types: a1: string, a2: number
    local v1 = u0.ICONS[a1]

    if not v1 then
        return nil, nil, nil
    end

    local v2 = (math.floor(a2 * u0.FPS)) % u0.FRAMES
    local v3 = v2 % u0.PER_ROW
    local v4 = v1.row + v2 // u0.PER_ROW
    local FRAME_SIZE = u0.FRAME_SIZE

    return v1.image, (Vector2.new(v3 * FRAME_SIZE, v4 * FRAME_SIZE)), Vector2.new(FRAME_SIZE, FRAME_SIZE)
end

return table.freeze(u0)