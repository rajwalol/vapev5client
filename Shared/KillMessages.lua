-- Script path: game:GetService("ReplicatedStorage").Shared.KillMessages
-- Decompile time: 10.53 ms

local u0 = {DEFAULT = "killmsg_default"}
u0.PACKS = table.freeze({
    killmsg_default = table.freeze({
        id = "killmsg_default",
        name = "Classic",
        melee = " was killed by ",
        void = " was knocked into the void by ",
        bow = " was shot by ",
        fall = " was knocked off a cliff by ",
        explosion = " was blown up by ",
        fire = " was burnt to a crisp whilst fighting ",
        bed = " was destroyed by ",
    }),
    killmsg_champion = table.freeze({
        id = "killmsg_champion",
        name = "Champion",
        melee = " was outranked by ",
        void = " was relegated to the void by ",
        bow = " was sniped out of the bracket by ",
        fall = " dropped a division thanks to ",
        explosion = " was knocked out of contention by ",
        fire = " couldn't handle the heat from ",
        bed = " was claimed by Champion ",
    }),
    killmsg_inferno = table.freeze({
        id = "killmsg_inferno",
        name = "Inferno",
        melee = " was incinerated by ",
        void = " was scorched into the abyss by ",
        bow = " was pierced by a blazing bolt from ",
        fall = " crashed and burned against ",
        explosion = " was reduced to cinders by ",
        fire = " melted in the flames of ",
        bed = " was burned to ashes by ",
    }),
    killmsg_void = table.freeze({
        id = "killmsg_void",
        name = "Void",
        melee = " was erased from existence by ",
        void = " was banished into the void by ",
        bow = " was sniped from the shadows by ",
        fall = " slipped into oblivion against ",
        explosion = " was imploded by ",
        fire = " was consumed by dark fire from ",
        bed = " vanished into the void by ",
    }),
    killmsg_royal = table.freeze({
        id = "killmsg_royal",
        name = "Royal",
        melee = " bent the knee to ",
        void = " was exiled from the kingdom by ",
        bow = " fell to the royal archer ",
        fall = " was cast from the throne by ",
        explosion = " faced the royal cannon of ",
        fire = " met the dragon's wrath of ",
        bed = " was conquered by ",
    }),
    killmsg_pirate = table.freeze({
        id = "killmsg_pirate",
        name = "Pirate",
        melee = " walked the plank for ",
        void = " was sent to Davy Jones by ",
        bow = " took a broadside from ",
        fall = " fell off the crow's nest fighting ",
        explosion = " was blasted to smithereens by ",
        fire = " was roasted over the galley fire by ",
        bed = " was plundered by ",
    }),
    killmsg_glorious = table.freeze({
        id = "killmsg_glorious",
        name = "Glorious",
        melee = " was finalized in glory by ",
        void = " was cast into the void with honor by ",
        bow = " was struck down from afar by ",
        fall = " fell before the might of ",
        explosion = " was shattered by ",
        fire = " was purified in battle by ",
        bed = " was obliterated by ",
        trackStats = true,
    }),
    killmsg_medieval = table.freeze({
        id = "killmsg_medieval",
        name = "Medieval",
        melee = " was vanquished by Sir ",
        void = " was cast into the moat by ",
        bow = " took an arrow to the knee from ",
        fall = " tumbled off the battlements fighting ",
        explosion = " met the trebuchet of ",
        fire = " faced dragonfire from ",
        bed = " was besieged by ",
    }),
    killmsg_cyber = table.freeze({
        id = "killmsg_cyber",
        name = "Cyber",
        melee = " was deleted by ",
        void = " fell out of bounds thanks to ",
        bow = " was ping-sniped by ",
        fall = " crashed hard against ",
        explosion = " was overclocked by ",
        fire = " overheated fighting ",
        bed = " was wiped from memory by ",
    }),
    killmsg_meme = table.freeze({
        id = "killmsg_meme",
        name = "Brawler",
        melee = " got bonked by ",
        void = " forgot how to bridge against ",
        bow = " got 360-noscoped by ",
        fall = " slipped on a banana near ",
        explosion = " went kaboom courtesy of ",
        fire = " got cooked by ",
        bed = " had their nap ruined by ",
    }),
    killmsg_frost = table.freeze({
        id = "killmsg_frost",
        name = "Frostbite",
        melee = " was frozen solid by ",
        void = " slid off the glacier fighting ",
        bow = " was icicle-sniped by ",
        fall = " shattered on impact against ",
        explosion = " was caught in a blizzard by ",
        fire = " got freezer-burned by ",
        bed = " was iced over by ",
    }),
    killmsg_naughty = table.freeze({
        id = "killmsg_naughty",
        name = "Naughty List",
        melee = " was put on the naughty list by ",
        void = " was dropped down the wrong chimney by ",
        bow = " got a lump of coal from ",
        fall = " slipped off the sleigh fighting ",
        explosion = " was unwrapped early by ",
        fire = " got roasted like a chestnut by ",
        bed = " was crossed off the nice list by ",
    }),
    killmsg_dragon = table.freeze({
        id = "killmsg_dragon",
        name = "Dragonborn",
        melee = " was slain by the fury of ",
        void = " was swept into the chasm by ",
        bow = " was pierced by dragonfang from ",
        fall = " fell from the skies against ",
        explosion = " was blasted by wyrmfire from ",
        fire = " was scorched by ",
        bed = " was razed to ash by ",
    }),
    killmsg_mythic = table.freeze({
        id = "killmsg_mythic",
        name = "Mythic",
        melee = " was written into legend by ",
        void = " faded into myth against ",
        bow = " was struck by starlight from ",
        fall = " fell from Olympus fighting ",
        explosion = " was smitten by ",
        fire = " was lit by celestial fire from ",
        bed = " was immortalized by ",
        trackStats = true,
    }),
})

function u0.get(a1) -- Line: 183; upvalues: u0 (val)
    if type(a1) == "string" then
        local v1 = u0.PACKS[a1]

        if v1 then
            return v1
        end
    end

    return u0.PACKS[u0.DEFAULT]
end

function u0.killVerb(a1, a2) -- Line: 194; upvalues: u0 (val); types: a2: string?
    local v1 = u0.get(a1)

    if a2 == "void" then
        return v1.void
    end

    if a2 == "bow" then
        return v1.bow
    end

    if a2 == "fall" then
        return v1.fall
    end

    if a2 == "explosion" then
        return v1.explosion
    end

    if a2 == "fire" then
        return v1.fire
    end

    return v1.melee
end

function u0.killStatTag(a1, a2, a3) -- Line: 211; upvalues: u0 (val); types: a2: boolean, a3: number?
    if u0.get(a1).trackStats and a2 then
        return ((" &6(Final Kill #%*!)"):format(if type(a3) ~= "number" then 1 else if not (a3 > 0) then 1 else math.floor(a3)))
    end

    return nil
end

function u0.bedPhrase(a1, a2) -- Line: 221; upvalues: u0 (val); types: a2: number?
    local v1 = u0.get(a1)
    local v2 = nil

    if v1.trackStats then
        v2 = (" &6(Bed #%*!)"):format(if type(a2) ~= "number" then 1 else if not (a2 > 0) then 1 else math.floor(a2))
    end

    return v1.bed, v2
end

function u0.samples(a1) -- Line: 232; upvalues: u0 (val)
    local v1 = u0.get(a1)
    local v2 = if not v1.trackStats then "" else " &6(Final Kill #412!)"
    local v3 = if not v1.trackStats then "" else " &6(Bed #189!)"

    return {
        ("&cRival&7%*&bYou&7. &b&lFINAL KILL!%*"):format(v1.melee, v2),
        ("&eEnemy&7%*&bYou&7."):format(v1.void),
        (("&f&lBED DESTRUCTION &7> &cRed Bed&7%*&bYou&7!%*"):format(v1.bed, v3)),
    }
end

return table.freeze(u0)