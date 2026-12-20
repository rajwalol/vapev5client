-- Script path: game:GetService("ReplicatedStorage").Packages._Index["littensy_ripple@0.10.2"].ripple.easing
-- Decompile time: 22.24 ms

return {
    linear = function(a1) -- Line: 46; types: a1: number
        return a1
    end,
    instant = function(a1) -- Line: 50; types: a1: number
        if a1 == 0 then
            return 0
        end

        return 1
    end,
    smoothstep = function(a1) -- Line: 54; types: a1: number
        return a1 * a1 * (3 - a1 * 2)
    end,
    quadIn = function(a1) -- Line: 58; types: a1: number
        return a1 * a1
    end,
    quadOut = function(a1) -- Line: 62; types: a1: number
        return 1 - (1 - a1) * (1 - a1)
    end,
    quadInOut = function(a1) -- Line: 66; types: a1: number
        if a1 < 0.5 then
            return a1 * 2 * a1
        end

        return 1 - (a1 * -2 + 2) ^ 2 / 2
    end,
    cubicIn = function(a1) -- Line: 70; types: a1: number
        return a1 * a1 * a1
    end,
    cubicOut = function(a1) -- Line: 74; types: a1: number
        return 1 - (1 - a1) ^ 3
    end,
    cubicInOut = function(a1) -- Line: 78; types: a1: number
        if a1 < 0.5 then
            return a1 * 4 * a1 * a1
        end

        return 1 - (a1 * -2 + 2) ^ 3 / 2
    end,
    quartIn = function(a1) -- Line: 82; types: a1: number
        return a1 * a1 * a1 * a1
    end,
    quartOut = function(a1) -- Line: 86; types: a1: number
        return 1 - (1 - a1) ^ 4
    end,
    quartInOut = function(a1) -- Line: 90; types: a1: number
        if a1 < 0.5 then
            return a1 * 8 * a1 * a1 * a1
        end

        return 1 - (a1 * -2 + 2) ^ 4 / 2
    end,
    quintIn = function(a1) -- Line: 94; types: a1: number
        return a1 * a1 * a1 * a1 * a1
    end,
    quintOut = function(a1) -- Line: 98; types: a1: number
        return 1 - (1 - a1) ^ 5
    end,
    quintInOut = function(a1) -- Line: 102; types: a1: number
        if a1 < 0.5 then
            return a1 * 16 * a1 * a1 * a1 * a1
        end

        return 1 - (a1 * -2 + 2) ^ 5 / 2
    end,
    sineIn = function(a1) -- Line: 106; types: a1: number
        return 1 - math.cos(a1 * 3.141592653589793 / 2)
    end,
    sineOut = function(a1) -- Line: 110; types: a1: number
        return (math.sin(a1 * 3.141592653589793 / 2))
    end,
    sineInOut = function(a1) -- Line: 114; types: a1: number
        return -(math.cos(3.141592653589793 * a1) - 1) / 2
    end,
    expoIn = function(a1) -- Line: 118; types: a1: number
        if a1 == 0 then
            return 0
        end

        return 2 ^ (a1 * 10 - 10)
    end,
    expoOut = function(a1) -- Line: 122; types: a1: number
        if a1 == 1 then
            return 1
        end

        return 1 - 2 ^ (a1 * -10)
    end,
    expoInOut = function(a1) -- Line: 126; types: a1: number
        if a1 == 0 then
            return 0
        end

        if a1 == 1 then
            return 1
        end

        if a1 < 0.5 then
            return 2 ^ (a1 * 20 - 10) / 2
        end

        return (2 - 2 ^ (a1 * -20 + 10)) / 2
    end,
    circIn = function(a1) -- Line: 134; types: a1: number
        return 1 - (1 - a1 ^ 2) ^ 0.5
    end,
    circOut = function(a1) -- Line: 138; types: a1: number
        return (1 - (a1 - 1) ^ 2) ^ 0.5
    end,
    circInOut = function(a1) -- Line: 142; types: a1: number
        if a1 < 0.5 then
            return (1 - (1 - (a1 * 2) ^ 2) ^ 0.5) / 2
        end

        return ((1 - (a1 * -2 + 2) ^ 2) ^ 0.5 + 1) / 2
    end,
    backIn = function(a1) -- Line: 146; types: a1: number
        return a1 * 2.70158 * a1 * a1 - a1 * 1.70158 * a1
    end,
    backOut = function(a1) -- Line: 150; types: a1: number
        return (a1 - 1) ^ 3 * 2.70158 + 1 + (a1 - 1) ^ 2 * 1.70158
    end,
    backInOut = function(a1) -- Line: 154; types: a1: number
        if a1 < 0.5 then
            return (a1 * 2) ^ 2 * (a1 * 7.189819 - 2.5949095) / 2
        end

        return ((a1 * 2 - 2) ^ 2 * ((a1 * 2 - 2) * 3.5949095 + 2.5949095) + 2) / 2
    end,
    elasticIn = function(a1) -- Line: 160; types: a1: number
        if a1 == 0 then
            return 0
        end

        if a1 == 1 then
            return 1
        end

        return -2 ^ (a1 * 10 - 10) * math.sin((a1 * 10 - 10.75) * 2.0943951023931953)
    end,
    elasticOut = function(a1) -- Line: 164; types: a1: number
        if a1 == 0 then
            return 0
        end

        if a1 == 1 then
            return 1
        end

        return 2 ^ (a1 * -10) * math.sin((a1 * 10 - 0.75) * 2.0943951023931953) + 1
    end,
    elasticInOut = function(a1) -- Line: 168; types: a1: number
        if a1 == 0 then
            return 0
        end

        if a1 == 1 then
            return 1
        end

        if a1 < 0.5 then
            return -(2 ^ (a1 * 20 - 10) * math.sin((a1 * 20 - 11.125) * 1.3962634015954636))
                / 2
        end

        return 2 ^ (a1 * -20 + 10) * math.sin((a1 * 20 - 11.125) * 1.3962634015954636) / 2
            + 1
    end,
    bounceIn = function(a1) -- Line: 194; types: a1: number
        local v1
        local v2 = 1 - a1

        if v2 < 0.36363636363636365 then
            v1 = v2 * 7.5625 * v2
        elseif v2 < 0.7272727272727273 then
            v2 = v2 - 0.5454545454545454
            v1 = v2 * 7.5625 * v2 + 0.75
        elseif not (v2 < 0.9090909090909091) then
            v2 = v2 - 0.9545454545454546
            v1 = v2 * 7.5625 * v2 + 0.984375
        else
            v2 = v2 - 0.8181818181818182
            v1 = v2 * 7.5625 * v2 + 0.9375
        end

        return 1 - v1
    end,
    bounceOut = function(a1) -- Line: 176; types: a1: number
        local v1

        if a1 < 0.36363636363636365 then
            return a1 * 7.5625 * a1
        end

        if a1 < 0.7272727272727273 then
            v1 = a1 - 0.5454545454545454
            return v1 * 7.5625 * v1 + 0.75
        end

        if a1 < 0.9090909090909091 then
            v1 = a1 - 0.8181818181818182
            return v1 * 7.5625 * v1 + 0.9375
        end

        v1 = a1 - 0.9545454545454546

        return v1 * 7.5625 * v1 + 0.984375
    end,
    bounceInOut = function(a1) -- Line: 198; types: a1: number
        local v1, v2

        if a1 < 0.5 then
            v2 = 1 - a1 * 2

            if v2 < 0.36363636363636365 then
                v1 = v2 * 7.5625 * v2
            elseif v2 < 0.7272727272727273 then
                v2 = v2 - 0.5454545454545454
                v1 = v2 * 7.5625 * v2 + 0.75
            elseif not (v2 < 0.9090909090909091) then
                v2 = v2 - 0.9545454545454546
                v1 = v2 * 7.5625 * v2 + 0.984375
            else
                v2 = v2 - 0.8181818181818182
                v1 = v2 * 7.5625 * v2 + 0.9375
            end

            return (1 - v1) / 2
        end

        v2 = a1 * 2 - 1

        if v2 < 0.36363636363636365 then
            v1 = v2 * 7.5625 * v2
        elseif v2 < 0.7272727272727273 then
            v2 = v2 - 0.5454545454545454
            v1 = v2 * 7.5625 * v2 + 0.75
        elseif not (v2 < 0.9090909090909091) then
            v2 = v2 - 0.9545454545454546
            v1 = v2 * 7.5625 * v2 + 0.984375
        else
            v2 = v2 - 0.8181818181818182
            v1 = v2 * 7.5625 * v2 + 0.9375
        end

        return (v1 + 1) / 2
    end,
}