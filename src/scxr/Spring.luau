--!strict
--!native
--[[

▓▓      ▐▓▓  ▐▓▓   ▐▓▓▓   ▐▓▓▓▓▓▓▓▓ ▐▓▓▓▓▓▓▄ ▐▓▓  ▐▓▓▓▓▓▓ ▐▓▓ ▐▓▓▓▓▄   ▐▓▓▓▓▓▓▓▓   ▐▓▓▓   ▐▓▓▓▓▓   ▐▓▓  ▐▓▓   ▐▓▓▓   ▐▓▓▓▓▄   ▐▓▓   ▐▓▓▓   ▐▓▓▓▓▄    ▐▓▓▓▓▓▓
▐▓▓      ▐▓▓  ▐▓▓  ▐▓▓▐▓▓     ▐▓▓    ▐▓▓  ▐▓▓ ▐▓▓ ▐▓▓  ▐▓▓ ▐▓▓ ▐▓▓ ▐▓▓     ▐▓▓     ▐▓▓▐▓▓  ▐▓▓ ▐▓▓  ▐▓▓  ▐▓▓▐▓▓  ▐▓▓ ▐▓▓  ▐▓▓  ▐▓▓▐▓▓  ▐▓▓ ▐▓▓  ▐▓▓  ▐▓▓
▐▓▓      ▐▓▓  ▐▓▓ ▐▓▓  ▐▓▓    ▐▓▓    ▐▓▓  ▐▓▓ ▐▓▓ ▐▓▓      ▐▓▓ ▐▓▓  ▐▓▓    ▐▓▓    ▐▓▓  ▐▓▓ ▐▓▓  ▐▓▓ ▐▓▓  ▐▓▓ ▐▓▓  ▐▓▓ ▐▓▓  ▐▓▓ ▐▓▓ ▐▓▓  ▐▓▓ ▐▓▓  ▐▓▓ ▐▓▓  ▐▓▓
▐▓▓      ▐▓▓  ▐▓▓ ▐▓▓  ▐▓▓    ▐▓▓    ▐▓▓  ▐▓▓ ▐▓▓ ▐▓▓      ▐▓▓ ▐▓▓  ▐▓▓    ▐▓▓    ▐▓▓  ▐▓▓ ▐▓▓  ▐▓▓ ▐▓▓  ▐▓▓ ▐▓▓  ▐▓▓ ▐▓▓  ▐▓▓ ▐▓▓ ▐▓▓  ▐▓▓ ▐▓▓  ▐▓▓ ▐▓▓  ▐▓▓
▐▓▓      ▐▓▓  ▐▓▓ ▐▓▓  ▐▓▓    ▐▓▓    ▐▓▓  ▐▓▓ ▐▓▓ ▐▓▓▐▓▓▓▓ ▐▓▓ ▐▓▓  ▐▓▓    ▐▓▓    ▐▓▓  ▐▓▓ ▐▓▓  ▐▓▓ ▐▓▓  ▐▓▓ ▐▓▓  ▐▓▓ ▐▓▓  ▐▓▓ ▐▓▓ ▐▓▓  ▐▓▓ ▐▓▓  ▐▓▓ ▐▓▓

▐▓▓      ▐▓▓  ▐▓▓ ▐▓▓▓▓▓▓▓    ▐▓▓    ▐▓▓▓▓▓▓▀ ▐▓▓ ▐▓▓  ▐▓▓ ▐▓▓ ▐▓▓  ▐▓▓    ▐▓▓    ▐▓▓▓▓▓▓▓ ▐▓▓  ▐▓▓  ▐▓▓  ▐▓▓ ▐▓▓  ▐▓▓ ▐▓▓  ▐▓▓ ▐▓▓ ▐▓▓  ▐▓▓ ▐▓▓  ▐▓▓  ▐▓▓▓▓▓
▐▒▒      ▐▒▒  ▐▒▒ ▐▒▒  ▐▒▒    ▐▒▒    ▐▒▒  ▐▒▒ ▐▒▒ ▐▒▒  ▐▒▒ ▐▒▒ ▐▒▒  ▐▒▒    ▐▒▒    ▐▒▒  ▐▒▒ ▐▒▒  ▐▒▒  ▐▒▒  ▐▒▒ ▐▒▒  ▐▒▒ ▐▒▒  ▐▒▒ ▐▒▒ ▐▒▒  ▐▒▒ ▐▒▒  ▐▒▒      ▐▒▒
▐░░      ▐░░  ▐░░ ▐░░  ▐░░    ▐░░    ▐░░  ▐░░ ▐░░ ▐░░  ▐░░ ▐░░ ▐░░  ▐░░    ▐░░    ▐░░  ▐░░ ▐░░  ▐░░  ▐░░  ▐░░ ▐░░  ▐░░ ▐░░  ▐░░ ▐░░ ▐░░  ▐░░ ▐░░  ▐░░  ▐░░
▐░░      ▐░░  ▐░░ ▐░░  ▐░░    ▐░░    ▐░░  ▐░░ ▐░░ ▐░░  ▐░░ ▐░░ ▐░░  ▐░░    ▐░░    ▐░░  ▐░░ ▐░░  ▐░░  ▐░░  ▐░░ ▐░░  ▐░░ ▐░░  ▐░░ ▐░░ ▐░░  ▐░░ ▐░░  ▐░░  ▐░░
▐▒▒  ▐▒▒ ▐▒▒  ▐▒▒ ▐▒▒  ▐▒▒    ▐▒▒    ▐▒▒  ▐▒▒ ▐▒▒ ▐▒▒  ▐▒▒ ▐▒▒ ▐▒▒  ▐▒▒    ▐▒▒    ▐▒▒  ▐▒▒ ▐▒▒  ▐▒▒  ▐▒▒  ▐▒▒▐▒▒  ▐▒▒  ▐▒▒  ▐▒▒  ▐▒▒▐▒▒  ▐▒▒  ▐▒▒ ▐▒▒  ▐▒▒
▐▓▓▓▓▓   ▐▓▓▓▓▓  ▐▓▓  ▐▓▓    ▐▓▓    ▐▓▓  ▐▓▓ ▐▓▓  ▐▓▓▓▓▓▓ ▐▓▓ ▐▓▓  ▐▓▓    ▐▓▓    ▐▓▓  ▐▓▓ ▐▓▓▓▒▒    ▐▓▓▓▓▓    ▐▓▓▓   ▐▓▓  ▐▓▓ ▐▓▓   ▐▓▓▓   ▐▓▓  ▐▓▓ ▐▓▓▓▓▓▓

Spring -- Generic analytical damped harmonic oscillator (number, Vector2/3, CFrame, 32D).

Created by CRIMOFD (2025). Released under the MIT License.
]]

--[[
AUTHOR: CRIMOFD
Spring -- High-Performance Analytical Damped Harmonic Oscillator

Solves the exact second-order ODE:
  d^2x/dt^2 + 2 * zeta * omega_0 * (dx/dt) + omega_0^2 * (x - target) = 0

Supported state spaces T:
  number           (1D scalar)
  Vector2          (2D Euclidean)
  Vector3          (3D Euclidean)
  CFrame           (SE(3): linear R^3 position + shortest-arc S^3 orientation)
  Trigintaduonion  (32D Cayley-Dickson vector space via fused zero-alloc loops)
]]
local Trigintaduonions = require("./Trigintaduonions")
type Trigintaduonion = Trigintaduonions.Trigintaduonion
local DIM: number = Trigintaduonions.Dimension or 32
local ERROR_FORMAT = "%q is not a valid member of Spring."
local EPSILON: number = if (Trigintaduonions :: any).Tolerances ~= nil
	then (Trigintaduonions :: any).Tolerances.rel
	else 1e-9
local TWO_PI = math.pi * 2

local SCRATCH_POS: { number } = table.create(DIM, 0)
local SCRATCH_VEL: { number } = table.create(DIM, 0)
local SCRATCH_POS_TRIG: Trigintaduonion = Trigintaduonions.fromArray(SCRATCH_POS)
local SCRATCH_VEL_TRIG: Trigintaduonion = Trigintaduonions.fromArray(SCRATCH_VEL)

local function copyTrig(x: Trigintaduonion): Trigintaduonion
	return Trigintaduonions.new(x)
end

export type nlerpable = number | Vector2 | Vector3 | CFrame | Trigintaduonion

export type Spring<T = nlerpable> = {
	Position: T,
	p: T,
	Velocity: T,
	v: T,
	AngularVelocity: Vector3,
	Target: T,
	t: T,
	Damping: number,
	d: number,
	Speed: number,
	s: number,
	Frequency: number,
	Clock: () -> number,

	Displacement: number,
	SpeedMagnitude: number,
	KineticEnergy: number,
	PotentialEnergy: number,
	TotalEnergy: number,

	Reset: (self: Spring<T>, target: T?) -> (),
	Snap: (self: Spring<T>) -> (),
	Impulse: (self: Spring<T>, velocity: T) -> (),
	Accelerate: (self: Spring<T>, acceleration: T, deltaTime: number) -> (),
	TimeSkip: (self: Spring<T>, delta: number) -> (),
	StepInto: (self: Spring<T>, delta: number, destPosition: T?, destVelocity: T?) -> (T, T),
	Peek: (self: Spring<T>, delta: number) -> (T, T),
	PeekAngularVelocity: (self: Spring<T>, delta: number) -> Vector3,
	SampleTrajectory: (self: Spring<T>, duration: number, steps: number) -> { T },
	IsAtRest: (self: Spring<T>, epsilon: number?) -> boolean,
	EstimateSettleTime: (self: Spring<T>, threshold: number?) -> number,
	SetFrequency: (self: Spring<T>, hz: number) -> (),
	SetHalfLife: (self: Spring<T>, halfLifeSeconds: number) -> (),
	SetSettleTime: (self: Spring<T>, settleSeconds: number, damping: number?, threshold: number?) -> (),

	_clock: () -> number,
	_time: number,
	_position: T,
	_velocity: T,
	_angularVelocity: Vector3,
	_cachedAngularVelocity: Vector3,
	_target: T,
	_damping: number,
	_speed: number,
	_initial: T,
	_kind: number,
	_cachedTime: number,
	_cachedPosition: T,
	_cachedVelocity: T,
	_trigPosCache: Trigintaduonion?,
	_trigVelCache: Trigintaduonion?,
}

export type SpringModule = {
	_type: string,
	VERSION: string,
	new: <T>(initial: T, damping: number?, speed: number?, clock: (() -> number)?) -> Spring<T>,
	fromFrequency: <T>(initial: T, damping: number, frequencyHz: number, clock: (() -> number)?) -> Spring<T>,
	fromHalfLife: <T>(initial: T, damping: number, halfLifeSeconds: number, clock: (() -> number)?) -> Spring<T>,
	Reset: <T>(self: Spring<T>, target: T?) -> (),
	Snap: <T>(self: Spring<T>) -> (),
	Impulse: <T>(self: Spring<T>, velocity: T) -> (),
	Accelerate: <T>(self: Spring<T>, acceleration: T, deltaTime: number) -> (),
	TimeSkip: <T>(self: Spring<T>, delta: number) -> (),
	StepInto: <T>(self: Spring<T>, delta: number, destPosition: T?, destVelocity: T?) -> (T, T),
	Peek: <T>(self: Spring<T>, delta: number) -> (T, T),
	PeekAngularVelocity: <T>(self: Spring<T>, delta: number) -> Vector3,
	SampleTrajectory: <T>(self: Spring<T>, duration: number, steps: number) -> { T },
	IsAtRest: <T>(self: Spring<T>, epsilon: number?) -> boolean,
	EstimateSettleTime: <T>(self: Spring<T>, threshold: number?) -> number,
	SetFrequency: <T>(self: Spring<T>, hz: number) -> (),
	SetHalfLife: <T>(self: Spring<T>, halfLifeSeconds: number) -> (),
	SetSettleTime: <T>(self: Spring<T>, settleSeconds: number, damping: number?, threshold: number?) -> (),
	__index: (self: any, index: string) -> any,
	__newindex: (self: any, index: string, value: any) -> (),
}

-- shortcut: keep internal table untyped and cast at export so internal bodies avoid generic-T annotations, upgrade if you want strict internal body checking.
local Spring = {}
Spring._type = "Spring"
Spring.VERSION = "2.0.0"

local KIND_GENERIC = 0
local KIND_NUMBER = 1
local KIND_VECTOR2 = 2
local KIND_VECTOR3 = 3
local KIND_CFRAME = 4
local KIND_TRIGINTADUONION = 5

local function copyStateValue(kind: number, value: any): any
	if kind == KIND_TRIGINTADUONION then
		return copyTrig(value)
	end
	return value
end

local function classifyValue(val: any): number
	local t = typeof(val)
	if t == "number" then
		return KIND_NUMBER
	elseif t == "Vector2" then
		return KIND_VECTOR2
	elseif t == "Vector3" then
		return KIND_VECTOR3
	elseif t == "CFrame" then
		return KIND_CFRAME
	elseif t == "table" and getmetatable(val) == Trigintaduonions then
		return KIND_TRIGINTADUONION
	end
	return KIND_GENERIC
end

local function zeroOf(kind: number, sample: any): any
	if kind == KIND_NUMBER then
		return 0
	elseif kind == KIND_VECTOR2 then
		return Vector2.zero
	elseif kind == KIND_VECTOR3 then
		return Vector3.zero
	elseif kind == KIND_CFRAME then
		return CFrame.identity
	elseif kind == KIND_TRIGINTADUONION then
		return Trigintaduonions.new()
	end
	return sample * 0
end

local function cfToQuat(cf: CFrame): (number, number, number, number)
	local axis, angle = cf:ToAxisAngle()
	if angle == 0 then
		return 0, 0, 0, 1
	end
	local halfAngle = angle * 0.5
	local s = math.sin(halfAngle)
	return axis.X * s, axis.Y * s, axis.Z * s, math.cos(halfAngle)
end

local function quatLogDiff(
	x0: number,
	y0: number,
	z0: number,
	w0: number,
	xT: number,
	yT: number,
	zT: number,
	wT: number
): (number, number, number)
	local dot = x0 * xT + y0 * yT + z0 * zT + w0 * wT
	if dot < 0 then
		xT, yT, zT, wT = -xT, -yT, -zT, -wT
	end

	local ex = w0 * xT - x0 * wT - y0 * zT + z0 * yT
	local ey = w0 * yT + x0 * zT - y0 * wT - z0 * xT
	local ez = w0 * zT - x0 * yT + y0 * xT - z0 * wT
	local ew = math.clamp(w0 * wT + x0 * xT + y0 * yT + z0 * zT, -1, 1)

	local sinHalf = math.sqrt(ex * ex + ey * ey + ez * ez)
	if sinHalf < 1e-12 then
		return 0, 0, 0
	end

	local scale = (2 * math.atan2(sinHalf, ew)) / sinHalf
	return ex * scale, ey * scale, ez * scale
end

local function quatExpApplyRight(
	rx: number,
	ry: number,
	rz: number,
	x0: number,
	y0: number,
	z0: number,
	w0: number
): (number, number, number, number)
	local angle = math.sqrt(rx * rx + ry * ry + rz * rz)
	if angle < 1e-12 then
		return x0, y0, z0, w0
	end

	local halfAngle = angle * 0.5
	local s = math.sin(halfAngle) / angle
	local dx = rx * s
	local dy = ry * s
	local dz = rz * s
	local dw = math.cos(halfAngle)

	local x1 = w0 * dx + x0 * dw + y0 * dz - z0 * dy
	local y1 = w0 * dy - x0 * dz + y0 * dw + z0 * dx
	local z1 = w0 * dz + x0 * dy - y0 * dx + z0 * dw
	local w1 = w0 * dw - x0 * dx - y0 * dy - z0 * dz

	local invLen = 1 / math.sqrt(x1 * x1 + y1 * y1 + z1 * z1 + w1 * w1)
	return x1 * invLen, y1 * invLen, z1 * invLen, w1 * invLen
end

local function stepFactors(
	dampingFactor: number,
	speed: number,
	dt: number
): (number, number, number, number)
	local deltaTime = speed * dt
	local dampingSquared = dampingFactor * dampingFactor

	local angFreq: number, sinTheta: number, cosTheta: number
	if dampingSquared < 1 then
		angFreq = math.sqrt(1 - dampingSquared)
		local exponential = math.exp(-dampingFactor * deltaTime) / angFreq
		cosTheta = exponential * math.cos(angFreq * deltaTime)
		sinTheta = exponential * math.sin(angFreq * deltaTime)
	elseif dampingSquared == 1 then
		angFreq = 1
		local exponential = math.exp(-dampingFactor * deltaTime)
		cosTheta, sinTheta = exponential, exponential * deltaTime
	else
		angFreq = math.sqrt(dampingSquared - 1)
		local angFreq2 = 2 * angFreq
		local u = math.exp((-dampingFactor + angFreq) * deltaTime) / angFreq2
		local v = math.exp((-dampingFactor - angFreq) * deltaTime) / angFreq2
		cosTheta, sinTheta = u + v, u - v
	end

	local pullToTarget = 1 - (angFreq * cosTheta + dampingFactor * sinTheta)
	local velPosPush = sinTheta / speed
	local velPushRate = speed * sinTheta
	local velocityDecay = angFreq * cosTheta - dampingFactor * sinTheta

	return pullToTarget, velPosPush, velPushRate, velocityDecay
end

local function fromRestRatio(dampingFactor: number, u: number): number
	local z2 = dampingFactor * dampingFactor
	if z2 < 1 then
		local wd = math.sqrt(1 - z2)
		return math.exp(-dampingFactor * u) * (math.cos(wd * u) + (dampingFactor / wd) * math.sin(wd * u))
	elseif z2 == 1 then
		return math.exp(-u) * (1 + u)
	else
		local wd = math.sqrt(z2 - 1)
		return math.exp(-dampingFactor * u) * (math.cosh(wd * u) + (dampingFactor / wd) * math.sinh(wd * u))
	end
end

local function envelopeRatio(dampingFactor: number, u: number): number
	local z2 = dampingFactor * dampingFactor
	if z2 < 1 then
		return math.exp(-dampingFactor * u) / math.sqrt(1 - z2)
	elseif z2 == 1 then
		return math.exp(-u) * (1 + u)
	else
		local wd = math.sqrt(z2 - 1)
		return (dampingFactor / wd) * math.exp(-(dampingFactor - wd) * u)
	end
end

local function solveDecreasing(g: (number) -> number, target: number): number
	local lo = 0
	local hi = 1
	while g(hi) > target do
		hi *= 2
		assert(hi < 1e9, "solveDecreasing: no crossing found")
	end
	for _ = 1, 100 do
		local mid = 0.5 * (lo + hi)
		if g(mid) > target then
			lo = mid
		else
			hi = mid
		end
	end
	return 0.5 * (lo + hi)
end

local function solveFromRestRatio(dampingFactor: number, ratio: number): number
	assert(ratio > 0 and ratio < 1, "solveFromRestRatio: ratio must be in (0, 1)")
	if dampingFactor >= 1 then
		return solveDecreasing(function(u: number): number
			return fromRestRatio(dampingFactor, u)
		end, ratio)
	end
	local step = 0.25
	local lo = 0
	local hi = step
	while fromRestRatio(dampingFactor, hi) > ratio do
		lo = hi
		hi += step
		assert(hi < 1e6, "solveFromRestRatio: no crossing found")
	end
	for _ = 1, 100 do
		local mid = 0.5 * (lo + hi)
		if fromRestRatio(dampingFactor, mid) > ratio then
			lo = mid
		else
			hi = mid
		end
	end
	return 0.5 * (lo + hi)
end

local function halfLifeSpeed(dampingFactor: number, halfLifeSeconds: number): number
	return solveFromRestRatio(dampingFactor, 0.5) / halfLifeSeconds
end

local function settleSpeed(dampingFactor: number, settleSeconds: number, threshold: number): number
	return solveDecreasing(function(u: number): number
		return envelopeRatio(dampingFactor, u)
	end, threshold) / settleSeconds
end

local function packVelocityCF(linVel: Vector3, angVel: Vector3): CFrame
	local n = math.sqrt(angVel.X * angVel.X + angVel.Y * angVel.Y + angVel.Z * angVel.Z)
	if n > 1e-12 then
		return CFrame.fromAxisAngle(Vector3.new(angVel.X / n, angVel.Y / n, angVel.Z / n), n) + linVel
	end
	return CFrame.new(linVel)
end

local function evaluateState(
	kind: number,
	currentPosition: any,
	currentVelocity: any,
	targetPosition: any,
	dampingFactor: number,
	speed: number,
	dt: number,
	trigPosDest: Trigintaduonion?,
	trigVelDest: Trigintaduonion?,
	angVel: Vector3?
): (any, any, Vector3?)
	if dt <= 0 or speed <= 0 then
		return currentPosition, currentVelocity, angVel
	end

	local pullToTarget, velPosPush, velPushRate, velocityDecay = stepFactors(dampingFactor, speed, dt)

	if kind == KIND_TRIGINTADUONION then
		local p = currentPosition :: Trigintaduonion
		local v = currentVelocity :: Trigintaduonion
		local t = targetPosition :: Trigintaduonion

		for i = 1, DIM do
			local pi = p[i]
			local vi = v[i]
			local diff = t[i] - pi
			SCRATCH_POS[i] = pi + diff * pullToTarget + vi * velPosPush
			SCRATCH_VEL[i] = diff * velPushRate + vi * velocityDecay
		end

		if trigPosDest ~= nil and trigVelDest ~= nil then
			Trigintaduonions.copyInto(trigPosDest, SCRATCH_POS_TRIG)
			Trigintaduonions.copyInto(trigVelDest, SCRATCH_VEL_TRIG)
			return trigPosDest, trigVelDest, nil
		end

		return Trigintaduonions.new(SCRATCH_POS), Trigintaduonions.new(SCRATCH_VEL), nil
	elseif kind == KIND_NUMBER then
		local p = currentPosition :: number
		local v = currentVelocity :: number
		local diff = (targetPosition :: number) - p
		return p + diff * pullToTarget + v * velPosPush, diff * velPushRate + v * velocityDecay, nil
	elseif kind == KIND_VECTOR3 then
		local p = currentPosition :: Vector3
		local v = currentVelocity :: Vector3
		local diff = (targetPosition :: Vector3) - p
		return p + diff * pullToTarget + v * velPosPush, diff * velPushRate + v * velocityDecay, nil
	elseif kind == KIND_VECTOR2 then
		local p = currentPosition :: Vector2
		local v = currentVelocity :: Vector2
		local diff = (targetPosition :: Vector2) - p
		return p + diff * pullToTarget + v * velPosPush, diff * velPushRate + v * velocityDecay, nil
	elseif kind == KIND_CFRAME then
		local pCF = currentPosition :: CFrame
		local vCF = currentVelocity :: CFrame
		local tCF = targetPosition :: CFrame

		local posDiff = tCF.Position - pCF.Position
		local linVel = vCF.Position
		local newPos = pCF.Position + posDiff * pullToTarget + linVel * velPosPush
		local newLinVel = posDiff * velPushRate + linVel * velocityDecay

		local qx0, qy0, qz0, qw0 = cfToQuat(pCF)
		local qxT, qyT, qzT, qwT = cfToQuat(tCF)
		local errX, errY, errZ = quatLogDiff(qx0, qy0, qz0, qw0, qxT, qyT, qzT, qwT)

		local w = angVel :: Vector3
		local wx = w.X
		local wy = w.Y
		local wz = w.Z

		local rotStepX = errX * pullToTarget + wx * velPosPush
		local rotStepY = errY * pullToTarget + wy * velPosPush
		local rotStepZ = errZ * pullToTarget + wz * velPosPush

		local newWx = errX * velPushRate + wx * velocityDecay
		local newWy = errY * velPushRate + wy * velocityDecay
		local newWz = errZ * velPushRate + wz * velocityDecay

		local qx1, qy1, qz1, qw1 = quatExpApplyRight(rotStepX, rotStepY, rotStepZ, qx0, qy0, qz0, qw0)
		local newRotCF = CFrame.new(newPos.X, newPos.Y, newPos.Z, qx1, qy1, qz1, qw1)

		local newAngVel = Vector3.new(newWx, newWy, newWz)
		local newVelCF = packVelocityCF(newLinVel, newAngVel)

		return newRotCF, newVelCF, newAngVel
	end

	local positionDifference = targetPosition - currentPosition
	local newPosition = currentPosition + positionDifference * pullToTarget + currentVelocity * velPosPush
	local newVelocity = positionDifference * velPushRate + currentVelocity * velocityDecay
	return newPosition, newVelocity, nil
end

local function _positionVelocity(self: any, now: number): (any, any)
	if now == self._cachedTime then
		return self._cachedPosition, self._cachedVelocity
	end

	local posDest: Trigintaduonion? = if self._kind == KIND_TRIGINTADUONION then self._trigPosCache else nil
	local velDest: Trigintaduonion? = if self._kind == KIND_TRIGINTADUONION then self._trigVelCache else nil

	local newPosition, newVelocity, newAngVel = evaluateState(
		self._kind,
		self._position,
		self._velocity,
		self._target,
		self._damping,
		self._speed,
		now - self._time,
		posDest,
		velDest,
		self._angularVelocity
	)

	self._cachedTime = now
	self._cachedPosition = newPosition
	self._cachedVelocity = newVelocity
	if self._kind == KIND_CFRAME then
		self._cachedAngularVelocity = newAngVel
	end

	return newPosition, newVelocity
end

local function measureNormSq(kind: number, val: any, angVel: Vector3?): number
	if kind == KIND_TRIGINTADUONION then
		local x = val :: Trigintaduonion
		local sum = 0
		for i = 1, DIM do
			local xi = x[i]
			sum += xi * xi
		end
		return sum
	elseif kind == KIND_NUMBER then
		local n = val :: number
		return n * n
	elseif kind == KIND_VECTOR3 then
		local v = val :: Vector3
		return v:Dot(v)
	elseif kind == KIND_VECTOR2 then
		local v = val :: Vector2
		return v:Dot(v)
	elseif kind == KIND_CFRAME then
		assert(angVel ~= nil, "measureNormSq: CFrame kind requires the angular velocity Vector3")
		local cf = val :: CFrame
		local w = angVel :: Vector3
		return cf.Position:Dot(cf.Position) + w:Dot(w)
	end
	return 0
end

local function measureDiffNormSq(kind: number, a: any, b: any): number
	if kind == KIND_TRIGINTADUONION then
		local xa = a :: Trigintaduonion
		local xb = b :: Trigintaduonion
		local sum = 0
		for i = 1, DIM do
			local d = xa[i] - xb[i]
			sum += d * d
		end
		return sum
	elseif kind == KIND_NUMBER then
		local d = (a :: number) - (b :: number)
		return d * d
	elseif kind == KIND_VECTOR3 then
		local d = (a :: Vector3) - (b :: Vector3)
		return d:Dot(d)
	elseif kind == KIND_VECTOR2 then
		local d = (a :: Vector2) - (b :: Vector2)
		return d:Dot(d)
	elseif kind == KIND_CFRAME then
		local cfA = a :: CFrame
		local cfB = b :: CFrame
		local dp = cfA.Position - cfB.Position
		local qx0, qy0, qz0, qw0 = cfToQuat(cfA)
		local qx1, qy1, qz1, qw1 = cfToQuat(cfB)
		local ex, ey, ez = quatLogDiff(qx0, qy0, qz0, qw0, qx1, qy1, qz1, qw1)
		return dp:Dot(dp) + ex * ex + ey * ey + ez * ez
	end
	return 0
end

local function measureDispVelDot(kind: number, pos: any, target: any, vel: any, angVel: Vector3?): number
	if kind == KIND_TRIGINTADUONION then
		local xp = pos :: Trigintaduonion
		local xt = target :: Trigintaduonion
		local xv = vel :: Trigintaduonion
		local sum = 0
		for i = 1, DIM do
			sum += (xp[i] - xt[i]) * xv[i]
		end
		return sum
	elseif kind == KIND_NUMBER then
		return ((pos :: number) - (target :: number)) * (vel :: number)
	elseif kind == KIND_VECTOR3 then
		return ((pos :: Vector3) - (target :: Vector3)):Dot(vel :: Vector3)
	elseif kind == KIND_VECTOR2 then
		return ((pos :: Vector2) - (target :: Vector2)):Dot(vel :: Vector2)
	elseif kind == KIND_CFRAME then
		assert(angVel ~= nil, "measureDispVelDot: CFrame kind requires the angular velocity Vector3")
		local cfP = pos :: CFrame
		local cfT = target :: CFrame
		local cfV = vel :: CFrame
		local dp = cfP.Position - cfT.Position
		local qx0, qy0, qz0, qw0 = cfToQuat(cfP)
		local qx1, qy1, qz1, qw1 = cfToQuat(cfT)
		local ex, ey, ez = quatLogDiff(qx0, qy0, qz0, qw0, qx1, qy1, qz1, qw1)
		local w = angVel :: Vector3
		return dp:Dot(cfV.Position) + ex * w.X + ey * w.Y + ez * w.Z
	end
	return 0
end

local function addValues(kind: number, a: any, b: any): any
	if kind == KIND_TRIGINTADUONION then
		local xa = a :: Trigintaduonion
		local xb = b :: Trigintaduonion
		for i = 1, DIM do
			SCRATCH_VEL[i] = xa[i] + xb[i]
		end
		return Trigintaduonions.new(SCRATCH_VEL)
	end
	assert(kind ~= KIND_CFRAME, "addValues: CFrame velocities must be added as Vector3s (see Impulse/Accelerate)")
	return a + b
end

function Spring.new(initial: any, damping: number?, speed: number?, clock: (() -> number)?): any
	local l_damping = if damping ~= nil then math.max(0, damping) else 1
	local l_speed = if speed ~= nil then math.max(0, speed) else 1
	local l_clock = clock or os.clock
	local now = l_clock()
	local kind = classifyValue(initial)
	local zeroVel = zeroOf(kind, initial)

	local trigPosCache: Trigintaduonion? = if kind == KIND_TRIGINTADUONION then Trigintaduonions.new() else nil
	local trigVelCache: Trigintaduonion? = if kind == KIND_TRIGINTADUONION then Trigintaduonions.new() else nil

	local self = {
		_clock = l_clock,
		_time = now,
		_position = copyStateValue(kind, initial),
		_velocity = zeroVel,
		_angularVelocity = Vector3.zero,
		_cachedAngularVelocity = Vector3.zero,
		_target = copyStateValue(kind, initial),
		_damping = l_damping,
		_speed = l_speed,
		_initial = copyStateValue(kind, initial),
		_kind = kind,
		_cachedTime = now,
		_cachedPosition = copyStateValue(kind, initial),
		_cachedVelocity = zeroVel,
		_trigPosCache = trigPosCache,
		_trigVelCache = trigVelCache,
	}

	return setmetatable(self, Spring)
end

function Spring.fromFrequency(
	initial: any,
	damping: number,
	frequencyHz: number,
	clock: (() -> number)?
): any
	return Spring.new(initial, damping, math.max(0, frequencyHz) * TWO_PI, clock)
end

function Spring.fromHalfLife(
	initial: any,
	damping: number,
	halfLifeSeconds: number,
	clock: (() -> number)?
): any
	assert(damping > 0 and halfLifeSeconds > 0, "fromHalfLife requires positive damping and halfLifeSeconds")
	local speed = halfLifeSpeed(damping, halfLifeSeconds)
	return Spring.new(initial, damping, speed, clock)
end

local function commitState(rawSelf: any, pos: any, vel: any, now: number)
	local kind = rawSelf._kind
	rawSelf._position = copyStateValue(kind, pos)
	rawSelf._velocity = copyStateValue(kind, vel)
	rawSelf._time = now
	rawSelf._cachedTime = now
	rawSelf._cachedPosition = rawSelf._position
	rawSelf._cachedVelocity = rawSelf._velocity
end

local function Reset(self: any, target: any?)
	local now = self._clock()
	local setTo = if target ~= nil then target else self._initial
	local zeroVel = zeroOf(self._kind, setTo)
	commitState(self, setTo, zeroVel, now)
	self._target = copyStateValue(self._kind, setTo)
	self._angularVelocity = Vector3.zero
	self._cachedAngularVelocity = Vector3.zero
end

Spring.Reset = Reset

local function Snap(self: any)
	local now = self._clock()
	local target = self._target
	local zeroVel = zeroOf(self._kind, target)
	commitState(self, target, zeroVel, now)
	self._angularVelocity = Vector3.zero
	self._cachedAngularVelocity = Vector3.zero
end

Spring.Snap = Snap

local function Impulse(self: any, velocity: any)
	local now = self._clock()
	local pos, vel = _positionVelocity(self, now)
	if self._kind == KIND_CFRAME then
		local velCF = vel :: CFrame
		local impCF = velocity :: CFrame
		local impAxis, impAng = impCF:ToAxisAngle()
		local newLinVel = velCF.Position + impCF.Position
		local w = self._cachedAngularVelocity :: Vector3
		local newAngVel = w + Vector3.new(impAxis.X * impAng, impAxis.Y * impAng, impAxis.Z * impAng)
		commitState(self, pos, packVelocityCF(newLinVel, newAngVel), now)
		self._angularVelocity = newAngVel
		self._cachedAngularVelocity = newAngVel
		return
	end
	local newVel = addValues(self._kind, vel, velocity)
	commitState(self, pos, newVel, now)
end

Spring.Impulse = Impulse

local function Accelerate(self: any, acceleration: any, deltaTime: number)
	if deltaTime == 0 then
		return
	end
	local now = self._clock()
	local pos, vel = _positionVelocity(self, now)
	local kind = self._kind
	if kind == KIND_CFRAME then
		local velCF = vel :: CFrame
		local accCF = acceleration :: CFrame
		local ax, ang = accCF:ToAxisAngle()
		local w = self._cachedAngularVelocity :: Vector3
		local newLinVel = velCF.Position + accCF.Position * deltaTime
		local newAngVel = w +
			Vector3.new(ax.X * ang * deltaTime, ax.Y * ang * deltaTime, ax.Z * ang * deltaTime)
		commitState(self, pos, packVelocityCF(newLinVel, newAngVel), now)
		self._angularVelocity = newAngVel
		self._cachedAngularVelocity = newAngVel
		return
	end
	local dv: any
	if kind == KIND_TRIGINTADUONION then
		local acc = acceleration :: Trigintaduonion
		for i = 1, DIM do
			SCRATCH_POS[i] = acc[i] * deltaTime
		end
		dv = Trigintaduonions.new(SCRATCH_POS)
	else
		dv = acceleration * deltaTime
	end

	local newVel = addValues(kind, vel, dv)
	commitState(self, pos, newVel, now)
end

Spring.Accelerate = Accelerate

local function TimeSkip(self: any, delta: number)
	local now = self._clock()
	local position, velocity = _positionVelocity(self, now + delta)
	commitState(self, position, velocity, now)
	self._angularVelocity = self._cachedAngularVelocity
end

Spring.TimeSkip = TimeSkip

local function StepInto(self: any, delta: number, destPosition: any?, destVelocity: any?): (any, any)
	if destPosition ~= nil and destVelocity ~= nil then
		assert(not rawequal(destPosition, destVelocity), "StepInto destPosition and destVelocity must be distinct values")
	end

	local now = self._clock()
	local posNow, velNow = _positionVelocity(self, now)

	local newPosition: any
	local newVelocity: any

	if self._kind == KIND_TRIGINTADUONION then
		local p = posNow :: Trigintaduonion
		local v = velNow :: Trigintaduonion
		local target = self._target :: Trigintaduonion
		local outPos = if destPosition ~= nil then (destPosition :: Trigintaduonion) else Trigintaduonions.new()
		local outVel = if destVelocity ~= nil then (destVelocity :: Trigintaduonion) else Trigintaduonions.new()
		local speed = self._speed

		if delta <= 0 or speed <= 0 then
			for i = 1, DIM do
				outPos[i] = p[i]
				outVel[i] = v[i]
			end
		else
			local pullToTarget, velPosPush, velPushRate, velocityDecay = stepFactors(self._damping, speed, delta)
			for i = 1, DIM do
				local pi = p[i]
				local vi = v[i]
				local diff = target[i] - pi
				outPos[i] = pi + diff * pullToTarget + vi * velPosPush
				outVel[i] = diff * velPushRate + vi * velocityDecay
			end
		end

		newPosition, newVelocity = outPos, outVel
	else
		local newAngVel: Vector3? = nil
		newPosition, newVelocity, newAngVel = evaluateState(
			self._kind,
			posNow,
			velNow,
			self._target,
			self._damping,
			self._speed,
			delta,
			nil,
			nil,
			self._cachedAngularVelocity
		)
		if self._kind == KIND_CFRAME then
			self._angularVelocity = newAngVel :: Vector3
		end
	end

	self._position = newPosition
	self._velocity = newVelocity
	self._time = now
	self._cachedTime = now
	self._cachedPosition = newPosition
	self._cachedVelocity = newVelocity
	self._cachedAngularVelocity = self._angularVelocity

	return newPosition, newVelocity
end

Spring.StepInto = StepInto

local function Peek(self: any, delta: number): (any, any)
	local now = self._clock()
	local posNow, velNow = _positionVelocity(self, now)
	if delta == 0 then
		if self._kind == KIND_TRIGINTADUONION then
			return Trigintaduonions.new(posNow :: Trigintaduonion), Trigintaduonions.new(velNow :: Trigintaduonion)
		end
		return posNow, velNow
	end
	local p, v = evaluateState(
		self._kind,
		posNow,
		velNow,
		self._target,
		self._damping,
		self._speed,
		delta,
		nil,
		nil,
		self._cachedAngularVelocity
	)
	return p, v
end

Spring.Peek = Peek

local function PeekAngularVelocity(self: any, delta: number): Vector3
	assert(self._kind == KIND_CFRAME, "PeekAngularVelocity is only defined for CFrame springs")
	local now = self._clock()
	local posNow, velNow = _positionVelocity(self, now)
	if delta == 0 then
		return self._cachedAngularVelocity :: Vector3
	end
	local _, _, newAngVel = evaluateState(
		self._kind,
		posNow,
		velNow,
		self._target,
		self._damping,
		self._speed,
		delta,
		nil,
		nil,
		self._cachedAngularVelocity
	)
	return newAngVel :: Vector3
end

Spring.PeekAngularVelocity = PeekAngularVelocity

local function SampleTrajectory(self: any, duration: number, steps: number): { any }
	assert(steps >= 1 and steps % 1 == 0, "steps must be a positive integer")
	local now = self._clock()
	local posNow, velNow = _positionVelocity(self, now)
	local firstSample = if self._kind == KIND_TRIGINTADUONION
		then Trigintaduonions.new(posNow :: Trigintaduonion)
		else posNow
	local samples = table.create(steps + 1, firstSample)

	local kind = self._kind
	local target = self._target
	local damping = self._damping
	local speed = self._speed
	local dt = duration / steps

	for stepIdx = 1, steps do
		local p, _ = evaluateState(
			kind,
			posNow,
			velNow,
			target,
			damping,
			speed,
			dt * stepIdx,
			nil,
			nil,
			self._cachedAngularVelocity
		)
		samples[stepIdx + 1] = p
	end

	return samples
end

Spring.SampleTrajectory = SampleTrajectory

local function IsAtRest(self: any, epsilon: number?): boolean
	local tol = epsilon or EPSILON
	local pos, vel = _positionVelocity(self, self._clock())
	local distSq = measureDiffNormSq(self._kind, pos, self._target)
	local velSq = measureNormSq(self._kind, vel, self._cachedAngularVelocity)
	return distSq <= tol * tol and velSq <= tol * tol
end

Spring.IsAtRest = IsAtRest

local function EstimateSettleTime(self: any, threshold: number?): number
	local tol = threshold or 1e-4
	local damping = self._damping
	local speed = self._speed
	if damping <= 0 or speed <= 0 then
		return math.huge
	end

	local pos, vel = _positionVelocity(self, self._clock())
	local distSq = measureDiffNormSq(self._kind, pos, self._target)
	local velSq = measureNormSq(self._kind, vel, self._cachedAngularVelocity)
	local dist = math.sqrt(distSq)
	local velNorm = math.sqrt(velSq)
	local dot = measureDispVelDot(self._kind, pos, self._target, vel, self._cachedAngularVelocity)
	local omega = speed
	local zeta = damping

	if zeta < 1 then
		local wd = omega * math.sqrt(1 - zeta * zeta)
		local vPlusSq = math.max(0, velSq + 2 * zeta * omega * dot + (zeta * omega) ^ 2 * distSq)
		local amplitude = math.sqrt(distSq + vPlusSq / (wd * wd))
		if amplitude <= tol then
			return 0
		end
		return math.log(amplitude / tol) / (zeta * omega)
	elseif zeta == 1 then
		local vPlusSq = math.max(0, velSq + 2 * omega * dot + omega * omega * distSq)
		local m = math.max(dist, math.sqrt(vPlusSq) / omega)
		if m <= tol then
			return 0
		end
		local u = solveDecreasing(function(x: number): number
			return m * math.exp(-x) * (1 + x)
		end, tol)
		return u / omega
	else
		local wd = omega * math.sqrt(zeta * zeta - 1)
		local lambda1 = zeta * omega - wd
		local b = (velNorm + zeta * omega * dist) / wd
		if b <= tol then
			return 0
		end
		return math.log(b / tol) / lambda1
	end
end

Spring.EstimateSettleTime = EstimateSettleTime

local function SetFrequency(self: any, hz: number)
	local now = self._clock()
	local pos, vel = _positionVelocity(self, now)
	commitState(self, pos, vel, now)
	self._angularVelocity = self._cachedAngularVelocity
	self._speed = math.max(0, hz) * TWO_PI
	self._cachedTime = -math.huge
end

Spring.SetFrequency = SetFrequency

local function SetHalfLife(self: any, halfLifeSeconds: number)
	assert(self._damping > 0 and halfLifeSeconds > 0, "SetHalfLife requires positive Damping and halfLifeSeconds")
	local now = self._clock()
	local pos, vel = _positionVelocity(self, now)
	commitState(self, pos, vel, now)
	self._angularVelocity = self._cachedAngularVelocity
	self._speed = halfLifeSpeed(self._damping, halfLifeSeconds)
	self._cachedTime = -math.huge
end

Spring.SetHalfLife = SetHalfLife

local function SetSettleTime(self: any, settleSeconds: number, damping: number?, threshold: number?)
	assert(settleSeconds > 0, "SetSettleTime requires positive settleSeconds")
	assert(threshold == nil or (threshold > 0 and threshold < 1), "SetSettleTime threshold must be in (0, 1)")
	local now = self._clock()
	local pos, vel = _positionVelocity(self, now)
	local z = if damping ~= nil then math.max(1e-4, damping) else math.max(1e-4, self._damping)
	commitState(self, pos, vel, now)
	self._angularVelocity = self._cachedAngularVelocity
	self._damping = z
	self._speed = settleSpeed(z, settleSeconds, threshold or 0.01)
	self._cachedTime = -math.huge
end

Spring.SetSettleTime = SetSettleTime

function Spring.__index(self: any, index: string): any
	local member = Spring[index]
	if member ~= nil then
		return member
	elseif index == "Position" or index == "p" then
		local position, _ = _positionVelocity(self, self._clock())
		return copyStateValue(self._kind, position)
	elseif index == "Velocity" or index == "v" then
		local _, velocity = _positionVelocity(self, self._clock())
		return copyStateValue(self._kind, velocity)
	elseif index == "AngularVelocity" then
		assert(self._kind == KIND_CFRAME, "Spring.AngularVelocity is only defined for CFrame springs")
		_positionVelocity(self, self._clock())
		return self._cachedAngularVelocity
	elseif index == "Target" or index == "t" then
		return copyStateValue(self._kind, self._target)
	elseif index == "Damping" or index == "d" then
		return self._damping
	elseif index == "Speed" or index == "s" then
		return self._speed
	elseif index == "Frequency" then
		return self._speed / TWO_PI
	elseif index == "Clock" then
		return self._clock
	elseif index == "Displacement" then
		local pos, _ = _positionVelocity(self, self._clock())
		return math.sqrt(measureDiffNormSq(self._kind, pos, self._target))
	elseif index == "SpeedMagnitude" then
		local _, vel = _positionVelocity(self, self._clock())
		return math.sqrt(measureNormSq(self._kind, vel, self._cachedAngularVelocity))
	elseif index == "KineticEnergy" then
		local _, vel = _positionVelocity(self, self._clock())
		return 0.5 * measureNormSq(self._kind, vel, self._cachedAngularVelocity)
	elseif index == "PotentialEnergy" then
		local pos, _ = _positionVelocity(self, self._clock())
		local w = self._speed
		return 0.5 * w * w * measureDiffNormSq(self._kind, pos, self._target)
	elseif index == "TotalEnergy" then
		local pos, vel = _positionVelocity(self, self._clock())
		local w = self._speed
		return 0.5 * measureNormSq(self._kind, vel, self._cachedAngularVelocity) +
			0.5 * w * w * measureDiffNormSq(self._kind, pos, self._target)
	end
	error(string.format(ERROR_FORMAT, tostring(index)), 2)
end

function Spring.__newindex(self: any, index: string, value: any)
	local now = self._clock()
	if index == "Position" or index == "p" then
		local _, velocity = _positionVelocity(self, now)
		commitState(self, value, velocity, now)
		self._angularVelocity = self._cachedAngularVelocity
	elseif index == "Velocity" or index == "v" then
		local position, _ = _positionVelocity(self, now)
		commitState(self, position, value, now)
		if self._kind == KIND_CFRAME then
			local ax, ang = (value :: CFrame):ToAxisAngle()
			self._angularVelocity = Vector3.new(ax.X * ang, ax.Y * ang, ax.Z * ang)
		end
	elseif index == "AngularVelocity" then
		assert(self._kind == KIND_CFRAME, "Spring.AngularVelocity is only defined for CFrame springs")
		local position, velocity = _positionVelocity(self, now)
		commitState(self, position, packVelocityCF(((velocity :: any) :: CFrame).Position, value :: Vector3), now)
		self._angularVelocity = value
	elseif index == "Target" or index == "t" then
		local position, velocity = _positionVelocity(self, now)
		commitState(self, position, velocity, now)
		self._target = copyStateValue(self._kind, value)
		self._angularVelocity = self._cachedAngularVelocity
	elseif index == "Damping" or index == "d" then
		local position, velocity = _positionVelocity(self, now)
		commitState(self, position, velocity, now)
		self._damping = math.max(0, value)
		self._angularVelocity = self._cachedAngularVelocity
	elseif index == "Speed" or index == "s" then
		local position, velocity = _positionVelocity(self, now)
		commitState(self, position, velocity, now)
		self._speed = math.max(0, value)
		self._angularVelocity = self._cachedAngularVelocity
	elseif index == "Frequency" then
		local position, velocity = _positionVelocity(self, now)
		commitState(self, position, velocity, now)
		self._speed = math.max(0, value) * TWO_PI
		self._angularVelocity = self._cachedAngularVelocity
	elseif index == "Clock" then
		assert(typeof(value) == "function", "Spring.Clock must be a function")
		local position, velocity = _positionVelocity(self, now)
		local newTime = value()
		commitState(self, position, velocity, newTime)
		self._angularVelocity = self._cachedAngularVelocity
	else
		error(string.format(ERROR_FORMAT, tostring(index)), 2)
	end

	if index == "Clock" then
		self._cachedTime = -math.huge
	else
		self._cachedAngularVelocity = self._angularVelocity
	end
end

-- Self-check for generic type inference and basic spring behavior in --!strict mode.
do
	local tick = 0
	local s = (Spring :: any).new(0, 1, 5, function()
		return tick
	end) :: Spring<number>
	tick = 1
	assert(s.Position ~= nil and s.Target == 0)
	s:Snap()
	assert(s:IsAtRest())
end

return (Spring :: any) :: SpringModule