--!strict
--[[

 ▓▓      ▐▓▓  ▐▓▓   ▐▓▓▓   ▐▓▓▓▓▓▓▓▓ ▐▓▓▓▓▓▓▄ ▐▓▓  ▐▓▓▓▓▓▓ ▐▓▓ ▐▓▓▓▓▄   ▐▓▓▓▓▓▓▓▓   ▐▓▓▓   ▐▓▓▓▓▓   ▐▓▓  ▐▓▓   ▐▓▓▓   ▐▓▓▓▓▄   ▐▓▓   ▐▓▓▓   ▐▓▓▓▓▄    ▐▓▓▓▓▓▓
▐▓▓      ▐▓▓  ▐▓▓  ▐▓▓▐▓▓     ▐▓▓    ▐▓▓  ▐▓▓ ▐▓▓ ▐▓▓  ▐▓▓ ▐▓▓ ▐▓▓ ▐▓▓     ▐▓▓     ▐▓▓▐▓▓  ▐▓▓ ▐▓▓  ▐▓▓  ▐▓▓  ▐▓▓▐▓▓  ▐▓▓ ▐▓▓  ▐▓▓  ▐▓▓▐▓▓  ▐▓▓ ▐▓▓  ▐▓▓  ▐▓▓
▐▓▓      ▐▓▓  ▐▓▓ ▐▓▓  ▐▓▓    ▐▓▓    ▐▓▓  ▐▓▓ ▐▓▓ ▐▓▓      ▐▓▓ ▐▓▓  ▐▓▓    ▐▓▓    ▐▓▓  ▐▓▓ ▐▓▓  ▐▓▓ ▐▓▓  ▐▓▓ ▐▓▓  ▐▓▓ ▐▓▓  ▐▓▓ ▐▓▓ ▐▓▓  ▐▓▓ ▐▓▓  ▐▓▓ ▐▓▓  ▐▓▓
▐▓▓      ▐▓▓  ▐▓▓ ▐▓▓  ▐▓▓    ▐▓▓    ▐▓▓  ▐▓▓ ▐▓▓ ▐▓▓      ▐▓▓ ▐▓▓  ▐▓▓    ▐▓▓    ▐▓▓  ▐▓▓ ▐▓▓  ▐▓▓ ▐▓▓  ▐▓▓ ▐▓▓  ▐▓▓ ▐▓▓  ▐▓▓ ▐▓▓ ▐▓▓  ▐▓▓ ▐▓▓  ▐▓▓ ▐▓▓  ▐▓▓
▐▓▓      ▐▓▓  ▐▓▓ ▐▓▓  ▐▓▓    ▐▓▓    ▐▓▓  ▐▓▓ ▐▓▓ ▐▓▓▐▓▓▓▓ ▐▓▓ ▐▓▓  ▐▓▓    ▐▓▓    ▐▓▓  ▐▓▓ ▐▓▓  ▐▓▓ ▐▓▓  ▐▓▓ ▐▓▓  ▐▓▓ ▐▓▓  ▐▓▓ ▐▓▓ ▐▓▓  ▐▓▓ ▐▓▓  ▐▓▓ ▐▓▓     
▐▓▓      ▐▓▓  ▐▓▓ ▐▓▓▓▓▓▓▓    ▐▓▓    ▐▓▓▓▓▓▓▀ ▐▓▓ ▐▓▓  ▐▓▓ ▐▓▓ ▐▓▓  ▐▓▓    ▐▓▓    ▐▓▓▓▓▓▓▓ ▐▓▓  ▐▓▓ ▐▓▓  ▐▓▓ ▐▓▓  ▐▓▓ ▐▓▓  ▐▓▓ ▐▓▓ ▐▓▓  ▐▓▓ ▐▓▓  ▐▓▓  ▐▓▓▓▓▓ 
▐▒▒      ▐▒▒  ▐▒▒ ▐▒▒  ▐▒▒    ▐▒▒    ▐▒▒  ▐▒▒ ▐▒▒ ▐▒▒  ▐▒▒ ▐▒▒ ▐▒▒  ▐▒▒    ▐▒▒    ▐▒▒  ▐▒▒ ▐▒▒  ▐▒▒ ▐▒▒  ▐▒▒ ▐▒▒  ▐▒▒ ▐▒▒  ▐▒▒ ▐▒▒ ▐▒▒  ▐▒▒ ▐▒▒  ▐▒▒      ▐▒▒
▐░░      ▐░░  ▐░░ ▐░░  ▐░░    ▐░░    ▐░░  ▐░░ ▐░░ ▐░░  ▐░░ ▐░░ ▐░░  ▐░░    ▐░░    ▐░░  ▐░░ ▐░░  ▐░░ ▐░░  ▐░░ ▐░░  ▐░░ ▐░░  ▐░░ ▐░░ ▐░░  ▐░░ ▐░░  ▐░░ ▐░░  ▐░░
▐░░      ▐░░  ▐░░ ▐░░  ▐░░    ▐░░    ▐░░  ▐░░ ▐░░ ▐░░  ▐░░ ▐░░ ▐░░  ▐░░    ▐░░    ▐░░  ▐░░ ▐░░  ▐░░ ▐░░  ▐░░ ▐░░  ▐░░ ▐░░  ▐░░ ▐░░ ▐░░  ▐░░ ▐░░  ▐░░ ▐░░  ▐░░
▐▒▒  ▐▒▒ ▐▒▒  ▐▒▒ ▐▒▒  ▐▒▒    ▐▒▒    ▐▒▒  ▐▒▒ ▐▒▒ ▐▒▒  ▐▒▒ ▐▒▒ ▐▒▒  ▐▒▒    ▐▒▒    ▐▒▒  ▐▒▒ ▐▒▒  ▐▒▒  ▐▒▒  ▐▒▒▐▒▒  ▐▒▒  ▐▒▒ ▐▒▒  ▐▒▒▐▒▒  ▐▒▒  ▐▒▒ ▐▒▒  ▐▒▒
 ▐▓▓▓▓▓   ▐▓▓▓▓▓  ▐▓▓  ▐▓▓    ▐▓▓    ▐▓▓  ▐▓▓ ▐▓▓  ▐▓▓▓▓▓▓ ▐▓▓ ▐▓▓  ▐▓▓    ▐▓▓    ▐▓▓  ▐▓▓ ▐▓▓▓▒▒    ▐▓▓▓▓▓    ▐▓▓▓   ▐▓▓  ▐▓▓ ▐▓▓   ▐▓▓▓   ▐▓▓  ▐▓▓ ▐▓▓▓▓▓▓ 

Benchmarks -- Monte Carlo algebraic identity sweeps & performance timing suite.

Created by CRIMOFD (2025). Released under the MIT License.
]]

local Trigintaduonions = require("./Trigintaduonions")
local AlgebraTools = require("./AlgebraTools")
local Spring = require("./Spring")
local RadianSpring = require("./RadianSpring")
local TrigintaduonionsSpring = require("./TrigintaduonionsSpring")
local Bridge = require("./Bridge")
local Batch = (require :: any)(script.Parent.Batch)
local EntityBuffer = (require :: any)(script.Parent.EntityBuffer)

type Trigintaduonion = Trigintaduonions.Trigintaduonion

export type PropertyReport = {
	trials: number,
	seed: number,
	associativeCount: number,
	nonAssociativeCount: number,
	flexibleHoldCount: number,
	powerAssoc4HoldCount: number,
	leftAlternativeHoldCount: number,
	rightAlternativeHoldCount: number,
	moufangHoldCount: number,
	akivisHoldCount: number,
	jordanHoldCount: number,
	normMultiplicativeCount: number,
	minNormRatio: number,
	maxNormRatio: number,
	meanNormRatio: number,
}

export type TimingResult = {
	label: string,
	iterations: number,
	totalMs: number,
	meanUs: number,
	opsPerSec: number,
}

export type GeodesicSubstepReport = {
	present: boolean,
	largeStepPos: Trigintaduonion?,
	substeppedPos: Trigintaduonion?,
	differenceNorm: number,
}

export type GeodesicFrameSpikeReport = {
	present: boolean,
	singleCallUs: number,
	singleCallMaxUs: number,
	constructUs: number,
	splitChunkMaxUs: number,
	splitChunkMedianUs: number,
	splitChunkMeanUs: number,
	singleVsRefRad: number,
	splitVsRefRad: number,
	splitVsSingleRad: number,
	frameBudgetUs: number,
	exceedsFrame: boolean,
}

export type BenchmarkSuiteReport = {
	properties: PropertyReport,
	geodesicSubstep: GeodesicSubstepReport,
	timings: { TimingResult },
	batchTimings: { TimingResult },
	geodesicSpike: GeodesicFrameSpikeReport,
	summaryText: string,
}

type GeodesicSpringModule = {
	new: (
		initial: Trigintaduonion?,
		damping: number?,
		speed: number?,
		clock: (() -> number)?,
		maxSubstep: number?
	) -> any,
}

type LuaQuatModule = {
	fromEulerAnglesXYZ: (rx: number, ry: number, rz: number) -> any,
	fromAxisAngle: (axis: Vector3, angle: number) -> any,
}

local Benchmarks = {}

local DEFAULT_SEED = 20261124

local rngFactory: ((seed: number?) -> any)? = nil

function Benchmarks.setRngFactory(factory: ((seed: number?) -> any)?)
	rngFactory = factory
end

local injectedGeodesicSpring: GeodesicSpringModule? = nil

function Benchmarks.setGeodesicSpring(module: GeodesicSpringModule?)
	injectedGeodesicSpring = module
end

local function findOptionalModule(name: string): ModuleScript?
	local parent = script.Parent
	if parent then
		local direct = parent:FindFirstChild(name)
		if direct and direct:IsA("ModuleScript") then
			return direct
		end

		local root = parent.Parent
		if root then
			local pkg = root:FindFirstChild("LuaQuaternion")
			if pkg then
				local nested = pkg:FindFirstChild(name)
				if nested and nested:IsA("ModuleScript") then
					return nested
				end
			end
		end
	end
	return nil
end

local function tryRequireGeodesicSpring(): GeodesicSpringModule?
	if injectedGeodesicSpring ~= nil then
		return injectedGeodesicSpring
	end
	local modScript = findOptionalModule("GeodesicSpring")
	if not modScript then
		return nil
	end
	local ok, result = pcall(require, modScript)
	if ok and type(result) == "table" and type((result :: any).new) == "function" then
		return result :: GeodesicSpringModule
	end
	return nil
end

local function tryRequireLuaQuaternion(): LuaQuatModule?
	local modScript = findOptionalModule("Quaternion")
	if not modScript then
		return nil
	end
	local ok, result = pcall(require, modScript)
	if ok and type(result) == "table" then
		return result :: LuaQuatModule
	end
	return nil
end

local function makeRng(seed: number?): any
	if rngFactory ~= nil then
		return rngFactory(seed)
	end
	return Random.new(if seed ~= nil then seed else DEFAULT_SEED)
end

local function sampleElement(rng: any, scale: number): Trigintaduonion
	local components: { [number]: number } = {}
	for i = 1, 32 do
		components[i] = rng:NextNumber(-scale, scale)
	end
	return Trigintaduonions.new(components)
end

local function measureUs(label: string, iterations: number, fn: () -> ()): TimingResult
	assert(iterations >= 1, "iterations must be >= 1")
	fn()

	local t0 = os.clock()
	for _ = 1, iterations do
		fn()
	end
	local elapsedSec = math.max(os.clock() - t0, 1e-12)
	local totalMs = elapsedSec * 1000
	local meanUs = (elapsedSec * 1e6) / iterations
	local opsPerSec = iterations / elapsedSec

	return {
		label = label,
		iterations = iterations,
		totalMs = totalMs,
		meanUs = meanUs,
		opsPerSec = opsPerSec,
	}
end

function Benchmarks.runPropertySweep(trials: number?, seed: number?, eps: number?): PropertyReport
	local n = math.max(1, math.floor(trials or 2000))
	local usedSeed = if seed ~= nil then seed else DEFAULT_SEED
	local rng = makeRng(usedSeed)
	local tol = eps or 1e-7

	local ZERO = Trigintaduonions.new()

	local associativeCount = 0
	local nonAssociativeCount = 0
	local flexibleHoldCount = 0
	local powerAssoc4HoldCount = 0
	local leftAlternativeHoldCount = 0
	local rightAlternativeHoldCount = 0
	local moufangHoldCount = 0
	local akivisHoldCount = 0
	local jordanHoldCount = 0
	local normMultiplicativeCount = 0

	local minRatio = math.huge
	local maxRatio = -math.huge
	local ratioSum = 0

	for _ = 1, n do
		local a = sampleElement(rng, 2)
		local b = sampleElement(rng, 2)
		local c = sampleElement(rng, 2)

		if AlgebraTools.isAssociativeTriple(a, b, c, tol) then
			associativeCount += 1
		else
			nonAssociativeCount += 1
		end

		if Trigintaduonions.approxEq(AlgebraTools.associator(a, b, a), ZERO, tol) then
			flexibleHoldCount += 1
		end

		local a2 = Trigintaduonions.mul(a, a)
		local a4Balanced = Trigintaduonions.mul(a2, a2)
		local a4Left = Trigintaduonions.mul(Trigintaduonions.mul(a2, a), a)
		local a4Pow = Trigintaduonions.pow(a, 4)
		if
			Trigintaduonions.approxEq(a4Balanced, a4Pow, tol)
			and Trigintaduonions.approxEq(a4Left, a4Pow, tol)
		then
			powerAssoc4HoldCount += 1
		end

		if Trigintaduonions.approxEq(AlgebraTools.leftAlternator(a, b), ZERO, tol) then
			leftAlternativeHoldCount += 1
		end
		if Trigintaduonions.approxEq(AlgebraTools.rightAlternator(a, b), ZERO, tol) then
			rightAlternativeHoldCount += 1
		end

		if Trigintaduonions.approxEq(AlgebraTools.moufangDefect(a, b, c), ZERO, tol) then
			moufangHoldCount += 1
		end

		if Trigintaduonions.approxEq(AlgebraTools.akivisDefect(a, b, c), ZERO, tol) then
			akivisHoldCount += 1
		end
		if Trigintaduonions.approxEq(AlgebraTools.jordanDefect(a, b), ZERO, tol) then
			jordanHoldCount += 1
		end

		local uA = Trigintaduonions.normalize(a)
		local uB = Trigintaduonions.normalize(b)
		if AlgebraTools.isNormMultiplicative(uA, uB, tol) then
			normMultiplicativeCount += 1
		end

		local ratio = AlgebraTools.normRatio(uA, uB)
		if ratio < minRatio then
			minRatio = ratio
		end
		if ratio > maxRatio then
			maxRatio = ratio
		end
		ratioSum += ratio
	end

	return {
		trials = n,
		seed = usedSeed,
		associativeCount = associativeCount,
		nonAssociativeCount = nonAssociativeCount,
		flexibleHoldCount = flexibleHoldCount,
		powerAssoc4HoldCount = powerAssoc4HoldCount,
		leftAlternativeHoldCount = leftAlternativeHoldCount,
		rightAlternativeHoldCount = rightAlternativeHoldCount,
		moufangHoldCount = moufangHoldCount,
		akivisHoldCount = akivisHoldCount,
		jordanHoldCount = jordanHoldCount,
		normMultiplicativeCount = normMultiplicativeCount,
		minNormRatio = minRatio,
		maxNormRatio = maxRatio,
		meanNormRatio = ratioSum / n,
	}
end

function Benchmarks.measureGeodesicSubstepping(seed: number?): GeodesicSubstepReport
	local GeodesicSpring = tryRequireGeodesicSpring()
	if not GeodesicSpring then
		return {
			present = false,
			largeStepPos = nil,
			substeppedPos = nil,
			differenceNorm = 0,
		}
	end

	local rng = makeRng(seed)
	local startPos = AlgebraTools.randomUnit(rng)
	local targetPos = AlgebraTools.randomUnit(rng)

	local tCoarse = 0
	local coarseSpring = GeodesicSpring.new(startPos, 0.7, 6, function()
		return tCoarse
	end, 1)
	coarseSpring.Target = targetPos
	tCoarse += 0.25
	local largePos: Trigintaduonion = coarseSpring.Position

	local tFine = 0
	local fineSpring = GeodesicSpring.new(startPos, 0.7, 6, function()
		return tFine
	end, 1 / 60)
	fineSpring.Target = targetPos
	for _ = 1, 25 do
		tFine += 0.01
		local _ = fineSpring.Position
	end
	local subPos: Trigintaduonion = fineSpring.Position

	local diffNorm = Trigintaduonions.norm(Trigintaduonions.sub(largePos, subPos))
	return {
		present = true,
		largeStepPos = largePos,
		substeppedPos = subPos,
		differenceNorm = diffNorm,
	}
end

function Benchmarks.runPerformanceBenchmarks(
	mulIterations: number?,
	springIterations: number?,
	seed: number?
): { TimingResult }
	local mulN = math.max(10, math.floor(mulIterations or 2000))
	local sprN = math.max(50, math.floor(springIterations or 3000))
	local rng = makeRng(seed)

	local results: { TimingResult } = {}

	local a = AlgebraTools.randomUnit(rng)
	local b = AlgebraTools.randomUnit(rng)
	local expIn = Trigintaduonions.scale(AlgebraTools.randomUnit(rng), 0.7)
	local logIn = AlgebraTools.randomUnit(rng)
	local buf = buffer.create(Trigintaduonions.BufferBytes)

	table.insert(
		results,
		measureUs("Trigintaduonions.mul (1,024 real muls)", mulN, function()
			Trigintaduonions.mul(a, b)
		end)
	)
	table.insert(
		results,
		measureUs("Trigintaduonions.exp", mulN, function()
			Trigintaduonions.exp(expIn)
		end)
	)
	table.insert(
		results,
		measureUs("Trigintaduonions.log", mulN, function()
			Trigintaduonions.log(logIn)
		end)
	)
	table.insert(
		results,
		measureUs("Trigintaduonions.slerp", mulN, function()
			Trigintaduonions.slerp(a, b, 0.37)
		end)
	)
	table.insert(
		results,
		measureUs("Trigintaduonions.toBuffer + fromBuffer (256B)", mulN, function()
			Trigintaduonions.toBuffer(a, buf, 0)
			Trigintaduonions.fromBuffer(buf, 0)
		end)
	)

	table.insert(
		results,
		measureUs("AlgebraTools.leftMultiplicationMatrix (32x32)", math.max(50, mulN // 4), function()
			AlgebraTools.leftMultiplicationMatrix(a)
		end)
	)
	table.insert(
		results,
		measureUs("AlgebraTools.nullity (32x32 RREF + MGS)", math.max(25, mulN // 10), function()
			AlgebraTools.nullity(a)
		end)
	)

	local simClock = 0
	local clockFn = function(): number
		return simClock
	end

	local gSpring = Spring.new(a, 0.65, 8, clockFn)
	gSpring.Target = b
	table.insert(
		results,
		measureUs("Spring<Trigintaduonion> cold .Position reads", sprN, function()
			simClock += 0.004
			local _ = gSpring.Position
		end)
	)
	table.insert(
		results,
		measureUs("Spring<Trigintaduonion> cached .Position reads", sprN, function()
			local _ = gSpring.Position
		end)
	)

	local tSpring = TrigintaduonionsSpring.new(a, 0.65, 8, clockFn)
	tSpring.Target = b
	table.insert(
		results,
		measureUs("TrigintaduonionsSpring cold .Position reads", sprN, function()
			simClock += 0.004
			local _ = tSpring.Position
		end)
	)
	table.insert(
		results,
		measureUs("TrigintaduonionsSpring cached .Position reads", sprN, function()
			local _ = tSpring.Position
		end)
	)

	local rSpring = RadianSpring.new(0.4, 0.65, 8, clockFn)
	table.insert(
		results,
		measureUs("RadianSpring cold .Position reads", sprN, function()
			simClock += 0.004
			local _ = rSpring.Position
		end)
	)
	table.insert(
		results,
		measureUs("RadianSpring cached .Position reads", sprN, function()
			local _ = rSpring.Position
		end)
	)

	local idleClock = 100
	local idleSpring = Spring.new(Trigintaduonions.new({}), 0.7, 6, function()
		return idleClock
	end)
	idleClock += 10
	local kickComponents: { [number]: number } = { [6] = 5 }
	idleSpring:Impulse(Trigintaduonions.new(kickComponents))
	idleClock += 0.05
	assert(Trigintaduonions.norm(idleSpring.Position) > 0.01, "Impulse after idle must move Spring")

	local GeodesicSpring = tryRequireGeodesicSpring()
	if GeodesicSpring then
		local geoSpring = GeodesicSpring.new(a, 0.7, 8, clockFn, 1 / 60)
		geoSpring.Target = b
		table.insert(
			results,
			measureUs("GeodesicSpring substepped .Position reads", math.max(50, sprN // 3), function()
				simClock += 0.016
				local _ = geoSpring.Position
			end)
		)
	end

	local LuaQuaternion = tryRequireLuaQuaternion()
	if LuaQuaternion and type(LuaQuaternion.fromEulerAnglesXYZ) == "function" then
		local qa = LuaQuaternion.fromEulerAnglesXYZ(0.3, -1.2, 0.7)
		local qb = Bridge.toQuaternion(b)
		table.insert(
			results,
			measureUs("LuaQuaternion 4D mul baseline", mulN, function()
				local _ = qa * qb
			end)
		)
	end

	return results
end

local function batchIterations(n: number): number
	if n <= 100 then
		return 200
	elseif n <= 1000 then
		return 50
	else
		return 10
	end
end

function Benchmarks.runBatchBenchmarks(sizes: { number }?, seed: number?): { TimingResult }
	local ns: { number } = if sizes ~= nil then sizes else { 100, 1000, 10000 }
	local rng = makeRng(seed)
	local results: { TimingResult } = {}

	local simClock = 0
	local clockFn = function(): number
		return simClock
	end
	local dt = 0.016

	for _, n in ipairs(ns) do
		local iters = batchIterations(n)

		local values: { Trigintaduonion } = {}
		for i = 1, n do
			values[i] = sampleElement(rng, 2)
		end
		local targets: { Trigintaduonion } = {}
		for i = 1, n do
			targets[i] = sampleElement(rng, 2)
		end
		local pos = Batch.fromValues(values)
		local vel = Batch.new(n)
		local tgt = Batch.fromValues(targets)
		local work = Batch.new(n)

		table.insert(
			results,
			measureUs("Batch timeSkipBatch N=" .. n, iters, function()
				Batch.timeSkipBatch(pos, vel, tgt, 0.65, 8, dt)
			end)
		)
		table.insert(
			results,
			measureUs("Batch addIntoBatch N=" .. n, iters, function()
				Batch.addIntoBatch(work, pos, tgt)
			end)
		)
		table.insert(
			results,
			measureUs("Batch normalizeBatch N=" .. n, iters, function()
				Batch.normalizeBatch(work, pos)
			end)
		)

		local tSprings: { any } = {}
		for i = 1, n do
			local s = TrigintaduonionsSpring.new(values[i], 0.65, 8, clockFn)
			s.Target = targets[i]
			tSprings[i] = s
		end
		table.insert(
			results,
			measureUs("TrigintaduonionsSpring TimeSkip x" .. n, iters, function()
				for i = 1, n do
					(tSprings[i] :: any):TimeSkip(dt)
				end
			end)
		)

		local gSprings: { any } = {}
		local destP: { Trigintaduonion } = {}
		local destV: { Trigintaduonion } = {}
		for i = 1, n do
			local s = Spring.new(values[i], 0.65, 8, clockFn)
			s.Target = targets[i]
			gSprings[i] = s
			destP[i] = Trigintaduonions.new(values[i])
			destV[i] = Trigintaduonions.new()
		end
		table.insert(
			results,
			measureUs("Spring StepInto x" .. n, iters, function()
				for i = 1, n do
					(gSprings[i] :: any):StepInto(dt, destP[i], destV[i])
				end
			end)
		)

		for _, mode in ipairs({ "Dense", "Sparse" }) do
			table.insert(
				results,
				measureUs("Batch pack " .. mode .. " N=" .. n, iters, function()
					Batch.pack(pos, mode, "f64")
				end)
			)
			local packed = Batch.pack(pos, mode, "f64")
			table.insert(
				results,
				measureUs("Batch unpack " .. mode .. " N=" .. n, iters, function()
					Batch.unpack(packed)
				end)
			)
			table.insert(
				results,
				measureUs("EntityBuffer pack " .. mode .. " N=" .. n, iters, function()
					EntityBuffer.pack(values, n, 1, mode)
				end)
			)
			local ebPacked = EntityBuffer.pack(values, n, 1, mode)
			table.insert(
				results,
				measureUs("EntityBuffer unpack " .. mode .. " N=" .. n, iters, function()
					EntityBuffer.unpack(ebPacked)
				end)
			)
		end
	end

	return results
end

function Benchmarks.measureGeodesicFrameSpike(seed: number?): GeodesicFrameSpikeReport
	local GeodesicSpring = tryRequireGeodesicSpring()
	if not GeodesicSpring then
		return {
			present = false,
			singleCallUs = 0,
			singleCallMaxUs = 0,
			constructUs = 0,
			splitChunkMaxUs = 0,
			splitChunkMedianUs = 0,
			splitChunkMeanUs = 0,
			singleVsRefRad = 0,
			splitVsRefRad = 0,
			splitVsSingleRad = 0,
			frameBudgetUs = 1000000 / 60,
			exceedsFrame = false,
		}
	end

	local simClock = 0
	local clockFn = function(): number
		return simClock
	end

	local function makeGeo(): any
		local p0 = Trigintaduonions.new({ [1] = math.cos(0.5), [2] = math.sin(0.5) })
		local g = (GeodesicSpring :: any).new(p0, 1, 1, clockFn)
		g.Target = Trigintaduonions.basis(0)
		local v = table.create(32, 0)
		v[3] = 50
		g:Impulse(Trigintaduonions.fromArray(v))
		return g
	end

	local function angBetween(a: Trigintaduonion, b: Trigintaduonion): number
		return math.acos(math.max(-1, math.min(1, Trigintaduonions.dot(a, b))))
	end

	local singleRuns = 7
	local singleTimes: { number } = {}
	for r = 1, singleRuns do
		local g = makeGeo()
		local t0 = os.clock()
		g:TimeSkip(1.0)
		singleTimes[r] = (os.clock() - t0) * 1e6
	end
	table.sort(singleTimes)
	local singleCallUs = singleTimes[4]
	local singleCallMaxUs = singleTimes[singleRuns]

	local constructTimes: { number } = {}
	for r = 1, singleRuns do
		local c0 = os.clock()
		local _g = makeGeo()
		constructTimes[r] = (os.clock() - c0) * 1e6
	end
	table.sort(constructTimes)
	local constructUs = constructTimes[4]

	local splitRuns = 3
	local chunkMedians: { number } = {}
	local splitChunkMeanUs = 0
	do
		local perChunk: { { number } } = {}
		for c = 1, 20 do
			perChunk[c] = {}
		end
		for _ = 1, splitRuns do
			local split = makeGeo()
			for c = 1, 20 do
				local s0 = os.clock()
				split:TimeSkip(0.05)
				table.insert(perChunk[c], (os.clock() - s0) * 1e6)
			end
		end
		local chunkSumUs = 0
		for c = 1, 20 do
			table.sort(perChunk[c])
			chunkMedians[c] = perChunk[c][2]
			chunkSumUs += chunkMedians[c]
		end
		splitChunkMeanUs = chunkSumUs / 20
	end
	local splitChunkMaxUs = 0
	for c = 1, 20 do
		if chunkMedians[c] > splitChunkMaxUs then
			splitChunkMaxUs = chunkMedians[c]
		end
	end
	local sortedMedians: { number } = {}
	for c = 1, 20 do
		sortedMedians[c] = chunkMedians[c]
	end
	table.sort(sortedMedians)
	local splitChunkMedianUs = (sortedMedians[10] + sortedMedians[11]) / 2

	local single = makeGeo()
	single:TimeSkip(1.0)
	local split = makeGeo()
	for _ = 1, 20 do
		split:TimeSkip(0.05)
	end
	local fine = makeGeo()
	for _ = 1, 200 do
		fine:TimeSkip(0.005)
	end
	local singleVsRef = angBetween(single.Position, fine.Position)
	local splitVsRef = angBetween(split.Position, fine.Position)
	local splitVsSingle = angBetween(split.Position, single.Position)

	local budgetUs = 1000000 / 60
	return {
		present = true,
		singleCallUs = singleCallUs,
		singleCallMaxUs = singleCallMaxUs,
		constructUs = constructUs,
		splitChunkMaxUs = splitChunkMaxUs,
		splitChunkMedianUs = splitChunkMedianUs,
		splitChunkMeanUs = splitChunkMeanUs,
		singleVsRefRad = singleVsRef,
		splitVsRefRad = splitVsRef,
		splitVsSingleRad = splitVsSingle,
		frameBudgetUs = budgetUs,
		exceedsFrame = singleCallUs > budgetUs,
	}
end

function Benchmarks.runAll(
	trials: number?,
	mulIterations: number?,
	springIterations: number?,
	seed: number?
): BenchmarkSuiteReport
	local usedSeed = if seed ~= nil then seed else DEFAULT_SEED
	local props = Benchmarks.runPropertySweep(trials, usedSeed)
	local geoReport = Benchmarks.measureGeodesicSubstepping(usedSeed)
	local timings = Benchmarks.runPerformanceBenchmarks(mulIterations, springIterations, usedSeed)
	local batchTimings = Benchmarks.runBatchBenchmarks(nil, usedSeed)
	local spike = Benchmarks.measureGeodesicFrameSpike(usedSeed)

	local lines: { string } = {
		`=== Trigintaduonion Thesis Benchmark Report (seed={props.seed}, N={props.trials}) ===`,
		`Associative triples: {props.associativeCount}/{props.trials} | Non-associative: {props.nonAssociativeCount}/{props.trials}`,
		`Flexibility [a,b,a]=0: {props.flexibleHoldCount}/{props.trials} | Power-assoc deg 4: {props.powerAssoc4HoldCount}/{props.trials}`,
		`Left-alt: {props.leftAlternativeHoldCount}/{props.trials} | Right-alt: {props.rightAlternativeHoldCount}/{props.trials} | Moufang: {props.moufangHoldCount}/{props.trials}`,
		`Akivis: {props.akivisHoldCount}/{props.trials} | Jordan: {props.jordanHoldCount}/{props.trials} | Norm-mult: {props.normMultiplicativeCount}/{props.trials}`,
		string.format(
			"Norm ratio ||ab||/(||a||||b||): min=%.4f, mean=%.4f, max=%.4f",
			props.minNormRatio,
			props.meanNormRatio,
			props.maxNormRatio
		),
		if geoReport.present
			then string.format("GeodesicSpring substep diff (0.25s vs 25x0.01s): %.6f", geoReport.differenceNorm)
			else "GeodesicSpring substep check: module not present",
		"--- Timings ---",
	}

	for _, t in timings do
		table.insert(lines, string.format("  %-52s %8.2f us/op  (%8.0f ops/s)", t.label, t.meanUs, t.opsPerSec))
	end

	table.insert(lines, "--- Batch (Phase 3) ---")
	for _, t in batchTimings do
		table.insert(lines, string.format("  %-52s %8.2f us/op  (%8.0f ops/s)", t.label, t.meanUs, t.opsPerSec))
	end

	if spike.present then
		table.insert(
			lines,
			string.format(
				"GeodesicSpring frame spike |v|=50 TimeSkip(1.0): median %.0f us/call (max %.0f, construct %.0f us) vs 60 FPS budget %.0f us -- %s",
				spike.singleCallUs,
				spike.singleCallMaxUs,
				spike.constructUs,
				spike.frameBudgetUs,
				if spike.exceedsFrame then "EXCEEDS ONE FRAME" else "within one frame"
			)
		)
		table.insert(
			lines,
			string.format(
				"  split 20x0.05: max chunk (median-of-3) %.0f us, median chunk %.0f us, mean %.0f us; single-vs-ref %.6f rad, split-vs-ref %.6f rad, split-vs-single %.6f rad",
				spike.splitChunkMaxUs,
				spike.splitChunkMedianUs,
				spike.splitChunkMeanUs,
				spike.singleVsRefRad,
				spike.splitVsRefRad,
				spike.splitVsSingleRad
			)
		)
	else
		table.insert(lines, "GeodesicSpring frame spike: module not present")
	end

	return {
		properties = props,
		geodesicSubstep = geoReport,
		timings = timings,
		batchTimings = batchTimings,
		geodesicSpike = spike,
		summaryText = table.concat(lines, "\n"),
	}
end

return Benchmarks