--!strict
--[[

 ▓▓      ▐▓▓  ▐▓▓   ▐▓▓▓   ▐▓▓▓▓▓▓▓▓ ▐▓▓▓▓▓▓▄ ▐▓▓  ▐▓▓▓▓▓▓ ▐▓▓ ▐▓▓▓▓▄   ▐▓▓▓▓▓▓▓▓   ▐▓▓▓   ▐▓▓▓▓▓   ▐▓▓  ▐▓▓   ▐▓▓▓   ▐▓▓▓▓▄   ▐▓▓   ▐▓▓▓   ▐▓▓▓▓▄    ▐▓▓▓▓▓▓
▐▓▓      ▐▓▓  ▐▓▓  ▐▓▓▐▓▓     ▐▓▓    ▐▓▓  ▐▓▓ ▐▓▓ ▐▓▓  ▐▓▓ ▐▓▓ ▐▓▓ ▐▓▓     ▐▓▓     ▐▓▓▐▓▓  ▐▓▓ ▐▓▓  ▐▓▓  ▐▓▓▐▓▓  ▐▓▓ ▐▓▓  ▐▓▓  ▐▓▓▐▓▓  ▐▓▓ ▐▓▓  ▐▓▓  ▐▓▓
▐▓▓      ▐▓▓  ▐▓▓ ▐▓▓  ▐▓▓    ▐▓▓    ▐▓▓  ▐▓▓ ▐▓▓ ▐▓▓      ▐▓▓ ▐▓▓  ▐▓▓    ▐▓▓    ▐▓▓  ▐▓▓ ▐▓▓  ▐▓▓ ▐▓▓  ▐▓▓ ▐▓▓  ▐▓▓ ▐▓▓  ▐▓▓ ▐▓▓ ▐▓▓  ▐▓▓ ▐▓▓  ▐▓▓ ▐▓▓  ▐▓▓
▐▓▓      ▐▓▓  ▐▓▓ ▐▓▓  ▐▓▓    ▐▓▓    ▐▓▓  ▐▓▓ ▐▓▓ ▐▓▓      ▐▓▓ ▐▓▓  ▐▓▓    ▐▓▓    ▐▓▓  ▐▓▓ ▐▓▓  ▐▓▓ ▐▓▓  ▐▓▓ ▐▓▓  ▐▓▓ ▐▓▓  ▐▓▓ ▐▓▓ ▐▓▓  ▐▓▓ ▐▓▓  ▐▓▓ ▐▓▓  ▐▓▓
▐▓▓      ▐▓▓  ▐▓▓ ▐▓▓  ▐▓▓    ▐▓▓    ▐▓▓  ▐▓▓ ▐▓▓ ▐▓▓▐▓▓▓▓ ▐▓▓ ▐▓▓  ▐▓▓    ▐▓▓    ▐▓▓  ▐▓▓ ▐▓▓  ▐▓▓ ▐▓▓  ▐▓▓ ▐▓▓  ▐▓▓ ▐▓▓  ▐▓▓ ▐▓▓ ▐▓▓  ▐▓▓ ▐▓▓  ▐▓▓ ▐▓▓     
▐▓▓      ▐▓▓  ▐▓▓ ▐▓▓▓▓▓▓▓    ▐▓▓    ▐▓▓▓▓▓▓▀ ▐▓▓ ▐▓▓  ▐▓▓ ▐▓▓ ▐▓▓  ▐▓▓    ▐▓▓    ▐▓▓▓▓▓▓▓ ▐▓▓  ▐▓▓ ▐▓▓  ▐▓▓ ▐▓▓  ▐▓▓ ▐▓▓  ▐▓▓ ▐▓▓ ▐▓▓  ▐▓▓ ▐▓▓  ▐▓▓  ▐▓▓▓▓▓ 
▐▒▒      ▐▒▒  ▐▒▒ ▐▒▒  ▐▒▒    ▐▒▒    ▐▒▒  ▐▒▒ ▐▒▒ ▐▒▒  ▐▒▒ ▐▒▒ ▐▒▒  ▐▒▒    ▐▒▒    ▐▒▒  ▐▒▒ ▐▒▒  ▐▒▒ ▐▒▒  ▐▒▒ ▐▒▒  ▐▒▒ ▐▒▒  ▐▒▒ ▐▒▒ ▐▒▒  ▐▒▒ ▐▒▒  ▐▒▒      ▐▒▒
▐░░      ▐░░  ▐░░ ▐░░  ▐░░    ▐░░    ▐░░  ▐░░ ▐░░ ▐░░  ▐░░ ▐░░ ▐░░  ▐░░    ▐░░    ▐░░  ▐░░ ▐░░  ▐░░ ▐░░  ▐░░ ▐░░  ▐░░ ▐░░  ▐░░ ▐░░ ▐░░  ▐░░ ▐░░  ▐░░ ▐░░  ▐░░
▐░░      ▐░░  ▐░░ ▐░░  ▐░░    ▐░░    ▐░░  ▐░░ ▐░░ ▐░░  ▐░░ ▐░░ ▐░░  ▐░░    ▐░░    ▐░░  ▐░░ ▐░░  ▐░░ ▐░░  ▐░░ ▐░░  ▐░░ ▐░░  ▐░░ ▐░░ ▐░░  ▐░░ ▐░░  ▐░░ ▐░░  ▐░░
▐▒▒  ▐▒▒ ▐▒▒  ▐▒▒ ▐▒▒  ▐▒▒    ▐▒▒    ▐▒▒  ▐▒▒ ▐▒▒ ▐▒▒  ▐▒▒ ▐▒▒ ▐▒▒  ▐▒▒    ▐▒▒    ▐▒▒  ▐▒▒ ▐▒▒  ▐▒▒  ▐▒▒  ▐▒▒▐▒▒  ▐▒▒  ▐▒▒  ▐▒▒  ▐▒▒▐▒▒  ▐▒▒  ▐▒▒ ▐▒▒  ▐▒▒
 ▐▓▓▓▓▓   ▐▓▓▓▓▓  ▐▓▓  ▐▓▓    ▐▓▓    ▐▓▓  ▐▓▓ ▐▓▓  ▐▓▓▓▓▓▓ ▐▓▓ ▐▓▓  ▐▓▓    ▐▓▓    ▐▓▓  ▐▓▓ ▐▓▓▓▒▒    ▐▓▓▓▓▓    ▐▓▓▓   ▐▓▓  ▐▓▓ ▐▓▓   ▐▓▓▓   ▐▓▓  ▐▓▓ ▐▓▓▓▓▓▓ 

32-dimensional hypercomplex numbers (trigintaduonions / pathions), algebra tools,
and harmonic/geodesic springs in Luau.

Created by CRIMOFD (2025). Released under the MIT License.

Developed alongside academic thesis work; this package is
provided independently without official university endorsement or warranty.

Spring modules draw from Quenty's "NevermoreEngine" spring and "LuaQuaternion"'s
RadianSpring / QuaternionSpring (MIT License).

Modules & Exports:
- Trigintaduonions       : 32D hypercomplex arithmetic, exp/log/slerp, scalar div, buffer I/O
- TrigintaduonionsSpring : Harmonic oscillator over flat 32D Trigintaduonion values
- GeodesicSpring         : Great-arc spherical geodesic spring with substepping
- RadianSpring           : Scalar shortest-arc angle spring in [-pi, pi) toward 0
- Spring                 : Generic analytical damped harmonic oscillator (number, Vector2/3, CFrame, 32D)
- PoseSpring             : CFrame in/out pose spring (quaternion + position + 25 extra channels)
- AlgebraTools           : Associators, Moufang/Jordan/Akivis probes, nullspace, zero divisors & box-kites
- Bridge                 : Conversions between 32D Trigintaduonions, 4D quaternions, Vector3, and CFrame
- BufferRemote           : Buffered network transport helpers
- EntityBuffer           : Packed multi-entity state buffers with a sparse component-bitmask option
- Batch                  : Structure-of-Arrays batch of trigintaduonions (zero-alloc ops, EntityBuffer-compatible pack)
- Benchmarks             : Monte Carlo algebraic identity sweeps & performance timing suite

CHANGELOG 1.41.0 - added Spring:StepInto (zero-alloc committed stepping) and EntityBuffer, major structural reworks
CHANGELOG 2.0.0 (2026-12-09, BREAKING) - Spring CFrame angular velocity is now a Vector3
  (Spring.VERSION = "2.0.0"; see Spring.luau header and README "Breaking changes in 2.0.0");
  GeodesicSpring loads old headerless v0 state buffers and adds MigrateState; EntityBuffer
  gains an additive v2 format (f32 / Quantized); Batch is new; the core follows ONE epsilon
  policy (a function errors only when its result is undefined or non-representable in
  IEEE-754 double) and isZero is now the exact-zero predicate; see README for the full list.
]]

--Require-by-String Aliases more info: https://devforum.roblox.com/t/require-by-string-aliases-now-available/5022154
local Trigintaduonions = require("@self/Trigintaduonions")
local TrigintaduonionsSpring = require("@self/TrigintaduonionsSpring")
local GeodesicSpring = require("@self/GeodesicSpring")
local RadianSpring = require("@self/RadianSpring")
local Spring = require("@self/Spring")
local PoseSpring = require("@self/PoseSpring")
local AlgebraTools = require("@self/AlgebraTools")
local Bridge = require("@self/Bridge")
local BufferRemote = require("@self/BufferRemote")
local EntityBuffer = require("@self/EntityBuffer")
local Batch = require("@self/Batch")
local Benchmarks = require("@self/benchmarks")

export type Trigintaduonion = Trigintaduonions.Trigintaduonion
export type TrigintaduonionsSpring = TrigintaduonionsSpring.TrigintaduonionsSpring
export type GeodesicSpring = GeodesicSpring.GeodesicSpring
export type RadianSpring = RadianSpring.RadianSpring

export type PoseSpring = typeof(PoseSpring.new())

export type nlerpable = Spring.nlerpable
export type Spring<T = nlerpable> = Spring.Spring<T>

export type ZeroDivisorPair = AlgebraTools.ZeroDivisorPair
export type BoxKite = AlgebraTools.BoxKite

export type BufferRemoteOptions = BufferRemote.BufferRemoteOptions
export type BufferRemote = BufferRemote.BufferRemote

export type PackMode = EntityBuffer.PackMode

export type Batch = Batch.Batch
export type BatchPackMode = Batch.PackMode
export type BatchPrecision = Batch.Precision

export type PropertyReport = Benchmarks.PropertyReport
export type TimingResult = Benchmarks.TimingResult
export type BenchmarkSuiteReport = Benchmarks.BenchmarkSuiteReport

return {
	Trigintaduonions = Trigintaduonions,
	TrigintaduonionsSpring = TrigintaduonionsSpring,
	GeodesicSpring = GeodesicSpring,
	RadianSpring = RadianSpring,
	Spring = Spring,
	PoseSpring = PoseSpring,
	AlgebraTools = AlgebraTools,
	Bridge = Bridge,
	BufferRemote = BufferRemote,
	EntityBuffer = EntityBuffer,
	Batch = Batch,
	Benchmarks = Benchmarks,
}