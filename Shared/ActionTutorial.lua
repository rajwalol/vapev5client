-- Script path: game:GetService("ReplicatedStorage").Shared.ActionTutorial
-- Decompile time: 8.33 ms

local u0 = {
    MAP_ID = "tutorial_action",
    FORMAT = "action",
    EXPERIMENT_KEY = "new_tut",
    SHOP_EXPERIMENT_KEY = "action_tut_shop",
    NO_SHOP_START_STEP = 3,
    AUTO_GRADUATE_SECONDS = 90,
    FLASH_SECONDS = 0.55,
}
u0.ATTR = table.freeze({
    step = "ActionTutStep",
    completedAt = "ActionTutCompletedAt",
    flavor = "ActionTutFlavor",
    flavorColor = "ActionTutFlavorColor",
    flavorAt = "ActionTutFlavorAt",
    origin = "ActionTutOrigin",
    targetPos = "ActionTutTargetPos",
    portalOpen = "ActionTutPortalOpen",
    noShop = "ActionTutNoShop",
})
u0.TAG = table.freeze({enemy = "ActionTutEnemy", shop = "ActionTutShop"})
u0.KIT = table.freeze({
    {slot = 1, id = "sword_stone", count = 1},
    {slot = 2, id = "fireball", count = 6},
    {slot = 3, id = "wool", count = 32},
})
u0.IRON_GOAL = 60
u0.MIN_WOOL_RESTOCK = 8
u0.RESTOCK_WOOL = 16
u0.RESTOCK_FIREBALLS = 3
u0.ARENA = table.freeze({
    homeMin = Vector3.new(-3, -4, -3),
    homeMax = Vector3.new(3, 0, 3),
    playerSpawn = Vector3.new(0, 1, 2),
    playerFacing = Vector3.new(0, 0, -1),
    playerBed = {Vector3.new(-2, 1, 2), (Vector3.new(-2, 1, 1))},
    forge = Vector3.new(0, 1, 0),
    itemShop = Vector3.new(-3, 1, 0),
    itemShopFacing = Vector3.new(1, 0, 0),
    upgradeShop = Vector3.new(-3, 1, -2),
    upgradeShopFacing = Vector3.new(1, 0, 1),
    leftMin = Vector3.new(-12, -4, -11),
    leftMax = Vector3.new(-8, 0, -7),
    leftPillarBase = Vector3.new(-10, 1, -9),
    leftPillarHeight = 3,
    enemy1Spawn = Vector3.new(-10, 4, -9),
    rightMin = Vector3.new(8, -4, -11),
    rightMax = Vector3.new(12, 0, -7),
    enemy2Spawn = Vector3.new(9, 1, -8),
    enemy2Bridge = table.freeze({
        Vector3.new(9, 0, -6),
        Vector3.new(9, 0, -5),
        Vector3.new(9, 0, -4),
        Vector3.new(9, 0, -3),
        Vector3.new(9, 0, -2),
        Vector3.new(8, 0, -2),
        Vector3.new(7, 0, -2),
        Vector3.new(6, 0, -2),
        Vector3.new(5, 0, -2),
        (Vector3.new(4, 0, -2)),
    }),
    enemy2Stop = Vector3.new(4, 1, -2),
    enemy2HelperCell = Vector3.new(4, 0, -1),
    enemyMin = Vector3.new(-3, -4, -15),
    enemyMax = Vector3.new(3, 0, -9),
    enemySpawn = Vector3.new(0, 1, -13),
    enemyBed = {Vector3.new(0, 1, -10), (Vector3.new(0, 1, -11))},
    enemyForge = Vector3.new(0, 1, -14),
    enemyItemShop = Vector3.new(2, 1, -14),
    enemyUpgradeShop = Vector3.new(-2, 1, -14),
    bridgeCells = table.freeze({
        Vector3.new(0, 0, -4),
        Vector3.new(0, 0, -5),
        Vector3.new(0, 0, -6),
        Vector3.new(0, 0, -7),
        (Vector3.new(0, 0, -8)),
    }),
    portalCenter = Vector3.new(0, 2.5, -13),
    portalSize = Vector3.new(3, 4, 0.5),
    portalTriggerZ = -11.5,
    bridgeCompleteZ = -8.2,
    voidLocalY = -12,
})
local v1 = {
    {
        id = "grab_iron",
        title = "Grab the IRON!",
        tone = "gold",
        action = "move",
        icon = "icon_iron",
        coins = 5,
        xp = 10,
        doneFlavor = "IRON COLLECTED! Spend it at the Shop!",
    },
    {
        id = "click_shop",
        title = "Click the SHOP!",
        mobileTitle = "Tap the SHOP!",
        tone = "gold",
        action = "interact",
        icon = "icon_emerald",
        coins = 10,
        xp = 15,
        doneFlavor = "SHOPPED! Sword, Fireballs & Wool!",
    },
    {
        id = "fireball_enemy",
        title = "Fireball the ENEMY!",
        tone = "red",
        action = "use",
        desiredSlot = 2,
        desiredItem = "fireball",
        icon = "icon_fireball",
        coins = 15,
        xp = 20,
        doneFlavor = "BLASTED! Nice shot!",
    },
    {
        id = "hit_enemy",
        title = "Hit the ENEMY!",
        tone = "red",
        action = "attack",
        desiredSlot = 1,
        desiredItem = "sword_stone",
        icon = "icon_sword_stone",
        coins = 15,
        xp = 20,
        doneFlavor = "KNOCKED OUT! Now push their bed!",
    },
    {
        id = "bridge_bed",
        title = "Bridge to the BED!",
        tone = "gold",
        action = "build",
        desiredSlot = 3,
        desiredItem = "wool",
        icon = "block_wool",
        coins = 15,
        xp = 20,
        doneFlavor = "BRIDGE BUILT! Break their bed!",
    },
    {
        id = "break_bed",
        title = "Break the BED!",
        tone = "gold",
        action = "mine",
        icon = "icon_pickaxe_iron",
        coins = 25,
        xp = 30,
        doneFlavor = "BED DESTROYED! Enter the Portal!",
    },
    {
        id = "enter_portal",
        title = "Enter the PORTAL!",
        tone = "cyan",
        action = "portal",
        icon = "icon_ender_pearl",
        coins = 40,
        xp = 50,
        doneFlavor = "TUTORIAL COMPLETE!",
    },
}

for i, j in v1 do
    table.freeze(j)
end

u0.STEPS = table.freeze(v1)
local u107 = {}

for k, n in u0.STEPS do
    u107[n.id] = k
end

u0.STEP_COUNT = #u0.STEPS

function u0.step(a1) -- Line: 248; upvalues: u0 (val); types: a1: number
    return u0.STEPS[a1]
end

function u0.indexOf(a1) -- Line: 252; upvalues: u107 (val); types: a1: string
    return u107[a1]
end

function u0.promptState(a1, a2, a3, a4) -- Line: 260; types: a1: table, a2: number?, a3: string?, a4: number?
    local desiredSlot = a4 or a1.desiredSlot

    if desiredSlot ~= nil then
        local v1 = false

        if a1.desiredItem ~= nil then
            v1 = a3 == a1.desiredItem
        end

        local v2 = false

        if a1.desiredItem == nil then
            v2 = a2 == desiredSlot
        end

        if not v1 and not v2 then
            return {
                mode = "switch_slot",
                slot = desiredSlot,
                action = a1.action,
                icon = a1.icon,
            }
        end
    end

    return {mode = "action", slot = desiredSlot, action = a1.action, icon = a1.icon}
end

return table.freeze(u0)