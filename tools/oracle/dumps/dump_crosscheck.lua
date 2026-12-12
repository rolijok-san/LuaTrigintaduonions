--!strict
-- dump_crosscheck.lua -- deterministic dump of refurbished-core values for the
-- independent Python cross-check (audit/python_crosscheck.py). Stdout only.
-- Run from a directory holding a shim copy of the refurbished core named
-- Trigintaduonions.lua (verbatim copy) and AlgebraTools.lua (require
-- repointed to ./Trigintaduonions). Seed 0xC0FFEE, LCG, no Random.
local T = require("../../../src/scxr/Trigintaduonions")
local AT = require("../../../src/scxr/Tools/AlgebraTools")

local DIM = 32
local state = 0xC0FFEE
local function rnd(): number
	state = (state * 1664525 + 1013904223) % 4294967296
	return state / 4294967296
end
local function runif(): number
	return rnd() * 2 - 1
end
local function fmt(x: number): string
	return string.format("%.17g", x)
end
local function vecToStr(v: any): string
	local parts = {}
	for i = 1, DIM do
		parts[i] = fmt(v[i])
	end
	return table.concat(parts, " ")
end
local function randVec(scale: number): any
	local t = {}
	for i = 1, DIM do
		t[i] = runif() * scale
	end
	return T.new(t)
end
local function randUnit(): any
	local v = randVec(1)
	return T.normalize(v)
end

-- -- SIGN table, derived through the public mul API only -- --
for i = 0, DIM - 1 do
	for j = 0, DIM - 1 do
		local r = T.mul(T.basis(i), T.basis(j))
		local k, s = -1, 0
		for c = 1, DIM do
			if r[c] ~= 0 then
				k, s = c - 1, r[c]
			end
		end
		print(string.format("SIGN %d %d %d %s", i, j, k, fmt(s)))
	end
end

-- -- MUL on random dense vectors at extreme scales -- --
for _, scale in ipairs({ 1e-140, 1e-100, 1e-10, 1, 1e10, 1e100, 1e140 }) do
	for n = 1, 8 do
		local a = randVec(scale)
		local b = randVec(scale)
		local c = T.mul(a, b)
		print(string.format("MUL %.17g %d", scale, n))
		print("A " .. vecToStr(a))
		print("B " .. vecToStr(b))
		print("C " .. vecToStr(c))
	end
end

-- -- EXP / LOG roundtrip at extreme norms -- --
for _, nrm in ipairs({ 1e-9, 1e-3, 1, 1e3, 1e10, 1e100, 1e300 }) do
	local u = randUnit()
	local a = T.scale(u, nrm)
	local l = T.log(a)
	local e = T.exp(l)
	print(string.format("EXPLOG %.17g", nrm))
	print("A " .. vecToStr(a))
	print("LOG " .. vecToStr(l))
	print("EXPLOG " .. vecToStr(e))
end
-- exp of tiny vectors (no log: |a| < EPSILON is below log's domain).
for _, nrm in ipairs({ 1e-300, 1e-100, 1e-12 }) do
	local u = randUnit()
	local a = T.scale(u, nrm)
	local e = T.exp(a)
	print(string.format("EXPTINY %.17g", nrm))
	print("A " .. vecToStr(a))
	print("EXP " .. vecToStr(e))
end

-- -- SLERP on random unit pairs -- --
for n = 1, 8 do
	local a = randUnit()
	local b = randUnit()
	for _, t in ipairs({ 0, 0.25, 0.5, 0.75, 1 }) do
		local s = T.slerp(a, b, t)
		print(string.format("SLERP %d %.17g", n, t))
		print("A " .. vecToStr(a))
		print("B " .. vecToStr(b))
		print("S " .. vecToStr(s))
	end
end
-- Exactly antipodal pair: midpoint must be unit and orthogonal to a.
do
	local a = randUnit()
	local b = T.scale(a, -1)
	local s = T.slerp(a, b, 0.5)
	print("SLERP_ANTIPODAL")
	print("A " .. vecToStr(a))
	print("S " .. vecToStr(s))
end

-- -- Zero-divisor census spot-check (AlgebraTools) -- --
do
	local pairs = AT.allPrimitiveZeroDivisors()
	local kites = AT.allBoxKites()
	print("CENSUS " .. #pairs .. " " .. #kites)
	for _, idx in ipairs({ 1, 630, 1260 }) do
		local p = pairs[idx]
		local prod = T.mul(p.a, p.b)
		print(string.format("ZDPAIR %d %s", idx, vecToStr(prod)))
	end
	local bk = AT.boxKite(1)
	local e1 = bk.edges[1]
	local prod = T.mul(bk.vertices[e1[1]], bk.vertices[e1[2]])
	print("BOXKITE1 " .. vecToStr(prod))
end

print("DUMP_DONE")
