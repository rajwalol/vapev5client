-- Script path: game:GetService("ReplicatedStorage").Shared.HomeHud
-- Decompile time: 245.60 ms

local Assets = require(script.Parent.Assets)
local Catalog = require(script.Parent.Catalog)
local Clans = require(script.Parent.Clans)
local Config = require(script.Parent.Config)
local GoalTracker = require(script.Parent.GoalTracker)
local Mastery = require(script.Parent.Mastery)
local Progress = require(script.Parent.Progress)
local QuestFlow = require(script.Parent.QuestFlow)
local Ranked = require(script.Parent.Ranked)
local u45 = {}
u45.OFFER_KEYS = table.freeze({starter = "Y", free = "L"})

function u45.badgeText(a1) -- Line: 24; types: a1: number
    if a1 <= 0 then
        return nil
    end

    if a1 > 99 then
        return "99+"
    end

    return (tostring((math.floor(a1))))
end

local function cratesReady(a1) -- Line: 33; upvalues: Progress (val)
    local bonus, wins
    local v1 = 0
    local v2 = nil
    local v3 = nil
    local v4 = a1

    for i, j in Progress.CRATES, v2, v3 do
        wins = v4.crates.wins

        if j.wins <= wins and not v4.crates.claimed[j.id] then
            v1 = v1 + 1
        end

        bonus = v4.crates.bonus or {}
        v1 = v1 + (bonus[j.id] or 0)
    end

    return v1
end

local function collectionStats(a1) -- Line: 74; upvalues: Progress (val)
    local percent_2, total_2, v1
    local collection = a1.collection

    if not collection
        or type(collection.percent) ~= "number"
        or type(collection.total) ~= "number" then
        local v2, v3, v4 = Progress.collectionProgress(a1.owned)
        v1 = v2
        total_2 = v3
        percent_2 = v4
    else
        v1 = collection.owned or 0
        total_2 = collection.total
        percent_2 = collection.percent
    end

    if collection and collection.claimed then
        return v1, total_2, percent_2, collection.claimed
    end

    return v1, total_2, percent_2, {}
end

function u45.claimCounts(a1)
    -- Line: 86
    -- upvalues: Progress (val), QuestFlow (val), collectionStats (val), cratesReady (val), Mastery (val), Clans (val)
    -- types: a1: table
    local v1
    local locker = a1.locker
    local mastery = a1.mastery
    local clan = a1.clan
    local ranked = a1.ranked
    local v2 = 0
    local v3 = 0
    local v4 = 0
    local v5 = 0
    local v6 = 0
    local v7 = 0

    if locker then
        local v8, v9, v10, v11, v12
        v2 = #Progress.passReady(locker.passXP, locker.passClaimed, locker.premium)
            + math.max(0, (Progress.passOverflowEarned(locker.passXP)) - (locker.passOverflowClaimed or 0))

        if locker.passWeekly then
            for i, j in locker.passWeekly do
                v1 = Progress.quest(j.id)

                if v1 and not j.claimed and v1.goal <= j.progress then
                    v4 = v4 + 1
                end
            end
        end

        v4 = v4 + QuestFlow.readyCount(locker.questFlow)

        if locker.daily and locker.daily.claimed == false then
            v3 = 1
        end

        for k, n in locker.quests do
            v10 = Progress.quest(n.id)

            if v10 and not n.claimed and v10.goal <= n.progress then
                v4 = v4 + 1
            end
        end

        if locker.weeklyQuests then
            for m, i5 in locker.weeklyQuests do
                v10 = Progress.quest(i5.id)

                if v10 and not i5.claimed and v10.goal <= i5.progress then
                    v4 = v4 + 1
                end
            end
        end

        local badgeTierClaimed = locker.badgeTierClaimed or {}

        for i6, i7 in Progress.BADGES do
            v11 = locker.badges[i7.id] or 0
            v12 = Progress.badgeTierReached(i7, v11)
            v11 = badgeTierClaimed[i7.id] or 0

            if v11 < v12 then
                v5 = v5 + (v12 - v11)
            end
        end

        _, _, v8, v9 = collectionStats(locker)

        for i8, i9 in Progress.COLLECTION_MILESTONES do
            if i9.percent <= v8 and not v9[i9.id] then
                v6 = v6 + 1
            end
        end

        v7 = math.max(0, (cratesReady(locker)) - (a1.cratesHeld or 0))
    end

    local v13 = if not mastery then
        0
    else
        Mastery.readyCount(mastery.tracks, mastery.metaClaimed)
    local v14 = 0
    v1 = 0

    if clan then
        if clan.clan then
            v14 = math.max(0, (Clans.chestTierReached(clan.clan.weekXp or 0)) - (clan.clan.chestClaimedTier or 0))
        elseif clan.invites then
            v1 = #clan.invites
        end
    end

    local v15 = 0

    if ranked and type(ranked.milestones) == "table" then
        local goal_2, progress_5
        local v16 = nil
        local v17 = nil

        for i10, i11 in ranked.milestones, v16, v17 do
            goal_2 = if type(i11.goal) ~= "number" then 0 else i11.goal
            progress_5 = if type(i11.progress) ~= "number" then 0 else i11.progress

            if goal_2 > 0 and goal_2 <= progress_5 and i11.claimed ~= true then
                v15 = v15 + 1
            end
        end
    end

    return {
        kits = 0,
        shop = 0,
        pass = v2,
        mastery = v13,
        daily = v3,
        quests = v4,
        clans = v14,
        badges = v5,
        cosmetics = v6,
        crates = v7,
        ranked = v15,
        total = v2 + v13 + v3 + v4 + v14 + v5 + v6 + v7 + v15 + 0,
        newKits = math.max(0, a1.newKits or 0),
        newCosmetics = math.max(0, a1.newCosmetics or 0),
        clanInvites = v1,
    }
end

local function verifiedIcon(a1, a2) -- Line: 247; upvalues: Assets (val); types: a1: string?, a2: string
    if type(a1) == "string" and a1 ~= "" and Assets.image(a1) ~= "" then
        return a1
    end

    return a2
end

local function crateArt(a1) -- Line: 254; upvalues: Assets (val); types: a1: string?
    if type(a1) == "string" and a1 ~= "" then
        local v1 = "ui_crate_" .. a1

        if Assets.image(v1) ~= "" then
            return v1
        end
    end

    return "icon3d_chest"
end

local function slotFallbackIcon(a1) -- Line: 264; upvalues: Catalog (val), Assets (val); types: a1: string?
    if type(a1) == "string" then
        local icon

        for i, j in Catalog.SLOTS do
            if j.id == a1 then
                icon = j.icon

                if type(icon) == "string" and icon ~= "" and Assets.image(icon) ~= "" then
                    return icon
                end

                return "ui_cosmetics"
            end
        end

        if a1 == "kit" then
            return "icon_armor_diamond"
        end
    end

    return "ui_cosmetics"
end

local function entryArt(a1) -- Line: 278; upvalues: slotFallbackIcon (val), Assets (val)
    if not a1 then
        return "ui_cosmetics"
    end

    local icon = if a1.icon ~= "block_bed_red" then a1.icon else "icon3d_bed_red"
    local v1 = slotFallbackIcon(a1.slot)

    if type(icon) == "string" and icon ~= "" and Assets.image(icon) ~= "" then
        return icon
    end

    return v1
end

local function crateTitle(a1, a2) -- Line: 286; upvalues: Progress (val); types: a1: string, a2: number
    local v1 = Progress.crate(a1)
    local name = if not v1 then "Crate" else v1.name

    if a2 > 1 then
        return (("%* %*s"):format(a2, name))
    end

    return name
end

local function rewardArt(a1)
    -- Line: 295
    -- upvalues: Progress (val), Assets (val), Catalog (val), slotFallbackIcon (val)
    local v1
    local v2 = Progress.rewardParts(a1)[1]

    if not v2 then
        return "ui_coin"
    end

    if v2.kind == "crate" then
        local ref = v2.ref

        if type(ref) == "string" and ref ~= "" then
            local v3 = "ui_crate_" .. ref

            if Assets.image(v3) ~= "" then
                return v3
            end
        end

        return "icon3d_chest"
    end

    if v2.kind == "rentalTicket" then
        return "ui_icon_ticket"
    end

    if v2.kind == "streakFreeze" then
        return "icon_diamond"
    end

    if v2.kind ~= "item" then
        local icon_2 = v2.icon

        if type(icon_2) == "string" and icon_2 ~= "" and Assets.image(icon_2) ~= "" then
            return icon_2
        end

        return "ui_coin"
    end

    if not (if not v2.ref then nil else Catalog.get(v2.ref)) then
        return "ui_cosmetics"
    end

    local icon = if v1.icon ~= "block_bed_red" then v1.icon else "icon3d_bed_red"
    local v4 = slotFallbackIcon(v1.slot)

    if type(icon) == "string" and icon ~= "" and Assets.image(icon) ~= "" then
        return icon
    end

    return v4
end

local function rewardTitle(a1) -- Line: 314; upvalues: Progress (val)
    local v1 = Progress.rewardParts(a1)[1]

    if not v1 then
        return "Reward"
    end

    if v1.kind == "crate" and v1.ref then
        local ref = v1.ref
        local amount = v1.amount
        local v2 = Progress.crate(ref)
        local name = if not v2 then "Crate" else v2.name

        if amount > 1 then
            return (("%* %*s"):format(amount, name))
        end

        return name
    end

    return v1.text
end

local function badgeUnit(a1, a2) -- Line: 326; types: a1: string, a2: number
    local v1 = a2 == 1

    if a1 == "GamesPlayed" then
        if v1 then
            return "match"
        end

        return "matches"
    end

    if a1 == "Wins" then
        if v1 then
            return "win"
        end

        return "wins"
    end

    if a1 == "BedsDestroyed" then
        if v1 then
            return "bed"
        end

        return "beds"
    end

    if a1 == "Kills" then
        if v1 then
            return "kill"
        end

        return "kills"
    end

    if a1 == "FinalKills" then
        if v1 then
            return "final kill"
        end

        return "final kills"
    end

    if a1 == "BestWinStreak" then
        if v1 then
            return "streak win"
        end

        return "streak wins"
    end

    if a1 == "FriendGames" then
        if v1 then
            return "friend match"
        end

        return "friend matches"
    end

    if a1 == "FriendWins" then
        if v1 then
            return "friend win"
        end

        return "friend wins"
    end

    if a1 ~= "Invites" then
        return "to go"
    end

    if v1 then
        return "invite"
    end

    return "invites"
end

local function rankedMilestoneName(a1) -- Line: 350; upvalues: Ranked (val); types: a1: string
    for i, j in Ranked.MILESTONES do
        if j.id == a1 then
            return j.name
        end
    end

    return "Ranked milestone"
end

local function resolvePinnedGoal(a1, a2)
    -- Line: 359
    -- upvalues: GoalTracker (val), Catalog (val), Progress (val), slotFallbackIcon (val), Assets (val), Mastery (val)
    -- upvalues: rewardArt (val), badgeUnit (val)
    local v1, v2, v3, v4, v5, v6, v7
    local pinnedGoal = a1.pinnedGoal

    if not pinnedGoal then
        return nil
    end

    local v8 = GoalTracker.resolve(pinnedGoal, a1, a2)

    if not v8 then
        return nil
    end

    if v8.kind ~= "kit" and v8.kind ~= "cosmetic" then
        local text

        if v8.kind == "mastery" then
            local v9, v10
            v2 = Mastery.get(v8.id)
            v3 = if not a2 then nil else if not a2.tracks then nil else a2.tracks[v8.id]
            local xp = if not v3 then 0 else v3.xp
            v5 = v3 and v3.claimedTier or 0
            v6, v7 = Mastery.tierOf(xp)
            v3 = v5 < v6
            local percent = v8.percent

            if v3 then
                v10 = Mastery.TIERS[v5 + 1]
                v1 = ("Ready · Claim %*"):format(if not v10 then "Tier" else v10.name)
                v9 = if not v7 then
                    ("Master · Tier %*/%*"):format(v6, Mastery.MAX_TIER)
                else
                    ("%* / %* XP"):format(Progress.comma(xp), (Progress.comma(v7.xp)))

                if not v7 then
                    percent = 1
                end
            elseif v7 then
                v1 = ("%* Mastery XP"):format((Progress.comma((math.max(0, v7.xp - xp)))))
                v9 = ("%* / %* XP"):format(Progress.comma(xp), (Progress.comma(v7.xp)))
            else
                v1 = "Master complete"
                v9 = ("Tier %* / %*"):format(Mastery.MAX_TIER, Mastery.MAX_TIER)
                percent = 1
            end

            v10 = {source = "pinned", kicker = "Pinned goal"}
            v10.key = ("pin:mastery:%*"):format(v8.id)
            v10.title = v8.title
            v10.subtitle = v1
            v10.statusLeft = v9
            v10.share = percent
            v10.ready = v3
            local icon = if not v2 then v8.icon else v2.icon
            v10.icon = if type(icon) ~= "string" then
                "icon_sword_diamond"
            else
                if icon == "" then
                    "icon_sword_diamond"
                else
                    if Assets.image(icon) == "" then "icon_sword_diamond" else icon
            v10.focus = {page = "mastery", section = "track", id = v8.id}

            return v10
        end

        if v8.kind ~= "pass" then
            if v8.kind == "badge" then
                v2 = Progress.badge(v8.id)
                v3 = a1.badges[v8.id] or 0
                v4 = if not v2 then 0 else Progress.badgeTierReached(v2, v3)
                local badgeTierClaimed = a1.badgeTierClaimed or {}
                v3 = badgeTierClaimed[v8.id] or 0
                v5 = v3 < v4
                v4 = math.max(0, v8.target - v8.current)
                v6 = if v5 then
                    ("Ready · Claim Tier %*"):format(v3 + 1)
                else
                    if v8.done then
                        "Max tier complete"
                    else
                        if not v2 then
                            ("%* to go"):format((Progress.comma(v4)))
                        else
                            ("%* more %*"):format(Progress.comma(v4), (badgeUnit(v2.stat, v4)))
                v7 = {
                    source = "pinned",
                    kicker = "Pinned goal",
                    key = ("pin:badge:%*"):format(v8.id),
                    title = v8.title,
                    subtitle = v6,
                }
                v7.statusLeft = ("%* / %*"):format(Progress.comma(v8.current), (Progress.comma(v8.target)))
                v7.share = v8.percent
                v7.ready = v5
                local icon_2 = if not v2 then v8.icon else v2.icon
                v7.icon = if type(icon_2) ~= "string" then
                    "ui_badges"
                else
                    if icon_2 == "" then
                        "ui_badges"
                    else
                        if Assets.image(icon_2) == "" then "ui_badges" else icon_2
                v7.focus = {page = "badges", section = "badge", id = v8.id}

                return v7
            end

            return nil
        end

        v2 = math.clamp(tonumber(v8.id) or #Progress.PASS, 1, #Progress.PASS)
        v3 = Progress.PASS[v2]
        local premium = if not a1.premium then v3.free else v3.premium
        v3 = Progress.passState(a1.passXP, a1.passClaimed, a1.premium, v2, "free")
        v5 = Progress.passState(a1.passXP, a1.passClaimed, a1.premium, v2, "premium")
        v6 = true

        if v3 ~= "claim" then
            v6 = v5 == "claim"
        end

        v7 = false

        if v3 == "claimed" then
            v7 = not a1.premium or v5 == "claimed"
        end

        v5 = math.max(0, v8.target - v8.current)
        v3 = if v6 then
            ("Ready · Pass Tier %*"):format(v2)
        else
            if not v7 then
                ("%* Pass XP"):format((Progress.comma(v5)))
            else
                ("Tier %* claimed"):format(v2)
        v1 = {source = "pinned", kicker = "Pinned goal", key = ("pin:pass:%*"):format(v2)}
        v5 = Progress.rewardParts(premium)[1]

        if not v5 then
            text = "Reward"
        elseif v5.kind ~= "crate" or not v5.ref then
            text = v5.text
        else
            local ref = v5.ref
            local amount = v5.amount
            v7 = Progress.crate(ref)
            local name_2 = if not v7 then "Crate" else v7.name
            text = if not (amount > 1) then name_2 else ("%* %*s"):format(amount, name_2)
        end

        v1.title = text
        v1.subtitle = v3
        v1.statusLeft = ("Tier %* · %*/%* XP"):format(v2, Progress.comma(v8.current), (Progress.comma(v8.target)))
        v1.share = v8.percent
        v1.ready = v6
        v1.icon = rewardArt(premium)
        v1.focus = {page = "pass", section = "rewards", id = tostring(v2)}

        return v1
    end

    local v11 = Catalog.get(v8.id)
    v3 = not (a1.owned[v8.id] == true) and v8.target <= a1.coins
    v4 = math.max(0, v8.target - a1.coins)
    v5 = if v2 then
        "Owned"
    else
        if not v3 then ("%* coins left"):format((Progress.comma(v4))) else "Ready to buy"
    v4 = if not v2 then
        ("%* / %* coins"):format(Progress.comma(v8.current), (Progress.comma(v8.target)))
    else
        "Ready to equip"

    if v8.kind ~= "kit" then
        v6 = {page = "cosmetics", section = if not v11 then nil else v11.slot, id = v8.id}
        v6.cosmeticsSlot = if not v11 then nil else v11.slot
    else
        v6 = {page = "kits", section = "kit", id = v8.id, kitsPick = v8.id}
    end

    v7 = {source = "pinned", kicker = "Pinned goal"}
    v7.key = ("pin:%*:%*"):format(v8.kind, v8.id)
    v7.title = v8.title
    v7.subtitle = v5
    v7.statusLeft = v4
    v7.share = if v2 then 1 else if not v3 then v8.percent else 1
    v7.ready = v2 or v3

    if v11 then
        local icon_3 = if v11.icon ~= "block_bed_red" then v11.icon else "icon3d_bed_red"
        local v12 = slotFallbackIcon(v11.slot)
        v1 = if type(icon_3) ~= "string" then
            v12
        else
            if icon_3 == "" then v12 else if Assets.image(icon_3) == "" then v12 else icon_3
    else
        v1 = "ui_cosmetics"
    end

    v7.icon = v1
    v7.focus = v6

    return v7
end

local function resolveFirstClaim(a1, a2)
    -- Line: 497
    -- upvalues: Progress (val), rewardArt (val), Mastery (val), Assets (val), QuestFlow (val), Clans (val)
    -- upvalues: collectionStats (val), Ranked (val)
    -- types: a1: table, a2: table
    local v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11
    local locker = a1.locker
    local mastery = a1.mastery
    local clan = a1.clan
    local ranked = a1.ranked

    if locker and locker.daily and locker.daily.claimed == false then
        local text_2
        v9 = not (locker.daily.month ~= (Progress.monthKey()))
            and locker.daily.monthDays
            or 0
        v8 = #Progress.MONTHLY_DAILY

        if v9 < v8 then
            local text
            v10 = v9 + 1
            v11 = Progress.monthlyReward(v10)
            v1 = {
                source = "claim",
                kicker = "Next reward",
                ready = true,
                key = ("claim:daily:%*"):format(v10),
            }
            v4 = Progress.rewardParts(v11)[1]

            if not v4 then
                text = "Reward"
            elseif v4.kind ~= "crate" or not v4.ref then
                text = v4.text
            else
                local ref = v4.ref
                local amount = v4.amount
                v3 = Progress.crate(ref)
                local name = if not v3 then "Crate" else v3.name
                text = if not (amount > 1) then name else ("%* %*s"):format(amount, name)
            end

            v1.title = text
            v1.subtitle = ("Ready · Day %*"):format(v10)
            v1.statusLeft = ("%* / %* days"):format(v9, v8)
            v1.share = math.clamp(v9 / math.max(1, v8), 0, 1)
            v1.icon = rewardArt(v11)
            v1.focus = {page = "daily", section = "today"}

            return v1
        end

        v10 = Progress.dailyIndex(locker.daily.day or 1)
        v11 = Progress.dailyReward(v10)
        v1 = {
            source = "claim",
            kicker = "Next reward",
            ready = true,
            key = ("claim:daily:streak:%*"):format(v10),
        }
        v4 = Progress.rewardParts(v11)[1]

        if not v4 then
            text_2 = "Reward"
        elseif v4.kind ~= "crate" or not v4.ref then
            text_2 = v4.text
        else
            local ref_2 = v4.ref
            local amount_2 = v4.amount
            v3 = Progress.crate(ref_2)
            local name_2 = if not v3 then "Crate" else v3.name
            text_2 = if not (amount_2 > 1) then name_2 else ("%* %*s"):format(amount_2, name_2)
        end

        v1.title = text_2
        v1.subtitle = ("Ready · Streak Day %*"):format(v10)
        v1.statusLeft = ("Day %* of %*"):format(v10, #Progress.DAILY)
        v1.share = math.clamp(v10 / math.max(1, #Progress.DAILY), 0, 1)
        v1.icon = rewardArt(v11)
        v1.focus = {page = "daily", section = "today"}

        return v1
    end

    if mastery then
        local crate

        if mastery.tracks then
            local icon

            for i, j in Mastery.TRACKS do
                v2 = mastery.tracks[j.id]

                if v2 then
                    v3 = Mastery.tierOf(v2.xp)
                    v4 = v2.claimedTier or 0

                    if v4 < v3 then
                        v5 = v4 + 1
                        v6 = Mastery.TIERS[v5]

                        if v6 then
                            v7 = {
                                source = "claim",
                                kicker = "Next reward",
                                share = 1,
                                ready = true,
                                key = ("claim:mastery:%*:%*"):format(j.id, v5),
                            }
                            v7.title = ("%* · %*"):format(j.name, v6.name)
                            v7.subtitle = ("Ready · Tier %* reward"):format(v5)
                            v7.statusLeft = ("+%* coins + crate"):format((Progress.comma(v6.coins)))
                            icon = j.icon
                            v7.icon = if type(icon) ~= "string" then
                                "icon_sword_diamond"
                            else
                                if icon == "" then
                                    "icon_sword_diamond"
                                else
                                    if Assets.image(icon) == "" then "icon_sword_diamond" else icon
                            v7.focus = {page = "mastery", section = "track", id = j.id}

                            return v7
                        end
                    end
                end
            end
        end

        v8 = Mastery.masteredCount(mastery.tracks)

        for k, n in Mastery.META do
            if n.required <= v8 then
                if mastery.metaClaimed and mastery.metaClaimed[n.id] then
                    continue
                end

                v3 = {
                    source = "claim",
                    kicker = "Next reward",
                    subtitle = "Ready · Meta mastery",
                    share = 1,
                    ready = true,
                    key = ("claim:mastery:meta:%*"):format(n.id),
                    title = n.name,
                }
                v3.statusLeft = ("%* / %* mastered"):format(v8, n.required)
                crate = n.crate

                if type(crate) ~= "string" or crate == "" then
                    v4 = "icon3d_chest"
                else
                    v6 = "ui_crate_" .. crate
                    v4 = if Assets.image(v6) == "" then "icon3d_chest" else v6
                end

                v3.icon = v4
                v3.focus = {page = "mastery", section = "meta", id = n.id}

                return v3
            end
        end
    end

    if locker then
        local crate_2, icon_2, v12, v13, v14
        local v15 = Progress.passReady(locker.passXP, locker.passClaimed, locker.premium)

        if #v15 > 0 then
            local text_3
            v8 = v15[1]
            v9 = Progress.PASS[v8.tier]
            local premium = if v8.track ~= "premium" then v9.free else v9.premium
            v11 = {
                source = "claim",
                kicker = "Next reward",
                share = 1,
                ready = true,
                key = ("claim:pass:%*:%*"):format(v8.track, v8.tier),
            }
            v2 = Progress.rewardParts(premium)[1]

            if not v2 then
                text_3 = "Reward"
            elseif v2.kind ~= "crate" or not v2.ref then
                text_3 = v2.text
            else
                local ref_3 = v2.ref
                local amount_3 = v2.amount
                v9 = Progress.crate(ref_3)
                local name_5 = if not v9 then "Crate" else v9.name
                text_3 = if not (amount_3 > 1) then name_5 else ("%* %*s"):format(amount_3, name_5)
            end

            v11.title = text_3
            v11.subtitle = ("Ready · Pass Tier %*"):format(v8.tier)
            v11.statusLeft = if v8.track ~= "premium" then "Free track" else "Premium track"
            v11.icon = rewardArt(premium)
            v11.focus = {page = "pass", section = "rewards", id = tostring(v8.tier)}

            return v11
        end

        v15 = Progress.passOverflowEarned(locker.passXP)
        v8 = locker.passOverflowClaimed or 0

        if v8 < v15 then
            local text_4
            v9 = v8 + 1
            v10 = Progress.passOverflowReward(v9)
            v11 = v15 - v8
            v1 = {
                source = "claim",
                kicker = "Next reward",
                share = 1,
                ready = true,
                key = ("claim:pass:overflow:%*"):format(v9),
            }
            v4 = Progress.rewardParts(v10)[1]

            if not v4 then
                text_4 = "Reward"
            elseif v4.kind ~= "crate" or not v4.ref then
                text_4 = v4.text
            else
                local ref_4 = v4.ref
                local amount_4 = v4.amount
                v3 = Progress.crate(ref_4)
                local name_6 = if not v3 then "Crate" else v3.name
                text_4 = if not (amount_4 > 1) then name_6 else ("%* %*s"):format(amount_4, name_6)
            end

            v1.title = text_4
            v1.subtitle = ("Ready · Bonus #%*"):format(v9)
            v1.statusLeft = ("%* %* ready"):format(v11, if v11 ~= 1 then "bonuses" else "bonus")
            v1.icon = rewardArt(v10)
            v1.focus = {page = "pass", section = "overflow", id = tostring(v9)}

            return v1
        end

        if locker.passWeekly then
            for m, i5 in locker.passWeekly do
                v8 = Progress.quest(i5.id)

                if v8 and not i5.claimed and v8.goal <= i5.progress then
                    return {
                        source = "claim",
                        kicker = "Next reward",
                        share = 1,
                        ready = true,
                        icon = "ui_pass",
                        key = ("claim:pass:quest:%*"):format(i5.id),
                        title = ("+%* Pass XP"):format((Progress.comma(v8.xp))),
                        subtitle = ("Ready · %*"):format(v8.name),
                        statusLeft = ("Week %* pass quest"):format(v8.week or i5.week or 1),
                        focus = {page = "quests", section = "pass", id = i5.id},
                    }
                end
            end
        end

        for i6, i7 in locker.quests do
            v15 = Progress.quest(i7.id)

            if v15 and not i7.claimed and v15.goal <= i7.progress then
                v3 = true

                if i7.squad ~= true then
                    v3 = Progress.isSquad(i7.id)
                end

                return {
                    source = "claim",
                    kicker = "Next reward",
                    share = 1,
                    ready = true,
                    key = ("claim:quest:daily:%*"):format(i7.id),
                    title = ("+%* Pass XP"):format((Progress.comma(v15.xp))),
                    subtitle = ("Ready · %*"):format(v15.name),
                    statusLeft = ("%* / %* done"):format(v15.goal, v15.goal),
                    icon = if not v3 then "ui_quests" else "ui_party",
                    focus = {page = "quests", section = "daily", id = i7.id},
                }
            end
        end

        if locker.weeklyQuests then
            local name_8

            for i8, i9 in locker.weeklyQuests do
                v3 = Progress.quest(i9.id)

                if v3 and not i9.claimed and v3.goal <= i9.progress then
                    v4, v5 = QuestFlow.weeklyCrate(v3)
                    v6 = {
                        source = "claim",
                        kicker = "Next reward",
                        statusLeft = "Weekly contract",
                        share = 1,
                        ready = true,
                        key = ("claim:quest:weekly:%*"):format(i9.id),
                    }

                    if not v4 then
                        v7 = ("+%* Coins"):format((Progress.comma(v3.coins)))
                    else
                        v12 = v5 or 1
                        v13 = Progress.crate(v4)
                        name_8 = if not v13 then "Crate" else v13.name
                        v7 = if not (v12 > 1) then name_8 else ("%* %*s"):format(v12, name_8)
                    end

                    v6.title = v7
                    v6.subtitle = ("Ready · %*"):format(v3.name)

                    if not v4 then
                        v7 = "ui_quests"
                    elseif type(v4) ~= "string" or v4 == "" then
                        v7 = "icon3d_chest"
                    else
                        v12 = "ui_crate_" .. v4
                        v7 = if Assets.image(v12) == "" then "icon3d_chest" else v12
                    end

                    v6.icon = v7
                    v6.focus = {page = "quests", section = "weekly", id = i9.id}

                    return v6
                end
            end
        end

        local badgeTierClaimed = locker.badgeTierClaimed or {}

        for i10, i11 in Progress.BADGES do
            v4 = locker.badges[i11.id] or 0
            v5 = Progress.badgeTierReached(i11, v4)
            v6 = badgeTierClaimed[i11.id] or 0

            if v6 < v5 then
                v7 = i11.tiers[v6 + 1]

                if v7 then
                    v12 = {
                        source = "claim",
                        kicker = "Next reward",
                        share = 1,
                        ready = true,
                        key = ("claim:badge:%*:%*"):format(i11.id, v7.tier),
                    }
                    v12.title = ("%* Tier %*"):format(i11.name, v7.tier)
                    v12.subtitle = ("Ready · +%* Coins"):format((Progress.comma(v7.coins)))
                    v12.statusLeft = ("%* / %*"):format(Progress.comma(v4), (Progress.comma(v7.goal)))

                    if not v7.crate then
                        icon_2 = i11.icon
                        v13 = if type(icon_2) ~= "string" then
                            "ui_badges"
                        else
                            if icon_2 == "" then
                                "ui_badges"
                            else
                                if Assets.image(icon_2) == "" then "ui_badges" else icon_2
                    else
                        crate_2 = v7.crate

                        if type(crate_2) ~= "string" or crate_2 == "" then
                            v13 = "icon3d_chest"
                        else
                            v14 = "ui_crate_" .. crate_2
                            v13 = if Assets.image(v14) == "" then "icon3d_chest" else v14
                        end
                    end

                    v12.icon = v13
                    v12.focus = {page = "badges", section = "badge", id = i11.id}

                    return v12
                end
            end
        end
    end

    if clan and clan.clan then
        v8 = Clans.chestTierReached(clan.clan.weekXp or 0)
        v9 = clan.clan.chestClaimedTier or 0

        if v9 < v8 then
            v10 = Clans.CHEST_TIERS[v9 + 1]

            if v10 then
                v11 = {
                    source = "claim",
                    kicker = "Next reward",
                    subtitle = "Ready · Clan chest",
                    share = 1,
                    ready = true,
                    key = ("claim:clan:chest:%*"):format(v10.tier),
                    title = v10.name,
                }
                v11.statusLeft = ("+%* coins + crate"):format((Progress.comma(v10.coins)))
                local crate_3 = v10.crate

                if type(crate_3) ~= "string" or crate_3 == "" then
                    v1 = "icon3d_chest"
                else
                    v3 = "ui_crate_" .. crate_3
                    v1 = if Assets.image(v3) == "" then "icon3d_chest" else v3
                end

                v11.icon = v1
                v11.focus = {page = "clans", section = "chest", id = tostring(v10.tier)}

                return v11
            end
        end
    end

    if locker then
        local crate_4, v16
        v8, v9, v10, v11 = collectionStats(locker)
        v2 = nil
        v3 = nil

        for i12, i13 in Progress.COLLECTION_MILESTONES, v2, v3 do
            if i13.percent <= v10 and not v11[i13.id] then
                v6 = {
                    source = "claim",
                    kicker = "Next reward",
                    share = 1,
                    ready = true,
                    key = ("claim:collection:%*"):format(i13.id),
                    title = i13.name,
                }
                v6.subtitle = ("Ready · %*%% collection"):format(i13.percent)
                v6.statusLeft = ("%* / %* items"):format(v8, v9)
                crate_4 = i13.crate

                if type(crate_4) ~= "string" or crate_4 == "" then
                    v7 = "icon3d_chest"
                else
                    v16 = "ui_crate_" .. crate_4
                    v7 = if Assets.image(v16) == "" then "icon3d_chest" else v16
                end

                v6.icon = v7
                v6.focus = {page = "cosmetics", section = "book", id = i13.id}

                return v6
            end
        end

        if 0 < a2.crates then
            local bonus, id_8, wins
            v2 = nil
            v3 = nil

            for i14, i15 in Progress.CRATES, v2, v3 do
                v11 = false
                wins = locker.crates.wins

                if i15.wins <= wins then
                    v11 = not locker.crates.claimed[i15.id]
                end

                bonus = locker.crates.bonus or {}
                v10 = bonus[i15.id] or 0

                if not v11 and not (v10 > 0) then
                    continue
                end

                v6 = {
                    source = "claim",
                    kicker = "Next reward",
                    subtitle = "Ready to open",
                    share = 1,
                    ready = true,
                    key = ("claim:crate:%*"):format(i15.id),
                    title = i15.name,
                }
                v6.statusLeft = ("%* %* ready"):format(v17.crates, if v17.crates ~= 1 then "crates" else "crate")
                id_8 = i15.id

                if type(id_8) ~= "string" or id_8 == "" then
                    v7 = "icon3d_chest"
                else
                    v9 = "ui_crate_" .. id_8
                    v7 = if Assets.image(v9) == "" then "icon3d_chest" else v9
                end

                v6.icon = v7
                v6.focus = {page = "crates", section = "win", id = i15.id, cratesTab = i15.id}

                return v6
            end
        end
    end

    if ranked and type(ranked.milestones) == "table" then
        local goal_5, points_2, progress_5
        v9 = nil
        v10 = nil

        for i16, i17 in ranked.milestones, v9, v10 do
            goal_5 = if type(i17.goal) ~= "number" then 0 else i17.goal
            progress_5 = if type(i17.progress) ~= "number" then 0 else i17.progress

            if goal_5 > 0 and goal_5 <= progress_5 and i17.claimed ~= true then
                v3 = tostring(i17.id or "")
                points_2 = if type(i17.points) ~= "number" then 0 else i17.points
                v5 = {
                    source = "claim",
                    kicker = "Next reward",
                    share = 1,
                    ready = true,
                    icon = "ui_badges_trophy",
                    key = ("claim:ranked:%*"):format(v3),
                    title = ("+%* Ranked Pts"):format((Progress.comma(points_2))),
                }

                for i18, i19 in Ranked.MILESTONES do
                    if i19.id == v3 then
                        v5.subtitle = ("Ready · %*"):format(i19.name)
                        v5.statusLeft = ("%* / %* done"):format(goal_5, goal_5)
                        v5.focus = {page = "ranked", section = "rewards", rankedTab = "rewards", id = v3}

                        return v5
                    end
                end

                v5.subtitle = ("Ready · %*"):format("Ranked milestone")
                v5.statusLeft = ("%* / %* done"):format(goal_5, goal_5)
                v5.focus = {page = "ranked", section = "rewards", rankedTab = "rewards", id = v3}

                return v5
            end
        end
    end

    return nil
end

function u45.resolveGoal(a1, a2)
    -- Line: 817
    -- upvalues: u45 (val), resolvePinnedGoal (val), resolveFirstClaim (val), Progress (val), rewardArt (val)
    -- upvalues: Mastery (val), Assets (val), badgeUnit (val), collectionStats (val), Catalog (val)
    -- upvalues: slotFallbackIcon (val)
    -- types: a1: table, a2: string?
    local v1
    local locker = a1.locker
    local mastery = a1.mastery
    local v2 = u45.claimCounts(a1)

    if locker then
        v1 = resolvePinnedGoal(locker, mastery)

        if v1 then
            return v1
        end
    end

    v1 = resolveFirstClaim(a1, v2)

    if v1 then
        return v1
    end

    if not locker and not mastery and not a1.clan and not a1.ranked then
        return {
            key = "fallback:loading",
            source = "fallback",
            kicker = "Next reward",
            title = "Your rewards",
            subtitle = "Loading...",
            statusLeft = "Season Pass",
            share = 0,
            ready = false,
            icon = "ui_pass",
            focus = {page = "pass"},
        }
    end

    v1 = {}

    if locker then
        local coins_3, crate, goal, icon_3, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17
        local v18, v19, v20 = Progress.passTier(locker.passXP)

        if not (v18 < #Progress.PASS) then
            v17, v4, v5 = Progress.passOverflowEarned(locker.passXP)

            if v4 > 0 then
                local text_2
                v6 = v17 + 1
                v7 = Progress.passOverflowReward(v6)
                v8 = math.clamp(v4 / math.max(1, v5), 0, 1)
                v9 = math.max(1, v5 - v4)
                v10 = ("pass_ov:%*"):format(v6)
                v13 = {classRank = 2, frac = v8, stableId = v10}
                v14 = {
                    source = "suggestion",
                    kicker = "Next reward",
                    ready = false,
                    key = ("auto:%*"):format(v10),
                }
                v16 = Progress.rewardParts(v7)[1]

                if not v16 then
                    text_2 = "Reward"
                elseif v16.kind ~= "crate" or not v16.ref then
                    text_2 = v16.text
                else
                    local ref_2 = v16.ref
                    local amount_2 = v16.amount
                    v15 = Progress.crate(ref_2)
                    local name_2 = if not v15 then "Crate" else v15.name
                    text_2 = if not (amount_2 > 1) then name_2 else ("%* %*s"):format(amount_2, name_2)
                end

                v14.title = text_2
                v14.subtitle = ("%* Pass XP"):format((Progress.comma(v9)))
                v14.statusLeft = ("Bonus #%* · %*/%* XP"):format(v6, Progress.comma(v4), (Progress.comma(v5)))
                v14.share = v8
                v14.icon = rewardArt(v7)
                v14.focus = {page = "pass", section = "overflow", id = tostring(v6)}
                v14.segmentKey = v10
                v13.card = v14

                table.insert(v1, v13)
            end
        else
            v2 = v18 + 1
            v17 = Progress.PASS[v2]
            local premium = if not locker.premium then v17.free else v17.premium

            if 0 < locker.passXP then
                local text
                v17 = math.clamp(v19 / math.max(1, v20), 0, 1)
                v5 = math.max(1, v20 - v19)
                v6 = ("pass:%*"):format(v2)
                v9 = {classRank = 2, frac = v17, stableId = v6}
                v10 = {
                    source = "suggestion",
                    kicker = "Next reward",
                    ready = false,
                    key = ("auto:%*"):format(v6),
                }
                v13 = Progress.rewardParts(premium)[1]

                if not v13 then
                    text = "Reward"
                elseif v13.kind ~= "crate" or not v13.ref then
                    text = v13.text
                else
                    local ref = v13.ref
                    local amount = v13.amount
                    v12 = Progress.crate(ref)
                    local name = if not v12 then "Crate" else v12.name
                    text = if not (amount > 1) then name else ("%* %*s"):format(amount, name)
                end

                v10.title = text
                v10.subtitle = ("%* Pass XP"):format((Progress.comma(v5)))
                v10.statusLeft = ("Tier %* · %*/%* XP"):format(v2, Progress.comma(v19), (Progress.comma(v20)))
                v10.share = v17
                v10.icon = rewardArt(premium)
                v10.focus = {page = "pass", section = "rewards", id = tostring(v2)}
                v10.segmentKey = v6
                v9.card = v10

                table.insert(v1, v9)
            end
        end

        if not mastery or not mastery.tracks then
            v3 = a2
        else
            local icon, v21, v22, v23, xp
            local equipped = locker.equipped and locker.equipped.kit
            v4 = nil
            v5 = nil
            v3 = a2

            for i, j in Mastery.TRACKS, v4, v5 do
                v8 = mastery.tracks[j.id]
                xp = if not v8 then 0 else v8.xp

                if xp > 0 then
                    _, v11, v12, v13 = Mastery.tierOf(xp)

                    if v11 then
                        v10 = j.id == equipped
                        v8 = math.clamp(v12 / math.max(1, v13), 0, 1)
                        v14 = math.max(1, v11.xp - xp)
                        v21 = ("mastery:%*:%*"):format(j.id, v11.tier)
                        v22 = {frac = v8}
                        v22.classRank = if not v10 then 3 else 1
                        v22.stableId = v21
                        v23 = {
                            source = "suggestion",
                            kicker = "Next reward",
                            ready = false,
                            key = ("auto:%*"):format(v21),
                        }
                        v23.title = ("%* · %*"):format(j.name, v11.name)
                        v23.subtitle = ("%* Mastery XP"):format((Progress.comma(v14)))
                        v23.statusLeft = ("%* / %* XP"):format(Progress.comma(xp), (Progress.comma(v11.xp)))
                        v23.share = v8
                        icon = j.icon
                        v23.icon = if type(icon) ~= "string" then
                            "icon_sword_diamond"
                        else
                            if icon == "" then
                                "icon_sword_diamond"
                            else
                                if Assets.image(icon) == "" then "icon_sword_diamond" else icon
                        v23.focus = {page = "mastery", section = "track", id = j.id}
                        v23.segmentKey = v21
                        v22.card = v23

                        table.insert(v1, v22)
                    end
                end
            end
        end

        v4 = nil
        v5 = nil

        for k, n in Progress.BADGES, v4, v5 do
            v8 = locker.badges[n.id] or 0

            if v8 > 0 then
                v9 = Progress.badgeTierReached(n, v8)

                if v9 < #n.tiers then
                    goal = if not (v9 > 0) then 0 else n.tiers[v9].goal
                    v11 = n.tiers[v9 + 1]
                    v12 = math.max(1, v11.goal - goal)
                    v13 = math.clamp((v8 - goal) / v12, 0, 1)
                    v12 = math.max(1, v11.goal - v8)
                    v10 = ("badge:%*:%*"):format(n.id, v11.tier)
                    v15 = {classRank = 4, frac = v13, stableId = v10}
                    v16 = {
                        source = "suggestion",
                        kicker = "Next reward",
                        ready = false,
                        key = ("auto:%*"):format(v10),
                    }
                    v16.title = ("%* Tier %*"):format(n.name, v11.tier)
                    v16.subtitle = ("%* more %*"):format(Progress.comma(v12), (badgeUnit(n.stat, v12)))
                    v16.statusLeft = ("%* / %*"):format(Progress.comma(v8), (Progress.comma(v11.goal)))
                    v16.share = v13
                    icon_3 = n.icon
                    v16.icon = if type(icon_3) ~= "string" then
                        "ui_badges"
                    else
                        if icon_3 == "" then
                            "ui_badges"
                        else
                            if Assets.image(icon_3) == "" then "ui_badges" else icon_3
                    v16.focus = {page = "badges", section = "badge", id = n.id}
                    v16.segmentKey = v10
                    v15.card = v16

                    table.insert(v1, v15)
                end
            end
        end

        if v3 then
            for m, i5 in v1 do
                if i5.card.segmentKey == v3 then
                    return i5.card
                end
            end
        end

        if #v1 > 0 then
            table.sort(
                v1,
                function(a1, a2) -- Line: 992; types: a1: table, a2: table
                    if 1e-06 < (math.abs(a1.frac - a2.frac)) then
                        return a2.frac < a1.frac
                    end

                    if a1.classRank ~= a2.classRank then
                        return a1.classRank < a2.classRank
                    end

                    return a1.stableId < a2.stableId
                end
            )
            return v1[1].card
        end

        if v18 < #Progress.PASS then
            local text_3
            v17 = v18 + 1
            local free = Progress.PASS[v17].free
            v5 = ("pass:%*"):format(v17)
            v6 = {
                source = "suggestion",
                kicker = "Next reward",
                share = 0,
                ready = false,
                key = ("auto:%*"):format(v5),
            }
            v9 = Progress.rewardParts(free)[1]

            if not v9 then
                text_3 = "Reward"
            elseif v9.kind ~= "crate" or not v9.ref then
                text_3 = v9.text
            else
                local ref_3 = v9.ref
                local amount_3 = v9.amount
                v8 = Progress.crate(ref_3)
                local name_5 = if not v8 then "Crate" else v8.name
                text_3 = if not (amount_3 > 1) then name_5 else ("%* %*s"):format(amount_3, name_5)
            end

            v6.title = text_3
            v6.subtitle = ("%* Pass XP"):format((Progress.comma(v20)))
            v6.statusLeft = ("Tier %* · 0/%* XP"):format(v17, (Progress.comma(v20)))
            v6.icon = rewardArt(free)
            v6.focus = {page = "pass", section = "rewards", id = tostring(v17)}
            v6.segmentKey = v5

            return v6
        end

        v17, v4, v5, v6 = collectionStats(locker)
        v8 = nil

        for i6, i7 in Progress.COLLECTION_MILESTONES, v8 do
            if not v6[i7.id] and v5 < i7.percent then
                v20 = math.max(1, (math.ceil(i7.percent * v4 / 100)) - v17)
                v12 = {
                    source = "suggestion",
                    kicker = "Next reward",
                    ready = false,
                    key = ("terminal:collection:%*"):format(i7.id),
                    title = i7.name,
                }
                v12.subtitle = ("%* more %*"):format(v20, if v20 ~= 1 then "items" else "item")
                v12.statusLeft = ("%* / %* (%*%%)"):format(v17, v4, v5)
                v12.share = math.clamp(v5 / math.max(1, i7.percent), 0, 1)
                crate = i7.crate

                if type(crate) ~= "string" or crate == "" then
                    v13 = "icon3d_chest"
                else
                    v18 = "ui_crate_" .. crate
                    v13 = if Assets.image(v18) == "" then "icon3d_chest" else v18
                end

                v12.icon = v13
                v12.focus = {page = "cosmetics", section = "book", id = i7.id}

                return v12
            end
        end

        v6 = nil
        v5 = (1 / 0)

        for i8, i9 in Catalog.inSlot("kit") do
            if not locker.owned[i9.id] then
                coins_3 = Catalog.coinPrice(i9, locker.saleDay) or i9.coins or 0

                if coins_3 > 0 and coins_3 < v5 then
                    v6 = i9
                    v5 = coins_3
                end
            end
        end

        if v6 and v5 < (1 / 0) then
            v17 = math.max(0, v5 - locker.coins)
            v7 = {
                source = "suggestion",
                kicker = "Next reward",
                key = ("terminal:kit:%*"):format(v6.id),
            }
            v7.title = ("%* Kit"):format(v6.name)
            v7.subtitle = if v17 ~= 0 then ("%* coins"):format((Progress.comma(v17))) else "Ready to buy"
            v7.statusLeft = ("%* / %* coins"):format(Progress.comma((math.min(v5, locker.coins))), (Progress.comma(v5)))
            v7.share = math.clamp(locker.coins / math.max(1, v5), 0, 1)
            v7.ready = v17 == 0

            if v6 then
                local icon_2 = if v6.icon ~= "block_bed_red" then v6.icon else "icon3d_bed_red"
                v11 = slotFallbackIcon(v6.slot)
                v8 = if type(icon_2) ~= "string" then
                    v11
                else
                    if icon_2 == "" then
                        v11
                    else
                        if Assets.image(icon_2) == "" then v11 else icon_2
            else
                v8 = "ui_cosmetics"
            end

            v7.icon = v8
            v7.focus = {page = "kits", section = "kit", id = v6.id, kitsPick = v6.id}

            return v7
        end
    end

    return {
        key = "fallback:browse",
        source = "fallback",
        kicker = "Next reward",
        title = "All caught up",
        subtitle = "Browse rewards",
        statusLeft = "All caught up",
        share = 1,
        ready = false,
        icon = "ui_pass",
        focus = {page = "pass"},
    }
end

function u45.goalDisplay(a1) -- Line: 1091; types: a1: table
    local subtitle = a1.subtitle
    local v1 = false

    if not a1.ready then
        subtitle = string.gsub(string.gsub(subtitle, " Mastery XP$", " XP"), " Pass XP$", " XP")

        if string.match(subtitle, " XP$") or string.match(subtitle, " coins$") then
            subtitle = subtitle .. " left"
        end
    else
        local v2 = string.match(subtitle, "^Ready · (.+)$")

        if v2 then
            v1 = true
            subtitle = ("Claim · %*"):format((string.gsub(v2, "^Claim ", "")))
        end
    end

    return {
        kicker = string.upper(a1.kicker),
        title = string.upper((string.gsub(a1.title, " %-> ", " > "))),
        status = string.upper(subtitle),
        button = if not v1 then "Go" else "Claim",
        claim = v1,
    }
end

function u45.welcomeText(a1, a2) -- Line: 1118; upvalues: Config (val); types: a1: number, a2: boolean?
    local v1 = math.max(0, (math.floor(a1)))
    local v2 = math.floor(Config.welcomeBack.xpMultiplier or 3)

    if a2 then
        return (("%*× Pass XP · %* left"):format(v2, v1))
    end

    return (("%*× Pass XP · %* %* left"):format(v2, v1, if v1 ~= 1 then "matches" else "match"))
end

function u45.welcomeFlag() -- Line: 1128; upvalues: Config (val)
    return (("%*× XP"):format((math.floor(Config.welcomeBack.xpMultiplier or 3))))
end

u45.TOUCH = 74

return u45