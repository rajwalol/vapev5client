-- Script path: game:GetService("ReplicatedStorage").Shared.StagnantNudge
-- Decompile time: 21.54 ms

local Config = require(script.Parent.Config)
local Grid = require(script.Parent.Grid)
local u10 = {}

local function flatDist(a1, a2) -- Line: 74; types: a1: vector, a2: vector
    local v1 = a1.X - a2.X
    local v2 = a1.Z - a2.Z

    return (math.sqrt(v1 * v1 + v2 * v2))
end

local function flatUnit(a1) -- Line: 80; types: a1: vector
    local v1 = Vector3.new(a1.X, 0, a1.Z)

    if v1.Magnitude < 0.0001 then
        return nil
    end

    return v1.Unit
end

local function settingsOf(a1) -- Line: 88; upvalues: Config (val); types: a1: table?
    return a1 or Config.stagnantNudge
end

function u10.newState() -- Line: 92
    return {cleared = false}
end

function u10.reset(a1, a2) -- Line: 100; types: a1: table, a2: string?
    a1.matchId = a2
    a1.cleared = false
    a1.stagnantSince = nil
end

function u10.isOffIslandBlock(a1, a2, a3)
    -- Line: 108
    -- upvalues: Config (val), Grid (val)
    -- types: a1: vector, a2: vector, a3: table?
    local stagnantNudge = a3 or Config.stagnantNudge
    local v1 = a1.X - a2.X
    local v2 = a1.Z - a2.Z
    local v3 = math.sqrt(v1 * v1 + v2 * v2)

    return stagnantNudge.offIslandBlockRadius * Grid.SIZE < v3
end

function u10.isIncomingBot(a1, a2, a3)
    -- Line: 114
    -- upvalues: Config (val), Grid (val)
    -- types: a1: vector, a2: vector, a3: table?
    local stagnantNudge = a3 or Config.stagnantNudge
    local v1 = a1.X - a2.X
    local v2 = a1.Z - a2.Z

    return (math.sqrt(v1 * v1 + v2 * v2))
        <= stagnantNudge.incomingBotRadius * Grid.SIZE
end

local function none(a1) -- Line: 119; types: a1: boolean
    return {mode = "none", keeper = false, blocks = 0, cleared = a1}
end

function u10.evaluate(a1, a2, a3)
    -- Line: 132
    -- upvalues: Config (val), u10 (val), Grid (val)
    -- types: a1: table, a2: table, a3: table?
    local stagnantNudge = a3 or Config.stagnantNudge
    local enabled = if a2.enabled == nil then stagnantNudge.enabled else a2.enabled

    if enabled and a2.inRealMatch then
        local Unit, homeCenter, homeFacing, incomingBotPos, itemShopPos, nearestEnemyPos, nearestEnemyPos_2,
            playerPos_3, playerPos_4, playerPos_5, playerPos_6, playerPos_7, stagnantSince, v1, v2, v3, v4, v5, v6,
            v7, v8, v9

        if a1.matchId ~= a2.matchId then
            u10.reset(a1, a2.matchId)
        end

        if not a2.alive then
            return {mode = "none", keeper = false, blocks = 0, cleared = a1.cleared}
        end

        if not a2.started then
            a1.stagnantSince = nil
            return {mode = "none", keeper = false, blocks = 0, cleared = a1.cleared}
        end

        if a2.bountyStage ~= "hit" and a2.bountyStage ~= "kill" then
            if a2.guidanceAllowed == false then
                a1.stagnantSince = nil
                return {mode = "none", keeper = false, blocks = 0, cleared = a1.cleared}
            end

            if a2.placedOffIsland == true or a2.landedHit == true then
                a1.cleared = true
            else
                playerPos_3 = a2.playerPos
                homeCenter = a2.homeCenter
                v8 = playerPos_3.X - homeCenter.X
                v9 = playerPos_3.Z - homeCenter.Z
                v1 = math.sqrt(v8 * v8 + v9 * v9)

                if stagnantNudge.homeRadius * Grid.SIZE < v1 then
                    a1.cleared = true
                end
            end

            if a1.cleared then
                return {mode = "none", keeper = false, blocks = 0, cleared = true}
            end

            stagnantSince = a1.stagnantSince

            if stagnantSince == nil then
                a1.stagnantSince = a2.now
                return {mode = "none", keeper = false, blocks = 0, cleared = false}
            end

            if a2.now - stagnantSince < stagnantNudge.delay then
                return {mode = "none", keeper = false, blocks = 0, cleared = false}
            end

            if a2.wool <= 0
                and stagnantNudge.woolIronCost <= a2.iron
                and a2.itemShopPos ~= nil then
                itemShopPos = a2.itemShopPos
                v6 = {
                    mode = "buy_wool",
                    title = "BUY WOOL!",
                    subtitle = "ITEM SHOP",
                    keeper = true,
                    cleared = false,
                    target = itemShopPos,
                }
                playerPos_4 = a2.playerPos
                v2 = playerPos_4.X - itemShopPos.X
                v3 = playerPos_4.Z - itemShopPos.Z
                v6.blocks = math.floor((math.sqrt(v2 * v2 + v3 * v3)) / Grid.SIZE + 0.5)

                return v6
            end

            if a2.incomingBotPos ~= nil then
                incomingBotPos = a2.incomingBotPos
                v7 = {
                    mode = "attack_enemy",
                    title = "ATTACK ENEMY!",
                    subtitle = "ENEMY APPROACHING",
                    keeper = false,
                    cleared = false,
                    target = incomingBotPos,
                }
                playerPos_5 = a2.playerPos
                v3 = playerPos_5.X - incomingBotPos.X
                v4 = playerPos_5.Z - incomingBotPos.Z
                v7.blocks = math.floor((math.sqrt(v3 * v3 + v4 * v4)) / Grid.SIZE + 0.5)

                return v7
            end

            if 0 < a2.wool then
                nearestEnemyPos = a2.nearestEnemyPos

                if nearestEnemyPos == nil and a2.homeFacing ~= nil then
                    homeFacing = a2.homeFacing
                    v9 = Vector3.new(homeFacing.X, 0, homeFacing.Z)
                    Unit = if not (v9.Magnitude < 0.0001) then v9.Unit else nil

                    if Unit then
                        nearestEnemyPos = a2.homeCenter
                            + Unit * (stagnantNudge.edgeDistance * Grid.SIZE)
                    end
                end

                if nearestEnemyPos ~= nil then
                    v7 = {
                        mode = "bridge_out",
                        title = "BRIDGE OUT!",
                        subtitle = "ENEMY ISLAND",
                        keeper = false,
                        cleared = false,
                        target = nearestEnemyPos,
                    }
                    playerPos_6 = a2.playerPos
                    v4 = playerPos_6.X - nearestEnemyPos.X
                    v5 = playerPos_6.Z - nearestEnemyPos.Z
                    v7.blocks = math.floor((math.sqrt(v4 * v4 + v5 * v5)) / Grid.SIZE + 0.5)

                    return v7
                end
            end

            if a2.nearestEnemyPos == nil then
                return {mode = "none", keeper = false, blocks = 0, cleared = false}
            end

            nearestEnemyPos_2 = a2.nearestEnemyPos
            v6 = {
                mode = "attack_enemy",
                title = "ATTACK ENEMY!",
                subtitle = "ENEMY ISLAND",
                keeper = false,
                cleared = false,
                target = nearestEnemyPos_2,
            }
            playerPos_7 = a2.playerPos
            v2 = playerPos_7.X - nearestEnemyPos_2.X
            v3 = playerPos_7.Z - nearestEnemyPos_2.Z
            v6.blocks = math.floor((math.sqrt(v2 * v2 + v3 * v3)) / Grid.SIZE + 0.5)

            return v6
        end

        local director = Config.director and Config.director.rookieAction

        if (if not director then
            12
        else
            if type(director.bountyDelay) ~= "number" then 12 else director.bountyDelay)
            <= (a2.matchElapsed or 0) then
            local nearestLivingEnemyPos = a2.nearestLivingEnemyPos
                or a2.incomingBotPos or a2.nearestEnemyPos

            if nearestLivingEnemyPos ~= nil then
                if a2.bountyStage == "hit" then
                    v8 = {
                        mode = "bounty_hit",
                        subtitle = "ATTACK ENEMY",
                        keeper = false,
                        cleared = false,
                        title = ("FIRST HIT +%*"):format(if not director then 25 else if type(director.firstHitCoins) ~= "number" then 25 else director.firstHitCoins),
                        target = nearestLivingEnemyPos,
                    }
                    local playerPos = a2.playerPos
                    v4 = playerPos.X - nearestLivingEnemyPos.X
                    v5 = playerPos.Z - nearestLivingEnemyPos.Z
                    v8.blocks = math.floor((math.sqrt(v4 * v4 + v5 * v5)) / Grid.SIZE + 0.5)

                    return v8
                end

                v8 = {
                    mode = "bounty_kill",
                    subtitle = "FINISH ENEMY",
                    keeper = false,
                    cleared = false,
                    title = ("FIRST KILL +%*"):format(if not director then 50 else if type(director.firstKillCoins) ~= "number" then 50 else director.firstKillCoins),
                    target = nearestLivingEnemyPos,
                }
                local playerPos_2 = a2.playerPos
                v4 = playerPos_2.X - nearestLivingEnemyPos.X
                v5 = playerPos_2.Z - nearestLivingEnemyPos.Z
                v8.blocks = math.floor((math.sqrt(v4 * v4 + v5 * v5)) / Grid.SIZE + 0.5)

                return v8
            end
        end

        if a2.guidanceAllowed == false then
            a1.stagnantSince = nil
            return {mode = "none", keeper = false, blocks = 0, cleared = a1.cleared}
        end

        if a2.placedOffIsland == true or a2.landedHit == true then
            a1.cleared = true
        else
            playerPos_3 = a2.playerPos
            homeCenter = a2.homeCenter
            v8 = playerPos_3.X - homeCenter.X
            v9 = playerPos_3.Z - homeCenter.Z
            v1 = math.sqrt(v8 * v8 + v9 * v9)

            if stagnantNudge.homeRadius * Grid.SIZE < v1 then
                a1.cleared = true
            end
        end

        if a1.cleared then
            return {mode = "none", keeper = false, blocks = 0, cleared = true}
        end

        stagnantSince = a1.stagnantSince

        if stagnantSince == nil then
            a1.stagnantSince = a2.now
            return {mode = "none", keeper = false, blocks = 0, cleared = false}
        end

        if a2.now - stagnantSince < stagnantNudge.delay then
            return {mode = "none", keeper = false, blocks = 0, cleared = false}
        end

        if a2.wool <= 0
            and stagnantNudge.woolIronCost <= a2.iron
            and a2.itemShopPos ~= nil then
            itemShopPos = a2.itemShopPos
            v6 = {
                mode = "buy_wool",
                title = "BUY WOOL!",
                subtitle = "ITEM SHOP",
                keeper = true,
                cleared = false,
                target = itemShopPos,
            }
            playerPos_4 = a2.playerPos
            v2 = playerPos_4.X - itemShopPos.X
            v3 = playerPos_4.Z - itemShopPos.Z
            v6.blocks = math.floor((math.sqrt(v2 * v2 + v3 * v3)) / Grid.SIZE + 0.5)

            return v6
        end

        if a2.incomingBotPos ~= nil then
            incomingBotPos = a2.incomingBotPos
            v7 = {
                mode = "attack_enemy",
                title = "ATTACK ENEMY!",
                subtitle = "ENEMY APPROACHING",
                keeper = false,
                cleared = false,
                target = incomingBotPos,
            }
            playerPos_5 = a2.playerPos
            v3 = playerPos_5.X - incomingBotPos.X
            v4 = playerPos_5.Z - incomingBotPos.Z
            v7.blocks = math.floor((math.sqrt(v3 * v3 + v4 * v4)) / Grid.SIZE + 0.5)

            return v7
        end

        if 0 < a2.wool then
            nearestEnemyPos = a2.nearestEnemyPos

            if nearestEnemyPos == nil and a2.homeFacing ~= nil then
                homeFacing = a2.homeFacing
                v9 = Vector3.new(homeFacing.X, 0, homeFacing.Z)
                Unit = if not (v9.Magnitude < 0.0001) then v9.Unit else nil

                if Unit then
                    nearestEnemyPos = a2.homeCenter
                        + Unit * (stagnantNudge.edgeDistance * Grid.SIZE)
                end
            end

            if nearestEnemyPos ~= nil then
                v7 = {
                    mode = "bridge_out",
                    title = "BRIDGE OUT!",
                    subtitle = "ENEMY ISLAND",
                    keeper = false,
                    cleared = false,
                    target = nearestEnemyPos,
                }
                playerPos_6 = a2.playerPos
                v4 = playerPos_6.X - nearestEnemyPos.X
                v5 = playerPos_6.Z - nearestEnemyPos.Z
                v7.blocks = math.floor((math.sqrt(v4 * v4 + v5 * v5)) / Grid.SIZE + 0.5)

                return v7
            end
        end

        if a2.nearestEnemyPos == nil then
            return {mode = "none", keeper = false, blocks = 0, cleared = false}
        end

        nearestEnemyPos_2 = a2.nearestEnemyPos
        v6 = {
            mode = "attack_enemy",
            title = "ATTACK ENEMY!",
            subtitle = "ENEMY ISLAND",
            keeper = false,
            cleared = false,
            target = nearestEnemyPos_2,
        }
        playerPos_7 = a2.playerPos
        v2 = playerPos_7.X - nearestEnemyPos_2.X
        v3 = playerPos_7.Z - nearestEnemyPos_2.Z
        v6.blocks = math.floor((math.sqrt(v2 * v2 + v3 * v3)) / Grid.SIZE + 0.5)

        return v6
    end

    u10.reset(a1, nil)

    return {mode = "none", keeper = false, blocks = 0, cleared = false}
end

return u10