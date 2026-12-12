--!strict
-- dump_sign.lua -- Phase 4 Task 1: dump the core's SIGN table through the
-- public mul API only (basis pairs), for the exact Python oracle.
-- Run from the shims dir. Stdout only.
local T = require("../../../src/scxr/Trigintaduonions")


local DIM = 32
for i = 0, DIM - 1 do
	for j = 0, DIM - 1 do
		local r = T.mul(T.basis(i), T.basis(j))
		local k, s = -1, 0
		for c = 1, DIM do
			if r[c] ~= 0 then
				k, s = c - 1, r[c]
			end
		end
		print(string.format("SIGN %d %d %d %d", i, j, k, s))
	end
end
print("SIGN_DONE")
