-- Script path: game:GetService("ReplicatedStorage").Shared.StagingClock
-- Decompile time: 7.05 ms

return table.freeze({
    new = function() -- Line: 38
        return {phase = "empty", closed = false, shortened = false, hitCap = false}
    end,
    tryHumanTarget = function(a1, a2, a3, a4, a5, a6, a7)
        -- Line: 44
        -- types: a1: table, a2: number, a3: number, a4: number, a5: table, a6: number, a7: function
        local launchAt = a1.launchAt

        if a1.phase == "filling" and not a1.closed and launchAt and a3 ~= 0 then
            if a1.originalLaunch and a4 <= a3 then
                a1.launchAt = math.min(launchAt, (math.max(a1.originalLaunch, a2 + a5.full)))
                a1.originalLaunch = nil
            end

            local v1 = launchAt - a2
            local v2 = math.max(a5.close, a5.lock)

            if not a1.targetChecked and not (v1 <= v2) and not (v2 + a6 + 2 < v1) then
                a1.targetChecked = true

                if a4 <= a3 then
                    return false
                end

                v2 = a7()

                if v2 == "control" or v2 == "test" then
                    a1.targetArm = v2
                end

                if v2 ~= "test" then
                    return false
                end

                a1.originalLaunch = launchAt
                a1.launchAt = launchAt + 15

                return true
            end

            return false
        end

        return false
    end,
    step = function(a1, a2, a3, a4, a5) -- Line: 84; types: a1: table, a2: number, a3: number, a4: number, a5: table
        local v1 = {}

        if a1.phase == "launched" then
            return v1
        end

        if a1.phase == "filling" and a3 <= 0 then
            a1.phase = "empty"
            a1.firstAt = nil
            a1.launchAt = nil
            a1.shortened = false
            a1.originalLaunch = nil

            table.insert(v1, "emptied")

            return v1
        end

        if a1.phase == "empty" then
            if a3 <= 0 then
                return v1
            end

            a1.phase = "filling"
            a1.firstAt = a2
            a1.launchAt = a2 + a5.countdown

            table.insert(v1, "started")
        end

        local launchAt = a1.launchAt

        if a4 <= a3 and a1.phase == "filling" then
            a1.hitCap = true

            if a2 + a5.full < launchAt then
                launchAt = a2 + a5.full
                a1.launchAt = launchAt

                if not a1.shortened then
                    a1.shortened = true
                    table.insert(v1, "shortened")
                end
            end
        end

        if not a1.closed then
            if a4 <= a3 or launchAt - math.max(a5.close, a5.lock) <= a2 then
                a1.closed = true
                table.insert(v1, "closed")
            end
        end

        if a1.phase == "filling" and launchAt - a5.lock <= a2 then
            a1.phase = "locked"
            table.insert(v1, "locked")
        end

        if a1.phase == "locked" and launchAt <= a2 then
            a1.phase = "launched"
            table.insert(v1, "launch")
        end

        return v1
    end,
    hurry = function(a1, a2, a3) -- Line: 136; types: a1: table, a2: number, a3: number
        if a1.phase == "filling" and a1.launchAt and not (a1.launchAt <= a2 + a3) then
            a1.launchAt = a2 + a3
            return true
        end

        return false
    end,
    closesAt = function(a1, a2) -- Line: 145; types: a1: table, a2: table
        if a1.launchAt then
            return a1.launchAt - math.max(a2.close, a2.lock)
        end

        return nil
    end,
    lockAt = function(a1, a2) -- Line: 150; types: a1: table, a2: table
        if a1.launchAt then
            return a1.launchAt - a2.lock
        end

        return nil
    end,
    elapsed = function(a1, a2) -- Line: 155; types: a1: table, a2: number
        if a1.firstAt then
            return (math.max(0, a2 - a1.firstAt))
        end

        return 0
    end,
})