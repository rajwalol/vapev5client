-- Script path: game:GetService("ReplicatedStorage").Shared.Remotes
-- Decompile time: 9.28 ms

local u260
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local v1 = {
    "GetLobbyInfo",
    "GiftSelect",
    "RedeemCode",
    "GetFreeRewards",
    "GetRankedState",
    "TopPlayers",
    "PlayChoice",
}

table.insert(v1, "GiftSend")
table.insert(v1, "Market")
table.insert(v1, "AdminAction")
table.insert(v1, "FeedbackSubmit")

if not RunService:IsServer() then
    u260 = ReplicatedStorage:WaitForChild("Remotes")
else
    local RemoteFunction, v2
    local Remotes = ReplicatedStorage:FindFirstChild("Remotes")

    if not Remotes or not Remotes:IsA("Folder") then
        u260 = Instance.new("Folder")
        u260.Name = "Remotes"
        u260.Parent = ReplicatedStorage
    else
        u260 = Remotes
    end

    for i, j in {
        "SelectSlot",
        "ResetSelf",
        "InventoryClick",
        "DropItem",
        "PlaceBlock",
        "BreakStart",
        "BreakBlock",
        "Swing",
        "Attack",
        "BowRelease",
        "UseStart",
        "UseEnd",
        "UseItem",
        "Buy",
        "BuyUpgrade",
        "BuyTrap",
        "ShopVia",
        "TouchHud",
        "SetMovement",
        "SetLook",
        "DragonSteer",
        "MatchReady",
        "Queue",
        "PartyInvite",
        "PartyAnswer",
        "PartyLeave",
        "JoinFriend",
        "PartyUp",
        "MapVote",
        "LeaveStaging",
        "Callout",
        "ReturnToLobby",
        "PlayAgain",
        "PlayNext",
        "SkipTutorial",
        "GuideDismiss",
        "LeaveMatch",
        "Practice",
        "Revive",
        "Equip",
        "SetSkinStyle",
        "BuyWithCoins",
        "SelectCosmeticRobux",
        "ClaimPass",
        "ClaimPassAll",
        "ClaimQuest",
        "ClaimDaily",
        "OpenCrate",
        "UnlocksSeen",
        "RewardsModal",
        "FirstOffer",
        "Afk",
        "SaveSettings",
        "ItemCooldown",
        "Analytics",
        "OpenCapeCrate",
        "WaitingReward",
        "SkySpace",
        "OpenKeyCrate",
        "ClaimGroupReward",
        "ClaimFavorite",
        "UseReviveToken",
        "LikeStep",
        "ClaimSupporter",
        "ClaimNotifyReward",
        "NotifyOptIn",
        "ClaimPlaytimeGift",
        "AdventOpen",
        "AdventRequest",
        "AdventGo",
        "AdventSync",
        "AdventResult",
        "ExperimentExposed",
        "DeviceKind",
        "TransferProbe",
        "MatchBoost",
        "SelectShopRobux",
        "InventorySync",
        "Knockback",
        "Teleport",
        "Notify",
        "Fx",
        "ProjectileStart",
        "ProjectileSync",
        "ProjectileEnd",
        "BlockRejected",
        "OpenShop",
        "PartySync",
        "MatchEnd",
        "EffectSync",
        "LockerSync",
        "OpenLobbyMenu",
        "CrateOpened",
        "CapeCrateOpened",
        "KeyCrateOpened",
        "PromptFavorite",
        "FreeRewardsSync",
        "ProductReward",
        "EventRsvp",
        "VipTrial",
        "BuyRankedCosmetic",
        "ClaimRankedMilestone",
        "RankedSync",
        "ClaimPassOverflow",
        "ClaimPassWeekly",
        "ClaimWeeklyQuest",
        "ClaimQuestTrack",
        "ClaimQuestTask",
        "ClaimBadgeTier",
        "ClaimMonthly",
        "RentKit",
        "SpinKitWheel",
        "ClaimCollection",
        "ShopWishlist",
        "PinGoal",
        "ClaimMastery",
        "ClaimMetaMastery",
        "ClanAction",
        "MasterySync",
        "ClanSync",
        "LevelUp",
        "WelcomeBack",
        "TradeAction",
        "TradeSync",
        "GiftReceived",
        "MarketSync",
        "TournamentState",
        "TournamentAction",
    } do
        if not u260:FindFirstChild(j) then
            v2 = Instance.new("RemoteEvent")
            v2.Name = j
            v2.Parent = u260
        end
    end

    for k, n in v1 do
        if not u260:FindFirstChild(n) then
            RemoteFunction = Instance.new("RemoteFunction")
            RemoteFunction.Name = n
            RemoteFunction.Parent = u260
        end
    end

    if RunService:IsStudio() then
        local RemoteEvent

        for m, i5 in {"DebugShowcase"} do
            if not u260:FindFirstChild(i5) then
                RemoteEvent = Instance.new("RemoteEvent")
                RemoteEvent.Name = i5
                RemoteEvent.Parent = u260
            end
        end
    end
end

local v3 = {}
local u262 = {}

local function get(a1) -- Line: 530; upvalues: u262 (val), u260 (ref); types: a1: string
    local v1 = u262[a1]

    if v1 and v1.Parent == u260 then
        return v1
    end

    v1 = u260:WaitForChild(a1)
    u262[a1] = v1

    return v1
end

function v3.event(a1) -- Line: 540; upvalues: u262 (val), u260 (ref); types: a1: string
    local v1 = u262[a1]

    if v1 and v1.Parent == u260 then
        return v1
    end

    v1 = u260:WaitForChild(a1)
    u262[a1] = v1

    return v1
end

function v3.func(a1) -- Line: 544; upvalues: u262 (val), u260 (ref); types: a1: string
    local v1 = u262[a1]

    if v1 and v1.Parent == u260 then
        return v1
    end

    v1 = u260:WaitForChild(a1)
    u262[a1] = v1

    return v1
end

return v3