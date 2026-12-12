
<div align="center">

# LuaTrigintaduonions

	**32D Cayley–Dickson trigintaduonions, non-associative algebra tools, low-allocation springs, pose interpolation, and binary buffer serialization for Luau and Roblox.**

		[![Version](https://img.shields.io/badge/version-2.0.0%20%2B%20v4-blue.svg)](#recent-changes-v1410-to-v200--v4)
			[![Luau](https://img.shields.io/badge/Luau-0.749%20tested-00A2FF.svg)](#verification--benchmarks)
				[![Tests](https://img.shields.io/badge/checks-4%2C261%20passing-brightgreen.svg)](#verification--benchmarks)
					[![Mutants](https://img.shields.io/badge/mutants%20killed-44%2F44-success.svg)](#verification--benchmarks)

						[Usage](#-usage) • [Architecture](#-architecture) • [Recent Changes](#-recent-changes-v1410-to-v200--v4) • [Gotchas](#-gotchas-and-rules) • [Verification](#-verification--benchmarks)

							</div>

							---

							Because we aren't typing Cayley–Dickson 50 times in this README, we'll abbreviate Cayley–Dickson as **C.D.** from here on.

							`LuaTrigintaduonions` is a `--!strict`, `--!native` Luau library built around 32-dimensional trigintaduonions (the fifth C.D. doubling, also called pathions). Along with the core 32D math, it includes non-associative algebra helpers, zero-divisor and box-kite utilities, analytical springs, pose/angle springs, a bridge module, binary buffer packing, and multi-entity buffers.

							In Roblox, it powers 242 scripts in my own unreleased project for damped springs, `GeodesicSpring` vehicle gimbals, weapon recoil/sway, `2π`-wrapped UI compasses, and sparse `EntityBuffer` replication over remotes.

								> **Plain Lua note:** Strip `--!strict`, `--!native`, `export type`, and type casts if you run it outside Luau, and provide stand-ins for Luau/Roblox globals (`buffer`, `bit32`, `Vector2`, `Vector3`, `CFrame`, `Color3`).

										## Usage

										Put `src/scxr` into `ReplicatedStorage` (via Rojo/`sourcemap.json` or manually in Studio) and require it:

										```lua
										local ReplicatedStorage = game:GetService("ReplicatedStorage")
										local LuaTrigintaduonions = require(ReplicatedStorage.LuaTrigintaduonions)

										local Trigintaduonions = LuaTrigintaduonions.Trigintaduonions
										local AlgebraTools = LuaTrigintaduonions.AlgebraTools
										local EntityBuffer = LuaTrigintaduonions.EntityBuffer
										local Spring = LuaTrigintaduonions.Spring

										local a, b = AlgebraTools.zeroDivisorPair(1)
										print(Trigintaduonions.isZero(Trigintaduonions.mul(a, b)))

										local packed = EntityBuffer.pack({ a, b }, 1, 2, "Sparse")
										local unpacked = EntityBuffer.unpack(packed)
										print("Unpacked count:", #unpacked)

										local destPos = Trigintaduonions.new()
										local destVel = Trigintaduonions.new()
										local s = Spring.new(Trigintaduonions.identity, 1, 4)
										s.Target = a
										s:StepInto(1 / 60, destPos, destVel)
										```

										## Architecture

										```mermaid
										flowchart TB
										INIT["init.luau<br/>Entry point & public types<br/>(BatchPackMode, BatchPrecision)"]

										subgraph CORE["Core 32D Algebra & Analysis"]
										TRIG["Trigintaduonions.luau<br/>32D C.D. math, norms,<br/>exp/log/slerp, sqrt, powInteger,<br/>FNV-1a hash, copyInto/addInto"]
										ALG["AlgebraTools.luau<br/>Associators, Jordan/Akivis/Moufang,<br/>linear & nullspace solvers, SVD/cond,<br/>1,260 zero-divisors & 105 box-kites"]
										end

										subgraph SPRINGS["Harmonic, Spherical & Pose Springs"]
SPR["Spring.luau<br/>Damped harmonic oscillator<br/>(number, Vector2/3, CFrame, trig)<br/>StepInto, half-life/settle, Vector3 w"]
TSPR["TrigintaduonionsSpring.luau<br/>32D harmonic oscillator<br/>Scratch buffers & impulses"]
GSPR["GeodesicSpring.luau<br/>Unit S³¹ geodesic spring<br/>Substeps ≤4096, atan2 logMap/angle,<br/>EstimateSubsteps, Pack/Load/MigrateState"]
PSPR["PoseSpring.luau<br/>CFrame pose + 25 extra channels<br/>Short-arc align, atan2 GetError"]
RSPR["RadianSpring.luau<br/>Shortest-arc angle spring<br/>Wrapped to [-π, π)"]
end

subgraph IO_BENCH["Bridges, Serialization, Batch & Benchmarks"]
BRG["Bridge.luau<br/>32D ↔ Vector3 / CFrame / quat<br/>Scaled division (subnormals, 1e308)"]
EBUF["EntityBuffer.luau<br/>Dense / Sparse (u32 mask) v1<br/>+ f32 / quantized v2, lazy checks"]
BREM["BufferRemote.luau<br/>Safe RemoteEvent buffer I/O (v1/v2)<br/>Warns / returns false on invalid/NaN"]
BATCH["Batch.luau<br/>Zero-alloc batch addInto, timeSkip,<br/>normalize & EntityBuffer pack/unpack"]
BENCH["Benchmarks.luau<br/>Identity sweeps, Batch throughput,<br/>frame-spike profiling"]
end

INIT --> TRIG
INIT --> ALG
INIT --> SPR
INIT --> TSPR
INIT --> GSPR
INIT --> PSPR
INIT --> RSPR
INIT --> BRG
INIT --> EBUF
INIT --> BREM
INIT --> BATCH
INIT --> BENCH

TRIG --> ALG
TRIG --> TSPR
TRIG --> GSPR
TRIG --> BRG
TRIG --> EBUF
TRIG --> BATCH

BRG --> SPR
BRG --> PSPR
SPR --> PSPR
TSPR --> BATCH
EBUF --> BATCH
EBUF --> BREM

TRIG -.-> BENCH
ALG -.-> BENCH
GSPR -.-> BENCH
BATCH -.-> BENCH
```

## Recent Changes (`v1.41.0` to `v2.0.0 + v4`)

- **`PoseSpring` + 25 channels:** Pairs a `CFrame` with 25 extra channels for poses/blends, with short-arc target alignment and `atan2`-based error checks.
	- **`EntityBuffer` v1 & v2:** Packs entity-major 32D arrays with a 4-byte header in `"Dense"` or `"Sparse"` mode (a `u32` bitmask flags non-zero components so only those `f64` values get written), plus `v2` `f32`/quantized modes and lazy validation.
	- **In-place stepping & scratch reuse:** `Spring:StepInto(delta, destPosition?, destVelocity?)` writes directly into caller buffers instead of allocating new tables every step. `copyInto`, `addInto`, scratch buffers, and `Batch` cut down per-frame allocations in hot paths.
	- **Safer `BufferRemote`:** `ConnectServer` and `ConnectClient` warn on non-buffer payloads or failed unpacks instead of silently dropping them; `Unpack` returns `false` on `NaN`, `inf`, or out-of-range trig values.
	- **`CFrame` `AngularVelocity` in `Spring` (`v2.0.0`):** Because `CFrame` rotations wrap past `π`, `spring.AngularVelocity` and `PeekAngularVelocity()` use a `Vector3` when `|w| > π` (setting `Velocity` with a `CFrame` still works for backwards compatibility).
	- **Aliasing & `acos` fixes (`v3`–`v4`):** Keep refurbished springs paired with the `v2` core via internal `fromArrayAdopt` scratch views rather than mixing old `v1.41.0` springs with the `v2` core. Commits copy state cleanly to avoid double-counted motion, `MigrateState` handles `v0 -> v1` `GeodesicSpring` buffers, and `atan2` replaces `math.acos` clamping floors in `GeodesicSpring` and `PoseSpring:GetError()`.

	## Gotchas and Rules

	- Trigintaduonions aren't associative, alternative, or norm-multiplicative, and two non-zero elements can multiply to `0`. Don't assume division-algebra or associativity identities without testing them—see the [Trigintaduonion properties][trig-props] for details.
		- Basis indices run `1..32` in C.D. order. `isZero(x)` checks exact `0` (`norm(x) == 0`), `Trigintaduonions.Tolerances` sets comparison thresholds (`rel = 1e-9`, `perp = 1e-12`, `slerpSmall = 1e-6`, `expSmall = 1e-9`), and functions only error on undefined results or IEEE-754 overflow.
		- Methods/getters that reuse scratch or cached state (`StepInto`, `copyInto`, cached spring reads, and read-only `GeodesicSpring` getters) can be overwritten by later uncached calls. Use `GetPositionCopy`, `GetVelocityCopy`, `GetTargetCopy`, or `copyInto` when you need a snapshot, and only pass internal 32-element scratch tables to `Trigintaduonions.fromArrayAdopt`.
        - Roblox Studio may flush subnormal arithmetic results to zero, so the subnormal and 1e308 self-tests can fail there. Don't rely on that precision range in studio/game.
		## Verification & Benchmarks

		### Independent Math Oracles (`tools/oracle`)
		Want to check the math yourself without trusting a single Luau run? Read [`tools/oracle/README.md`](tools/oracle/README.md)) for what's proven vs. tested vs. refuted). The oracle scripts reimplement the math in stdlib-only Python and cross-check it against deterministic dumps from `src/scxr/`:

			- **`python_crosscheck.py`:** Rebuilds 32D C.D. math via recursive pair-doubling (instead of the core's `SIGN` table) and compares `mul`, `exp`, `log`, `slerp`, and the zero-divisor census against seed `0xC0FFEE`.
				- **`exact_oracle.py`:** Uses exact rational math (`fractions.Fraction`, no float error) to check all 1,024 basis sign pairs, flexibility, power-associativity, a norm non-multiplicativity counterexample, and all 1,260 primitive zero-divisor pairs.
					- **`log_oracle.py`:** A 60-digit `Decimal` reference checking `log`, `slerp`, `pow`, and `areZeroDivisors`, including near-negative-real branch behavior.

					### Further Benchmarking
				- Extend `Benchmarks.luau` to check C.D. doubling identities, zero-divisor/box-kite incidence, unit `S³¹` norm/energy drift over long runs, and substep convergence against smaller `dt`.
					- Compare `Spring:TimeSkip` vs. `Spring:StepInto` at scale, measure `"Dense"` vs. `"Sparse"` `EntityBuffer` sizes across sparsity levels, verify `PoseSpring` channel round-trips and `GeodesicSpring` state migration, and test `CFrame`/`RemoteEvent` behavior directly in Roblox Studio.

					[trig-props]: https://en.wikipedia.org/wiki/Trigintaduonion#Properties

