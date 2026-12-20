-- Script path: game:GetService("ReplicatedStorage").Shared.Titles
-- Decompile time: 4.67 ms

local Catalog = require(script.Parent.Catalog)
local McText = require(script.Parent.McText)
local u10 = {}
local u11 = {
    common = "&7",
    uncommon = "&a",
    rare = "&9",
    epic = "&5",
    legendary = "&6",
    mythic = "&c",
}
u10.STYLE = table.freeze({
    title_rookie = "&7{name}",
    title_champion = "&{shimmer:9f}&l&n{name}",
    title_duo = "&b&l{name}",
    title_bedbreaker = "&c&kX&r &{shimmer:ce}&l&o{name}&r &c&kX",
    title_recruiter = "&d&kX&r &{shimmer:d5}&l&o{name}&r &d&kX",
    title_slayer = "&4&kXX&r &{shimmer:4c}&l&n{name}&r &4&kXX",
    title_grinder = "&{shimmer:3b}&l{name}",
    title_veteran = "&d&kX&r &{shimmer:d5}&l&o{name}&r &d&kX",
    title_elite = "&6&kX&r &{shimmer:6e}&l&n{name}&r &6&kX",
    title_legend = "&6&kXX&r &{rainbow}&l{name}&r &6&kXX",
    title_ranked_gladiator = "&{shimmer:6e}&l{name}",
    title_ranked_striker = "&{shimmer:3b}&l&n{name}",
    title_ranked_duelist = "&b&kX&r &{shimmer:bf}&l{name}&r &b&kX",
    title_ranked_emerald = "&a&kX&r &{shimmer:a2}&l&n{name}&r &a&kX",
    title_ranked_master = "&5&kXX&r &{shimmer:d5}&l&n{name}&r &5&kXX",
    title_ranked_gm = "&c&kXX&r &{rainbow}&l&n{name}&r &c&kXX",
    title_lb_ranked_1 = "&6&kXX&r &{rainbow}&l#1 RANKED&r &6&kXX",
    title_lb_ranked_10 = "&d&kX&r &{shimmer:d5}&l{name}&r &d&kX",
    title_lb_finals_1 = "&4&kXX&r &{shimmer:4c}&l#1 FINALS&r &4&kXX",
    title_lb_finals_10 = "&c&kX&r &{shimmer:ce}&l{name}&r &c&kX",
    title_lb_beds_1 = "&6&kXX&r &{shimmer:6e}&l#1 BED BREAKER&r &6&kXX",
    title_lb_beds_10 = "&6&kX&r &{shimmer:6e}&l{name}&r &6&kX",
    title_lb_wins_1 = "&b&kXX&r &{shimmer:bf}&l#1 WINS&r &b&kXX",
    title_lb_wins_10 = "&b&kX&r &{shimmer:3b}&l{name}&r &b&kX",
    title_lb_streak_1 = "&c&kXX&r &{shimmer:c6}&l#1 DAILY STREAK&r &c&kXX",
    title_lb_streak_10 = "&e&kX&r &{shimmer:e6}&l{name}&r &e&kX",
    title_prestige_gold = "&6&l{name}",
    title_prestige_diamond = "&b&kX&r &{shimmer:bf}&l{name}&r &b&kX",
    title_prestige_emerald = "&a&kX&r &{shimmer:a2}&l{name}&r &a&kX",
    title_prestige_sapphire = "&9&kX&r &{shimmer:9b}&l{name}&r &9&kX",
    title_prestige_ruby = "&c&kXX&r &{shimmer:4c}&l{name}&r &c&kXX",
    title_prestige_obsidian = "&5&kXX&r &{rainbow}&l{name}&r &5&kXX",
    title_master_archer = "&a&kX&r &{shimmer:ae}&l{name}&r &a&kX",
    title_master_builder = "&e&kX&r &{shimmer:6e}&l{name}&r &e&kX",
    title_master_miner = "&b&kX&r &{shimmer:3b}&l{name}&r &b&kX",
    title_master_medic = "&d&kX&r &{shimmer:df}&l{name}&r &d&kX",
    title_master_pyro = "&6&kX&r &{shimmer:c6}&l{name}&r &6&kX",
    title_master_reaper = "&4&kXX&r &{shimmer:4c}&l{name}&r &4&kXX",
    title_master_barbarian = "&c&kXX&r &{shimmer:c6}&l{name}&r &c&kXX",
    title_master_scout = "&a&kX&r &{shimmer:ae}&l{name}&r &a&kX",
    title_master_trapper = "&5&kX&r &{shimmer:58}&l{name}&r &5&kX",
    title_master_frostblade = "&b&kX&r &{shimmer:bf}&l{name}&r &b&kX",
    title_master_volt = "&e&kX&r &{shimmer:e6}&l{name}&r &e&kX",
    title_master_phantom = "&5&kXX&r &{shimmer:5d}&l{name}&r &5&kXX",
    title_master_vanguard = "&3&kXX&r &{shimmer:3b}&l{name}&r &3&kXX",
    title_master_dragonlord = "&c&kXX&r &{shimmer:c6}&l{name}&r &c&kXX",
    title_master_sword = "&b&kX&r &{shimmer:bf}&l{name}&r &b&kX",
    title_master_bow = "&2&kX&r &{shimmer:a2}&l{name}&r &2&kX",
    title_master_fireball = "&6&kX&r &{shimmer:6e}&l{name}&r &6&kX",
    title_master_tnt = "&c&kX&r &{shimmer:ce}&l{name}&r &c&kX",
    title_grand_master = "&5&kXX&r &{rainbow}&l&n{name}&r &5&kXX",
    title_collector = "&e&kX&r &{shimmer:6e}&l{name}&r &e&kX",
    title_completionist = "&6&kXX&r &{rainbow}&l{name}&r &6&kXX",
    title_season_hero = "&b&kX&r &{shimmer:3b}&l{name}&r &b&kX",
    title_season_mythic = "&5&kXX&r &{rainbow}&l{name}&r &5&kXX",
    title_eos_gold = "&6&l{name}",
    title_eos_platinum = "&3&kX&r &{shimmer:3b}&l{name}&r &3&kX",
    title_eos_diamond = "&b&kX&r &{shimmer:bf}&l{name}&r &b&kX",
    title_eos_emerald = "&a&kX&r &{shimmer:a2}&l{name}&r &a&kX",
    title_eos_master = "&5&kXX&r &{shimmer:d5}&l{name}&r &5&kXX",
    title_eos_gm = "&c&kXX&r &{rainbow}&l{name}&r &c&kXX",
    title_nicelist = "&a* &c&lN&f&li&c&lc&f&le &c&lL&f&li&c&ls&f&lt&r &a*",
    title_knockout_champ = "&6&kXX&r &{shimmer:6e}&l{name}&r &6&kXX",
})
local u78 = {
    title_lb_ranked_1 = "&6&kXX&r &{rainbow}&l#1 RANKED&r &6&kXX",
    title_lb_finals_1 = "&4&kXX&r &{shimmer:4c}&l#1 FINALS&r &4&kXX",
    title_lb_beds_1 = "&6&kXX&r &{shimmer:6e}&l#1 BED BREAKER&r &6&kXX",
    title_lb_wins_1 = "&b&kXX&r &{shimmer:bf}&l#1 WINS&r &b&kXX",
    title_lb_streak_1 = "&c&kXX&r &{shimmer:c6}&l#1 DAILY STREAK&r &c&kXX",
}

function u10.line(a1) -- Line: 120; upvalues: Catalog (val), u78 (val), McText (val), u10 (val), u11 (val)
    if type(a1) == "string" and a1 ~= "" and a1 ~= Catalog.DEFAULTS.title then
        local v1 = u78[a1]

        if v1 then
            return (("&8[%*&8]"):format(v1))
        end

        v1 = Catalog.get(a1)

        if v1 and v1.slot == "title" then
            local u22 = McText.literal(v1.name)
            local v2 = u10.STYLE[a1]
            local v3 = if not v2 then
                (u11[v1.rarity or ""] or "&7") .. u22
            else
                string.gsub(
                    v2,
                    "{name}",
                    function() -- Line: 135; upvalues: u22 (val)
                        return u22
                    end
                )

            return (("&8[%*&8]"):format(v3))
        end

        return nil
    end

    return nil
end

return table.freeze(u10)