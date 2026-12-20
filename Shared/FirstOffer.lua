-- Script path: game:GetService("ReplicatedStorage").Shared.FirstOffer
-- Decompile time: 19.46 ms

local Catalog = require(script.Parent.Catalog)
local Config = require(script.Parent.Config)
local u10 = {KEY = "m2v2_starter_29", M4_KEY = "m4_starter_price"}
u10.M4_ARMS = table.freeze({"control", "starter_19"})
u10.M14_KEY = "m14_limited_bundles"
u10.M14_ARMS = table.freeze({"control", "test"})
u10.M16_KEY = "m16_console_bundles"
u10.M16_ARMS = table.freeze({"control", "test"})
u10.ARMS = table.freeze({"control", "test"})
u10.MIN_GAMES = 1
u10.LIMITED_MIN_GAMES_NO_STARTER = 3
u10.COOLDOWN = 14400
u10.SPECS = (function() -- Line: 50; upvalues: Config (val), Catalog (val)
    local v1 = Config.shop.bundles[1]
    local v2 = Catalog.COIN_PACKS[1]
    local v3 = table.freeze({
        arm = "test",
        title = "Starter Offer",
        headline = "STARTER BUNDLE",
        subtitle = "Mythic Vanguard Kit: 120 HP + 25% more Coins & XP, forever!",
        guarantee = "Auto-equipped instantly  ·  Keep forever  ·  Every match",
        badge = "KEEP FOREVER",
        product = v1.product,
        robux = v1.robux,
        coins = v1.coins,
        items = v1.items,
        crates = v1.crates,
        anchorRobux = v1.anchorRobux,
        ribbon = v1.ribbon,
    })
    local starter19 = Config.shop.starter19
    v1 = {
        test = v3,
        starter_19 = table.freeze({
            arm = "starter_19",
            title = "Starter Offer",
            headline = "STARTER PACK",
            subtitle = "Miner Kit + Legendary Lightning + an Iron Crate!",
            guarantee = "Auto-equipped instantly  ·  Keep forever  ·  Every match",
            badge = "ONE-TIME DEAL",
            product = starter19.product,
            robux = starter19.robux,
            coins = starter19.coins,
            items = starter19.items,
            crates = starter19.crates,
            anchorRobux = starter19.anchorRobux,
            ribbon = starter19.ribbon,
        }),
        starter_199 = v3,
    }
    v1.coins_49 = table.freeze({
        arm = "coins_49",
        title = "Starter Boost",
        headline = "500 COINS PACK",
        subtitle = "Unlock permanent Kits & Cosmetics in the lobby!",
        guarantee = "Coins never expire  ·  Unlock permanent Kits, Capes & Effects",
        badge = "STARTER DEAL",
        product = v2.product,
        robux = v2.robux,
        coins = v2.coins,
        items = {},
    })

    if Config.shop.limitedBundles then
        for i, j in Config.shop.limitedBundles do
            v1[j.id] = (table.freeze({
                guarantee = "Auto-equipped instantly  ·  Limited exclusives  ·  Keep forever",
                arm = j.id,
                title = j.name,
                headline = j.headline,
                subtitle = j.subtitle,
                badge = j.badge,
                product = j.product,
                robux = j.robux,
                coins = j.coins,
                items = j.items,
                anchorRobux = j.anchorRobux,
                ribbon = j.ribbon,
                cycleHours = j.cycleHours,
                minGames = j.minGames,
            }))
        end
    end

    return table.freeze(v1)
end)()

function u10.spec(a1) -- Line: 126; upvalues: u10 (val); types: a1: string?
    if not a1 then
        return nil
    end

    return u10.SPECS[a1]
end

u10.BOUGHT_KEY = "bundle_starter"
u10.ONE_TIME = table.freeze({starter = true, starter19 = true, limited_pyro = true, limited_reaper = true})

function u10.trialKit(a1, a2) -- Line: 147; upvalues: u10 (val), Catalog (val); types: a1: string?, a2: table
    if a1 ~= "limited_pyro" and a1 ~= "limited_reaper" then
        return nil
    end

    local v1 = u10.spec(a1)

    if v1 and not (v1.product <= 0) then
        local v2 = v1.items[1]
        v1 = v2 and Catalog.get(v2)

        if v1 and v1.slot == "kit" and not a2[v2] then
            return v2
        end

        return nil
    end

    return nil
end

function u10.ownsLimited(a1, a2) -- Line: 160; upvalues: u10 (val), Catalog (val); types: a1: string, a2: table?
    if not a2 then
        return false
    end

    local v1 = u10.SPECS[a1]

    if v1 and #v1.items ~= 0 then
        local v2
        local v3 = true
        local v4 = nil
        local v5 = nil

        for i, j in v1.items, v4, v5 do
            if not a2[j] then
                v3 = false
            else
                v2 = Catalog.get(j)

                if v2 and v2.source == "limited" then
                    return true
                end
            end
        end

        return v3
    end

    return false
end

function u10.activeLimited(a1, a2) -- Line: 184; upvalues: Config (val), u10 (val); types: a1: table?, a2: number?
    local minGames
    local limitedBundles = Config.shop.limitedBundles

    if not limitedBundles then
        return nil
    end

    local v1 = a2 or 0
    local v2 = nil
    local v3 = nil

    for i, j in limitedBundles, v2, v3 do
        if 0 < j.product then
            minGames = j.minGames or u10.MIN_GAMES

            if minGames <= v1 and not u10.ownsLimited(j.id, a1) then
                return j.id
            end
        end
    end

    return nil
end

function u10.countdownText(a1, a2) -- Line: 203; types: a1: number?, a2: number?
    if a1 and not (a1 <= 0) then
        local v1 = a1 * 3600
        local v2 = v1 - math.floor(a2 or os.time()) % v1

        return (("%*H %*M LEFT"):format(v2 // 3600, (string.format("%02d", v2 % 3600 // 60))))
    end

    return nil
end

function u10.ownsStarter(a1) -- Line: 215; upvalues: u10 (val); types: a1: table?
    if not a1 then
        return false
    end

    if a1[u10.BOUGHT_KEY] then
        return true
    end

    local test = u10.SPECS.test

    if #test.items == 0 then
        return false
    end

    for i, j in test.items do
        if not a1[j] then
            return false
        end
    end

    return true
end

local ownsStarter = u10.ownsStarter

function u10.reconcileStarterKit(a1) -- Line: 238; types: a1: table
    if a1.StarterBundleBought == true and not a1.Owned.kit_vanguard then
        a1.Owned.kit_vanguard = true
    end
end

function u10.ownedView(a1) -- Line: 246; upvalues: u10 (val); types: a1: table
    if not a1.StarterBundleBought then
        return a1.Owned
    end

    local v1 = table.clone(a1.Owned)
    v1[u10.BOUGHT_KEY] = true

    return v1
end

function u10.canBuyBundle(a1, a2)
    -- Line: 258
    -- upvalues: ownsStarter (val), u10 (val)
    -- types: a1: string, a2: table?
    if a1 ~= "starter" and a1 ~= "starter19" then
        if u10.ONE_TIME[a1] then
            return not u10.ownsLimited(a1, a2)
        end

        return true
    end

    return not ownsStarter(a2)
end

function u10.starterArm(a1, a2) -- Line: 271; upvalues: u10 (val); types: a1: string?, a2: number?
    if a1 == "starter_19" and (a2 or u10.SPECS.starter_19.product) ~= 0 then
        return "starter_19"
    end

    return "test"
end

function u10.starterSpec(a1) -- Line: 278; upvalues: u10 (val); types: a1: string?
    return u10.SPECS[u10.starterArm(a1)]
end

function u10.limitedArm(a1, a2, a3) -- Line: 283; types: a1: string?, a2: string?, a3: boolean
    if a3 and a2 == "test" then
        return "test"
    end

    if a1 == "test" then
        return "test"
    end

    return "control"
end

function u10.limitedGate(a1, a2)
    -- Line: 295
    -- upvalues: ownsStarter (val), u10 (val)
    -- types: a1: table?, a2: number?
    return ownsStarter(a1) or u10.LIMITED_MIN_GAMES_NO_STARTER <= (a2 or 0)
end

function u10.activeOfferArm(a1, a2, a3, a4)
    -- Line: 301
    -- upvalues: u10 (val), ownsStarter (val)
    -- types: a1: table?, a2: number, a3: string?, a4: string?
    if a2 < u10.MIN_GAMES then
        return nil
    end

    if a4 == "test" and u10.limitedGate(a1, a2) then
        local v1 = u10.activeLimited(a1, a2)

        if v1 then
            return v1
        end
    end

    if not ownsStarter(a1) then
        return u10.starterArm(a3)
    end

    return nil
end

function u10.eligible(a1, a2, a3, a4)
    -- Line: 323
    -- upvalues: u10 (val), ownsStarter (val)
    -- types: a1: number, a2: number, a3: number, a4: table?
    if a1 < u10.MIN_GAMES or a3 - a2 < u10.COOLDOWN or ownsStarter(a4) then
        return false
    end

    return true
end

function u10.eligibleLimited(a1, a2, a3, a4)
    -- Line: 343
    -- upvalues: u10 (val)
    -- types: a1: number, a2: number, a3: number, a4: table?
    if not u10.limitedGate(a4, a1) or a3 - a2 < u10.COOLDOWN then
        return nil
    end

    return u10.activeLimited(a4, a1)
end

function u10.showLobbyPill(a1, a2, a3, a4)
    -- Line: 359
    -- upvalues: u10 (val), ownsStarter (val)
    -- types: a1: string?, a2: number, a3: table?, a4: string?
    if a2 < u10.MIN_GAMES then
        return false
    end

    if a1 == "test" and not ownsStarter(a3) then
        return true
    end

    if a4 == "test" and u10.limitedGate(a3, a2) and u10.activeLimited(a3, a2) ~= nil then
        return true
    end

    return false
end

return table.freeze(u10)