-- Script path: game:GetService("ReplicatedStorage").Packages._Index["roblox_luau-polyfill-timers@1.2.5"]["luau-polyfill-timers"]
-- Decompile time: 1.18 ms

return (require(script.Parent.Collections)).Object.assign(
    {},
    require(script.makeTimerImpl)(task.delay),
    require(script.makeIntervalImpl)(task.delay)
)