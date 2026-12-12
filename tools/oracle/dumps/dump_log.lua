--!strict
-- dump_log.lua -- Phase 4 follow-up: dump log / slerp / pow / areZeroDivisors
-- cases for the INDEPENDENT definition-based Python oracle (log_oracle.py).
-- Seed 0x1CED00 (new review seed; Phase 4 used 0xCA5E77). Run from the shims dir. Stdout only.
local T = require("../../../src/scxr/Trigintaduonions")
local AT = require("../../../src/scxr/Tools/AlgebraTools")

local DIM = 32
local state = 0x1CED00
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
local function randUnitImag(): any
	-- Random unit vector in the 31-dim imaginary subspace.
	local t = table.create(DIM, 0)
	local s = 0
	for i = 2, DIM do
		t[i] = runif()
		s += t[i] * t[i]
	end
	local n = math.sqrt(s)
	for i = 2, DIM do
		t[i] /= n
	end
	return T.new(t)
end

-- -- LOG: named cases (user patch items 2 and 4) -- --
local function dumpLog(name: string, x: any)
	local lg = T.log(x)
	local el = T.exp(lg)
	print("LOG " .. name)
	print("X " .. vecToStr(x))
	print("L " .. vecToStr(lg))
	print("E " .. vecToStr(el))
end
do
	local t = table.create(DIM, 0)
	t[1] = -1
	t[2] = 1e-12
	t[3] = 1e-12
	dumpLog("negreal_1e-12_1e-12", T.new(t))
end
do
	local t = table.create(DIM, 0)
	t[1] = -1
	t[2] = 1e-12
	dumpLog("negreal_1e-12_0", T.new(t))
end
do
	local t = table.create(DIM, 0)
	t[1] = -1
	t[2] = 3e-12
	t[3] = 4e-12
	dumpLog("negreal_3e-12_4e-12", T.new(t))
end
do
	local t = table.create(DIM, 0)
	t[1] = -1
	dumpLog("negreal_pure", T.new(t))
end
do
	local t = table.create(DIM, 0)
	t[1] = 1
	t[2] = 5e-10
	dumpLog("posreal_5e-10", T.new(t))
end
do
	local t = table.create(DIM, 0)
	t[1] = 1
	t[2] = 1e-12
	dumpLog("posreal_1e-12", T.new(t))
end

-- -- LOG: random directions near the negative real axis -- --
for _, eps in ipairs({ 1e-12, 1e-10, 1e-9, 1e-8, 1e-6, 1e-3 }) do
	for n = 1, 4 do
		local d = randUnitImag()
		local t = table.create(DIM, 0)
		t[1] = -1
		for i = 2, DIM do
			t[i] = eps * d[i]
		end
		dumpLog(string.format("rand_eps=%.0e_n=%d", eps, n), T.new(t))
	end
end

-- -- LOG: general random vectors (sanity: the definition everywhere) -- --
for n = 1, 8 do
	local t = table.create(DIM, 0)
	for i = 1, DIM do
		t[i] = runif()
	end
	local u = T.normalize(T.new(t))
	local scale = 10 ^ (-3 + 6 * rnd())
	dumpLog(string.format("general_n=%d_scale=%.3g", n, scale), T.scale(u, scale))
end

-- -- SLERP: S5 vectors (a=(e0+e1)/sqrt2, perp=(-e0+e1)/sqrt2) -- --
do
	local a = T.normalize(T.new(1, 1))
	local perp = T.normalize(T.new(-1, 1))
	local function tilted(delta: number): any
		return T.add(T.scale(a, -math.cos(delta)), T.scale(perp, math.sin(delta)))
	end
	for _, delta in ipairs({ 5e-7, 1e-8, 1e-9, 1e-11, 1e-13, 0 }) do
		local b = tilted(delta)
		local mid = T.slerp(a, b, 0.5)
		print(string.format("SLERP delta=%.17g", delta))
		print("A " .. vecToStr(a))
		print("B " .. vecToStr(b))
		print("M " .. vecToStr(mid))
	end
end

-- -- POW: user patch item 1 -- --
local function dumpPow(name: string, x: any, p: number)
	local ok, r = pcall(T.pow, x, p)
	if ok then
		print("POW " .. name .. " OK " .. vecToStr(r))
	else
		print("POW " .. name .. " THROW " .. tostring(r))
	end
end
dumpPow("1e100^2", T.new(1e100), 2)
dumpPow("1e150^2", T.new(1e150), 2)
dumpPow("1e100^3", T.new(1e100), 3)
dumpPow("1e200^2", T.new(1e200), 2)
dumpPow("1e100^4", T.new(1e100), 4)
dumpPow("2^10", T.new(2), 10)
dumpPow("(-1)^2", T.new(-1), 2)
dumpPow("1e100^-1", T.new(1e100), -1)

-- -- areZeroDivisors scaling: user patch item 3 -- --
do
	local pairs = AT.allPrimitiveZeroDivisors()
	local p = pairs[1]
	for _, s in ipairs({ 1e-6, 1e-10, 1e-100, 1e-200, 5e-324, 1e150, 1 }) do
		local a = T.scale(p.a, s)
		local b = T.scale(p.b, s)
		print(string.format("ZDSCALE pair1 s=%.17g %s", s, tostring(T.areZeroDivisors(a, b))))
	end
	for _, s in ipairs({ 1e-10, 1e-200, 5e-324, 1e150 }) do
		print(string.format(
			"ZDSCALE e1e2 s=%.17g %s",
			s,
			tostring(T.areZeroDivisors(T.scale(T.basis(1), s), T.scale(T.basis(2), s)))
		))
	end
	-- Exact zero vs zero divisor: (0, zd) must be false, not throw.
	print("ZDSCALE zero_a " .. tostring(T.areZeroDivisors(T.new(), p.b)))
	print("ZDSCALE zero_b " .. tostring(T.areZeroDivisors(p.a, T.new())))
end

print("DUMP_DONE")
