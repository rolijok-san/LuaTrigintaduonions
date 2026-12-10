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
▐░░      ▐░░  ▐░░ ▐░░  ▐░░    ▐░░    ▐░░  ▐░░ ▐░░ ▐░░  ▐░░ ▐░░ ▐░░  ▐░░    ▐░░    ▐░░  ▐░░ ▐░░  ▐░░ ▐░░  ▐░░ ▐░░  ▐░░ ▐░░  ▐░░ ▐░░ ▐░░  ▐░░ ▐░░  ▐░░  ▐░░
▐░░      ▐░░  ▐░░ ▐░░  ▐░░    ▐░░    ▐░░  ▐░░ ▐░░ ▐░░  ▐░░ ▐░░ ▐░░  ▐░░    ▐░░    ▐░░  ▐░░ ▐░░  ▐░░ ▐░░  ▐░░ ▐░░  ▐░░ ▐░░  ▐░░ ▐░░ ▐░░  ▐░░ ▐░░  ▐░░  ▐░░
▐▒▒  ▐▒▒ ▐▒▒  ▐▒▒ ▐▒▒  ▐▒▒    ▐▒▒    ▐▒▒  ▐▒▒ ▐▒▒ ▐▒▒  ▐▒▒ ▐▒▒ ▐▒▒  ▐▒▒    ▐▒▒    ▐▒▒  ▐▒▒ ▐▒▒  ▐▒▒  ▐▒▒  ▐▒▒▐▒▒  ▐▒▒  ▐▒▒  ▐▒▒  ▐▒▒▐▒▒  ▐▒▒  ▐▒▒ ▐▒▒  ▐▒▒
 ▐▓▓▓▓▓   ▐▓▓▓▓▓  ▐▓▓  ▐▓▓    ▐▓▓    ▐▓▓  ▐▓▓ ▐▓▓  ▐▓▓▓▓▓▓ ▐▓▓ ▐▓▓  ▐▓▓    ▐▓▓    ▐▓▓  ▐▓▓ ▐▓▓▓▒▒    ▐▓▓▓▓▓    ▐▓▓▓   ▐▓▓  ▐▓▓ ▐▓▓   ▐▓▓▓   ▐▓▓  ▐▓▓ ▐▓▓▓▓▓▓ 

GeodesicSpring -- Great-arc spherical geodesic spring with substepping.

Created by CRIMOFD (2025). Released under the MIT License.
]]

--[[
	AUTHOR: CRIMOFD
	GeodesicSpring -- Curvature-Aware Riemannian Hypersphere Spring on S^31

	Solves the damped harmonic oscillator on the unit 31-sphere S^31 subset R^32:
	  nabla_{dp/dt}(dp/dt) + 2*zeta*omega_0*(dp/dt) - omega_0^2 * log_p(target) = 0
	(The sign on the log term is negative: log_p(target) points TOWARD the
	target, so the attractor is -omega_0^2 * log_p(target); the plus sign in
	an earlier revision of this comment described a repeller. Code was always
	the attractor.)

	Key properties:
- Zero-allocation inner integrator and substep loop using preallocated 32D scratch buffers
- Zero-allocation cached state updates via Trigintaduonions.copyInto
- Single-step analytical jump: EXACT for pure 1D great-circle motion (no
	    transverse momentum: measured 0 error vs a 1000-step reference for
	    damping 0, 0.5, 1 and 2), but a first-order splitting otherwise -- the
	    log map is frozen over the step, so one step with transverse momentum
	    carries O(dx^3) error (measured 3.98e-4 rad at dx ~ 0.137, 1.89e-4 rad
	    at dx ~ 0.149); see integrateTrajectory.
- Adaptive curvature-preserving sub-stepping (up to MAX_SUBSTEPS = 4096 substeps
	    of at most MAX_SUBSTEP_ANGLE = 0.01 rad each) with isometric Levi-Civita
	    parallel transport when transverse angular momentum (orbiting) is present.
	    The 0.01-rad substep cap (tightened from 0.15: at 0.15 a |v| = 50 rad/s,
	    TimeSkip(1.0) landed 0.0166 rad from a 200x0.005 reference; at 0.01 it
	    lands 0.0007 rad) holds while the total displacement of one call is
	    <= MAX_SUBSTEPS * 0.01 = 41.0 rad; beyond that the substeps grow past
	    0.01 rad and accuracy degrades gracefully (no error, no hang), so
	    callers with extreme velocities should split the step themselves
	    (e.g. several smaller TimeSkips); EstimateSubsteps(delta) predicts
	    the substep count of a TimeSkip(delta) before you pay for it.
	    Substeps never exceed 0.15 rad while the cap holds, so the older
	    0.15-rad guarantee still stands.
- Trajectory prediction (Peek, SampleTrajectory), closed-orbit injection
	    (OrbitImpulse), and versioned binary buffer serialization (PackState,
	    LoadState) with a format header + precision flag, so a precision
	    mismatch on load is an error, never a silent misread.
- Public S^31 geometry API (phase 2a, module-level pure functions, no
	    spring state): geodesicAngle / geodesicDistance, nlerp, expMap,
	    logMap, parallelTransport, catmullRom (spherical Catmull-Rom /
	    squad spline through >= 3 unit points), karcherMean. Points are
	    normalized internally, tangent vectors are projected onto the
	    tangent space internally; see the "Public S^31 geometry API"
	    comment above those functions for the full contract. The spring's
	    own integrator keeps its private computeLogMap (angle by atan2,
	    0 only when the points coincide exactly) and its private
	    parallelTransport; the public logMap is the exact formula and
	    delegates to computeLogMap only for the numerically exactly
	    antipodal case.
- Negative damping is clamped to 0 in new() and __newindex (matching Spring):
	    a negative damping would otherwise inject energy and run away.
- Each instance owns a fresh zero velocity: the old module-level shared ZERO
	    let one instance's Velocity write corrupt every other instance.
- Position / Velocity / Target are READ-ONLY live buffers (zero-allocation
	    design, user decision 2026-12-08): the getters return the spring's
	    own cached trigintaduonions, NOT copies. Reading them is free; writing
	    into them mutates the spring's state (rawequal(s.Position,
	    s.Position) is true, and a write through the getter is visible on
	    re-read). Do NOT mutate a getter return. If you need a value you can
	    hold or mutate, use GetPositionCopy() / GetVelocityCopy() /
	    GetTargetCopy(), which return fresh Trigintaduonions. Peek() and
	    SampleTrajectory() already return fresh copies. (Spring and
	    TrigintaduonionsSpring, whose getters already copy, do not have this
	    hazard; only this module returns live buffers.)
- COMPATIBILITY (Bug 1, user finding 2026-12-09): do NOT pair the OLD
	    (repo v1.41.0) GeodesicSpring -- or the old Spring /
	    TrigintaduonionsSpring / PoseSpring -- with the v2 core. The old
	    modules build their scratch views with Trigintaduonions.fromArray,
	    which in v1 SHARED the scratch table but in v2 COPIES it (trap-3
	    fix): the integrator then works on the raw scratch arrays while
	    copyInto writes into a detached copy, and Position does not
	    advance (measured: old spring + v2 core stays at (1, 0) after
	    an impulse, where the refurbished spring reaches (0.954, 0.299)
	    at t=0.5). This module uses fromArrayAdopt for its scratch views
	    (sanctioned internal use, core PRODUCTION NOTES (e)). Use the
	    refurbished modules with the v2 core, or the old modules with
	    the v1 core -- never mix them.
- COMMIT RULE (Bug 2, user finding 2026-12-09): the spring's own state
	    is stored ONLY through commitState (below), which copies position
	    and velocity before storing them. Storing a _positionVelocity
	    return directly aliased the evaluation cache buffer as committed
	    state; the next evaluation then overwrote _position in place
	    without updating _time, and motion was applied twice (measured:
	    after a Damping setter at t=0.5, the position at t=1.5 was
	    exactly the t=2.0 position, 0.064 rad off). A held live Position
	    can still change on the next evaluation (live-buffer design,
	    above) -- but the spring's own _position/_time stay consistent.
]]

local Trigintaduonions = require("./Trigintaduonions")
type Trigintaduonion = Trigintaduonions.Trigintaduonion

local DIM = Trigintaduonions.Dimension
local ERROR_FORMAT = "%q is not a valid member of GeodesicSpring."
-- Default comparison tolerance (antipodal branch switch in
-- computeLogMap, EstimateSettleTime default): the core's single
-- tolerance table, not a second 1e-9 literal (ONE EPSILON POLICY,
-- core PRODUCTION NOTES (f)). The 1e-12 literals elsewhere in
-- this file are different tolerances (perp-direction resolution,
-- Karcher iteration, transport guards), left local.
local EPSILON = Trigintaduonions.Tolerances.rel
-- Max curvature step before subdividing. Tightened from 0.15 to 0.01: the
-- single-step splitting error is O(dx^3), so at 0.15 rad a long, fast
-- trajectory (|v| = 50 rad/s over 1 s, ~31 rad of travel) accumulated 0.028 rad
-- of error vs a 200000-step reference and sat 0.0166 rad from a 200x0.005
-- reference. At 0.01 rad the same call lands 0.0007 rad from the 200x0.005
-- reference (0.0019 rad from the fine reference), and orbit drift at dt = 0.5
-- improves 0.0335 -> 0.0025 rad. Cost: large steps take up to 15x more
-- substeps (a |v| = 50, TimeSkip(1.0) costs ~23 ms interpreted, 1840
-- substeps); ordinary small steps (dxEst <= 0.01, e.g. |v| <= 0.6 rad/s at
-- dt = 1/60) still take one step.
local MAX_SUBSTEP_ANGLE = 0.01
-- Substep cap, raised from 64: at 64, a single call with |v| = 50 rad/s
-- (dxEst ~ 18.4 rad) was capped at 64 substeps of ~0.29 rad and landed
-- 0.0430 rad from a 200x0.005 reference. 4096 substeps of at most 0.01 rad
-- cover displacements up to 4096 * 0.01 = 41.0 rad per call; beyond that the
-- substeps grow past 0.01 rad and accuracy degrades gracefully (see the
-- header comment). A call needing the full 4096 substeps is ~4096 * O(32)
-- work -- bounded, no hang (worst case ~50 ms interpreted per call).
local MAX_SUBSTEPS = 4096

-- PackState wire format (version 1) + v0 migration (user decision 2026-12-08):
-- v1 is a 4-byte header, then 3 x 32 components (position, velocity, target)
-- at the header's precision.
--   [0] = 0x47 "G", [1] = 0x53 "S" (magic)
--   [2] = format version (1)
--   [3] = precision flag, also the component stride: 8 = f64, 4 = f32
-- Total size = 4 + 96 * stride (772 bytes f64, 388 bytes f32).
-- The OLD headerless format (v0: the same 3 x 32 components in the same
-- order, no header -- 768 bytes f64, 384 bytes f32, the repo's PackState
-- layout) is LOADED by LoadState, not rejected: a buffer with no valid v1
-- header whose length from the offset is exactly 768 or 384 bytes is read
-- as v0 (768 -> f64, 384 -> f32). The length check is exact on purpose --
-- v0 has no length field, so a headerless buffer of any other length cannot
-- be a v0 state and errors instead of guessing. An explicit highPrecision
-- argument that disagrees with the detected v0 precision is an error, as
-- for v1. Detection order matters: the v1 header is checked FIRST, so a
-- truncated v1 buffer (valid magic, fewer than 772/388 bytes) still fails
-- loudly on the v1 length assert instead of being misread as v0, and a v0
-- buffer whose first bytes happen to spell a valid v1 header (probability
-- ~1e-9 once the version and precision bytes are also required) fails
-- loudly the same way instead of loading silently. See MigrateState for
-- upgrading stored v0 buffers to v1 once, instead of loading v0 on every
-- read. (Before 2026-12-08 LoadState rejected v0 outright with "bad magic";
-- that was the deliberate breaking change the user decision reverses.)
local PACK_MAGIC_0 = 0x47 -- "G"
local PACK_MAGIC_1 = 0x53 -- "S"
local PACK_VERSION = 1
local PACK_HEADER_BYTES = 4

-- Module-level scratch arrays & wrapped Trigintaduonion views to eliminate GC allocations
-- across substeps and uncached evaluations. The views ADOPT the arrays
-- (fromArrayAdopt): the v2 core's fromArray copies, which detached the views
-- and left the springs frozen at their initial position / reading stale zeros
-- (OrbitImpulse threw, trajectory error 2.22 rad). The arrays are module-owned
-- and always exactly 32 finite numbers, so the adopting view is safe here.
local SCRATCH_P: { number } = table.create(DIM, 0)
local SCRATCH_V: { number } = table.create(DIM, 0)
local SCRATCH_U0: { number } = table.create(DIM, 0)
local SCRATCH_DX: { number } = table.create(DIM, 0)
local SCRATCH_VPRE: { number } = table.create(DIM, 0)
local SCRATCH_PNEXT: { number } = table.create(DIM, 0)
local SCRATCH_VNEXT: { number } = table.create(DIM, 0)

local SCRATCH_P_TRIG: Trigintaduonion = Trigintaduonions.fromArrayAdopt(SCRATCH_P)
local SCRATCH_V_TRIG: Trigintaduonion = Trigintaduonions.fromArrayAdopt(SCRATCH_V)

export type GeodesicSpring = {
	Position: Trigintaduonion,
	p: Trigintaduonion,
	Velocity: Trigintaduonion,
	v: Trigintaduonion,
	Target: Trigintaduonion,
	t: Trigintaduonion,
	Damping: number,
	d: number,
	Speed: number,
	s: number,
	Clock: () -> number,
	Angle: number,
	SpeedMagnitude: number,
	KineticEnergy: number,

	Reset: (self: GeodesicSpring, target: Trigintaduonion?) -> (),
	Impulse: (self: GeodesicSpring, velocity: Trigintaduonion) -> (),
	OrbitImpulse: (self: GeodesicSpring, planeHint: Trigintaduonion?) -> (),
	TimeSkip: (self: GeodesicSpring, delta: number) -> (),
	Peek: (self: GeodesicSpring, delta: number) -> (Trigintaduonion, Trigintaduonion),
	SampleTrajectory: (self: GeodesicSpring, duration: number, steps: number) -> { Trigintaduonion },
	IsAtRest: (self: GeodesicSpring, epsilon: number?) -> boolean,
	EstimateSettleTime: (self: GeodesicSpring, threshold: number?) -> number,
	EstimateSubsteps: (self: GeodesicSpring, delta: number) -> (number, number),
	PackState: (self: GeodesicSpring, highPrecision: boolean?) -> buffer,
	LoadState: (self: GeodesicSpring, data: buffer, offset: number?, highPrecision: boolean?) -> (),
	-- Fresh, mutable snapshots of the live state (see the header note):
	-- the Position / Velocity / Target getters return READ-ONLY live
	-- buffers; these are the only way to get a copy you may mutate or hold.
	GetPositionCopy: (self: GeodesicSpring) -> Trigintaduonion,
	GetVelocityCopy: (self: GeodesicSpring) -> Trigintaduonion,
	GetTargetCopy: (self: GeodesicSpring) -> Trigintaduonion,

	_clock: () -> number,
	_time: number,
	_position: Trigintaduonion,
	_velocity: Trigintaduonion,
	_target: Trigintaduonion,
	_damping: number,
	_speed: number,
	_initial: Trigintaduonion,
	_cachedTime: number,
	_cachedPosition: Trigintaduonion,
	_cachedVelocity: Trigintaduonion,
	_cachePosBuf: Trigintaduonion,
	_cacheVelBuf: Trigintaduonion,
}

local GeodesicSpring = {} :: {
	_type: string,
	new: (
		initial: Trigintaduonion?,
		damping: number?,
		speed: number?,
		clock: (() -> number)?
	) -> GeodesicSpring,
	Reset: (self: GeodesicSpring, target: Trigintaduonion?) -> (),
	Impulse: (self: GeodesicSpring, velocity: Trigintaduonion) -> (),
	OrbitImpulse: (self: GeodesicSpring, planeHint: Trigintaduonion?) -> (),
	TimeSkip: (self: GeodesicSpring, delta: number) -> (),
	Peek: (self: GeodesicSpring, delta: number) -> (Trigintaduonion, Trigintaduonion),
	SampleTrajectory: (self: GeodesicSpring, duration: number, steps: number) -> { Trigintaduonion },
	IsAtRest: (self: GeodesicSpring, epsilon: number?) -> boolean,
	EstimateSettleTime: (self: GeodesicSpring, threshold: number?) -> number,
	EstimateSubsteps: (self: GeodesicSpring, delta: number) -> (number, number),
	PackState: (self: GeodesicSpring, highPrecision: boolean?) -> buffer,
	LoadState: (self: GeodesicSpring, data: buffer, offset: number?, highPrecision: boolean?) -> (),
	-- Public S^31 geometry API (phase 2a; pure functions, no spring state).
	geodesicAngle: (a: Trigintaduonion, b: Trigintaduonion) -> number,
	geodesicDistance: (a: Trigintaduonion, b: Trigintaduonion) -> number,
	nlerp: (a: Trigintaduonion, b: Trigintaduonion, t: number) -> Trigintaduonion,
	expMap: (p: Trigintaduonion, v: Trigintaduonion) -> Trigintaduonion,
	logMap: (p: Trigintaduonion, q: Trigintaduonion) -> Trigintaduonion,
	parallelTransport: (p: Trigintaduonion, q: Trigintaduonion, v: Trigintaduonion) -> Trigintaduonion,
	catmullRom: (points: { Trigintaduonion }, t: number) -> Trigintaduonion,
	karcherMean: (points: { Trigintaduonion }, maxIterations: number?) -> Trigintaduonion,
	GetPositionCopy: (self: GeodesicSpring) -> Trigintaduonion,
	GetVelocityCopy: (self: GeodesicSpring) -> Trigintaduonion,
	GetTargetCopy: (self: GeodesicSpring) -> Trigintaduonion,
	MigrateState: (data: buffer, offset: number?) -> buffer,
	__index: (self: GeodesicSpring, index: string) -> any,
	__newindex: (self: GeodesicSpring, index: string, value: any) -> (),
}

GeodesicSpring._type = "GeodesicSpring"

local function tangentAt(position: Trigintaduonion, vector: Trigintaduonion): Trigintaduonion
	local posNormSq = 0
	for i = 1, DIM do
		local pi = position[i]
		posNormSq += pi * pi
	end

	local unitPos = position
	if posNormSq <= 1e-18 then
		return Trigintaduonions.new()
	elseif math.abs(posNormSq - 1) > 1e-6 then
		local invNorm = 1 / math.sqrt(posNormSq)
		for i = 1, DIM do
			SCRATCH_P[i] = position[i] * invNorm
		end
		unitPos = SCRATCH_P_TRIG
	end

	local dotProd = 0
	for i = 1, DIM do
		dotProd += unitPos[i] * vector[i]
	end

	for i = 1, DIM do
		SCRATCH_VNEXT[i] = vector[i] - dotProd * unitPos[i]
	end

	return Trigintaduonions.new(SCRATCH_VNEXT)
end

local function parallelTransport(
	p0: Trigintaduonion,
	p1: Trigintaduonion,
	v: Trigintaduonion
): Trigintaduonion
	local p0DotP1 = 0
	local p1DotV = 0
	for i = 1, DIM do
		p0DotP1 += p0[i] * p1[i]
		p1DotV += p1[i] * v[i]
	end

	local denom = 1 + p0DotP1
	if denom > 1e-12 then
		local scale = p1DotV / denom
		for i = 1, DIM do
			SCRATCH_VNEXT[i] = v[i] - scale * (p0[i] + p1[i])
		end
	else
		for i = 1, DIM do
			SCRATCH_VNEXT[i] = v[i] - p1DotV * p1[i]
		end
	end

	local residual = 0
	for i = 1, DIM do
		residual += p1[i] * SCRATCH_VNEXT[i]
	end
	if residual ~= 0 then
		for i = 1, DIM do
			SCRATCH_VNEXT[i] -= residual * p1[i]
		end
	end

	return Trigintaduonions.new(SCRATCH_VNEXT)
end

local function oscillatorCoeffs(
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

-- Computes Riemannian log_{p}(pT) into `outU0` and returns arc angle theta in [0, pi]
local function computeLogMap(
	p: { number },
	v: { number },
	pT: Trigintaduonion,
	outU0: { number }
): number
	local dotTarget = 0
	for i = 1, DIM do
		dotTarget += p[i] * pT[i]
	end
	dotTarget = math.clamp(dotTarget, -1, 1)

	-- Perpendicular part w = pT - dot*p, computed FIRST: the angle comes
	-- from atan2(|w|, dot), not acos(dot). acos cannot resolve angles
	-- below ~1.5e-8 (the dot rounds to 1.0), so an acos-based log map
	-- returned 0 for a 1e-10 tangent vector; atan2 reads the angle off
	-- the perpendicular component and stays accurate to ~1e-16 at both
	-- ends (0 and pi) -- same treatment as the core's slerp and the
	-- public logMap (see the "Public S^31 geometry API" comment).
	local wNormSq = 0
	for i = 1, DIM do
		local comp = pT[i] - dotTarget * p[i]
		outU0[i] = comp
		wNormSq += comp * comp
	end
	local arcAngle = math.atan2(math.sqrt(wNormSq), dotTarget)

	-- Exact-zero only: p == pT has no direction to return. Note this is
	-- arcAngle == 0 ONLY -- wNormSq == 0 also happens at the antipode
	-- (arcAngle == pi, pT == -p), where the direction is undefined but
	-- the angle is pi and the antipodal branch below must run (a
	-- wNormSq == 0 test here would freeze an antipodal spring in
	-- place -- G9 regression, caught by the spec). The old branch
	-- zeroed everything below 1e-9 rad; with atan2 the angle itself is
	-- accurate there, and the direction error stays ~1e-16 in absolute
	-- terms (|outU0| = arcAngle), so there is nothing to gain by
	-- zeroing it -- and OrbitImpulse needs the true angle for valid
	-- sub-1e-9 orbits. (If w underflows to exactly 0 while the points
	-- differ, arcAngle is 0 anyway: w == 0 forces dot == +/-1.)
	if arcAngle == 0 then
		for i = 1, DIM do
			outU0[i] = 0
		end
		return 0
	end

	if math.pi - arcAngle < EPSILON then
		local vNormSq = 0
		for i = 1, DIM do
			vNormSq += v[i] * v[i]
		end

		if vNormSq > 1e-18 then
			local scale = math.pi / math.sqrt(vNormSq)
			for i = 1, DIM do
				outU0[i] = v[i] * scale
			end
		else
			local basisSlot = if math.abs(p[1]) < 0.9 then 1 else 2
			local proj = p[basisSlot]
			local orthoNormSq = 0
			for i = 1, DIM do
				local comp = (if i == basisSlot then 1 else 0) - proj * p[i]
				outU0[i] = comp
				orthoNormSq += comp * comp
			end
			local scale = math.pi / math.sqrt(orthoNormSq)
			for i = 1, DIM do
				outU0[i] *= scale
			end
		end
		return math.pi
	end

	-- General case: outU0 already holds w = pT - dot*p (computed above);
	-- scale it from |w| to arcAngle.
	if wNormSq > 0 then
		local scale = arcAngle / math.sqrt(wNormSq)
		for i = 1, DIM do
			outU0[i] *= scale
		end
	end

	return arcAngle
end

-- ======================================================================
-- Public S^31 geometry API (added 2026-12-08, phase 2a).
--
-- These are the module-level geometry functions the spring integrates with
-- internally (logMap/expMap/parallel transport lived here as private
-- helpers: computeLogMap, stepGeodesicSingle's exp map, parallelTransport).
-- They are public now, as pure functions on unit vectors, because S^31
-- geometry is this module's domain -- the core stays algebra-only -- and
-- because callers (splines, means, tests) need the same maps the spring
-- uses, with the same conventions, not a second implementation.
--
-- Contracts (all of them; every function states its domain in its comment):
--   * Points (p, q, a, b, control points) are NORMALIZED internally: any
--     non-zero vector is accepted and treated as its direction (the same
--     convention as core slerp). A zero vector throws.
--   * Tangent vectors (v) are PROJECTED onto the tangent space at p
--     internally (tangentAt: v - dot(v, p)*p, the same projection the
--     spring's own Velocity setter applies). A vector with no tangential
--     part projects to 0, it does not throw.
--   * All inputs must be finite Trigintaduonions; non-finite components,
--     wrong metatables, and out-of-range parameters throw with a message
--     naming the function. These checks run regardless of the core's
--     validation toggle: they are O(32) locals, not the core's toggle.
--   * Results are fresh Trigintaduonions (never scratch views, never the
--     shared identity), unit to ~1e-15 (expMap / nlerp / spline / mean
--     normalize their output; logMap / transport preserve the norm by
--     construction).
--   * Antipodal pairs: the log map's direction and the transported
--     direction are arbitrary but deterministic (the basis fallback shared
--     with computeLogMap); nlerp THROWS for an exactly antipodal midpoint
--     (there is no canonical answer -- use slerp, whose antipodal fallback
--     picks a direction); the Karcher mean of an antipodal set is not
--     unique and the iteration returns one valid mean.
-- ======================================================================

-- No direction hint for the public logMap's antipodal fallback: the
-- private computeLogMap only reads `v` when the pair is antipodal, and a
-- zero hint makes it take its deterministic basis fallback. Never written.
local LOGMAP_NO_HINT: { number } = table.create(DIM, 0)

local function assertFiniteTrig(x: Trigintaduonion, name: string)
	assert(
		typeof(x) == "table" and rawequal(getmetatable(x), Trigintaduonions),
		name .. " must be a Trigintaduonion"
	)
	for i = 1, DIM do
		local v = x[i]
		assert(
			typeof(v) == "number" and v == v and v ~= math.huge and v ~= -math.huge,
			name .. " must be finite (component " .. i .. ")"
		)
	end
end

local function assertFiniteNumberLocal(v: any, name: string)
	assert(typeof(v) == "number", name .. " must be a number")
	assert(v == v, name .. " must not be NaN")
	assert(v ~= math.huge and v ~= -math.huge, name .. " must be finite (not inf)")
end

local function unitCopy(x: Trigintaduonion, name: string): Trigintaduonion
	assertFiniteTrig(x, name)
	-- normalize throws on the zero vector; per-component division, so
	-- subnormal and ~1e308 inputs work (same guarantee as the core).
	return Trigintaduonions.normalize(x)
end

-- Geodesic angle between a and b in [0, pi]: atan2(|b - a*cos|, cos) of
-- the normalized inputs. atan2 -- not acos -- because acos cannot resolve
-- angles below ~1.5e-8 (the dot of two unit vectors rounds to 1.0 there,
-- the same floor the core's slerp documents): atan2 reads the angle off
-- the perpendicular component instead, so it stays accurate down to ~1e-16
-- at both ends (0 and pi). On the unit sphere the angle IS the distance.
function GeodesicSpring.geodesicAngle(a: Trigintaduonion, b: Trigintaduonion): number
	local aUnit = unitCopy(a, "geodesicAngle: a")
	local bUnit = unitCopy(b, "geodesicAngle: b")
	local cosine = math.clamp(Trigintaduonions.dot(aUnit, bUnit), -1, 1)
	local w = Trigintaduonions.sub(bUnit, Trigintaduonions.scale(aUnit, cosine))
	return math.atan2(Trigintaduonions.norm(w), cosine)
end

-- Geodesic distance on S^31: identical to the angle (unit sphere), kept as
-- a separate name so call sites read as distances.
function GeodesicSpring.geodesicDistance(a: Trigintaduonion, b: Trigintaduonion): number
	return GeodesicSpring.geodesicAngle(a, b)
end

-- Normalized lerp: normalize((1-t)*a + t*b), t in [0, 1]. Constant
-- angular speed is NOT guaranteed (that is slerp); nlerp is the cheap
-- approximation. Throws for an exactly antipodal pair at 0 < t < 1 (the
-- lerp is the zero vector, which has no direction -- use slerp there).
function GeodesicSpring.nlerp(a: Trigintaduonion, b: Trigintaduonion, t: number): Trigintaduonion
	assertFiniteNumberLocal(t, "nlerp: t")
	assert(t >= 0 and t <= 1, "nlerp: t must be in [0, 1]")
	local aUnit = unitCopy(a, "nlerp: a")
	local bUnit = unitCopy(b, "nlerp: b")
	if t == 0 then
		return aUnit
	end
	if t == 1 then
		return bUnit
	end
	local blended = Trigintaduonions.add(aUnit, Trigintaduonions.scale(Trigintaduonions.sub(bUnit, aUnit), t))
	return Trigintaduonions.normalize(blended)
end

-- Riemannian exponential map at p: exp_p(v) = cos(|v|)*p + sin(|v|)*v/|v|.
-- p is normalized internally; v is projected onto T_p(S^31) internally
-- (see the API contract above). |v| is the arc length travelled, in
-- radians; exp_p(0) = p. The result is normalized, so it is unit to ~1e-15
-- even for |v| near pi.
function GeodesicSpring.expMap(p: Trigintaduonion, v: Trigintaduonion): Trigintaduonion
	local pUnit = unitCopy(p, "expMap: p")
	assertFiniteTrig(v, "expMap: v")
	local vTangent = tangentAt(pUnit, v)
	local theta = Trigintaduonions.norm(vTangent)
	if theta == 0 then
		return pUnit
	end
	-- Per-component division (divScalar), never a reciprocal: vTangent[i] /
	-- theta lies in [-1, 1], so the direction is exact-ish down to subnormal
	-- theta. sin/cos of theta are bounded, so the sum cannot overflow.
	local direction = Trigintaduonions.divScalar(vTangent, theta)
	local q = Trigintaduonions.add(
		Trigintaduonions.scale(pUnit, math.cos(theta)),
		Trigintaduonions.scale(direction, math.sin(theta))
	)
	return Trigintaduonions.normalize(q)
end

-- Riemannian logarithmic map at p: the tangent vector at p pointing at q,
-- with |log_p(q)| = geodesicAngle(p, q). log_p(p) = 0; log_p(-p) has norm
-- pi and a deterministic (basis-fallback) direction. The angle comes from
-- atan2(|w|, cos) with w = q - p*cos (see geodesicAngle): acos would round
-- the angle to 0 below ~1.5e-8 and lose small tangent vectors entirely.
-- (The integrator's private computeLogMap used to return 0 for angles
-- below 1e-9; since the 2026-12-09 merge it uses the same atan2 angle
-- and returns 0 only for exactly coincident points, so it no longer
-- has that floor either.) computeLogMap is used only for the
-- numerically exactly
-- antipodal case (|w| < 1e-12 with theta > pi/2), where the direction is
-- arbitrary and its tested basis fallback is the right answer.
function GeodesicSpring.logMap(p: Trigintaduonion, q: Trigintaduonion): Trigintaduonion
	local pUnit = unitCopy(p, "logMap: p")
	local qUnit = unitCopy(q, "logMap: q")
	local cosine = math.clamp(Trigintaduonions.dot(pUnit, qUnit), -1, 1)
	local w = Trigintaduonions.sub(qUnit, Trigintaduonions.scale(pUnit, cosine))
	local wNorm = Trigintaduonions.norm(w)
	-- atan2(sin, cos): accurate at both ends, unlike acos. theta == 0 iff
	-- wNorm == 0 and cosine == 1 (q == p); theta == pi iff wNorm == 0 and
	-- cosine == -1 (q == -p), which the antipodal branch below catches.
	local theta = math.atan2(wNorm, cosine)
	if theta == 0 then
		return Trigintaduonions.new()
	end
	if theta > math.pi / 2 and wNorm < 1e-12 then
		-- Numerically exactly antipodal: |w| = sin(theta) is below the
		-- resolution of its own direction (~1e-16/|w| noise, the same
		-- 1e-12 threshold the core's slerp uses for its antipodal
		-- fallback). Any unit tangent direction is a valid log here.
		computeLogMap(pUnit, LOGMAP_NO_HINT, qUnit, SCRATCH_U0)
		return Trigintaduonions.new(SCRATCH_U0)
	end
	-- theta/|w| is a scalar ratio (<= pi/1e-12 here, finite); the direction
	-- error is ~1e-16 in absolute terms for theta <= pi/2 because the
	-- vector itself has magnitude theta ~ |w|.
	return Trigintaduonions.scale(w, theta / wNorm)
end

-- Levi-Civita parallel transport of v along the (unique, unless antipodal)
-- minimizing geodesic from p to q. p and q are normalized internally; v is
-- projected onto T_p internally. Preserves the norm and the tangency
-- (result is tangent at q, to rounding); transporting there and back
-- returns v; transporting log_p(q) gives -log_q(p) (the direction keeps
-- pointing onward past q). Antipodal p, q: the geodesic is not unique, so
-- the transported vector depends on the (deterministic) branch the
-- transport formula takes -- documented, not hidden.
function GeodesicSpring.parallelTransport(
	p: Trigintaduonion,
	q: Trigintaduonion,
	v: Trigintaduonion
): Trigintaduonion
	local pUnit = unitCopy(p, "parallelTransport: p")
	local qUnit = unitCopy(q, "parallelTransport: q")
	assertFiniteTrig(v, "parallelTransport: v")
	local vTangent = tangentAt(pUnit, v)
	return parallelTransport(pUnit, qUnit, vTangent)
end

-- Spherical Catmull-Rom spline (Shoemake's squad construction, generalized
-- from S^3 to S^31) through n >= 3 unit control points. t in [0, n-1]:
-- segment floor(t) runs from points[floor(t)+1] to points[floor(t)+2],
-- with local parameter u = t - floor(t). At integer t the control point
-- itself is returned. Each segment is
--   squad = slerp(slerp(P1, P2, u), slerp(A, B, u), 2*u*(1-u)),
--   A = exp_{P1}(-(log_{P1}(P2) + log_{P1}(P0))/4),
--   B = exp_{P2}(-(log_{P2}(P1) + log_{P2}(P3))/4),
-- with the missing neighbours at the ends duplicated (P0 = P1 on the first
-- segment, P3 = P2 on the last), the standard open-spline endpoint rule.
-- The curve interpolates every control point, is C1 across segment joints,
-- and stays on S^31 (every slerp/expMap output is unit) to ~1e-15.
-- Control points are normalized internally; t outside [0, n-1] throws.
function GeodesicSpring.catmullRom(points: { Trigintaduonion }, t: number): Trigintaduonion
	assert(typeof(points) == "table", "catmullRom: points must be a table of Trigintaduonions")
	local n = #points
	assert(n >= 3, "catmullRom: need at least 3 control points")
	local pts = table.create(n) :: { Trigintaduonion }
	for i = 1, n do
		pts[i] = unitCopy(points[i], "catmullRom: points[" .. i .. "]")
	end
	assertFiniteNumberLocal(t, "catmullRom: t")
	assert(t >= 0 and t <= n - 1, "catmullRom: t must be in [0, n-1]")
	local seg = math.floor(t)
	if seg >= n - 1 then
		return pts[n]
	end
	local u = t - seg
	if u == 0 then
		return pts[seg + 1]
	end
	-- 1-based: P1 = pts[seg+1], P2 = pts[seg+2]; neighbours clamped by
	-- duplication at the ends.
	local p0 = pts[math.max(seg, 1)]
	local p1 = pts[seg + 1]
	local p2 = pts[seg + 2]
	local p3 = pts[math.min(seg + 3, n)]
	local a = GeodesicSpring.expMap(
		p1,
		Trigintaduonions.scale(
			Trigintaduonions.add(GeodesicSpring.logMap(p1, p2), GeodesicSpring.logMap(p1, p0)),
			-0.25
		)
	)
	local b = GeodesicSpring.expMap(
		p2,
		Trigintaduonions.scale(
			Trigintaduonions.add(GeodesicSpring.logMap(p2, p1), GeodesicSpring.logMap(p2, p3)),
			-0.25
		)
	)
	local slerp = Trigintaduonions.slerp
	return slerp(slerp(p1, p2, u), slerp(a, b, u), 2 * u * (1 - u))
end

-- Karcher (Fréchet) mean of n >= 1 unit points: the point m minimizing
-- sum_i geodesicDistance(m, p_i)^2, found by the standard fixed-point
-- iteration m <- exp_m((1/n) * sum_i log_m(p_i)) until the step is < 1e-12
-- or maxIterations (default 100) is reached. The iteration is guaranteed
-- to converge to the unique mean when the points lie in a geodesic ball of
-- radius < pi/2; for spread-out points it may converge slowly or to a
-- local minimizer -- the returned point always satisfies the fixed-point
-- property to the achieved step, and callers that need a certificate can
-- check that the average log map at the result vanishes (the spec does).
-- The initial guess is the normalized Euclidean mean, falling back to
-- points[1] when that mean vanishes (e.g. an antipodal set). The mean of
-- two points is the slerp midpoint; the mean of an antipodal pair is not
-- unique (any equatorial point qualifies) and the iteration returns one.
function GeodesicSpring.karcherMean(points: { Trigintaduonion }, maxIterations: number?): Trigintaduonion
	assert(typeof(points) == "table", "karcherMean: points must be a table of Trigintaduonions")
	local n = #points
	assert(n >= 1, "karcherMean: need at least 1 point")
	local pts = table.create(n) :: { Trigintaduonion }
	for i = 1, n do
		pts[i] = unitCopy(points[i], "karcherMean: points[" .. i .. "]")
	end
	local maxIter = maxIterations or 100
	if maxIterations ~= nil then
		assertFiniteNumberLocal(maxIterations, "karcherMean: maxIterations")
		assert(maxIter % 1 == 0 and maxIter >= 1, "karcherMean: maxIterations must be a positive integer")
	end
	local sum = Trigintaduonions.new()
	for i = 1, n do
		sum = Trigintaduonions.add(sum, pts[i])
	end
	local mean: Trigintaduonion
	if Trigintaduonions.norm(sum) > 1e-12 then
		mean = Trigintaduonions.normalize(sum)
	else
		mean = pts[1]
	end
	for _step = 1, maxIter do
		local grad = Trigintaduonions.new()
		for i = 1, n do
			grad = Trigintaduonions.add(grad, GeodesicSpring.logMap(mean, pts[i]))
		end
		grad = Trigintaduonions.divScalar(grad, n)
		if Trigintaduonions.norm(grad) < 1e-12 then
			break
		end
		mean = GeodesicSpring.expMap(mean, grad)
	end
	return mean
end

-- Advances (p, v) in place over `dt` using a single normal-coordinate exp map + parallel transport
local function stepGeodesicSingle(
	p: { number },
	v: { number },
	u0: { number },
	pullToTarget: number,
	velPosPush: number,
	velPushRate: number,
	velocityDecay: number
)
	local dxNormSq = 0
	for i = 1, DIM do
		local ui = u0[i]
		local vi = v[i]
		local dxi = ui * pullToTarget + vi * velPosPush
		SCRATCH_DX[i] = dxi
		dxNormSq += dxi * dxi
		SCRATCH_VPRE[i] = ui * velPushRate + vi * velocityDecay
	end

	local dxNorm = math.sqrt(dxNormSq)
	if dxNorm < 1e-12 then
		for i = 1, DIM do
			SCRATCH_PNEXT[i] = p[i]
		end
	else
		local cosPhi = math.cos(dxNorm)
		local sincPhi = math.sin(dxNorm) / dxNorm
		local normSq = 0
		for i = 1, DIM do
			local comp = p[i] * cosPhi + SCRATCH_DX[i] * sincPhi
			SCRATCH_PNEXT[i] = comp
			normSq += comp * comp
		end
		local invNorm = 1 / math.sqrt(normSq)
		for i = 1, DIM do
			SCRATCH_PNEXT[i] *= invNorm
		end
	end

	local pDotPNext = 0
	local pNextDotV = 0
	for i = 1, DIM do
		pDotPNext += p[i] * SCRATCH_PNEXT[i]
		pNextDotV += SCRATCH_PNEXT[i] * SCRATCH_VPRE[i]
	end

	local transportDenom = 1 + pDotPNext
	if transportDenom > 1e-12 then
		local scale = pNextDotV / transportDenom
		for i = 1, DIM do
			SCRATCH_VNEXT[i] = SCRATCH_VPRE[i] - scale * (p[i] + SCRATCH_PNEXT[i])
		end
	elseif dxNorm >= 1e-12 then
		local nDotV = 0
		for i = 1, DIM do
			nDotV += (SCRATCH_DX[i] / dxNorm) * SCRATCH_VPRE[i]
		end
		local scale = 2 * nDotV / dxNorm
		for i = 1, DIM do
			SCRATCH_VNEXT[i] = SCRATCH_VPRE[i] - scale * SCRATCH_DX[i]
		end
	else
		for i = 1, DIM do
			SCRATCH_VNEXT[i] = SCRATCH_VPRE[i] - pNextDotV * SCRATCH_PNEXT[i]
		end
	end

	local residual = 0
	for i = 1, DIM do
		residual += SCRATCH_PNEXT[i] * SCRATCH_VNEXT[i]
	end
	if residual ~= 0 then
		for i = 1, DIM do
			SCRATCH_VNEXT[i] -= residual * SCRATCH_PNEXT[i]
		end
	end

	for i = 1, DIM do
		p[i] = SCRATCH_PNEXT[i]
		v[i] = SCRATCH_VNEXT[i]
	end
end

-- Shared substep decision (integrateTrajectory AND the public
-- EstimateSubsteps below): measures the displacement angle dxEst for one
-- step of the given oscillator coefficients from the state currently in
-- SCRATCH_P / SCRATCH_V toward pT, and returns (substeps, dxEst). The
-- decision lives here exactly once, so the public prediction mirrors the
-- integrator by construction, not by a second copy of the formula.
--   * 1 substep: pure collinear motion (wedgeSq ~= 0, no transverse
--     momentum -- the 1D flow is exact) or dxEst <= MAX_SUBSTEP_ANGLE.
--   * otherwise: ceil(dxEst / MAX_SUBSTEP_ANGLE), clamped to
--     [2, MAX_SUBSTEPS]; beyond 4096 * 0.01 = 41.0 rad the substeps grow
--     past 0.01 rad and accuracy degrades gracefully (same as the
--     integrator). Assumes SCRATCH_P / SCRATCH_V already hold (p0, v0).
local function measureStep(
	pT: Trigintaduonion,
	pullToTarget: number,
	velPosPush: number
): (number, number)
	computeLogMap(SCRATCH_P, SCRATCH_V, pT, SCRATCH_U0)

	-- Measure total displacement angle and transverse angular momentum ||u0 ^ v0||^2
	local uNormSq = 0
	local vNormSq = 0
	local uDotV = 0
	local dxEstSq = 0
	for i = 1, DIM do
		local ui = SCRATCH_U0[i]
		local vi = SCRATCH_V[i]
		uNormSq += ui * ui
		vNormSq += vi * vi
		uDotV += ui * vi
		local dxi = ui * pullToTarget + vi * velPosPush
		dxEstSq += dxi * dxi
	end

	local dxEst = math.sqrt(dxEstSq)
	local wedgeSq = math.max(0, uNormSq * vNormSq - uDotV * uDotV)

	if wedgeSq <= 1e-16 or dxEst <= MAX_SUBSTEP_ANGLE then
		return 1, dxEst
	end
	return math.min(MAX_SUBSTEPS, math.max(2, math.ceil(dxEst / MAX_SUBSTEP_ANGLE))), dxEst
end

-- Integrates (p0, v0) toward pT over `dt` into SCRATCH_P / SCRATCH_V with zero allocations
local function integrateTrajectory(
	p0: Trigintaduonion,
	v0: Trigintaduonion,
	pT: Trigintaduonion,
	dampingFactor: number,
	speed: number,
	dt: number
)
	Trigintaduonions.copyInto(SCRATCH_P_TRIG, p0)
	Trigintaduonions.copyInto(SCRATCH_V_TRIG, v0)

	if dt <= 0 or speed <= 0 then
		return
	end

	local pullToTarget, velPosPush, velPushRate, velocityDecay =
		oscillatorCoeffs(dampingFactor, speed, dt)

	local substeps, _dxEst = measureStep(pT, pullToTarget, velPosPush)

	-- One step suffices here, with a split verdict: pure collinear motion
	-- (wedgeSq ~= 0, no transverse momentum) is EXACT -- the 1D oscillator
	-- coefficients plus the geodesic exp map reproduce the 1D flow exactly
	-- (measured 0 error vs a 1000-step reference for damping 0, 0.5, 1, 2).
	-- But a small step WITH transverse momentum is only a first-order
	-- splitting (the log map is frozen over the step) and carries O(dx^3)
	-- error (measured 3.98e-4 rad at dxEst ~ 0.137, 1.89e-4 rad at
	-- dxEst ~ 0.149). Substepping below bounds the error; it does not
	-- eliminate it.
	if substeps <= 1 then
		stepGeodesicSingle(
			SCRATCH_P,
			SCRATCH_V,
			SCRATCH_U0,
			pullToTarget,
			velPosPush,
			velPushRate,
			velocityDecay
		)
		return
	end

	-- Subdivide curved orbital trajectories into substeps of at most
	-- MAX_SUBSTEP_ANGLE each (up to MAX_SUBSTEPS = 4096) with zero allocations.
	-- The 0.01-rad cap holds while dxEst <= 4096 * 0.01 = 41.0 rad;
	-- beyond that the substeps grow past 0.01 rad and accuracy degrades
	-- gracefully instead of erroring or hanging.
	local subDt = dt / substeps
	local subPull, subVelPos, subVelRate, subVelDecay =
		oscillatorCoeffs(dampingFactor, speed, subDt)

	stepGeodesicSingle(
		SCRATCH_P,
		SCRATCH_V,
		SCRATCH_U0,
		subPull,
		subVelPos,
		subVelRate,
		subVelDecay
	)

	for _ = 2, substeps do
		computeLogMap(SCRATCH_P, SCRATCH_V, pT, SCRATCH_U0)
		stepGeodesicSingle(
			SCRATCH_P,
			SCRATCH_V,
			SCRATCH_U0,
			subPull,
			subVelPos,
			subVelRate,
			subVelDecay
		)
	end
end

-- Uncached evaluation reuses the spring's pre-allocated _cachePosBuf / _cacheVelBuf
-- instead of allocating 2 fresh Trigintaduonion objects every uncached call.
local function _positionVelocity(self: GeodesicSpring, now: number): (Trigintaduonion, Trigintaduonion)
	if now == self._cachedTime then
		return self._cachedPosition, self._cachedVelocity
	end

	local dt = now - self._time
	if dt <= 0 or self._speed <= 0 then
		self._cachedTime = now
		self._cachedPosition = self._position
		self._cachedVelocity = self._velocity
		return self._position, self._velocity
	end

	integrateTrajectory(
		self._position,
		self._velocity,
		self._target,
		self._damping,
		self._speed,
		dt
	)

	Trigintaduonions.copyInto(self._cachePosBuf, SCRATCH_P_TRIG)
	Trigintaduonions.copyInto(self._cacheVelBuf, SCRATCH_V_TRIG)

	self._cachedTime = now
	self._cachedPosition = self._cachePosBuf
	self._cachedVelocity = self._cacheVelBuf

	return self._cachePosBuf, self._cacheVelBuf
end

-- COMMIT (fix for the state-aliasing / double-counting bug, user
-- finding 2026-12-09): the ONLY way to store a new committed state.
-- Copies BOTH vectors before storing, so _position/_velocity never
-- alias the per-instance evaluation cache (_cachePosBuf/_cacheVelBuf)
-- that _positionVelocity returns, and never alias each other or a
-- caller's table. _time is stamped with `time`, and the cache is
-- pointed at the committed state (valid at that time). Every storing
-- path below -- Impulse, OrbitImpulse, TimeSkip, Reset, LoadState,
-- and every __newindex branch -- goes through here. The only other
-- _position/_velocity assignments are in new() (construction, each
-- field owning its copy -- see below) and the _cached* pointers
-- inside _positionVelocity itself (the cache mechanism, documented
-- there). The hot read path is untouched: getters still return the
-- live cache buffers, zero-alloc; the copies happen only on the
-- setter/impulse/commit paths, which already allocate in some
-- branches. A held live Position can still change on the next
-- evaluation (that is the documented live-buffer design) -- but the
-- spring's own _position/_time now stay consistent, so motion is
-- never applied twice.
local function commitState(self: GeodesicSpring, pos: Trigintaduonion, vel: Trigintaduonion, time: number)
	local newPos = Trigintaduonions.new(pos)
	local newVel = Trigintaduonions.new(vel)
	self._position = newPos
	self._velocity = newVel
	self._time = time
	self._cachedTime = time
	self._cachedPosition = newPos
	self._cachedVelocity = newVel
end

function GeodesicSpring.new(
	initial: Trigintaduonion?,
	damping: number?,
	speed: number?,
	clock: (() -> number)?
): GeodesicSpring
	local l_initial = Trigintaduonions.normalize(initial or Trigintaduonions.identity)
	-- Negative damping injects energy and runs away (measured: damping -1 grew
	-- to maxSpeed 29.09 and counting over 20x0.1 s). Clamp to 0, matching
	-- Spring / TrigintaduonionsSpring. Negative speed is likewise clamped to 0,
	-- matching __newindex. (math.max(0, NaN) is 0, so NaN damping/speed also
	-- land on the safe side instead of poisoning the state.)
	local l_damping = if damping ~= nil then math.max(0, damping) else 1
	local l_speed = if speed ~= nil then math.max(0, speed) else 1
	local l_clock = clock or os.clock
	local now = l_clock()

	local cachePosBuf = Trigintaduonions.new()
	local cacheVelBuf = Trigintaduonions.new()
	Trigintaduonions.copyInto(cachePosBuf, l_initial)
	-- Fresh zero velocity owned by THIS instance. A module-level shared ZERO
	-- used to be stored here: mutating one instance's returned Velocity then
	-- corrupted every other instance's velocity (fresh instance read 77 after
	-- another instance's Velocity[2] was set to 77).
	local zeroVel = Trigintaduonions.new()

	-- _position/_target/_initial own SEPARATE copies of the initial value
	-- (commitState fix, 2026-12-09): sharing one object meant a write
	-- through the live Target getter also moved _position and corrupted
	-- Reset()'s return point. Construction is not a hot path.
	-- _cachedPosition aliases _position on purpose (the cached path):
	-- _position is never mutated in place after the commitState fix, so
	-- that alias is safe.
	local self = {
		_clock = l_clock,
		_time = now,
		_position = l_initial,
		_velocity = zeroVel,
		_target = Trigintaduonions.new(l_initial),
		_damping = l_damping,
		_speed = l_speed,
		_initial = Trigintaduonions.new(l_initial),
		_cachedTime = now,
		_cachedPosition = l_initial,
		_cachedVelocity = zeroVel,
		_cachePosBuf = cachePosBuf,
		_cacheVelBuf = cacheVelBuf,
	}

	return (setmetatable(self, GeodesicSpring) :: any) :: GeodesicSpring
end

local function Reset(self: GeodesicSpring, target: Trigintaduonion?)
	local now = self._clock()
	local setTo = Trigintaduonions.normalize(target or self._initial)
	-- Fresh zero velocity owned by this instance (see new(): no shared ZERO).
	local zeroVel = Trigintaduonions.new()
	-- _target gets its own copy of setTo (see new(): no sharing between
	-- _position/_target/_initial).
	commitState(self, setTo, zeroVel, now)
	self._target = Trigintaduonions.new(setTo)
end

GeodesicSpring.Reset = Reset

local function Impulse(self: GeodesicSpring, velocity: Trigintaduonion)
	local now = self._clock()
	local pos, vel = _positionVelocity(self, now)
	-- commitState copies pos/vel: pos may be the evaluation cache
	-- buffer, and storing it directly double-counted motion (G11).
	commitState(self, pos, tangentAt(pos, Trigintaduonions.add(vel, velocity)), now)
end

GeodesicSpring.Impulse = Impulse

-- Injects exact centrifugal tangential speed ||v|| = speed * sqrt(theta * tan(theta))
-- orthogonal to the geodesic toward Target, producing a closed circular orbit on S^31
-- when Damping == 0 (for geodesic radius theta in (0, pi/2)).
local function OrbitImpulse(self: GeodesicSpring, planeHint: Trigintaduonion?)
	local now = self._clock()
	local pos, _ = _positionVelocity(self, now)
	local target = self._target

	Trigintaduonions.copyInto(SCRATCH_P_TRIG, pos)
	for i = 1, DIM do
		SCRATCH_V[i] = 0
	end

	local theta = computeLogMap(SCRATCH_P, SCRATCH_V, target, SCRATCH_U0)
	-- ONE EPSILON POLICY (see the core's PRODUCTION NOTES (f)): an orbit
	-- is defined for every geodesic angle in (0, pi/2); the old guard
	-- theta > 1e-9 rejected a valid 1e-10-rad orbit. Only the endpoints
	-- are undefined: theta == 0 (position == target, no direction) and
	-- theta >= pi/2 (tan diverges, the centrifugal speed is not
	-- representable).
	assert(
		theta > 0 and theta < math.pi * 0.5,
		"OrbitImpulse requires geodesic angle strictly in (0, pi/2)"
	)

	-- Normalize geodesic direction uHat in T_pos(S^31)
	local invTheta = 1 / theta
	for i = 1, DIM do
		SCRATCH_U0[i] *= invTheta
	end

	-- Orthogonalize planeHint (or first independent basis axis) against both `pos` and `uHat`
	local found = false
	if planeHint ~= nil then
		local dotP = 0
		local dotU = 0
		for i = 1, DIM do
			dotP += pos[i] * planeHint[i]
			dotU += SCRATCH_U0[i] * planeHint[i]
		end
		local normSq = 0
		for i = 1, DIM do
			local comp = planeHint[i] - dotP * pos[i] - dotU * SCRATCH_U0[i]
			SCRATCH_VNEXT[i] = comp
			normSq += comp * comp
		end
		if normSq > 1e-12 then
			local invNorm = 1 / math.sqrt(normSq)
			for i = 1, DIM do
				SCRATCH_VNEXT[i] *= invNorm
			end
			found = true
		end
	end

	if not found then
		for basisSlot = 1, DIM do
			local pSlot = pos[basisSlot]
			local uSlot = SCRATCH_U0[basisSlot]
			local normSq = 0
			for i = 1, DIM do
				local comp = (if i == basisSlot then 1 else 0) - pSlot * pos[i] - uSlot * SCRATCH_U0[i]
				SCRATCH_VNEXT[i] = comp
				normSq += comp * comp
			end
			if normSq > 1e-12 then
				local invNorm = 1 / math.sqrt(normSq)
				for i = 1, DIM do
					SCRATCH_VNEXT[i] *= invNorm
				end
				break
			end
		end
	end

	local orbitalSpeed = self._speed * math.sqrt(theta * math.tan(theta))
	for i = 1, DIM do
		SCRATCH_VNEXT[i] *= orbitalSpeed
	end

	-- commitState copies pos: pos may be the evaluation cache buffer,
	-- and storing it directly double-counted motion (G11).
	commitState(self, pos, Trigintaduonions.new(SCRATCH_VNEXT), now)
end

GeodesicSpring.OrbitImpulse = OrbitImpulse

local function TimeSkip(self: GeodesicSpring, delta: number)
	local now = self._clock()
	local position, velocity = _positionVelocity(self, now + delta)
	-- commitState copies position/velocity (the same copies TimeSkip
	-- used to make inline); subsequent uncached _positionVelocity
	-- calls overwrite the cache buffers, never the committed state.
	commitState(self, position, velocity, now)
end

GeodesicSpring.TimeSkip = TimeSkip

local function Peek(self: GeodesicSpring, delta: number): (Trigintaduonion, Trigintaduonion)
	local now = self._clock()
	local posNow, velNow = _positionVelocity(self, now)
	if delta == 0 then
		return Trigintaduonions.new(posNow), Trigintaduonions.new(velNow)
	end

	integrateTrajectory(posNow, velNow, self._target, self._damping, self._speed, delta)
	return Trigintaduonions.new(SCRATCH_P), Trigintaduonions.new(SCRATCH_V)
end

GeodesicSpring.Peek = Peek

local function SampleTrajectory(self: GeodesicSpring, duration: number, steps: number): { Trigintaduonion }
	assert(steps >= 1 and steps % 1 == 0, "steps must be a positive integer")
	local now = self._clock()
	local pos, vel = _positionVelocity(self, now)
	local target = self._target
	local damping = self._damping
	local speed = self._speed

	local initialSample = Trigintaduonions.new(pos)
	local samples = table.create(steps + 1, initialSample)
	samples[1] = initialSample
	pos = initialSample

	local dt = duration / steps
	for stepIdx = 1, steps do
		integrateTrajectory(pos, vel, target, damping, speed, dt)
		pos = Trigintaduonions.new(SCRATCH_P)
		vel = Trigintaduonions.new(SCRATCH_V)
		samples[stepIdx + 1] = pos
	end

	return samples
end

GeodesicSpring.SampleTrajectory = SampleTrajectory

local function IsAtRest(self: GeodesicSpring, epsilon: number?): boolean
	local tol = epsilon or EPSILON
	local pos, vel = _positionVelocity(self, self._clock())
	local target = self._target

	local velSq = 0
	for i = 1, DIM do
		velSq += vel[i] * vel[i]
	end

	local angle = GeodesicSpring.geodesicAngle(pos, target)
	return angle <= tol and velSq <= tol * tol
end

GeodesicSpring.IsAtRest = IsAtRest

-- Bisection solver for a strictly decreasing g with g(0) > target.
-- Same helper as Spring.luau's solveDecreasing; used only by the
-- critically-damped branch of EstimateSettleTime below.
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

local function EstimateSettleTime(self: GeodesicSpring, threshold: number?): number
	local tol = threshold or 1e-4
	local damping = self._damping
	local speed = self._speed
	if damping <= 0 or speed <= 0 then
		return math.huge
	end

	local pos, vel = _positionVelocity(self, self._clock())
	local target = self._target

	local velSq = 0
	local targetVelDot = 0
	for i = 1, DIM do
		velSq += vel[i] * vel[i]
		targetVelDot += target[i] * vel[i]
	end

	local angle = GeodesicSpring.geodesicAngle(pos, target)
	local velNorm = math.sqrt(velSq)
	local omega = speed
	local zeta = damping

	-- The displacement in the tangent plane is log_p(target), of magnitude
	-- `angle`. Its dot with the velocity is (angle / sin(angle)) * (target . vel)
	-- because vel is tangent at pos (pos . vel = 0); at angle = 0 the
	-- displacement is zero so the dot is 0. The envelope bounds below are the
	-- same closed-form bounds Spring.luau's EstimateSettleTime uses, with
	-- dist = angle, velNorm, and this dot. The old amplitude
	-- sqrt(angle^2 + velSq/speed^2) missed the cross term and the
	-- (1 + omega*t) factor, so at zeta = 1 it predicted ~9.2 s for tol = 1e-4
	-- while the angle there was still ~1e-3 (audit #10, ~10x over threshold).
	-- d . v in the tangent plane (0 when the angle is ~0: log is undefined
	-- there but the displacement itself is zero).
	local dot = 0
	if angle > 1e-12 then
		dot = (angle / math.sin(angle)) * targetVelDot
	end

	if zeta < 1 then
		local wd = omega * math.sqrt(1 - zeta * zeta)
		-- |v + zeta*omega*d|^2, clamped at 0 against float cancellation.
		local vPlusSq = math.max(0, velSq + 2 * zeta * omega * dot + (zeta * omega) ^ 2 * (angle * angle))
		local amplitude = math.sqrt(angle * angle + vPlusSq / (wd * wd))
		if amplitude <= tol then
			return 0
		end
		return math.log(amplitude / tol) / (zeta * omega)
	elseif zeta == 1 then
		local vPlusSq = math.max(0, velSq + 2 * omega * dot + omega * omega * (angle * angle))
		local m = math.max(angle, math.sqrt(vPlusSq) / omega)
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
		local b = (velNorm + zeta * omega * angle) / wd
		if b <= tol then
			return 0
		end
		return math.log(b / tol) / lambda1
	end
end

GeodesicSpring.EstimateSettleTime = EstimateSettleTime

-- Frame-spike guard (added 2026-12-09, merge): predicts how many
-- substeps a TimeSkip(delta) from the CURRENT state would take, and the
-- estimated displacement angle dxEst, WITHOUT stepping. Returns
-- (substeps, dxEstRad). substeps == 1 means the step is a single
-- substep (no spike risk); substeps == 0 with dxEst == 0 means the step
-- is a no-op (delta <= 0 or speed <= 0). The prediction mirrors
-- integrateTrajectory exactly -- it calls the same measureStep with the
-- same coefficients -- so it cannot drift from what TimeSkip will do,
-- except that the state may change between this call and the TimeSkip.
--
-- Measured (Luau 0.749 CLI, Phase 3): a single TimeSkip(1.0) at |v| = 50
-- costs ~21.7 ms interpreted (1840 substeps) -- more than one 60 FPS
-- frame (16.667 ms) -- while 20 x TimeSkip(0.05) costs at most ~2.8 ms
-- per chunk and is 16x MORE accurate (each chunk re-freezes the log
-- map). Rule of thumb for callers driving fast springs: keep each
-- chunk's displacement ≲ 2.5 rad (|v| * dt at the current speed); at
-- |v| = 50 that means dt ≲ 0.05 s per frame. At ordinary speeds
-- (|v| <= 0.6 rad/s at dt = 1/60) a step is a single substep and there
-- is no spike at all. Under --codegen the single call costs ~11.6 ms
-- (under the frame budget); Studio numbers are NON VÉRIFIÉ -- see the
-- README for the exact Studio procedure.
-- Like Peek, this evaluates the state at the current clock; it does not
-- advance the clock or mutate the committed state (it only uses the
-- module scratch arrays, as the integrator does).
local function EstimateSubsteps(self: GeodesicSpring, delta: number): (number, number)
	assert(
		delta == delta and delta ~= math.huge and delta ~= -math.huge,
		"EstimateSubsteps: delta must be a finite number"
	)
	local pos, vel = _positionVelocity(self, self._clock())
	if delta <= 0 or self._speed <= 0 then
		return 0, 0
	end
	Trigintaduonions.copyInto(SCRATCH_P_TRIG, pos)
	Trigintaduonions.copyInto(SCRATCH_V_TRIG, vel)
	local pullToTarget, velPosPush = oscillatorCoeffs(self._damping, self._speed, delta)
	return measureStep(self._target, pullToTarget, velPosPush)
end

GeodesicSpring.EstimateSubsteps = EstimateSubsteps

-- Packs position, velocity, target as 3 x 32 components behind a 4-byte
-- header (magic "GS", version 1, precision flag 8 = f64 / 4 = f32).
-- Total size is 4 + 96 * stride (772 bytes f64, 388 bytes f32). f64 round-trips
-- exactly (load error 0); f32 round-trips to ~6.5e-9 rad.
local function PackState(self: GeodesicSpring, highPrecision: boolean?): buffer
	local pos, vel = _positionVelocity(self, self._clock())
	local target = self._target

	local f64 = if highPrecision then true else false
	local stride = if f64 then 8 else 4
	local buf = buffer.create(PACK_HEADER_BYTES + 3 * DIM * stride)
	buffer.writeu8(buf, 0, PACK_MAGIC_0)
	buffer.writeu8(buf, 1, PACK_MAGIC_1)
	buffer.writeu8(buf, 2, PACK_VERSION)
	buffer.writeu8(buf, 3, stride)
	local cursor = PACK_HEADER_BYTES

	for i = 1, DIM do
		if f64 then
			buffer.writef64(buf, cursor, pos[i])
		else
			buffer.writef32(buf, cursor, pos[i])
		end
		cursor += stride
	end

	for i = 1, DIM do
		if f64 then
			buffer.writef64(buf, cursor, vel[i])
		else
			buffer.writef32(buf, cursor, vel[i])
		end
		cursor += stride
	end

	for i = 1, DIM do
		if f64 then
			buffer.writef64(buf, cursor, target[i])
		else
			buffer.writef32(buf, cursor, target[i])
		end
		cursor += stride
	end

	return buf
end

GeodesicSpring.PackState = PackState

-- Loads a buffer produced by PackState, or by the OLD headerless v0
-- PackState (768 B f64 / 384 B f32 -- see the format note above). The
-- precision comes from the buffer's own header (v1) or its exact length
-- (v0); `highPrecision`, when given, is an EXPECTATION that must agree with
-- the detected precision -- packing f64 and loading as f32 (or the reverse)
-- is an error, never a silent misread (the old headerless code loaded f64
-- bytes as f32 and landed 0.979 rad from the true position with no error
-- raised). When `highPrecision` is nil, either precision is accepted.
-- A v0 buffer is accepted only at its exact length from the offset (a v0
-- buffer embedded in a larger buffer with trailing bytes errors; use
-- MigrateState to upgrade stored v0 buffers, or slice out the 768/384
-- bytes first). Buffers that are neither valid v1 nor exact-length v0
-- error. As before, loading normalises the position/target and
-- tangent-projects the velocity, so a stored non-unit position still loads.
local function LoadState(self: GeodesicSpring, data: buffer, offset: number?, highPrecision: boolean?)
	assert(typeof(data) == "buffer", "LoadState: data must be a buffer")
	local start = offset or 0
	assert(
		typeof(start) == "number" and start % 1 == 0 and start >= 0,
		"LoadState: offset must be a non-negative integer"
	)
	local remaining = buffer.len(data) - start
	local stride: number
	local cursor: number
	if remaining >= PACK_HEADER_BYTES
		and buffer.readu8(data, start) == PACK_MAGIC_0
		and buffer.readu8(data, start + 1) == PACK_MAGIC_1
	then
		-- v1: the 4-byte header decides everything (existing checks).
		assert(
			buffer.readu8(data, start + 2) == PACK_VERSION,
			"LoadState: unsupported GeodesicSpring state version"
		)
		stride = buffer.readu8(data, start + 3)
		assert(
			stride == 8 or stride == 4,
			"LoadState: bad precision flag in GeodesicSpring state header (expected 8 for f64 or 4 for f32)"
		)
		if highPrecision ~= nil then
			local expectedStride = if highPrecision then 8 else 4
			assert(
				stride == expectedStride,
				"LoadState: precision mismatch -- buffer is "
					.. (if stride == 8 then "f64" else "f32")
					.. " but load was requested as "
					.. (if highPrecision then "f64" else "f32")
			)
		end
		local required = PACK_HEADER_BYTES + 3 * DIM * stride
		assert(remaining >= required, "LoadState: buffer too small for GeodesicSpring state")
		cursor = start + PACK_HEADER_BYTES
	elseif remaining == 3 * DIM * 8 then
		-- v0 f64: headerless, exactly 768 bytes from the offset.
		if highPrecision ~= nil then
			assert(
				highPrecision,
				"LoadState: precision mismatch -- buffer is f64 (old headerless format) but load was requested as f32"
			)
		end
		stride = 8
		cursor = start
	elseif remaining == 3 * DIM * 4 then
		-- v0 f32: headerless, exactly 384 bytes from the offset (the old
		-- default precision -- most stored v0 buffers are this size).
		if highPrecision ~= nil then
			assert(
				not highPrecision,
				"LoadState: precision mismatch -- buffer is f32 (old headerless format) but load was requested as f64"
			)
		end
		stride = 4
		cursor = start
	else
		error(
			"LoadState: not a GeodesicSpring state buffer -- expected the v1 header (\"GS\", version 1) "
				.. "or an old headerless v0 buffer of exactly 768 bytes (f64) or 384 bytes (f32) from the offset; got "
				.. remaining
				.. " bytes"
		)
	end
	local f64 = stride == 8

	for i = 1, DIM do
		SCRATCH_P[i] = if f64 then buffer.readf64(data, cursor) else buffer.readf32(data, cursor)
		cursor += stride
	end
	for i = 1, DIM do
		SCRATCH_V[i] = if f64 then buffer.readf64(data, cursor) else buffer.readf32(data, cursor)
		cursor += stride
	end
	for i = 1, DIM do
		SCRATCH_U0[i] = if f64 then buffer.readf64(data, cursor) else buffer.readf32(data, cursor)
		cursor += stride
	end

	local now = self._clock()
	local newPos = Trigintaduonions.normalize(Trigintaduonions.new(SCRATCH_P))
	local newVel = tangentAt(newPos, Trigintaduonions.new(SCRATCH_V))
	local newTarget = Trigintaduonions.normalize(Trigintaduonions.new(SCRATCH_U0))

	-- commitState copies newPos/newVel (they are already fresh; the
	-- extra copy keeps the single-store rule uniform -- LoadState is
	-- not a hot path).
	commitState(self, newPos, newVel, now)
	self._target = newTarget
end

GeodesicSpring.LoadState = LoadState

-- Upgrades a stored state buffer to the v1 format WITHOUT needing a spring
-- instance (GeodesicSpring.MigrateState(data, offset?)). Accepts v0
-- (768 B f64 / 384 B f32, exact length from the offset) and v1 (772/388 B,
-- valid header); returns a fresh v1 buffer with the same precision and a
-- bit-exact copy of the 96 components. A v1 input is returned as an
-- identical copy (idempotent -- migrating twice is a no-op). Anything else
-- errors. This is a pure format migration: it does NOT normalise or
-- validate the components (LoadState does that on load). Use it once per
-- stored buffer, then store the v1 result, instead of relying on the v0
-- load path forever.
local function MigrateState(data: buffer, offset: number?): buffer
	assert(typeof(data) == "buffer", "MigrateState: data must be a buffer")
	local start = offset or 0
	assert(
		typeof(start) == "number" and start % 1 == 0 and start >= 0,
		"MigrateState: offset must be a non-negative integer"
	)
	local remaining = buffer.len(data) - start
	local stride: number
	local payloadStart: number
	if remaining >= PACK_HEADER_BYTES
		and buffer.readu8(data, start) == PACK_MAGIC_0
		and buffer.readu8(data, start + 1) == PACK_MAGIC_1
	then
		assert(
			buffer.readu8(data, start + 2) == PACK_VERSION,
			"MigrateState: unsupported GeodesicSpring state version"
		)
		stride = buffer.readu8(data, start + 3)
		assert(
			stride == 8 or stride == 4,
			"MigrateState: bad precision flag in GeodesicSpring state header (expected 8 for f64 or 4 for f32)"
		)
		local required = PACK_HEADER_BYTES + 3 * DIM * stride
		assert(remaining >= required, "MigrateState: buffer too small for GeodesicSpring state")
		payloadStart = start + PACK_HEADER_BYTES
	elseif remaining == 3 * DIM * 8 then
		stride = 8
		payloadStart = start
	elseif remaining == 3 * DIM * 4 then
		stride = 4
		payloadStart = start
	else
		error(
			"MigrateState: not a GeodesicSpring state buffer -- expected the v1 header (\"GS\", version 1) "
				.. "or an old headerless v0 buffer of exactly 768 bytes (f64) or 384 bytes (f32) from the offset; got "
				.. remaining
				.. " bytes"
		)
	end

	local out = buffer.create(PACK_HEADER_BYTES + 3 * DIM * stride)
	buffer.writeu8(out, 0, PACK_MAGIC_0)
	buffer.writeu8(out, 1, PACK_MAGIC_1)
	buffer.writeu8(out, 2, PACK_VERSION)
	buffer.writeu8(out, 3, stride)
	buffer.copy(out, PACK_HEADER_BYTES, data, payloadStart, 3 * DIM * stride)
	return out
end

GeodesicSpring.MigrateState = MigrateState

-- Fresh, mutable snapshots of the live state. The Position / Velocity /
-- Target getters return the spring's own cached buffers (READ-ONLY, see the
-- header note); these three methods are the only way to get a copy you may
-- mutate or hold across steps. Each call allocates one Trigintaduonion --
-- that is the point: the getters stay zero-alloc, the copies are explicit.
local function GetPositionCopy(self: GeodesicSpring): Trigintaduonion
	local position, _ = _positionVelocity(self, self._clock())
	return Trigintaduonions.new(position)
end

GeodesicSpring.GetPositionCopy = GetPositionCopy

local function GetVelocityCopy(self: GeodesicSpring): Trigintaduonion
	local _, velocity = _positionVelocity(self, self._clock())
	return Trigintaduonions.new(velocity)
end

GeodesicSpring.GetVelocityCopy = GetVelocityCopy

local function GetTargetCopy(self: GeodesicSpring): Trigintaduonion
	return Trigintaduonions.new(self._target)
end

GeodesicSpring.GetTargetCopy = GetTargetCopy

function GeodesicSpring.__index(self: GeodesicSpring, index: string): any
	local member = (GeodesicSpring :: any)[index]
	if member ~= nil then
		return member
	elseif index == "Position" or index == "p" then
		-- READ-ONLY live buffer (see the header note): this is the spring's
		-- own cached position, not a copy. Read it freely; do NOT write
		-- into it -- use GetPositionCopy() for a mutable snapshot.
		local position, _ = _positionVelocity(self, self._clock())
		return position
	elseif index == "Velocity" or index == "v" then
		-- READ-ONLY live buffer (see above); use GetVelocityCopy().
		local _, velocity = _positionVelocity(self, self._clock())
		return velocity
	elseif index == "Target" or index == "t" then
		-- READ-ONLY live buffer (see above); use GetTargetCopy().
		return self._target
	elseif index == "Damping" or index == "d" then
		return self._damping
	elseif index == "Speed" or index == "s" then
		return self._speed
	elseif index == "Clock" then
		return self._clock
	elseif index == "Angle" then
		local pos, _ = _positionVelocity(self, self._clock())
		return GeodesicSpring.geodesicAngle(pos, self._target)
	elseif index == "SpeedMagnitude" then
		local _, vel = _positionVelocity(self, self._clock())
		return Trigintaduonions.norm(vel)
	elseif index == "KineticEnergy" then
		local _, vel = _positionVelocity(self, self._clock())
		return 0.5 * Trigintaduonions.normSq(vel)
	end
	error(string.format(ERROR_FORMAT, tostring(index)), 2)
end

function GeodesicSpring.__newindex(self: GeodesicSpring, index: string, value: any)
	local now = self._clock()
	if index == "Position" or index == "p" then
		local oldPos, velocity = _positionVelocity(self, now)
		local newPos = Trigintaduonions.normalize(value :: Trigintaduonion)
		-- newPos and the parallel-transported velocity are fresh, but
		-- they still go through commitState (single-store rule).
		commitState(self, newPos, parallelTransport(oldPos, newPos, velocity), now)
	elseif index == "Velocity" or index == "v" then
		local position, _ = _positionVelocity(self, now)
		commitState(self, position, tangentAt(position, value :: Trigintaduonion), now)
	elseif index == "Target" or index == "t" then
		local position, velocity = _positionVelocity(self, now)
		commitState(self, position, velocity, now)
		self._target = Trigintaduonions.normalize(value :: Trigintaduonion)
	elseif index == "Damping" or index == "d" then
		local position, velocity = _positionVelocity(self, now)
		commitState(self, position, velocity, now)
		-- Clamp negative damping to 0 (matching new() and Spring): negative
		-- damping injects energy and runs away.
		self._damping = math.max(0, value)
	elseif index == "Speed" or index == "s" then
		local position, velocity = _positionVelocity(self, now)
		commitState(self, position, velocity, now)
		self._speed = if value < 0 then 0 else value
	elseif index == "Clock" then
		local position, velocity = _positionVelocity(self, now)
		-- Read the new clock ONCE (the old code read it twice: once
		-- implicitly via _positionVelocity's `now` above and once for
		-- the stamp) and stamp the committed state with its time.
		local newTime = value()
		self._clock = value
		commitState(self, position, velocity, newTime)
	else
		error(string.format(ERROR_FORMAT, tostring(index)), 2)
	end
end

return GeodesicSpring