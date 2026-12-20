-- Script path: game:GetService("ReplicatedStorage").Shared.ShopTrials
-- Decompile time: 3.27 ms

local u0 = {}
u0.keys = table.freeze({
    "m17_item_detail",
    "m18_starter_bar",
    "m19_kit_preview",
    "m20_crate_odds",
    "m21_shop_paths",
    "m22_style_sets",
    "m23_wishlist",
    "m24_gift_search",
})
local u12 = {}

for i, j in u0.keys do
    u12[j] = i
end

function u0.lane(a1) -- Line: 19; types: a1: number
    local v1 = 173

    for i, j in {(string.byte(tostring(a1), 1, -1))} do
        v1 = (v1 * 131 + j) % 2147483647
    end

    return v1 % 8 + 1
end

function u0.eligible(a1, a2) -- Line: 26; upvalues: u12 (val), u0 (val); types: a1: string, a2: number
    local v1 = u12[a1]
    local v2 = true

    if v1 ~= nil then
        v2 = v1 == u0.lane(a2)
    end

    return v2
end

u0.sets = {
    {
        id = "frostfall",
        name = "Frostfall Set",
        product = 3744127619,
        robux = 79,
        coins = 500,
        items = {"balloon_diamond", "bedbreak_frost", "trail_snow"},
    },
    {
        id = "heart_party",
        name = "Heart Party Set",
        product = 3744127625,
        robux = 49,
        coins = 500,
        items = {"balloon_heart", "bedbreak_confetti", "trail_hearts"},
    },
}

function u0.available(a1, a2) -- Line: 48; types: a1: table, a2: table
    for i, j in a1 do
        if a2[j] then
            return false
        end
    end

    return true
end

function u0.toggle(a1, a2) -- Line: 56; types: a1: table, a2: string
    local v1 = table.find(a1, a2)

    if v1 then
        table.remove(a1, v1)
        return
    end

    if #a1 < 12 then
        table.insert(a1, 1, a2)
    end
end

return u0