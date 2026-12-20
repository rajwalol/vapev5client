-- Script path: game:GetService("ReplicatedStorage").Packages._Index["roblox_react-shared@17.3.12"]["react-shared"].__tests__["ReactErrorProd-internal.spec"]
-- Decompile time: 2.39 ms

local Parent_3 = script.Parent.Parent.Parent
local JestGlobals = require(Parent_3.Dev.JestGlobals)
local beforeEach = JestGlobals.beforeEach
local expect = JestGlobals.expect
local it = JestGlobals.it
local jest = JestGlobals.jest
local u12 = nil

beforeEach(function() -- Line: 20; upvalues: jest (val), u12 (ref)
    jest.resetModules()

    u12 = require(script.Parent.Parent.formatProdErrorMessage)
end)

it(
    "should throw with the correct number of `%s`s in the URL",
    function() -- Line: 25; upvalues: expect (val), u12 (ref)
        expect(u12(124, "foo", "bar")).toEqual("Minified React error #124; visit https://reactjs.org/docs/error-decoder.html?invariant=124&args[]=foo&args[]=bar for the full message or use the non-minified dev environment for full errors and additional helpful warnings.")
        expect(u12(20)).toEqual("Minified React error #20; visit https://reactjs.org/docs/error-decoder.html?invariant=20 for the full message or use the non-minified dev environment for full errors and additional helpful warnings.")
        expect(u12(77, "<div>", "&?bar")).toEqual("Minified React error #77; visit https://reactjs.org/docs/error-decoder.html?invariant=77&args[]=%3Cdiv%3E&args[]=%26%3Fbar for the full message or use the non-minified dev environment for full errors and additional helpful warnings.")
    end
)