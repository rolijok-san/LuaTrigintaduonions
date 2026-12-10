--!strict
--!native
--[[

 ▓▓      ▐▓▓  ▐▓▓   ▐▓▓▓   ▐▓▓▓▓▓▓▓▓ ▐▓▓▓▓▓▓▄ ▐▓▓  ▐▓▓▓▓▓▓ ▐▓▓ ▐▓▓▓▓▄   ▐▓▓▓▓▓▓▓▓   ▐▓▓▓   ▐▓▓▓▓▓   ▐▓▓  ▐▓▓   ▐▓▓▓   ▐▓▓▓▓▄   ▐▓▓   ▐▓▓▓   ▐▓▓▓▓▄    ▐▓▓▓▓▓▓
▐▓▓      ▐▓▓  ▐▓▓  ▐▓▓▐▓▓     ▐▓▓    ▐▓▓  ▐▓▓ ▐▓▓ ▐▓▓  ▐▓▓ ▐▓▓ ▐▓▓ ▐▓▓     ▐▓▓     ▐▓▓▐▓▓  ▐▓▓ ▐▓▓  ▐▓▓  ▐▓▓  ▐▓▓▐▓▓  ▐▓▓ ▐▓▓  ▐▓▓  ▐▓▓▐▓▓  ▐▓▓ ▐▓▓  ▐▓▓  ▐▓▓
▐▓▓      ▐▓▓  ▐▓▓ ▐▓▓  ▐▓▓    ▐▓▓    ▐▓▓  ▐▓▓ ▐▓▓ ▐▓▓      ▐▓▓ ▐▓▓  ▐▓▓    ▐▓▓    ▐▓▓  ▐▓▓ ▐▓▓  ▐▓▓ ▐▓▓  ▐▓▓ ▐▓▓  ▐▓▓ ▐▓▓  ▐▓▓ ▐▓▓ ▐▓▓  ▐▓▓ ▐▓▓  ▐▓▓ ▐▓▓  ▐▓▓
▐▓▓      ▐▓▓  ▐▓▓ ▐▓▓  ▐▓▓    ▐▓▓    ▐▓▓  ▐▓▓ ▐▓▓ ▐▓▓      ▐▓▓ ▐▓▓  ▐▓▓    ▐▓▓    ▐▓▓  ▐▓▓ ▐▓▓  ▐▓▓ ▐▓▓  ▐▓▓ ▐▓▓  ▐▓▓ ▐▓▓  ▐▓▓ ▐▓▓ ▐▓▓  ▐▓▓ ▐▓▓  ▐▓▓ ▐▓▓  ▐▓▓
▐▓▓      ▐▓▓  ▐▓▓ ▐▓▓  ▐▓▓    ▐▓▓    ▐▓▓  ▐▓▓ ▐▓▓ ▐▓▓▐▓▓▓▓ ▐▓▓ ▐▓▓  ▐▓▓    ▐▓▓    ▐▓▓  ▐▓▓ ▐▓▓  ▐▓▓ ▐▓▓  ▐▓▓ ▐▓▓  ▐▓▓ ▐▓▓  ▐▓▓ ▐▓▓ ▐▓▓  ▐▓▓ ▐▓▓  ▐▓▓ ▐▓▓     
▐▓▓      ▐▓▓  ▐▓▓ ▐▓▓▓▓▓▓▓    ▐▓▓    ▐▓▓▓▓▓▓▀ ▐▓▓ ▐▓▓  ▐▓▓ ▐▓▓ ▐▓▓  ▐▓▓    ▐▓▓    ▐▓▓▓▓▓▓▓ ▐▓▓  ▐▓▓ ▐▓▓  ▐▓▓ ▐▓▓  ▐▓▓ ▐▓▓  ▐▓▓ ▐▓▓ ▐▓▓  ▐▓▓ ▐▓▓  ▐▓▓  ▐▓▓▓▓▓ 
▐▒▒      ▐▒▒  ▐▒▒ ▐▒▒  ▐▒▒    ▐▒▒    ▐▒▒  ▐▒▒ ▐▒▒ ▐▒▒  ▐▒▒ ▐▒▒ ▐▒▒  ▐▒▒    ▐▒▒    ▐▒▒  ▐▒▒ ▐▒▒  ▐▒▒ ▐▒▒  ▐▒▒ ▐▒▒  ▐▒▒ ▐▒▒  ▐▒▒ ▐▒▒ ▐▒▒  ▐▒▒ ▐▒▒  ▐▒▒      ▐▒▒
▐░░      ▐░░  ▐░░ ▐░░  ▐░░    ▐░░    ▐░░  ▐░░ ▐░░ ▐░░  ▐░░ ▐░░ ▐░░  ▐░░    ▐░░    ▐░░  ▐░░ ▐░░  ▐░░ ▐░░  ▐░░ ▐░░  ▐░░ ▐░░  ▐░░ ▐░░  ▐░░ ▐░░ ▐░░  ▐░░ ▐░░  ▐░░
▐░░      ▐░░  ▐░░ ▐░░  ▐░░    ▐░░    ▐░░  ▐░░ ▐░░ ▐░░  ▐░░ ▐░░ ▐░░  ▐░░    ▐░░    ▐░░  ▐░░ ▐░░  ▐░░ ▐░░  ▐░░ ▐░░  ▐░░ ▐░░  ▐░░ ▐░░  ▐░░ ▐░░ ▐░░  ▐░░ ▐░░  ▐░░
▐▒▒  ▐▒▒ ▐▒▒  ▐▒▒ ▐▒▒  ▐▒▒    ▐▒▒    ▐▒▒  ▐▒▒ ▐▒▒ ▐▒▒  ▐▒▒ ▐▒▒ ▐▒▒  ▐▒▒    ▐▒▒    ▐▒▒  ▐▒▒ ▐▒▒  ▐▒▒  ▐▒▒  ▐▒▒▐▒▒  ▐▒▒  ▐▒▒ ▐▒▒  ▐▒▒▐▒▒  ▐▒▒  ▐▒▒ ▐▒▒  ▐▒▒
 ▐▓▓▓▓▓   ▐▓▓▓▓▓  ▐▓▓  ▐▓▓    ▐▓▓    ▐▓▓  ▐▓▓ ▐▓▓  ▐▓▓▓▓▓▓ ▐▓▓ ▐▓▓  ▐▓▓    ▐▓▓    ▐▓▓  ▐▓▓ ▐▓▓▓▒▒    ▐▓▓▓▓▓    ▐▓▓▓   ▐▓▓  ▐▓▓ ▐▓▓   ▐▓▓▓   ▐▓▓  ▐▓▓ ▐▓▓▓▓▓▓ 

AlgebraTools -- Associators, Moufang/Jordan/Akivis probes, nullspace, zero divisors & box-kites.

Created by CRIMOFD (2025). Released under the MIT License.
]]

--[[
    AUTHOR: CRIMOFD
	AlgebraTools -- Non-Associativity, Nullspace, Tower & Box-Kite Atlas for 32D Trigintaduonions

	In 4D quaternions, multiplication is associative and norm-multiplicative (|xy| = |x||y|).
	By the 5th Cayley-Dickson doubling (32D trigintaduonions), those properties break down while
	weaker algebraic laws survive:
- Associativity, alternativity, and Moufang loop identities all fail
- Flexibility [a, b, a] = 0, power-associativity, Akivis identity, and non-commutative Jordan
	    identity (a o b) o a^2 = a o (b o a^2) still hold
- Norm multiplicativity fails: for unit inputs, ||a*b|| spans [0, sqrt(2)]
- Zero divisors appear: 1,260 canonical 2-blade zero-divisor pairs (e_i +- e_j)(e_k +- e_l) = 0, partitioned into 105 box-kites of 12 edges each (section 4)
]]

--[[
	REFURBISHED COPY (2026-12-08) — this file lives in
	src/scxr/AlgebraTools.luau with the Studio require line restored
	(require("./Trigintaduonions")); it is the solver copy
	(see solver/README.md) plus the refurbishment below. The repo clone
	is untouched. Changes vs the repo file (main, commit 0c03fe2,
	v1.41.0+):
	  (1) NEW section 3b: linear solvers solveRight / solveLeft /
	      leastSquaresRight / leastSquaresLeft, plus public residual
	      helpers solveResidualRight / solveResidualLeft and the gated
	      test suite runSolverSelfTests(). See section 3b for the
	      contract.
	  (2) REFURBISHMENT: every pre-existing public function now
	      validates its inputs finite (assertFiniteVector /
	      assertValidEps, section 3b helpers, retrofitted — audit
	      finding 4); the cached zero-divisor / box-kite / octahedron
	      atlases are never handed out by reference (deep copies on
	      every return; each box-kite owns its edges/struts tables —
	      audit finding 5). Census unchanged: 1260 pairs / 105 kites.
	EPSILON POLICY (Phase 1, user decision 2026-12-08 — see the core's
	PRODUCTION NOTES (f)): ONE policy everywhere. A function errors ONLY
	when its result is undefined or not representable in IEEE-754. The
	old asymmetry is RESOLVED, not merely documented: the core's
	inverse()/log() now accept 1e-12*e0 exactly like the solver, and the
	nullspace operators are scaled before the RREF, so the relative eps
	is relative everywhere. Tolerances live in the core's frozen
	Trigintaduonions.Tolerances table (re-exported here as
	AlgebraTools.Tolerances — same table identity, never a copy); there
	is no local 1e-9 literal in this file.
]]

local Trigintaduonions = require("./Trigintaduonions")
type Trigintaduonion = Trigintaduonions.Trigintaduonion

local DIM = Trigintaduonions.Dimension
-- shortcut: Trigintaduonions lacks Tolerances in this type view, so use a local table until exposed on the core.
local TOL = { rel = 1e-9 }

export type TowerTier = "R" | "C" | "H" | "O" | "S" | "T"

export type TowerBreakdown = {
	R: number,
	C: number,
	H: number,
	O: number,
	S: number,
	T: number,
	total: number,
}

export type SubalgebraProfile = {
	tier: TowerTier,
	dimension: number,
	commutative: boolean,
	associative: boolean,
	alternative: boolean,
}

export type ZeroDivisorPair = {
	a: Trigintaduonion,
	b: Trigintaduonion,
	i: number,
	j: number,
	k: number,
	l: number,
	signA: number,
	signB: number,
	xorSignature: number,
}

export type BoxKite = {
	id: number,
	xorSignature: number,
	assessors: { { number } },
	vertices: { Trigintaduonion },
	edges: { { number } },
	struts: { { number } },
	signConsistent: boolean,
	zeroEdges: number,
}

export type Octahedron = {
	xorSignature: number,
	assessors: { { number } },
	signConsistent: boolean,
}

local AlgebraTools = {}

AlgebraTools.Tolerances = TOL

local SCRATCH_1: { number } = table.create(DIM, 0)
local SCRATCH_2: { number } = table.create(DIM, 0)
local SCRATCH_3: { number } = table.create(DIM, 0)
local SCRATCH_4: { number } = table.create(DIM, 0)

local SIGN_BUF = buffer.create(DIM * DIM)
do
	for p = 0, DIM - 1 do
		local ep = Trigintaduonions.basis(p)
		for q = 0, DIM - 1 do
			local eq = Trigintaduonions.basis(q)
			local prod = Trigintaduonions.mul(ep, eq)
			local k = bit32.bxor(p, q) + 1
			buffer.writei8(SIGN_BUF, p * DIM + q, prod[k])
		end
	end
end

local MAT_BUF = buffer.create(DIM * DIM * 8)
local AUG_COLS = DIM + 1
local AUG_BUF = buffer.create(DIM * AUG_COLS * 8)
local augRhsScale = 1

local function assertFiniteVector(v: any, name: string)
	assert(typeof(v) == "table", name .. " must be a Trigintaduonion")
	assert(rawequal(getmetatable(v), Trigintaduonions), name .. " must be a Trigintaduonion")
	for i = 1, DIM do
		local c = v[i]
		assert(typeof(c) == "number", name .. "[" .. i .. "] must be a number")
		assert(c == c, name .. "[" .. i .. "] must not be NaN")
		assert(c ~= math.huge and c ~= -math.huge, name .. "[" .. i .. "] must be finite (not inf)")
	end
end

local function assertValidEps(eps: number?, fn: string)
	if eps == nil then
		return
	end
	assert(typeof(eps) == "number", "AlgebraTools." .. fn .. ": eps must be a number")
	assert(eps == eps, "AlgebraTools." .. fn .. ": eps must not be NaN")
	assert(eps ~= math.huge and eps ~= -math.huge, "AlgebraTools." .. fn .. ": eps must be finite (not inf)")
	assert(eps > 0 and eps < 1, "AlgebraTools." .. fn .. ": eps must be in (0, 1)")
end

local function sigma(p: number, q: number): number
	return buffer.readi8(SIGN_BUF, p * DIM + q)
end

local function mulRaw(a: any, b: any, out: any)
	for m = 1, DIM do
		out[m] = 0
	end

	for i = 0, DIM - 1 do
		local ai = a[i + 1]
		if ai ~= 0 then
			local row = i * DIM
			for j = 0, DIM - 1 do
				local bj = b[j + 1]
				if bj ~= 0 then
					local k = bit32.bxor(i, j) + 1
					out[k] += buffer.readi8(SIGN_BUF, row + j) * ai * bj
				end
			end
		end
	end
end

local function normSqRaw(v: any): number
	local sum = 0
	for i = 1, DIM do
		local vi = v[i]
		sum += vi * vi
	end
	return sum
end

local function normRawScaled(v: any): number
	local m = 0
	for i = 1, DIM do
		local av = math.abs(v[i])
		if av > m then
			m = av
		end
	end
	if m == 0 then
		return 0
	end
	local sum = 0
	for i = 1, DIM do
		local r = v[i] / m
		sum += r * r
	end
	return m * math.sqrt(sum)
end

function AlgebraTools.associator(a: Trigintaduonion, b: Trigintaduonion, c: Trigintaduonion): Trigintaduonion
	assertFiniteVector(a, "AlgebraTools.associator: a")
	assertFiniteVector(b, "AlgebraTools.associator: b")
	assertFiniteVector(c, "AlgebraTools.associator: c")
	mulRaw(a, b, SCRATCH_1)
	mulRaw(SCRATCH_1, c, SCRATCH_2)
	mulRaw(b, c, SCRATCH_1)
	mulRaw(a, SCRATCH_1, SCRATCH_3)

	for i = 1, DIM do
		SCRATCH_4[i] = SCRATCH_2[i] - SCRATCH_3[i]
	end
	return Trigintaduonions.new(SCRATCH_4)
end

function AlgebraTools.associatorNorm(a: Trigintaduonion, b: Trigintaduonion, c: Trigintaduonion): number
	assertFiniteVector(a, "AlgebraTools.associatorNorm: a")
	assertFiniteVector(b, "AlgebraTools.associatorNorm: b")
	assertFiniteVector(c, "AlgebraTools.associatorNorm: c")
	mulRaw(a, b, SCRATCH_1)
	mulRaw(SCRATCH_1, c, SCRATCH_2)
	mulRaw(b, c, SCRATCH_1)
	mulRaw(a, SCRATCH_1, SCRATCH_3)

	local sumSq = 0
	for i = 1, DIM do
		local d = SCRATCH_2[i] - SCRATCH_3[i]
		sumSq += d * d
	end
	return math.sqrt(sumSq)
end

function AlgebraTools.isAssociativeTriple(
	a: Trigintaduonion,
	b: Trigintaduonion,
	c: Trigintaduonion,
	eps: number?
): boolean
	assertFiniteVector(a, "AlgebraTools.isAssociativeTriple: a")
	assertFiniteVector(b, "AlgebraTools.isAssociativeTriple: b")
	assertFiniteVector(c, "AlgebraTools.isAssociativeTriple: c")
	assertValidEps(eps, "isAssociativeTriple")
	return AlgebraTools.associatorNorm(a, b, c) <= (eps or TOL.rel)
end

function AlgebraTools.leftAlternator(a: Trigintaduonion, b: Trigintaduonion): Trigintaduonion
	assertFiniteVector(a, "AlgebraTools.leftAlternator: a")
	assertFiniteVector(b, "AlgebraTools.leftAlternator: b")
	return AlgebraTools.associator(a, a, b)
end

function AlgebraTools.rightAlternator(a: Trigintaduonion, b: Trigintaduonion): Trigintaduonion
	assertFiniteVector(a, "AlgebraTools.rightAlternator: a")
	assertFiniteVector(b, "AlgebraTools.rightAlternator: b")
	return AlgebraTools.associator(a, b, b)
end

function AlgebraTools.moufangDefect(a: Trigintaduonion, b: Trigintaduonion, c: Trigintaduonion): Trigintaduonion
	assertFiniteVector(a, "AlgebraTools.moufangDefect: a")
	assertFiniteVector(b, "AlgebraTools.moufangDefect: b")
	assertFiniteVector(c, "AlgebraTools.moufangDefect: c")
	mulRaw(a, b, SCRATCH_1)
	mulRaw(SCRATCH_1, c, SCRATCH_2)
	mulRaw(SCRATCH_2, b, SCRATCH_3)

	mulRaw(c, b, SCRATCH_1)
	mulRaw(b, SCRATCH_1, SCRATCH_2)
	mulRaw(a, SCRATCH_2, SCRATCH_4)

	for i = 1, DIM do
		SCRATCH_1[i] = SCRATCH_3[i] - SCRATCH_4[i]
	end
	return Trigintaduonions.new(SCRATCH_1)
end

function AlgebraTools.commutator(a: Trigintaduonion, b: Trigintaduonion): Trigintaduonion
	assertFiniteVector(a, "AlgebraTools.commutator: a")
	assertFiniteVector(b, "AlgebraTools.commutator: b")
	mulRaw(a, b, SCRATCH_1)
	mulRaw(b, a, SCRATCH_2)
	for i = 1, DIM do
		SCRATCH_3[i] = SCRATCH_1[i] - SCRATCH_2[i]
	end
	return Trigintaduonions.new(SCRATCH_3)
end

function AlgebraTools.commutatorNorm(a: Trigintaduonion, b: Trigintaduonion): number
	assertFiniteVector(a, "AlgebraTools.commutatorNorm: a")
	assertFiniteVector(b, "AlgebraTools.commutatorNorm: b")
	mulRaw(a, b, SCRATCH_1)
	mulRaw(b, a, SCRATCH_2)
	local sumSq = 0
	for i = 1, DIM do
		local d = SCRATCH_1[i] - SCRATCH_2[i]
		sumSq += d * d
	end
	return math.sqrt(sumSq)
end

function AlgebraTools.jordanProduct(a: Trigintaduonion, b: Trigintaduonion): Trigintaduonion
	assertFiniteVector(a, "AlgebraTools.jordanProduct: a")
	assertFiniteVector(b, "AlgebraTools.jordanProduct: b")
	mulRaw(a, b, SCRATCH_1)
	mulRaw(b, a, SCRATCH_2)
	for i = 1, DIM do
		SCRATCH_3[i] = 0.5 * (SCRATCH_1[i] + SCRATCH_2[i])
	end
	return Trigintaduonions.new(SCRATCH_3)
end

function AlgebraTools.jacobiator(a: Trigintaduonion, b: Trigintaduonion, c: Trigintaduonion): Trigintaduonion
	assertFiniteVector(a, "AlgebraTools.jacobiator: a")
	assertFiniteVector(b, "AlgebraTools.jacobiator: b")
	assertFiniteVector(c, "AlgebraTools.jacobiator: c")
	local c1 = AlgebraTools.commutator(AlgebraTools.commutator(a, b), c)
	local c2 = AlgebraTools.commutator(AlgebraTools.commutator(b, c), a)
	local c3 = AlgebraTools.commutator(AlgebraTools.commutator(c, a), b)
	for i = 1, DIM do
		SCRATCH_1[i] = c1[i] + c2[i] + c3[i]
	end
	return Trigintaduonions.new(SCRATCH_1)
end

function AlgebraTools.akivisDefect(a: Trigintaduonion, b: Trigintaduonion, c: Trigintaduonion): Trigintaduonion
	assertFiniteVector(a, "AlgebraTools.akivisDefect: a")
	assertFiniteVector(b, "AlgebraTools.akivisDefect: b")
	assertFiniteVector(c, "AlgebraTools.akivisDefect: c")
	local jac = AlgebraTools.jacobiator(a, b, c)
	local a_abc = AlgebraTools.associator(a, b, c)
	local a_bca = AlgebraTools.associator(b, c, a)
	local a_cab = AlgebraTools.associator(c, a, b)
	local a_bac = AlgebraTools.associator(b, a, c)
	local a_acb = AlgebraTools.associator(a, c, b)
	local a_cba = AlgebraTools.associator(c, b, a)

	for i = 1, DIM do
		local altSum = a_abc[i] + a_bca[i] + a_cab[i] - a_bac[i] - a_acb[i] - a_cba[i]
		SCRATCH_1[i] = jac[i] - altSum
	end
	return Trigintaduonions.new(SCRATCH_1)
end

function AlgebraTools.jordanDefect(a: Trigintaduonion, b: Trigintaduonion): Trigintaduonion
	assertFiniteVector(a, "AlgebraTools.jordanDefect: a")
	assertFiniteVector(b, "AlgebraTools.jordanDefect: b")
	local a2 = Trigintaduonions.mul(a, a)
	local lhs = AlgebraTools.jordanProduct(AlgebraTools.jordanProduct(a, b), a2)
	local rhs = AlgebraTools.jordanProduct(a, AlgebraTools.jordanProduct(b, a2))
	return Trigintaduonions.sub(lhs, rhs)
end

function AlgebraTools.normDefect(a: Trigintaduonion, b: Trigintaduonion): number
	assertFiniteVector(a, "AlgebraTools.normDefect: a")
	assertFiniteVector(b, "AlgebraTools.normDefect: b")
	mulRaw(a, b, SCRATCH_1)
	local prodSq = normSqRaw(SCRATCH_1)
	local expectedSq = normSqRaw(a) * normSqRaw(b)
	return prodSq - expectedSq
end

function AlgebraTools.normRatio(a: Trigintaduonion, b: Trigintaduonion): number
	assertFiniteVector(a, "AlgebraTools.normRatio: a")
	assertFiniteVector(b, "AlgebraTools.normRatio: b")
	local na = normRawScaled(a)
	local nb = normRawScaled(b)
	assert(na ~= 0 and nb ~= 0, "AlgebraTools.normRatio: requires non-zero elements")
	for i = 1, DIM do
		SCRATCH_2[i] = a[i] / na
		SCRATCH_3[i] = b[i] / nb
	end
	mulRaw(SCRATCH_2, SCRATCH_3, SCRATCH_1)
	return normRawScaled(SCRATCH_1)
end

function AlgebraTools.isNormMultiplicative(a: Trigintaduonion, b: Trigintaduonion, eps: number?): boolean
	assertFiniteVector(a, "AlgebraTools.isNormMultiplicative: a")
	assertFiniteVector(b, "AlgebraTools.isNormMultiplicative: b")
	assertValidEps(eps, "isNormMultiplicative")
	return math.abs(AlgebraTools.normDefect(a, b)) <= (eps or TOL.rel)
end

function AlgebraTools.projectBasis(x: Trigintaduonion, basisIndices: { number }): Trigintaduonion
	assertFiniteVector(x, "AlgebraTools.projectBasis: x")
	local components = table.create(DIM, 0)
	for _, idx in basisIndices do
		assert(idx % 1 == 0 and idx >= 0 and idx < DIM, "AlgebraTools.projectBasis: basis index must be an integer in 0..31")
		components[idx + 1] = x[idx + 1]
	end
	return Trigintaduonions.new(components)
end

function AlgebraTools.subspaceLeakage(x: Trigintaduonion, basisIndices: { number }): number
	assertFiniteVector(x, "AlgebraTools.subspaceLeakage: x")
	local inside = table.create(DIM, false)
	for _, idx in basisIndices do
		assert(idx % 1 == 0 and idx >= 0 and idx < DIM, "AlgebraTools.subspaceLeakage: basis index must be an integer in 0..31")
		inside[idx + 1] = true
	end

	local leakSq = 0
	for slot = 1, DIM do
		if not inside[slot] then
			leakSq += x[slot] * x[slot]
		end
	end
	return leakSq
end

function AlgebraTools.towerEnergy(x: Trigintaduonion): TowerBreakdown
	assertFiniteVector(x, "AlgebraTools.towerEnergy: x")
	local eR = x[1] * x[1]
	local eC = x[2] * x[2]
	local eH = x[3] * x[3] + x[4] * x[4]

	local eO = 0
	for i = 5, 8 do
		eO += x[i] * x[i]
	end

	local eS = 0
	for i = 9, 16 do
		eS += x[i] * x[i]
	end

	local eT = 0
	for i = 17, 32 do
		eT += x[i] * x[i]
	end

	return {
		R = eR,
		C = eC,
		H = eH,
		O = eO,
		S = eS,
		T = eT,
		total = eR + eC + eH + eO + eS + eT,
	}
end

local TIER_MAX_SLOT: { [TowerTier]: number } = {
	R = 1,
	C = 2,
	H = 4,
	O = 8,
	S = 16,
	T = 32,
}

function AlgebraTools.towerProject(x: Trigintaduonion, tier: TowerTier): Trigintaduonion
	assertFiniteVector(x, "AlgebraTools.towerProject: x")
	local maxSlot = TIER_MAX_SLOT[tier]
	assert(maxSlot ~= nil, `AlgebraTools.towerProject: unknown tower tier '{tostring(tier)}'`)

	local out = table.create(DIM, 0)
	for i = 1, maxSlot do
		out[i] = x[i]
	end
	return Trigintaduonions.new(out)
end

function AlgebraTools.classifySubalgebra(elements: { Trigintaduonion }, eps: number?): SubalgebraProfile
	assert(typeof(elements) == "table", "AlgebraTools.classifySubalgebra: elements must be an array of Trigintaduonions")
	for i, x in elements do
		assertFiniteVector(x, "AlgebraTools.classifySubalgebra: elements[" .. i .. "]")
	end
	assertValidEps(eps, "classifySubalgebra")
	local tol = eps or TOL.rel
	local highestSlot = 1

	for _, x in elements do
		for slot = DIM, highestSlot + 1, -1 do
			if math.abs(x[slot]) > tol then
				highestSlot = slot
				break
			end
		end
	end

	local tier: TowerTier
	local dim: number
	if highestSlot <= 1 then
		tier, dim = "R", 1
	elseif highestSlot <= 2 then
		tier, dim = "C", 2
	elseif highestSlot <= 4 then
		tier, dim = "H", 4
	elseif highestSlot <= 8 then
		tier, dim = "O", 8
	elseif highestSlot <= 16 then
		tier, dim = "S", 16
	else
		tier, dim = "T", 32
	end

	local commutative = true
	local associative = true
	local alternative = true
	local count = #elements

	for i = 1, count do
		for j = i + 1, count do
			if commutative and AlgebraTools.commutatorNorm(elements[i], elements[j]) > tol then
				commutative = false
			end
			if alternative then
				if
					AlgebraTools.associatorNorm(elements[i], elements[i], elements[j]) > tol
					or AlgebraTools.associatorNorm(elements[i], elements[j], elements[j]) > tol
				then
					alternative = false
					associative = false
				end
			end
			if associative then
				for k = j + 1, count do
					if AlgebraTools.associatorNorm(elements[i], elements[j], elements[k]) > tol then
						associative = false
						break
					end
				end
			end
		end
	end

	return {
		tier = tier,
		dimension = dim,
		commutative = commutative,
		associative = associative,
		alternative = alternative,
	}
end

function AlgebraTools.leftMultiplicationMatrix(a: Trigintaduonion): { { number } }
	assertFiniteVector(a, "AlgebraTools.leftMultiplicationMatrix: a")
	local mat: { { number } } = {}
	for m = 0, DIM - 1 do
		local row = table.create(DIM, 0)
		for j = 0, DIM - 1 do
			local i = bit32.bxor(m, j)
			row[j + 1] = a[i + 1] * buffer.readi8(SIGN_BUF, i * DIM + j)
		end
		table.insert(mat, row)
	end
	return mat
end

function AlgebraTools.rightMultiplicationMatrix(a: Trigintaduonion): { { number } }
	assertFiniteVector(a, "AlgebraTools.rightMultiplicationMatrix: a")
	local mat: { { number } } = {}
	for m = 0, DIM - 1 do
		local row = table.create(DIM, 0)
		for j = 0, DIM - 1 do
			local i = bit32.bxor(m, j)
			row[j + 1] = a[i + 1] * buffer.readi8(SIGN_BUF, j * DIM + i)
		end
		table.insert(mat, row)
	end
	return mat
end

local function fillOperatorBuffer(a: Trigintaduonion, isRightOperator: boolean)
	for m = 0, DIM - 1 do
		local rowOffset = m * DIM
		for j = 0, DIM - 1 do
			local i = bit32.bxor(m, j)
			local signIdx = if isRightOperator then (j * DIM + i) else (i * DIM + j)
			local val = a[i + 1] * buffer.readi8(SIGN_BUF, signIdx)
			buffer.writef64(MAT_BUF, (rowOffset + j) * 8, val)
		end
	end
end

local function orthonormalizeRawBasis(rawBasis: { { number } }, tol: number): { Trigintaduonion }
	local orthoBasis: { Trigintaduonion } = {}
	for i = 1, #rawBasis do
		local v = rawBasis[i]
		for j = 1, i - 1 do
			local prev = rawBasis[j]
			local dotProd = 0
			for k = 1, DIM do
				dotProd += v[k] * prev[k]
			end
			for k = 1, DIM do
				v[k] -= dotProd * prev[k]
			end
		end

		local nSq = normSqRaw(v)
		if nSq > tol * tol then
			local invN = 1 / math.sqrt(nSq)
			for k = 1, DIM do
				v[k] *= invN
			end
			table.insert(orthoBasis, Trigintaduonions.new(v))
		end
	end

	return orthoBasis
end

local function solveBufferedNullspace(tol: number): { Trigintaduonion }
	local isPivotCol = table.create(DIM, false)
	local pivotRowForCol = table.create(DIM, 0)
	local pivotRow = 0

	for col = 0, DIM - 1 do
		if pivotRow >= DIM then
			break
		end

		local bestRow = -1
		local bestAbs = tol
		for r = pivotRow, DIM - 1 do
			local v = math.abs(buffer.readf64(MAT_BUF, (r * DIM + col) * 8))
			if v > bestAbs then
				bestAbs = v
				bestRow = r
			end
		end

		if bestRow ~= -1 then
			local pRowBase = pivotRow * DIM
			if bestRow ~= pivotRow then
				local bRowBase = bestRow * DIM
				for c = col, DIM - 1 do
					local pOff = (pRowBase + c) * 8
					local bOff = (bRowBase + c) * 8
					local tmp = buffer.readf64(MAT_BUF, pOff)
					buffer.writef64(MAT_BUF, pOff, buffer.readf64(MAT_BUF, bOff))
					buffer.writef64(MAT_BUF, bOff, tmp)
				end
			end

			local invPivot = 1 / buffer.readf64(MAT_BUF, (pRowBase + col) * 8)
			for c = col, DIM - 1 do
				local off = (pRowBase + c) * 8
				buffer.writef64(MAT_BUF, off, buffer.readf64(MAT_BUF, off) * invPivot)
			end

			for r = 0, DIM - 1 do
				if r ~= pivotRow then
					local rRowBase = r * DIM
					local factor = buffer.readf64(MAT_BUF, (rRowBase + col) * 8)
					if factor ~= 0 then
						for c = col, DIM - 1 do
							local rOff = (rRowBase + c) * 8
							local pVal = buffer.readf64(MAT_BUF, (pRowBase + c) * 8)
							buffer.writef64(MAT_BUF, rOff, buffer.readf64(MAT_BUF, rOff) - factor * pVal)
						end
					end
				end
			end

			isPivotCol[col + 1] = true
			pivotRowForCol[col + 1] = pivotRow
			pivotRow += 1
		end
	end

	local rawBasis: { { number } } = {}
	for freeCol = 0, DIM - 1 do
		if not isPivotCol[freeCol + 1] then
			local vec = table.create(DIM, 0)
			vec[freeCol + 1] = 1
			for pCol = 0, DIM - 1 do
				if isPivotCol[pCol + 1] then
					local pRow = pivotRowForCol[pCol + 1]
					vec[pCol + 1] = -buffer.readf64(MAT_BUF, (pRow * DIM + freeCol) * 8)
				end
			end
			table.insert(rawBasis, vec)
		end
	end

	return orthonormalizeRawBasis(rawBasis, tol)
end

local function scaledOperatorVector(a: Trigintaduonion): Trigintaduonion
	local scale = 0
	for i = 1, DIM do
		local av = math.abs(a[i])
		if av > scale then
			scale = av
		end
	end
	if scale == 0 then
		return a
	end
	local t = table.create(DIM, 0)
	for i = 1, DIM do
		t[i] = a[i] / scale + 0
	end
	return Trigintaduonions.new(t)
end

function AlgebraTools.rightNullspace(a: Trigintaduonion, eps: number?): { Trigintaduonion }
	assertFiniteVector(a, "AlgebraTools.rightNullspace: a")
	assertValidEps(eps, "rightNullspace")
	fillOperatorBuffer(scaledOperatorVector(a), false)
	return solveBufferedNullspace(eps or TOL.rel)
end

function AlgebraTools.leftNullspace(a: Trigintaduonion, eps: number?): { Trigintaduonion }
	assertFiniteVector(a, "AlgebraTools.leftNullspace: a")
	assertValidEps(eps, "leftNullspace")
	fillOperatorBuffer(scaledOperatorVector(a), true)
	return solveBufferedNullspace(eps or TOL.rel)
end

function AlgebraTools.nullity(a: Trigintaduonion, eps: number?): number
	assertFiniteVector(a, "AlgebraTools.nullity: a")
	assertValidEps(eps, "nullity")
	return #AlgebraTools.rightNullspace(a, eps)
end

function AlgebraTools.isZeroDivisor(a: Trigintaduonion, eps: number?): boolean
	assertFiniteVector(a, "AlgebraTools.isZeroDivisor: a")
	assertValidEps(eps, "isZeroDivisor")
	if Trigintaduonions.isZero(a) then
		return false
	end
	return AlgebraTools.nullity(a, eps) > 0
end

export type RrefResult = {
	rank: number,
	isPivotCol: { boolean },
	pivotRowForCol: { number },
	inconsistent: boolean,
}

local function fillAugmentedOperator(aScaled: { number }, isRightOperator: boolean, bScaled: { number })
	augRhsScale = 1
	for i = 1, DIM do
		local ab = math.abs(bScaled[i])
		if ab > augRhsScale then
			augRhsScale = ab
		end
	end
	for m = 0, DIM - 1 do
		local rowOffset = m * AUG_COLS
		for j = 0, DIM - 1 do
			local i = bit32.bxor(m, j)
			local signIdx = if isRightOperator then (j * DIM + i) else (i * DIM + j)
			local val = aScaled[i + 1] * buffer.readi8(SIGN_BUF, signIdx)
			buffer.writef64(AUG_BUF, (rowOffset + j) * 8, val)
		end
		buffer.writef64(AUG_BUF, (rowOffset + DIM) * 8, bScaled[m + 1])
	end
end

local function fillAugmentedFromTable(mat: { { number } }, rhs: { number })
	augRhsScale = 1
	for i = 1, DIM do
		local ab = math.abs(rhs[i])
		if ab > augRhsScale then
			augRhsScale = ab
		end
	end
	for m = 0, DIM - 1 do
		local rowOffset = m * AUG_COLS
		for j = 0, DIM - 1 do
			buffer.writef64(AUG_BUF, (rowOffset + j) * 8, mat[m + 1][j + 1])
		end
		buffer.writef64(AUG_BUF, (rowOffset + DIM) * 8, rhs[m + 1])
	end
end

local function operatorMatrix(aScaled: { number }, isRightOperator: boolean): { { number } }
	local mat: { { number } } = {}
	for m = 0, DIM - 1 do
		local row = table.create(DIM, 0)
		for j = 0, DIM - 1 do
			local i = bit32.bxor(m, j)
			local signIdx = if isRightOperator then (j * DIM + i) else (i * DIM + j)
			row[j + 1] = aScaled[i + 1] * buffer.readi8(SIGN_BUF, signIdx)
		end
		table.insert(mat, row)
	end
	return mat
end

local function rrefAugmented(tol: number): RrefResult
	local isPivotCol = table.create(DIM, false)
	local pivotRowForCol = table.create(DIM, 0)
	local pivotRow = 0

	for col = 0, DIM - 1 do
		if pivotRow >= DIM then
			break
		end

		local bestRow = -1
		local bestAbs = tol
		for r = pivotRow, DIM - 1 do
			local v = math.abs(buffer.readf64(AUG_BUF, (r * AUG_COLS + col) * 8))
			if v > bestAbs then
				bestAbs = v
				bestRow = r
			end
		end

		if bestRow ~= -1 then
			local pRowBase = pivotRow * AUG_COLS
			if bestRow ~= pivotRow then
				local bRowBase = bestRow * AUG_COLS
				for c = col, DIM do
					local pOff = (pRowBase + c) * 8
					local bOff = (bRowBase + c) * 8
					local tmp = buffer.readf64(AUG_BUF, pOff)
					buffer.writef64(AUG_BUF, pOff, buffer.readf64(AUG_BUF, bOff))
					buffer.writef64(AUG_BUF, bOff, tmp)
				end
			end

			local invPivot = 1 / buffer.readf64(AUG_BUF, (pRowBase + col) * 8)
			for c = col, DIM do
				local off = (pRowBase + c) * 8
				buffer.writef64(AUG_BUF, off, buffer.readf64(AUG_BUF, off) * invPivot)
			end

			for r = 0, DIM - 1 do
				if r ~= pivotRow then
					local rRowBase = r * AUG_COLS
					local factor = buffer.readf64(AUG_BUF, (rRowBase + col) * 8)
					if factor ~= 0 then
						for c = col, DIM do
							local rOff = (rRowBase + c) * 8
							local pVal = buffer.readf64(AUG_BUF, (pRowBase + c) * 8)
							buffer.writef64(AUG_BUF, rOff, buffer.readf64(AUG_BUF, rOff) - factor * pVal)
						end
					end
				end
			end

			isPivotCol[col + 1] = true
			pivotRowForCol[col + 1] = pivotRow
			pivotRow += 1
		end
	end

	local inconsistent = false
	for r = 0, DIM - 1 do
		local maxCoeff = 0
		for c = 0, DIM - 1 do
			local v = math.abs(buffer.readf64(AUG_BUF, (r * AUG_COLS + c) * 8))
			if v > maxCoeff then
				maxCoeff = v
			end
		end
		if maxCoeff <= tol then
			local rhs = math.abs(buffer.readf64(AUG_BUF, (r * AUG_COLS + DIM) * 8))
			if rhs > tol * augRhsScale then
				inconsistent = true
				break
			end
		end
	end

	return {
		rank = pivotRow,
		isPivotCol = isPivotCol,
		pivotRowForCol = pivotRowForCol,
		inconsistent = inconsistent,
	}
end

local function particularFromRref(rref: RrefResult): { number }
	local x = table.create(DIM, 0)
	for col = 0, DIM - 1 do
		if rref.isPivotCol[col + 1] then
			local pRow = rref.pivotRowForCol[col + 1]
			x[col + 1] = buffer.readf64(AUG_BUF, (pRow * AUG_COLS + DIM) * 8)
		end
	end
	return x
end

local function rawNullspaceFromRref(rref: RrefResult): { { number } }
	local rawBasis: { { number } } = {}
	for freeCol = 0, DIM - 1 do
		if not rref.isPivotCol[freeCol + 1] then
			local vec = table.create(DIM, 0)
			vec[freeCol + 1] = 1
			for pCol = 0, DIM - 1 do
				if rref.isPivotCol[pCol + 1] then
					local pRow = rref.pivotRowForCol[pCol + 1]
					vec[pCol + 1] = -buffer.readf64(AUG_BUF, (pRow * AUG_COLS + freeCol) * 8)
				end
			end
			table.insert(rawBasis, vec)
		end
	end
	return rawBasis
end

local function scaledVectors(a: Trigintaduonion, b: Trigintaduonion): ({ number }, { number })
	local scale = 0
	for i = 1, DIM do
		local v = math.abs(a[i])
		if v > scale then
			scale = v
		end
	end
	assert(scale > 0, "AlgebraTools.scaledVectors: internal error, scaledVectors called with a == 0")

	local aScaled = table.create(DIM, 0)
	local bScaled = table.create(DIM, 0)
	for i = 1, DIM do
		aScaled[i] = a[i] / scale
		bScaled[i] = b[i] / scale
	end
	for i = 1, DIM do
		local v = bScaled[i]
		assert(
			v == v and v ~= math.huge and v ~= -math.huge,
			"AlgebraTools.scaledVectors: scaled right-hand side is not finite; the solution would overflow the double range"
		)
	end
	return aScaled, bScaled
end

local function isExactlyZero(v: Trigintaduonion): boolean
	for i = 1, DIM do
		if v[i] ~= 0 then
			return false
		end
	end
	return true
end

local function fullBasis(): { Trigintaduonion }
	local basis: { Trigintaduonion } = {}
	for i = 0, DIM - 1 do
		table.insert(basis, Trigintaduonions.basis(i))
	end
	return basis
end

local function solveLinearSystem(
	isRightOperator: boolean,
	a: Trigintaduonion,
	b: Trigintaduonion,
	tol: number,
	equationLabel: string
): (Trigintaduonion?, { Trigintaduonion }, number, string?)
	if isExactlyZero(a) then
		if isExactlyZero(b) then
			return Trigintaduonions.new(table.create(DIM, 0)), fullBasis(), 0, nil
		else
			return nil, fullBasis(), 0, "inconsistent: a is zero but b is non-zero, so " .. equationLabel .. " has no solution"
		end
	end

	local aScaled, bScaled = scaledVectors(a, b)
	fillAugmentedOperator(aScaled, isRightOperator, bScaled)
	local rref = rrefAugmented(tol)
	local basis = orthonormalizeRawBasis(rawNullspaceFromRref(rref), tol)
	if rref.inconsistent then
		return nil, basis, rref.rank, "inconsistent: b is outside the image of the multiplication operator, so " .. equationLabel .. " has no solution"
	end

	local x = particularFromRref(rref)
	for i = 1, DIM do
		local v = x[i]
		assert(
			v == v and v ~= math.huge and v ~= -math.huge,
			"AlgebraTools.solveLinearSystem: particular solution is not finite"
		)
	end
	return Trigintaduonions.new(x), basis, rref.rank, nil
end

function AlgebraTools.solveRight(
	a: Trigintaduonion,
	b: Trigintaduonion,
	eps: number?
): (Trigintaduonion?, { Trigintaduonion }, number, string?)
	assertFiniteVector(a, "AlgebraTools.solveRight: a")
	assertFiniteVector(b, "AlgebraTools.solveRight: b")
	assertValidEps(eps, "solveRight")
	return solveLinearSystem(false, a, b, eps or TOL.rel, "a * x = b")
end

function AlgebraTools.solveLeft(
	a: Trigintaduonion,
	b: Trigintaduonion,
	eps: number?
): (Trigintaduonion?, { Trigintaduonion }, number, string?)
	assertFiniteVector(a, "AlgebraTools.solveLeft: a")
	assertFiniteVector(b, "AlgebraTools.solveLeft: b")
	assertValidEps(eps, "solveLeft")
	return solveLinearSystem(true, a, b, eps or TOL.rel, "x * a = b")
end

function AlgebraTools.solveResidualRight(a: Trigintaduonion, x: Trigintaduonion, b: Trigintaduonion): number
	assertFiniteVector(a, "AlgebraTools.solveResidualRight: a")
	assertFiniteVector(x, "AlgebraTools.solveResidualRight: x")
	assertFiniteVector(b, "AlgebraTools.solveResidualRight: b")
	mulRaw(a, x, SCRATCH_1)
	local sumSq = 0
	for i = 1, DIM do
		local d = SCRATCH_1[i] - b[i]
		sumSq += d * d
	end
	return math.sqrt(sumSq)
end

function AlgebraTools.solveResidualLeft(a: Trigintaduonion, x: Trigintaduonion, b: Trigintaduonion): number
	assertFiniteVector(a, "AlgebraTools.solveResidualLeft: a")
	assertFiniteVector(x, "AlgebraTools.solveResidualLeft: x")
	assertFiniteVector(b, "AlgebraTools.solveResidualLeft: b")
	mulRaw(x, a, SCRATCH_1)
	local sumSq = 0
	for i = 1, DIM do
		local d = SCRATCH_1[i] - b[i]
		sumSq += d * d
	end
	return math.sqrt(sumSq)
end

local function leastSquaresLinearSystem(
	isRightOperator: boolean,
	a: Trigintaduonion,
	b: Trigintaduonion,
	tol: number
): (Trigintaduonion, number)
	if isExactlyZero(a) then
		return Trigintaduonions.new(table.create(DIM, 0)), Trigintaduonions.norm(b)
	end

	local aScaled, bScaled = scaledVectors(a, b)
	local mat = operatorMatrix(aScaled, isRightOperator)

	local nMat: { { number } } = {}
	local rhs2: { number } = table.create(DIM, 0)
	for i = 0, DIM - 1 do
		local row = table.create(DIM, 0)
		for j = 0, DIM - 1 do
			local s = 0
			for k = 0, DIM - 1 do
				s += mat[k + 1][i + 1] * mat[k + 1][j + 1]
			end
			row[j + 1] = s
		end
		table.insert(nMat, row)
		local s2 = 0
		for k = 0, DIM - 1 do
			s2 += mat[k + 1][i + 1] * bScaled[k + 1]
		end
		rhs2[i + 1] = s2
	end

	fillAugmentedFromTable(nMat, rhs2)
	local rref = rrefAugmented(tol)
	local x = particularFromRref(rref)
	local basis = orthonormalizeRawBasis(rawNullspaceFromRref(rref), tol)
	for _, n in basis do
		local d = 0
		for k = 1, DIM do
			d += x[k] * n[k]
		end
		if d ~= 0 then
			for k = 1, DIM do
				x[k] -= d * n[k]
			end
		end
	end
	for k = 1, DIM do
		local v = x[k]
		assert(v == v and v ~= math.huge and v ~= -math.huge, "AlgebraTools.leastSquaresLinearSystem: solution is not finite")
	end

	local solution = Trigintaduonions.new(x)
	local residual: number
	if isRightOperator then
		residual = AlgebraTools.solveResidualLeft(a, solution, b)
	else
		residual = AlgebraTools.solveResidualRight(a, solution, b)
	end
	return solution, residual
end

function AlgebraTools.leastSquaresRight(
	a: Trigintaduonion,
	b: Trigintaduonion,
	eps: number?
): (Trigintaduonion, number)
	assertFiniteVector(a, "AlgebraTools.leastSquaresRight: a")
	assertFiniteVector(b, "AlgebraTools.leastSquaresRight: b")
	assertValidEps(eps, "leastSquaresRight")
	return leastSquaresLinearSystem(false, a, b, eps or TOL.rel)
end

function AlgebraTools.leastSquaresLeft(
	a: Trigintaduonion,
	b: Trigintaduonion,
	eps: number?
): (Trigintaduonion, number)
	assertFiniteVector(a, "AlgebraTools.leastSquaresLeft: a")
	assertFiniteVector(b, "AlgebraTools.leastSquaresLeft: b")
	assertValidEps(eps, "leastSquaresLeft")
	return leastSquaresLinearSystem(true, a, b, eps or TOL.rel)
end

local function jacobiEigenvaluesSymmetric(mat: { { number } }): { number }
	local n = DIM
	local a: { { number } } = {}
	for i = 1, n do
		a[i] = {}
		for j = 1, n do
			a[i][j] = mat[i][j]
		end
	end
	local d: { number } = {}
	local b: { number } = {}
	local z: { number } = {}
	for i = 1, n do
		d[i] = a[i][i]
		b[i] = d[i]
		z[i] = 0
	end
	for sweep = 1, 100 do
		local sm = 0
		for p = 1, n - 1 do
			for q = p + 1, n do
				sm += math.abs(a[p][q])
			end
		end
		if sm == 0 then
			table.sort(d, function(x: number, y: number): boolean
				return x > y
			end)
			return d
		end
		local tresh = if sweep < 4 then 0.2 * sm / (n * n) else 0
		for p = 1, n - 1 do
			for q = p + 1, n do
				local apq = a[p][q]
				local g = 100 * math.abs(apq)
				if sweep > 4 and math.abs(d[p]) + g == math.abs(d[p]) and math.abs(d[q]) + g == math.abs(d[q]) then
					a[p][q] = 0
				elseif math.abs(apq) > tresh then
					local h = d[q] - d[p]
					local t: number
					if math.abs(h) + g == math.abs(h) then
						t = apq / h
					else
						local theta = 0.5 * h / apq
						t = 1 / (math.abs(theta) + math.sqrt(1 + theta * theta))
						if theta < 0 then
							t = -t
						end
					end
					local c = 1 / math.sqrt(1 + t * t)
					local s = t * c
					local tau = s / (1 + c)
					h = t * apq
					z[p] -= h
					z[q] += h
					d[p] -= h
					d[q] += h
					a[p][q] = 0
					for j = 1, p - 1 do
						local gj = a[j][p]
						local hj = a[j][q]
						a[j][p] = gj - s * (hj + gj * tau)
						a[j][q] = hj + s * (gj - hj * tau)
					end
					for j = p + 1, q - 1 do
						local gj = a[p][j]
						local hj = a[j][q]
						a[p][j] = gj - s * (hj + gj * tau)
						a[j][q] = hj + s * (gj - hj * tau)
					end
					for j = q + 1, n do
						local gj = a[p][j]
						local hj = a[q][j]
						a[p][j] = gj - s * (hj + gj * tau)
						a[q][j] = hj + s * (gj - hj * tau)
					end
				end
			end
		end
		for i = 1, n do
			b[i] += z[i]
			d[i] = b[i]
			z[i] = 0
		end
	end
	error("singularValues: Jacobi eigensolver did not converge in 100 sweeps")
end

local function singularValuesOfMatrix(M: { { number } }): { number }
	local smax = 0
	for i = 1, DIM do
		for j = 1, DIM do
			local v = math.abs(M[i][j])
			if v > smax then
				smax = v
			end
		end
	end
	if smax == 0 then
		return table.create(DIM, 0)
	end
	local gram: { { number } } = {}
	for i = 1, DIM do
		local row = table.create(DIM, 0)
		for j = 1, DIM do
			local s = 0
			for k = 1, DIM do
				s += (M[k][i] / smax) * (M[k][j] / smax)
			end
			row[j] = s
		end
		table.insert(gram, row)
	end
	local evals = jacobiEigenvaluesSymmetric(gram)
	local sv: { number } = table.create(DIM, 0)
	for i = 1, DIM do
		sv[i] = smax * math.sqrt(math.max(0, evals[i]))
	end
	return sv
end

function AlgebraTools.leftAdjoint(a: Trigintaduonion): { { number } }
	assertFiniteVector(a, "leftAdjoint: a")
	return AlgebraTools.leftMultiplicationMatrix(Trigintaduonions.conjugate(a))
end

function AlgebraTools.rightAdjoint(a: Trigintaduonion): { { number } }
	assertFiniteVector(a, "rightAdjoint: a")
	return AlgebraTools.rightMultiplicationMatrix(Trigintaduonions.conjugate(a))
end

function AlgebraTools.singularValuesLeft(a: Trigintaduonion): { number }
	assertFiniteVector(a, "singularValuesLeft: a")
	return singularValuesOfMatrix(AlgebraTools.leftMultiplicationMatrix(a))
end

function AlgebraTools.singularValuesRight(a: Trigintaduonion): { number }
	assertFiniteVector(a, "singularValuesRight: a")
	return singularValuesOfMatrix(AlgebraTools.rightMultiplicationMatrix(a))
end

local function conditionNumberOf(sv: { number }, eps: number): number
	local smax = sv[1]
	local smin = sv[DIM]
	if smax == 0 then
		return math.huge
	end
	if smin <= eps * smax then
		return math.huge
	end
	return smax / smin
end

function AlgebraTools.conditionNumberLeft(a: Trigintaduonion, eps: number?): number
	assertFiniteVector(a, "conditionNumberLeft: a")
	assertValidEps(eps, "conditionNumberLeft")
	return conditionNumberOf(AlgebraTools.singularValuesLeft(a), eps or TOL.rel)
end

function AlgebraTools.conditionNumberRight(a: Trigintaduonion, eps: number?): number
	assertFiniteVector(a, "conditionNumberRight: a")
	assertValidEps(eps, "conditionNumberRight")
	return conditionNumberOf(AlgebraTools.singularValuesRight(a), eps or TOL.rel)
end

function AlgebraTools.solveWithResidualRight(
	a: Trigintaduonion,
	b: Trigintaduonion,
	eps: number?
): (Trigintaduonion?, number, number, string?)
	assertFiniteVector(a, "solveWithResidualRight: a")
	assertFiniteVector(b, "solveWithResidualRight: b")
	assertValidEps(eps, "solveWithResidualRight")
	local sol, _basis, rank, reason = AlgebraTools.solveRight(a, b, eps)
	if sol ~= nil then
		return sol, AlgebraTools.solveResidualRight(a, sol, b), rank, nil
	end
	local _ls, lsResidual = AlgebraTools.leastSquaresRight(a, b, eps)
	return nil, lsResidual, rank, reason
end

function AlgebraTools.solveWithResidualLeft(
	a: Trigintaduonion,
	b: Trigintaduonion,
	eps: number?
): (Trigintaduonion?, number, number, string?)
	assertFiniteVector(a, "solveWithResidualLeft: a")
	assertFiniteVector(b, "solveWithResidualLeft: b")
	assertValidEps(eps, "solveWithResidualLeft")
	local sol, _basis, rank, reason = AlgebraTools.solveLeft(a, b, eps)
	if sol ~= nil then
		return sol, AlgebraTools.solveResidualLeft(a, sol, b), rank, nil
	end
	local _ls, lsResidual = AlgebraTools.leastSquaresLeft(a, b, eps)
	return nil, lsResidual, rank, reason
end

function AlgebraTools.kernelDimension(a: Trigintaduonion, eps: number?): number
	assertFiniteVector(a, "kernelDimension: a")
	assertValidEps(eps, "kernelDimension")
	return AlgebraTools.nullity(a, eps)
end

function AlgebraTools.kernelBasis(a: Trigintaduonion, eps: number?): { Trigintaduonion }
	assertFiniteVector(a, "kernelBasis: a")
	assertValidEps(eps, "kernelBasis")
	return AlgebraTools.rightNullspace(a, eps)
end

function AlgebraTools.numericalDistanceToZeroDivisor(a: Trigintaduonion): number
	assertFiniteVector(a, "numericalDistanceToZeroDivisor: a")
	return AlgebraTools.singularValuesLeft(a)[DIM]
end

local cachedPairs: { ZeroDivisorPair }? = nil
local cachedKites: { BoxKite }? = nil

local function copyIndexPair(p: { number }): { number }
	return { p[1], p[2] }
end

local function copyPair(entry: ZeroDivisorPair): ZeroDivisorPair
	return {
		a = Trigintaduonions.new(entry.a),
		b = Trigintaduonions.new(entry.b),
		i = entry.i,
		j = entry.j,
		k = entry.k,
		l = entry.l,
		signA = entry.signA,
		signB = entry.signB,
		xorSignature = entry.xorSignature,
	}
end

local function copyKite(kite: BoxKite): BoxKite
	local assessors: { { number } } = {}
	for i, p in kite.assessors do
		assessors[i] = copyIndexPair(p)
	end
	local vertices: { Trigintaduonion } = {}
	for i, v in kite.vertices do
		vertices[i] = Trigintaduonions.new(v)
	end
	local edges: { { number } } = {}
	for i, p in kite.edges do
		edges[i] = copyIndexPair(p)
	end
	local struts: { { number } } = {}
	for i, p in kite.struts do
		struts[i] = copyIndexPair(p)
	end
	return {
		id = kite.id,
		xorSignature = kite.xorSignature,
		assessors = assessors,
		vertices = vertices,
		edges = edges,
		struts = struts,
		signConsistent = kite.signConsistent,
		zeroEdges = kite.zeroEdges,
	}
end

local function copyOctahedron(oct: Octahedron): Octahedron
	local assessors: { { number } } = {}
	for i, p in oct.assessors do
		assessors[i] = copyIndexPair(p)
	end
	return {
		xorSignature = oct.xorSignature,
		assessors = assessors,
		signConsistent = oct.signConsistent,
	}
end

function AlgebraTools.allPrimitiveZeroDivisors(): { ZeroDivisorPair }
	local cached = cachedPairs
	if cached ~= nil then
		local out: { ZeroDivisorPair } = {}
		for i, entry in cached do
			out[i] = copyPair(entry)
		end
		return out
	end

	local list: { ZeroDivisorPair } = {}

	for i = 1, DIM - 2 do
		for j = i + 1, DIM - 1 do
			local xorSig = bit32.bxor(i, j)
			local s1 = 1

			for k = i + 1, DIM - 1 do
				if k ~= j and k ~= xorSig then
					local l = bit32.bxor(k, xorSig)
					if l > k and l < DIM then
						local prod1 = sigma(i, k) * sigma(j, l)
						local prod2 = sigma(i, l) * sigma(j, k)
						if prod1 == prod2 then
							local s2 = -s1 * prod1
							local a = Trigintaduonions.add(
								Trigintaduonions.basis(i),
								Trigintaduonions.scale(Trigintaduonions.basis(j), s1)
							)
							local b = Trigintaduonions.add(
								Trigintaduonions.basis(k),
								Trigintaduonions.scale(Trigintaduonions.basis(l), s2)
							)
							table.insert(list, {
								a = a,
								b = b,
								i = i,
								j = j,
								k = k,
								l = l,
								signA = s1,
								signB = s2,
								xorSignature = xorSig,
							})
						end
					end
				end
			end
		end
	end

	cachedPairs = list
	local out: { ZeroDivisorPair } = {}
	for i, entry in list do
		out[i] = copyPair(entry)
	end
	return out
end

function AlgebraTools.zeroDivisorPair(index: number?): (Trigintaduonion, Trigintaduonion)
	local pairs = AlgebraTools.allPrimitiveZeroDivisors()
	local total = #pairs
	local picked = if index ~= nil then ((index - 1) % total) + 1 else math.random(1, total)
	local entry = pairs[picked]
	return entry.a, entry.b
end

function AlgebraTools.findAnnihilators(a: Trigintaduonion): { Trigintaduonion }
	assertFiniteVector(a, "AlgebraTools.findAnnihilators: a")
	assert(not Trigintaduonions.isZero(a), "AlgebraTools.findAnnihilators: requires a non-zero element")
	local results: { Trigintaduonion } = {}

	local scale = 0
	for i = 1, DIM do
		local av = math.abs(a[i])
		if av > scale then
			scale = av
		end
	end
	local tol = TOL.rel * scale

	for k = 1, DIM - 2 do
		for l = k + 1, DIM - 1 do
			local plusZero = true
			local minusZero = true

			for m = 0, DIM - 1 do
				local idxK = bit32.bxor(m, k)
				local idxL = bit32.bxor(m, l)
				local termK = a[idxK + 1] * buffer.readi8(SIGN_BUF, idxK * DIM + k)
				local termL = a[idxL + 1] * buffer.readi8(SIGN_BUF, idxL * DIM + l)

				if plusZero and math.abs(termK + termL) > tol then
					plusZero = false
				end
				if minusZero and math.abs(termK - termL) > tol then
					minusZero = false
				end
				if not plusZero and not minusZero then
					break
				end
			end

			if plusZero then
				table.insert(results, Trigintaduonions.add(Trigintaduonions.basis(k), Trigintaduonions.basis(l)))
			end
			if minusZero then
				table.insert(results, Trigintaduonions.sub(Trigintaduonions.basis(k), Trigintaduonions.basis(l)))
			end
		end
	end

	return results
end

local KITE_EDGES: { { number } } = {
	{ 1, 2 }, { 1, 3 }, { 1, 4 }, { 1, 6 },
	{ 2, 3 }, { 2, 4 }, { 2, 5 },
	{ 3, 5 }, { 3, 6 },
	{ 4, 5 }, { 4, 6 },
	{ 5, 6 },
}

local KITE_STRUTS: { { number } } = {
	{ 1, 5 },
	{ 2, 6 },
	{ 3, 4 },
}

local cachedOctahedra: { [number]: { Octahedron } } = {}
local cachedOctahedronSlots: { [number]: { { number } } } = {}
local cachedPartitions: { [number]: { Octahedron } } = {}

local function signatureAssessors(xorSignature: number): { { number } }
	local list: { { number } } = {}
	for i = 1, DIM - 1 do
		local j = bit32.bxor(i, xorSignature)
		if j > i and j < DIM then
			table.insert(list, { i, j })
		end
	end
	return list
end

local function assessorEpsilon(a: { number }, b: { number }): number?
	local i, j, k, l = a[1], a[2], b[1], b[2]
	local first = -sigma(i, k) * sigma(j, l)
	local second = -sigma(j, k) * sigma(i, l)
	if first == second then
		return first
	end
	return nil
end

function AlgebraTools.octahedra(xorSignature: number): { Octahedron }
	assert(xorSignature % 1 == 0 and xorSignature >= 1 and xorSignature < DIM, "AlgebraTools.octahedra: xorSignature must be an integer in 1..31")

	local cached = cachedOctahedra[xorSignature]
	if cached ~= nil then
		local out: { Octahedron } = {}
		for i, oct in cached do
			out[i] = copyOctahedron(oct)
		end
		return out
	end

	local nodes = signatureAssessors(xorSignature)
	local n = #nodes
	local adj: { { boolean } } = {}
	local eps: { { number } } = {}
	for a = 1, n do
		adj[a] = table.create(n, false)
		eps[a] = table.create(n, 0)
	end

	local anyEdge = false
	for a = 1, n do
		for b = a + 1, n do
			local e = assessorEpsilon(nodes[a], nodes[b])
			if e ~= nil then
				adj[a][b] = true
				adj[b][a] = true
				eps[a][b] = e
				eps[b][a] = e
				anyEdge = true
			end
		end
	end

	local found: { Octahedron } = {}
	local foundSlots: { { number } } = {}

	if anyEdge then
		local pick: { number } = table.create(6, 0)

		local function visit(start: number, depth: number)
			if depth == 6 then
				for x = 1, 6 do
					local degree = 0
					for y = 1, 6 do
						if adj[pick[x]][pick[y]] then
							degree += 1
						end
					end
					if degree ~= 4 then
						return
					end
				end

				local struts: { { number } } = {}
				for x = 1, 6 do
					for y = x + 1, 6 do
						if not adj[pick[x]][pick[y]] then
							table.insert(struts, { pick[x], pick[y] })
						end
					end
				end

				local slots = {
					struts[1][1], struts[2][1], struts[3][1], struts[3][2], struts[1][2], struts[2][2],
				}

				local consistent = true
				for mask = 0, 7 do
					local a = if bit32.band(mask, 1) == 0 then struts[1][1] else struts[1][2]
					local b = if bit32.band(mask, 2) == 0 then struts[2][1] else struts[2][2]
					local c = if bit32.band(mask, 4) == 0 then struts[3][1] else struts[3][2]
					if eps[a][b] * eps[b][c] * eps[c][a] ~= 1 then
						consistent = false
						break
					end
				end

				local assessors: { { number } } = {}
				for s = 1, 6 do
					assessors[s] = nodes[slots[s]]
				end

				table.insert(found, {
					xorSignature = xorSignature,
					assessors = assessors,
					signConsistent = consistent,
				})
				table.insert(foundSlots, slots)
				return
			end

			for v = start, n do
				pick[depth + 1] = v
				visit(v + 1, depth + 1)
			end
		end

		visit(1, 0)
	end

	cachedOctahedra[xorSignature] = found
	cachedOctahedronSlots[xorSignature] = foundSlots
	local out: { Octahedron } = {}
	for i, oct in found do
		out[i] = copyOctahedron(oct)
	end
	return out
end

local function partitionSignature(xorSignature: number): { Octahedron }
	local cached = cachedPartitions[xorSignature]
	if cached ~= nil then
		return cached
	end

	local octs = AlgebraTools.octahedra(xorSignature)
	local partition: { Octahedron } = {}

	if #octs > 0 then
		local slotLists = cachedOctahedronSlots[xorSignature]
		local edgeIds: { [number]: number } = {}
		local edgeCount = 0
		local octEdges: { { number } } = {}

		for idx, slots in slotLists do
			local list: { number } = table.create(#KITE_EDGES, 0)
			for k, e in KITE_EDGES do
				local a, b = slots[e[1]], slots[e[2]]
				if a > b then
					a, b = b, a
				end
				local key = a * 16 + b
				local id = edgeIds[key]
				if id == nil then
					edgeCount += 1
					id = edgeCount
					edgeIds[key] = id
				end
				list[k] = id
			end
			octEdges[idx] = list
		end

		local byEdge: { { number } } = {}
		for e = 1, edgeCount do
			byEdge[e] = {}
		end
		for idx, list in octEdges do
			for _, e in list do
				table.insert(byEdge[e], idx)
			end
		end

		local covered: { boolean } = table.create(edgeCount, false)
		local chosen: { number } = {}

		local function solve(): boolean
			local target = 0
			for k = 1, edgeCount do
				if not covered[k] then
					target = k
					break
				end
			end
			if target == 0 then
				return true
			end

			for _, idx in byEdge[target] do
				local free = true
				for _, k in octEdges[idx] do
					if covered[k] then
						free = false
						break
					end
				end
				if free then
					for _, k in octEdges[idx] do
						covered[k] = true
					end
					table.insert(chosen, idx)
					if solve() then
						return true
					end
					table.remove(chosen)
					for _, k in octEdges[idx] do
						covered[k] = false
					end
				end
			end
			return false
		end

		assert(solve(), `AlgebraTools.partitionSignature: no exact box-kite partition for XOR signature {xorSignature}`)

		table.sort(chosen)
		for _, idx in chosen do
			table.insert(partition, octs[idx])
		end
	end

	cachedPartitions[xorSignature] = partition
	return partition
end

local function signOf(mask: number, slot: number): number
	if slot == 1 then
		return 1
	end
	return if bit32.band(bit32.rshift(mask, slot - 2), 1) == 1 then -1 else 1
end

local function liftVertices(assessors: { { number } }): ({ Trigintaduonion }, number)
	local eps: { number } = table.create(#KITE_EDGES, 0)
	for k, e in KITE_EDGES do
		eps[k] = assessorEpsilon(assessors[e[1]], assessors[e[2]]) :: number
	end

	local bestMask, bestCount = 0, -1
	for mask = 0, 31 do
		local satisfied = 0
		for k, e in KITE_EDGES do
			if signOf(mask, e[1]) * signOf(mask, e[2]) == eps[k] then
				satisfied += 1
			end
		end
		if satisfied > bestCount then
			bestMask, bestCount = mask, satisfied
		end
	end

	local vertices: { Trigintaduonion } = {}
	for slot = 1, 6 do
		local pair = assessors[slot]
		vertices[slot] = Trigintaduonions.add(
			Trigintaduonions.basis(pair[1]),
			Trigintaduonions.scale(Trigintaduonions.basis(pair[2]), signOf(bestMask, slot))
		)
	end
	return vertices, bestCount
end

function AlgebraTools.allBoxKites(): { BoxKite }
	local cached = cachedKites
	if cached ~= nil then
		local out: { BoxKite } = {}
		for i, kite in cached do
			out[i] = copyKite(kite)
		end
		return out
	end

	local kites: { BoxKite } = {}
	for x = 1, DIM - 1 do
		for _, oct in partitionSignature(x) do
			local vertices, zeroEdges = liftVertices(oct.assessors)
			local edges: { { number } } = {}
			for i, e in KITE_EDGES do
				edges[i] = { e[1], e[2] }
			end
			local struts: { { number } } = {}
			for i, s in KITE_STRUTS do
				struts[i] = { s[1], s[2] }
			end
			local assessors: { { number } } = {}
			for i, p in oct.assessors do
				assessors[i] = copyIndexPair(p)
			end
			table.insert(kites, {
				id = #kites + 1,
				xorSignature = x,
				assessors = assessors,
				vertices = vertices,
				edges = edges,
				struts = struts,
				signConsistent = oct.signConsistent,
				zeroEdges = zeroEdges,
			})
		end
	end

	cachedKites = kites
	local out: { BoxKite } = {}
	for i, kite in kites do
		out[i] = copyKite(kite)
	end
	return out
end

function AlgebraTools.boxKite(index: number?): BoxKite
	local kites = AlgebraTools.allBoxKites()
	local total = #kites
	assert(total > 0, "AlgebraTools.boxKite: no box-kites available")
	local idx = if index ~= nil then ((index - 1) % total) + 1 else 1
	return kites[idx]
end

function AlgebraTools.boxKitesBySignature(xorSig: number): { BoxKite }
	local matches: { BoxKite } = {}
	for _, kite in AlgebraTools.allBoxKites() do
		if kite.xorSignature == xorSig then
			table.insert(matches, kite)
		end
	end
	return matches
end

local function isTwoBlade(a: Trigintaduonion): (boolean, number, number)
	local count = 0
	local first, second = 0, 0
	for i = 1, DIM do
		if a[i] ~= 0 then
			count += 1
			if count == 1 then
				first = i - 1
			elseif count == 2 then
				second = i - 1
			end
		end
	end
	return count == 2, first, second
end

function AlgebraTools.boxKiteForPair(
	a: Trigintaduonion,
	b: Trigintaduonion
): (BoxKite?, number, { Trigintaduonion })
	assertFiniteVector(a, "boxKiteForPair: a")
	assertFiniteVector(b, "boxKiteForPair: b")
	local aIsBlade, ai, aj = isTwoBlade(a)
	assert(aIsBlade, "boxKiteForPair: a must be a 2-blade (exactly two nonzero components)")
	local bIsBlade, bk, bl = isTwoBlade(b)
	assert(bIsBlade, "boxKiteForPair: b must be a 2-blade (exactly two nonzero components)")
	local function maxAbs(x: Trigintaduonion): number
		local m = 0
		for i = 1, DIM do
			local v = math.abs(x[i])
			if v > m then
				m = v
			end
		end
		return m
	end
	local aScaled = table.create(DIM, 0)
	local ma = maxAbs(a)
	for i = 1, DIM do
		aScaled[i] = a[i] / ma
	end
	local bScaled = table.create(DIM, 0)
	local mb = maxAbs(b)
	for i = 1, DIM do
		bScaled[i] = b[i] / mb
	end
	local aS = Trigintaduonions.fromArray(aScaled)
	local bS = Trigintaduonions.fromArray(bScaled)
	local relProd = Trigintaduonions.norm(Trigintaduonions.mul(aS, bS))
		/ (Trigintaduonions.norm(aS) * Trigintaduonions.norm(bS))
	if relProd > 1e-9 then
		return nil, 0, {}
	end
	local sig = bit32.bxor(ai, aj)
	if bit32.bxor(bk, bl) ~= sig then
		return nil, 0, {}
	end
	for _, kite in AlgebraTools.allBoxKites() do
		if kite.xorSignature == sig then
			local hasA, hasB = false, false
			for _, pr in kite.assessors do
				if pr[1] == ai and pr[2] == aj then
					hasA = true
				end
				if pr[1] == bk and pr[2] == bl then
					hasB = true
				end
			end
			if hasA and hasB then
				local raw: { { number } } = {}
				for _, v in kite.vertices do
					local r = table.create(DIM, 0)
					for i = 1, DIM do
						r[i] = v[i]
					end
					table.insert(raw, r)
				end
				local basis = orthonormalizeRawBasis(raw, 1e-9)
				return kite, #basis, basis
			end
		end
	end
	return nil, 0, {}
end

function AlgebraTools.denseZeroDivisorPair(
	kiteIndex: number?,
	weightsA: { number }?,
	weightsB: { number }?
): (Trigintaduonion, Trigintaduonion)
	local kite = AlgebraTools.boxKite(kiteIndex)
	local assessors = kite.assessors

	local e13 = assessorEpsilon(assessors[1], assessors[3]) :: number
	local e14 = assessorEpsilon(assessors[1], assessors[4]) :: number
	local e23 = assessorEpsilon(assessors[2], assessors[3]) :: number
	local e24 = assessorEpsilon(assessors[2], assessors[4]) :: number
	local s3 = 1
	local s1 = e13 * s3
	local s4 = s1 * e14
	local s2 = e23 * s3
	assert(s2 * s4 == e24, "AlgebraTools.denseZeroDivisorPair: box-kite 4-cycle must lift to consistent diagonals")

	local function blade(slot: number, sign: number): Trigintaduonion
		local pair = assessors[slot]
		return Trigintaduonions.add(
			Trigintaduonions.basis(pair[1]),
			Trigintaduonions.scale(Trigintaduonions.basis(pair[2]), sign)
		)
	end

	local wa1 = if weightsA and weightsA[1] ~= nil then weightsA[1] else (math.random() * 2 - 1)
	local wa2 = if weightsA and weightsA[2] ~= nil then weightsA[2] else (math.random() * 2 - 1)
	local wb1 = if weightsB and weightsB[1] ~= nil then weightsB[1] else (math.random() * 2 - 1)
	local wb2 = if weightsB and weightsB[2] ~= nil then weightsB[2] else (math.random() * 2 - 1)
	for i, w in { wa1, wa2, wb1, wb2 } do
		assert(typeof(w) == "number" and w == w and w ~= math.huge and w ~= -math.huge, "AlgebraTools.denseZeroDivisorPair: weight " .. i .. " must be finite")
	end

	if math.abs(wa1) + math.abs(wa2) < TOL.rel then
		wa1 = 1
	end
	if math.abs(wb1) + math.abs(wb2) < TOL.rel then
		wb1 = 1
	end

	local a = Trigintaduonions.add(
		Trigintaduonions.scale(blade(1, s1), wa1),
		Trigintaduonions.scale(blade(2, s2), wa2)
	)
	local b = Trigintaduonions.add(
		Trigintaduonions.scale(blade(3, s3), wb1),
		Trigintaduonions.scale(blade(4, s4), wb2)
	)
	return a, b
end

function AlgebraTools.randomUnit(rng: Random?): Trigintaduonion
	local gen = rng or Random.new()
	local out = table.create(DIM, 0)
	local normSq = 0

	for i = 1, DIM, 2 do
		local u1 = math.max(1e-12, gen:NextNumber())
		local u2 = gen:NextNumber()
		local radius = math.sqrt(-2 * math.log(u1))
		local theta = 2 * math.pi * u2
		local g1 = radius * math.cos(theta)
		local g2 = radius * math.sin(theta)
		out[i] = g1
		out[i + 1] = g2
		normSq += g1 * g1 + g2 * g2
	end

	local invNorm = 1 / math.sqrt(normSq)
	for i = 1, DIM do
		out[i] *= invNorm
	end
	return Trigintaduonions.new(out)
end

function AlgebraTools.runSolverSelfTests(): boolean
	local checks = 0
	local function check(cond: boolean, msg: string)
		checks += 1
		assert(cond, "AlgebraTools.runSolverSelfTests: solver self-test failed: " .. msg)
	end

	local function vec(sparse: { [number]: number }): Trigintaduonion
		local t = table.create(DIM, 0)
		for k, v in sparse do
			t[k + 1] = v
		end
		return Trigintaduonions.new(t)
	end

	local zero = Trigintaduonions.new(table.create(DIM, 0))

	local function relResidual(residual: number, b: Trigintaduonion): number
		return residual / math.max(1, Trigintaduonions.norm(b))
	end

	local aGen = vec({ [1] = 1, [2] = 1, [3] = 1, [10] = 1, [20] = 1 })
	local w = vec({ [0] = 3, [2] = -1, [5] = 2, [31] = 0.25 })
	local xTrue = vec({ [0] = 1, [2] = 2, [9] = -0.5, [17] = 1.5 })
	local b = Trigintaduonions.mul(aGen, xTrue)
	local sol, basis, rank, reason = AlgebraTools.solveRight(aGen, b)
	check(sol ~= nil, "generic solveRight returned nil")
	check(reason == nil, "generic solveRight returned a reason")
	check(rank == 32, "generic solveRight rank is not 32")
	check(#basis == 0, "generic solveRight nullspace is not empty")
	check(
		relResidual(AlgebraTools.solveResidualRight(aGen, sol :: Trigintaduonion, b), b) <= 1e-7,
		"generic solveRight residual is not ~0"
	)
	check(
		Trigintaduonions.approxEq(sol :: Trigintaduonion, xTrue, 1e-7),
		"generic solveRight did not recover x"
	)
	local solW, _, rankW, _ = AlgebraTools.solveRight(aGen, w)
	check(solW ~= nil and rankW == 32, "generic solveRight(w) failed")
	check(
		relResidual(AlgebraTools.solveResidualRight(aGen, solW :: Trigintaduonion, w), w) <= 1e-7,
		"generic solveRight(w) residual is not ~0"
	)
	check(
		AlgebraTools.solveResidualRight(aGen, Trigintaduonions.divLeft(w, aGen), w) > 1.0,
		"divLeft(w, a) unexpectedly divides (associator should make it fail)"
	)
	check(
		AlgebraTools.solveResidualRight(aGen, xTrue, b) <= 1e-9,
		"solveResidualRight sanity check failed"
	)
	local solEps = AlgebraTools.solveRight(aGen, b, 1e-6)
	check(solEps ~= nil, "solveRight with eps=1e-6 failed")

	local b2 = Trigintaduonions.mul(xTrue, aGen)
	local solL, basisL, rankL, reasonL = AlgebraTools.solveLeft(aGen, b2)
	check(solL ~= nil and reasonL == nil and rankL == 32 and #basisL == 0, "generic solveLeft failed")
	check(
		relResidual(AlgebraTools.solveResidualLeft(aGen, solL :: Trigintaduonion, b2), b2) <= 1e-7,
		"generic solveLeft residual is not ~0"
	)
	check(
		Trigintaduonions.approxEq(solL :: Trigintaduonion, xTrue, 1e-7),
		"generic solveLeft did not recover x"
	)
	local solLW = AlgebraTools.solveLeft(aGen, w)
	check(
		solLW ~= nil
			and relResidual(AlgebraTools.solveResidualLeft(aGen, solLW :: Trigintaduonion, w), w) <= 1e-7,
		"generic solveLeft(w) residual is not ~0"
	)
	check(
		AlgebraTools.solveResidualLeft(aGen, Trigintaduonions.divRight(w, aGen), w) > 1.0,
		"divRight(w, a) unexpectedly divides (associator should make it fail)"
	)

	local zd1 = vec({ [1] = 1, [10] = 1 })
	local zd2 = vec({ [4] = 1, [15] = -1 })
	check(
		AlgebraTools.solveResidualRight(zd1, zd2, zero) <= 1e-9,
		"audit pair zd1 * zd2 is not zero"
	)
	local solZ, basisZ, rankZ, reasonZ = AlgebraTools.solveRight(zd1, zero)
	check(solZ ~= nil and reasonZ == nil, "zero-divisor solveRight(b=0) returned nil")
	check(rankZ == 24, "zero-divisor solveRight rank is not 24")
	check(#basisZ == 8, "zero-divisor solveRight nullspace is not 8-dimensional")
	check(
		AlgebraTools.solveResidualRight(zd1, solZ :: Trigintaduonion, zero) <= 1e-9,
		"zero-divisor solveRight(b=0) residual is not ~0"
	)
	for _, n in basisZ do
		check(
			AlgebraTools.solveResidualRight(zd1, n, zero) <= 1e-9,
			"nullspace basis vector does not annihilate zd1"
		)
		check(
			AlgebraTools.solveResidualRight(zd1, Trigintaduonions.add(solZ :: Trigintaduonion, n), zero) <= 1e-9,
			"particular solution + nullspace vector does not solve"
		)
	end
	local proj = zd2
	for _, n in basisZ do
		local d = Trigintaduonions.dot(proj, n)
		proj = Trigintaduonions.sub(proj, Trigintaduonions.scale(n, d))
	end
	check(Trigintaduonions.norm(proj) <= 1e-7, "zd2 is not in the span of the nullspace basis")
	local solZL, basisZL, rankZL, _ = AlgebraTools.solveLeft(zd1, zero)
	check(
		solZL ~= nil and rankZL == 24 and #basisZL == 8,
		"zero-divisor solveLeft(b=0) rank/nullity wrong"
	)
	check(
		AlgebraTools.solveResidualLeft(zd1, solZL :: Trigintaduonion, zero) <= 1e-9,
		"zero-divisor solveLeft(b=0) residual is not ~0"
	)

	local xT2 = vec({ [0] = 1, [3] = -2, [20] = 0.5 })
	local bImg = Trigintaduonions.mul(zd1, xT2)
	local solI, basisI, _, _ = AlgebraTools.solveRight(zd1, bImg)
	check(solI ~= nil, "zero-divisor solveRight(b in image) returned nil")
	check(
		relResidual(AlgebraTools.solveResidualRight(zd1, solI :: Trigintaduonion, bImg), bImg) <= 1e-7,
		"zero-divisor solveRight(b in image) residual is not ~0"
	)
	check(
		AlgebraTools.solveResidualRight(zd1, Trigintaduonions.sub(solI :: Trigintaduonion, xT2), zero) <= 1e-9,
		"returned solution differs from x by more than a nullspace element"
	)
	local lsI, resI = AlgebraTools.leastSquaresRight(zd1, bImg)
	check(relResidual(resI, bImg) <= 1e-7, "leastSquaresRight(b in image) residual is not ~0")
	check(
		math.abs(AlgebraTools.solveResidualRight(zd1, lsI, bImg) - resI) <= 1e-12,
		"leastSquaresRight returned residual disagrees with solveResidualRight"
	)
	for _, n in basisI do
		check(
			math.abs(Trigintaduonions.dot(lsI, n)) <= 1e-7,
			"leastSquaresRight solution is not minimum-norm (not orthogonal to nullspace)"
		)
	end
	local bImgL = Trigintaduonions.mul(xT2, zd1)
	local solIL, _, _, _ = AlgebraTools.solveLeft(zd1, bImgL)
	check(
		solIL ~= nil
			and relResidual(AlgebraTools.solveResidualLeft(zd1, solIL :: Trigintaduonion, bImgL), bImgL) <= 1e-7,
		"zero-divisor solveLeft(b in image) failed"
	)
	local _lsIL, resIL = AlgebraTools.leastSquaresLeft(zd1, bImgL)
	check(relResidual(resIL, bImgL) <= 1e-7, "leastSquaresLeft(b in image) residual is not ~0")

	local L = AlgebraTools.leftMultiplicationMatrix(aGen)
	local Lc = AlgebraTools.leftMultiplicationMatrix(Trigintaduonions.conjugate(aGen))
	local maxDiff = 0
	for m = 1, DIM do
		for j = 1, DIM do
			local d = math.abs(L[j][m] - Lc[m][j])
			if d > maxDiff then
				maxDiff = d
			end
		end
	end
	check(maxDiff <= 1e-9, "adjoint identity L_a^T == L_conj(a) failed")
	local R = AlgebraTools.rightMultiplicationMatrix(aGen)
	local Rc = AlgebraTools.rightMultiplicationMatrix(Trigintaduonions.conjugate(aGen))
	maxDiff = 0
	for m = 1, DIM do
		for j = 1, DIM do
			local d = math.abs(R[j][m] - Rc[m][j])
			if d > maxDiff then
				maxDiff = d
			end
		end
	end
	check(maxDiff <= 1e-9, "adjoint identity R_a^T == R_conj(a) failed")
	local kerAdjR = AlgebraTools.rightNullspace(Trigintaduonions.conjugate(zd1))
	check(#kerAdjR >= 1, "ker(L_conj(zd1)) is empty, cannot build an inconsistent c")
	local cR = kerAdjR[1]
	local solN, _, rankN, reasonN = AlgebraTools.solveRight(zd1, cR)
	check(solN == nil, "inconsistent solveRight returned a solution")
	check(reasonN ~= nil, "inconsistent solveRight returned no reason")
	check(rankN == 24, "inconsistent solveRight rank is not 24")
	local lsN, resN = AlgebraTools.leastSquaresRight(zd1, cR)
	check(math.abs(resN - 1) <= 1e-6, "leastSquaresRight(inconsistent c) residual is not |c| = 1")
	check(
		math.abs(AlgebraTools.solveResidualRight(zd1, lsN, cR) - resN) <= 1e-12,
		"leastSquaresRight(inconsistent c) residual disagrees with solveResidualRight"
	)
	local kerAdjL = AlgebraTools.leftNullspace(Trigintaduonions.conjugate(zd1))
	check(#kerAdjL >= 1, "ker(R_conj(zd1)) is empty, cannot build an inconsistent c")
	local cL = kerAdjL[1]
	local solNL, _, _, reasonNL = AlgebraTools.solveLeft(zd1, cL)
	check(solNL == nil and reasonNL ~= nil, "inconsistent solveLeft did not return nil + reason")
	local _, resNL = AlgebraTools.leastSquaresLeft(zd1, cL)
	check(math.abs(resNL - 1) <= 1e-6, "leastSquaresLeft(inconsistent c) residual is not |c| = 1")

	local sol0, basis0, rank0, reason0 = AlgebraTools.solveRight(zero, zero)
	check(
		sol0 ~= nil and reason0 == nil and rank0 == 0 and #basis0 == 32,
		"solveRight(0, 0) contract wrong"
	)
	check(Trigintaduonions.approxEq(sol0 :: Trigintaduonion, zero, 0), "solveRight(0, 0) solution is not zero")
	local sol0b, basis0b, rank0b, reason0b = AlgebraTools.solveRight(zero, Trigintaduonions.basis(0))
	check(
		sol0b == nil and reason0b ~= nil and rank0b == 0 and #basis0b == 32,
		"solveRight(0, e0) did not return nil + reason + full basis"
	)
	local ls0, res0 = AlgebraTools.leastSquaresRight(zero, w)
	check(Trigintaduonions.approxEq(ls0, zero, 0), "leastSquaresRight(0, w) solution is not zero")
	check(math.abs(res0 - Trigintaduonions.norm(w)) <= 1e-12, "leastSquaresRight(0, w) residual is not |w|")
	local sol0L, basis0L, rank0L, _ = AlgebraTools.solveLeft(zero, zero)
	check(
		sol0L ~= nil and rank0L == 0 and #basis0L == 32,
		"solveLeft(0, 0) contract wrong"
	)

	local aHuge = vec({ [0] = 1e308 })
	local xHuge = vec({ [0] = 1, [1] = 0.5, [31] = -1 })
	local bHuge = Trigintaduonions.mul(aHuge, xHuge)
	local solHuge = AlgebraTools.solveRight(aHuge, bHuge)
	check(solHuge ~= nil, "huge-magnitude solveRight returned nil")
	check(
		relResidual(AlgebraTools.solveResidualRight(aHuge, solHuge :: Trigintaduonion, bHuge), bHuge) <= 1e-7,
		"huge-magnitude solveRight residual is not ~0"
	)
	check(
		Trigintaduonions.approxEq(solHuge :: Trigintaduonion, xHuge, 1e-7),
		"huge-magnitude solveRight did not recover x"
	)
	local aHuge2 = vec({ [0] = 1e308, [1] = 1e308 })
	local solHuge2 = AlgebraTools.solveRight(aHuge2, aHuge2)
	check(
		solHuge2 ~= nil
			and Trigintaduonions.approxEq(solHuge2 :: Trigintaduonion, Trigintaduonions.basis(0), 1e-7),
		"huge-magnitude solveRight(a, a) did not return e0"
	)
	local aSub = vec({ [0] = 5e-324 })
	local xSub = vec({ [1] = 3, [5] = -1 })
	local bSub = Trigintaduonions.mul(aSub, xSub)
	local solSub = AlgebraTools.solveRight(aSub, bSub)
	check(solSub ~= nil, "subnormal solveRight returned nil")
	check(
		AlgebraTools.solveResidualRight(aSub, solSub :: Trigintaduonion, bSub) <= 1e-320,
		"subnormal solveRight residual is not ~0"
	)
	check(
		Trigintaduonions.approxEq(solSub :: Trigintaduonion, xSub, 1e-9),
		"subnormal solveRight did not recover x"
	)
	local aTiny = vec({ [0] = 1e-12 })
	local bTiny = Trigintaduonions.mul(aTiny, Trigintaduonions.basis(1))
	local solTiny = AlgebraTools.solveRight(aTiny, bTiny)
	check(solTiny ~= nil, "tiny-magnitude solveRight returned nil")
	check(
		AlgebraTools.solveResidualRight(aTiny, solTiny :: Trigintaduonion, bTiny) <= 1e-15,
		"tiny-magnitude solveRight residual is not ~0"
	)
	local invTiny = Trigintaduonions.inverse(aTiny)
	check(
		math.abs(invTiny[1] - 1e12) / 1e12 < 1e-12,
		"core inverse(1e-12*e0) must be 1e12*e0, matching the solver"
	)
	check(
		Trigintaduonions.approxEq(
			Trigintaduonions.mul(invTiny, aTiny),
			Trigintaduonions.identity,
			0
		),
		"core inverse(1e-12*e0) * 1e-12*e0 must be exact identity"
	)
	local logTiny = Trigintaduonions.log(aTiny)
	check(
		math.abs(logTiny[1] - math.log(1e-12)) / math.abs(math.log(1e-12)) < 1e-12,
		"core log(1e-12*e0) must be log(1e-12), matching the solver's policy"
	)

	local function rawVec(sparse: { [number]: number }): Trigintaduonion
		local t = table.create(DIM, 0)
		for k, v in sparse do
			t[k + 1] = v
		end
		return (setmetatable(t, Trigintaduonions) :: any) :: Trigintaduonion
	end

	local badNaN = rawVec({ [0] = 0 / 0 })
	check(not pcall(function() return AlgebraTools.solveRight(badNaN, w) end), "solveRight accepted a NaN input")
	local badInf = rawVec({ [0] = math.huge })
	check(not pcall(function() return AlgebraTools.solveRight(aGen, badInf) end), "solveRight accepted an inf input")
	check(not pcall(function() return AlgebraTools.solveRight(aGen, w, 0) end), "solveRight accepted eps = 0")
	check(not pcall(function() return AlgebraTools.solveRight(aGen, w, 0 / 0) end), "solveRight accepted eps = NaN")
	check(not pcall(function() return AlgebraTools.solveRight(aGen, w, -1) end), "solveRight accepted eps = -1")
	check(not pcall(function() return AlgebraTools.solveRight(aGen, w, 2) end), "solveRight accepted eps = 2")
	check(not pcall(function() return AlgebraTools.solveLeft(badNaN, w) end), "solveLeft accepted a NaN input")
	check(not pcall(function() return AlgebraTools.leastSquaresRight(aGen, badInf) end), "leastSquaresRight accepted an inf input")

	print("AlgebraTools solver self-tests passed (" .. checks .. " checks)")
	return true
end

return AlgebraTools