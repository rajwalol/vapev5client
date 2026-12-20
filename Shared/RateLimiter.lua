-- Script path: game:GetService("ReplicatedStorage").Shared.RateLimiter
-- Decompile time: 2.88 ms

return {
    new = function(a1, a2, a3) -- Line: 16; types: a1: number, a2: number, a3: function?
        assert(a1 >= 1, "capacity must be at least 1")
        assert(a2 > 0, "perSecond must be positive")

        local clock = a3

        if not clock then
            clock = os.clock
        end

        local u22 = {}

        return {
            allow = function(a1_2, a2_2)
                -- Line: 24
                -- upvalues: clock (val), u22 (val), a1 (val), a2 (val)
                -- types: a1_2: table
                local v1 = clock()
                local v2 = u22[a2_2]

                if not v2 then
                    u22[a2_2] = {tokens = a1, updated = v1}
                end

                v2.tokens = math.min(a1, v2.tokens + (v1 - v2.updated) * a2)
                v2.updated = v1

                if v2.tokens < 1 then
                    return false
                end

                v2.tokens = v2.tokens - 1

                return true
            end,
            forget = function(a1, a2) -- Line: 41; upvalues: u22 (val); types: a1: table
                u22[a2] = nil
            end,
        }
    end,
}