-- Script path: game:GetService("ReplicatedStorage").Packages._Index["littensy_ripple@0.10.2"].ripple.utils.spawn
-- Decompile time: 1.79 ms

local u0 = nil

local function run(a1, a2, ...) -- Line: 3; upvalues: u0 (ref); types: a1: thread, a2: function
    u0 = nil
    a2(...)

    u0 = a1
end

local function runner() -- Line: 9; upvalues: run (val)
    while true do
        run(coroutine.yield())
    end
end

return if not task then
    function(a1, ...) -- Line: 20; types: a1: function
        a1(...)
    end
else
    function(a1, ...) -- Line: 15; upvalues: u0 (ref), runner (val); types: a1: function
        local v1 = u0 or task.spawn(runner)
        task.spawn(v1, v1, a1, ...)
    end