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
▐▒▒  ▐▒▒ ▐▒▒  ▐▒▒ ▐▒▒  ▐▒▒    ▐▒▒    ▐▒▒  ▐▒▒ ▐▒▒ ▐▒▒  ▐▒▒ ▐▒▒ ▐▒▒  ▐▒▒    ▐▒▒    ▐▒▒  ▐▒▒ ▐▒▒  ▐▒▒  ▐▒▒  ▐▒▒▐▒▒  ▐▒▒  ▐▒▒  ▐▒▒  ▐▒▒▐▒▒  ▐▒▒  ▐▒▒ ▐▒▒  ▐▒▒
 ▐▓▓▓▓▓   ▐▓▓▓▓▓  ▐▓▓  ▐▓▓    ▐▓▓    ▐▓▓  ▐▓▓ ▐▓▓  ▐▓▓▓▓▓▓ ▐▓▓ ▐▓▓  ▐▓▓    ▐▓▓    ▐▓▓  ▐▓▓ ▐▓▓▓▒▒    ▐▓▓▓▓▓    ▐▓▓▓   ▐▓▓  ▐▓▓ ▐▓▓   ▐▓▓▓   ▐▓▓  ▐▓▓ ▐▓▓▓▓▓▓ 

Bridge -- Conversions between 32D Trigintaduonions, 4D quaternions, Vector3, and CFrame.

Created by CRIMOFD (2025). Released under the MIT License.

Refurbishment (2026-12-08, audit findings 2 / B4): Bridge.toCFrame
normalises the quaternion slots (x[1..4]) with per-component division
only, so subnormal and ~1e308 quaternions keep their direction; a zero
quaternion THROWS instead of silently snapping rotation to identity.
CFrame / Vector3 / Color3 are Roblox-only: the pure quaternion math is
verified in the CLI (see spec/AlgebraBridgeBuffers.spec.lua, Bridge
section, run through a CFrame/Vector3 fake) and the CFrame round-trip
still needs Roblox Studio — exact Studio test in the spec header.
]]

local Trigintaduonions = require("./Trigintaduonions")
export type Trigintaduonion = Trigintaduonions.Trigintaduonion

export type QuaternionLike = {
	X: number,
	Y: number,
	Z: number,
	W: number,
}

type QuaternionBackend = {
	new: (x: number, y: number, z: number, w: number) -> any,
	fromCFrame: (cf: CFrame) -> any,
}

-- (No EPSILON threshold in this module anymore: Bridge.toCFrame
-- normalises with an exact-zero test, not a magnitude cutoff — see
-- toCFrame. A subnormal quaternion is a valid rotation. This is the
-- ONE EPSILON POLICY (core PRODUCTION NOTES (f), user decision
-- 2026-12-08): error only if undefined or unrepresentable. Bridge
-- holds no tolerance literals of its own; the core's frozen
-- Trigintaduonions.Tolerances is the single source if one is ever
-- needed here.)

local BuiltinQuat = {}
BuiltinQuat.__index = BuiltinQuat

function BuiltinQuat.new(x: number, y: number, z: number, w: number): QuaternionLike
	return setmetatable({ X = x, Y = y, Z = z, W = w }, BuiltinQuat) :: any
end

function BuiltinQuat.fromCFrame(cframe: CFrame): QuaternionLike
	local axis, angle = cframe:ToAxisAngle()
	if angle == 0 then
		return BuiltinQuat.new(0, 0, 0, 1)
	end
	local half = angle * 0.5
	local s = math.sin(half)
	return BuiltinQuat.new(axis.X * s, axis.Y * s, axis.Z * s, math.cos(half))
end

function BuiltinQuat.__mul(a: QuaternionLike, b: QuaternionLike): QuaternionLike
	return BuiltinQuat.new(
		a.W * b.X + a.X * b.W + a.Y * b.Z - a.Z * b.Y,
		a.W * b.Y - a.X * b.Z + a.Y * b.W + a.Z * b.X,
		a.W * b.Z + a.X * b.Y - a.Y * b.X + a.Z * b.W,
		a.W * b.W - a.X * b.X - a.Y * b.Y - a.Z * b.Z
	)
end

local resolvedBackend: QuaternionBackend? = nil

local function getQuaternionBackend(): QuaternionBackend
	if resolvedBackend ~= nil then
		return resolvedBackend
	end

	local childQuat = script:FindFirstChild("Quaternion")
	if childQuat and childQuat:IsA("ModuleScript") then
		local ok, mod = pcall(require, childQuat)
		if ok and type(mod) == "table" and type(mod.new) == "function" then
			local backend: QuaternionBackend = {
				new = mod.new,
				fromCFrame = if type(mod.fromCFrame) == "function"
					then mod.fromCFrame
					else BuiltinQuat.fromCFrame,
			}
			resolvedBackend = backend
			return backend
		end
	end

	local parent = script.Parent
	local root = if parent then parent.Parent else nil
	local siblingPkg = if root then root:FindFirstChild("LuaQuaternion") else nil
	local siblingQuat = if siblingPkg then siblingPkg:FindFirstChild("Quaternion") else nil
	if siblingQuat and siblingQuat:IsA("ModuleScript") then
		local ok, mod = pcall(require, siblingQuat)
		if ok and type(mod) == "table" and type(mod.new) == "function" then
			local backend: QuaternionBackend = {
				new = mod.new,
				fromCFrame = if type(mod.fromCFrame) == "function"
					then mod.fromCFrame
					else BuiltinQuat.fromCFrame,
			}
			resolvedBackend = backend
			return backend
		end
	end

	resolvedBackend = BuiltinQuat
	return BuiltinQuat
end

local Bridge = {}

function Bridge.fromQuaternion(q: QuaternionLike): Trigintaduonion
	return Trigintaduonions.new(q.W, q.X, q.Y, q.Z)
end

function Bridge.toQuaternion(x: Trigintaduonion): any
	return getQuaternionBackend().new(x[2], x[3], x[4], x[1])
end

function Bridge.fromVector3(v: Vector3): Trigintaduonion
	return Trigintaduonions.new(0, v.X, v.Y, v.Z)
end

function Bridge.toVector3(x: Trigintaduonion): Vector3
	return Vector3.new(x[2], x[3], x[4])
end

function Bridge.fromCFrame(cframe: CFrame): Trigintaduonion
	local q: QuaternionLike = getQuaternionBackend().fromCFrame(cframe)
	local p = cframe.Position
	return Trigintaduonions.new(q.W, q.X, q.Y, q.Z, p.X, p.Y, p.Z)
end

function Bridge.toCFrame(x: Trigintaduonion): CFrame
	local qW: number = x[1]
	local qX: number = x[2]
	local qY: number = x[3]
	local qZ: number = x[4]
	local px: number = x[5]
	local py: number = x[6]
	local pz: number = x[7]

	-- Quaternion normalisation, per-component division only (never a
	-- 1/normSq reciprocal — same rule as the v2 core's normalizeInto):
	--   1. Find m = max |component| and divide every component by m, so
	--      the scaled quaternion has max-abs exactly 1 and a scaled
	--      normSq in [1, 4] — no overflow, no underflow, at any scale.
	--   2. Divide each scaled component by the scaled norm.
	-- This preserves the direction of SUBNORMAL quaternions (v1
	-- computed normSq = q.q, which underflows to 0 below ~1e-154 and
	-- silently dropped the rotation via the normSq < 1e-9 branch) and
	-- of HUGE quaternions (|q| ~ 1e308: v1's normSq was inf, so every
	-- component divided by inf came out 0 — a degenerate zero
	-- quaternion handed to CFrame.new).
	-- A ZERO quaternion has no direction: it THROWS (documented
	-- contract) instead of silently snapping rotation to identity,
	-- which used to hide long-way nlerp paths that pass through ~0
	-- (audit findings 2 / B4). Callers that genuinely want "position
	-- only" should pass an identity quaternion (1, 0, 0, 0).
	local function assertFiniteQuatSlot(v: number, name: string)
		assert(typeof(v) == "number", "Bridge.toCFrame: " .. name .. " must be a number")
		assert(v == v, "Bridge.toCFrame: " .. name .. " must not be NaN")
		assert(v ~= math.huge and v ~= -math.huge, "Bridge.toCFrame: " .. name .. " must be finite (not inf)")
	end
	assertFiniteQuatSlot(qW, "quaternion W (slot 1)")
	assertFiniteQuatSlot(qX, "quaternion X (slot 2)")
	assertFiniteQuatSlot(qY, "quaternion Y (slot 3)")
	assertFiniteQuatSlot(qZ, "quaternion Z (slot 4)")
	assertFiniteQuatSlot(px, "position X (slot 5)")
	assertFiniteQuatSlot(py, "position Y (slot 6)")
	assertFiniteQuatSlot(pz, "position Z (slot 7)")

	local m = math.max(math.abs(qW), math.abs(qX), math.abs(qY), math.abs(qZ))
	assert(m > 0, "Bridge.toCFrame: quaternion slots are all zero; a zero quaternion has no rotation (pass an identity quaternion for position-only)")
	-- -0 normalised to +0 (same rule as the core, PRODUCTION NOTES (g)):
	-- a -0 quaternion slot divided by m stays -0, and a CFrame built
	-- from it would carry the -0 into the rotation matrix.
	local sW = qW / m + 0
	local sX = qX / m + 0
	local sY = qY / m + 0
	local sZ = qZ / m + 0
	local norm = math.sqrt(sW * sW + sX * sX + sY * sY + sZ * sZ)
	return CFrame.new(px, py, pz, sX / norm + 0, sY / norm + 0, sZ / norm + 0, sW / norm + 0)
end

function Bridge.project3D(x: Trigintaduonion, axisA: number?, axisB: number?, axisC: number?): Vector3
	local a = axisA or 1
	local b = axisB or 2
	local c = axisC or 3

	local function checkAxis(axis: number, name: string)
		-- `name` already carries the "Bridge.project3D: " prefix from the
		-- call sites below, so this error names the function.
		assert(axis % 1 == 0 and axis >= 0 and axis <= 31, name .. " must be an integer in 0..31")
	end
	checkAxis(a, "Bridge.project3D: axisA")
	checkAxis(b, "Bridge.project3D: axisB")
	checkAxis(c, "Bridge.project3D: axisC")
	assert(a ~= b and a ~= c and b ~= c, "Bridge.project3D: axes must be distinct")

	return Vector3.new(x[a + 1], x[b + 1], x[c + 1])
end

return Bridge