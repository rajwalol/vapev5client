-- Script path: game:GetService("ReplicatedStorage").Shared.Loader
-- Decompile time: 7.15 ms

local u0 = {failed = {}}

function u0.load(a1) -- Line: 14; upvalues: u0 (val); types: a1: userdata
    local result, result_2, success, success_2, v1
    local v2 = {}

    for i, j in a1:GetChildren() do
        if j:IsA("ModuleScript") then
            table.insert(v2, j)
        end
    end

    table.sort(
        v2,
        function(a1, a2) -- Line: 21
            return a1.Name < a2.Name
        end
    )

    local v3 = {}
    local v4 = {}
    local v5 = nil
    local v6 = nil
    local v7 = a1

    for k, n in v2, v5, v6 do
        success_2, result_2 = xpcall(
            function() -- Line: 30; upvalues: n (val)
                return (require(n))
            end,
            debug.traceback
        )

        if not success_2 or type(result_2) ~= "table" then
            v1 = ("[Loader] Failed to require %*.%*: %*"):format(v7.Name, n.Name, (tostring(result_2)))
            table.insert(u0.failed, v1)
            warn(v1)
            task.spawn(error, v1, 0)
        else
            v3[n.Name] = result_2
            table.insert(
                v4,
                {name = n.Name, mod = result_2}
            )
        end
    end

    for m, i5 in v4 do
        if i5.mod.init then
            success, result = xpcall(i5.mod.init, debug.traceback)

            if not success then
                v2 = ("[Loader] Failed to init %*.%*: %*"):format(v7.Name, i5.name, (tostring(result)))
                table.insert(u0.failed, v2)
                warn(v2)
                task.spawn(error, v2, 0)
            end
        end
    end

    for i6, i7 in v4 do
        if i7.mod.start then
            task.spawn(i7.mod.start)
        end
    end

    return v3
end

return u0