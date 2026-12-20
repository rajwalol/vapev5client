-- Script path: game:GetService("ReplicatedStorage").Packages._Index["roblox_luau-polyfill-collections@1.2.5"]["luau-polyfill-collections"].Object.__tests__["assign.spec"]
-- Decompile time: 5.60 ms

return function() -- Line: 2
    local Parent = script.Parent.Parent
    local Parent_2 = Parent.Parent.Parent
    local assign = require(Parent.assign)
    local None = require(Parent.None)
    local expect = require(Parent_2.Dev.JestGlobals).expect

    it(
        "should accept zero additional tables",
        function() -- Line: 12; upvalues: assign (val), expect (val)
            local v1 = {}
            local v2 = assign(v1)

            expect(v1).toEqual(v2)
        end
    )

    it(
        "should merge multiple tables onto the given target table",
        function() -- Line: 19; upvalues: assign (val), expect (val)
            local v1 = {a = 5, b = 6}
            local v2 = {b = 7, c = 8}
            local v3 = {b = 8, c = "hello"}

            assign(v1, v2, v3)
            assign(v1, v2)

            local v4 = assign(v1, v3)
            v4.c = "hello!"

            ;(expect(v1)).toEqual({a = 5, b = v3.b, c = v4.c})

            v1.c = "goodbye"
        end
    )

    it(
        "should remove keys if specified as None",
        function() -- Line: 48; upvalues: None (val), assign (val), expect (val)
            local v1 = {foo = 2, bar = 3}
            assign(
                v1,
                {foo = None}
            )

            expect(v1.foo).toEqual(nil)
            expect(v1.bar).toEqual(3)
        end
    )

    it(
        "should re-add keys if specified after None",
        function() -- Line: 64; upvalues: None (val), assign (val), expect (val)
            local v1 = {foo = 2}
            local v2 = {foo = 3}

            assign(
                v1,
                {foo = None},
                v2
            )

            expect(v1.foo).toEqual(v2.foo)
        end
    )

    it(
        "should assign from more than 5 tables",
        function() -- Line: 82; upvalues: None (val), assign (val), expect (val)
            local v1 = {foo = 0}
            assign(
                v1,
                {foo = 1},
                {foo = 2},
                {foo = 3},
                {foo = 4},
                {foo = 5},
                {foo = None}
            )

            expect(v1).toEqual({})
        end
    )

    it(
        "should ignore non-table arguments",
        function() -- Line: 116; upvalues: assign (val), expect (val)
            local v1 = {foo = 1}
            assign(
                v1,
                nil,
                true,
                1,
                {foo = 2, bar = 1}
            )

            expect(v1).toEqual({foo = 2, bar = 1})
        end
    )
end