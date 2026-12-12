--!strict
-- dump_zd.lua -- Phase 4 Task 1: dump all primitive zero-divisor pairs
-- from AlgebraTools as integer component lists, for exact verification
-- in the Python oracle. Run from the shims dir. Stdout only.
local AT = require("../../../src/scxr/Tools/AlgebraTools")
local pairs = AT.allPrimitiveZeroDivisors()
print("ZDCOUNT " .. #pairs)
for _, p in ipairs(pairs) do
	local parts = {}
	for i = 1, 32 do
		parts[i] = string.format("%d", p.a[i])
	end
	for i = 1, 32 do
		parts[32 + i] = string.format("%d", p.b[i])
	end
	print("ZD " .. table.concat(parts, " "))
end
print("ZD_DONE")
