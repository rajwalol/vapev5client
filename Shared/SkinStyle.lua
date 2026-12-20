-- Script path: game:GetService("ReplicatedStorage").Shared.SkinStyle
-- Decompile time: 2.68 ms

local Avatar = require(script.Parent.Avatar)
require(script.Parent.Catalog)

local u10 = {MALE = "male", FEMALE = "female"}
u10.STYLES = table.freeze({u10.MALE, u10.FEMALE})
u10.LABEL = table.freeze({male = "MALE", female = "FEMALE"})

function u10.valid(a1) -- Line: 21; upvalues: u10 (val)
    local v1 = true

    if a1 ~= u10.MALE then
        v1 = a1 == u10.FEMALE
    end

    return v1
end

function u10.offered(a1) -- Line: 25; upvalues: Avatar (val)
    local v1 = false

    if a1 ~= nil then
        v1 = false

        if a1.slot == "playerSkin" then
            v1 = false

            if a1.avatarSkin ~= nil then
                v1 = Avatar.hasStyles(a1.avatarSkin)
            end
        end
    end

    return v1
end

function u10.of(a1, a2) -- Line: 32; upvalues: u10 (val); types: a1: table?, a2: string
    if a1 and a1[a2] == u10.FEMALE then
        return u10.FEMALE
    end

    return u10.MALE
end

function u10.skin(a1, a2, a3) -- Line: 36; upvalues: Avatar (val), u10 (val); types: a2: table?, a3: string?
    return Avatar.styled(a1.avatarSkin or Avatar.DEFAULT_SKIN, a3 or u10.of(a2, a1.id))
end

return table.freeze(u10)