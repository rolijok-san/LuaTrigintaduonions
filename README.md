<div align="center">

# LuaTrigintaduonions

**32D Cayley-Dickson trigintaduonions, non-associative algebra tools, low-allocation springs, pose interpolation, and binary buffer serialization for Luau and Roblox.**

[![Version](https://img.shields.io/badge/version-2.0.0-blue.svg)](#recent-changes-v1410-to-v200)
[![Luau](https://img.shields.io/badge/Luau-0.749%20tested-00A2FF.svg)](#verification--benchmarks)
[![Tests](https://img.shields.io/badge/checks-4%2C293%20passing-brightgreen.svg)](#verification--benchmarks)
[![Mutants](https://img.shields.io/badge/mutants%20killed-44%2F44-success.svg)](#verification--benchmarks)

[Usage](#usage) • [Architecture](#architecture) • [Recent Changes](#recent-changes-v1410-to-v200) • [Gotchas](#gotchas-and-rules) • [Verification](#verification--benchmarks)

</div>

---

Because we aren't typing Cayley-Dickson 50 times in this README, we'll abbreviate Cayley-Dickson as **C.D.** from here on.

`LuaTrigintaduonions` is a `--!strict` Luau library built around 32-dimensional trigintaduonions (the fifth C.D. doubling, also called pathions). Along with the core 32D math, it includes non-associative algebra helpers, zero-divisor and box-kite utilities, analytical springs, pose/angle springs, a bridge module, binary buffer packing, and multi-entity buffers.

In Roblox, it powers damped springs, `GeodesicSpring` vehicle gimbals, weapon recoil/sway, `2π`-wrapped UI compasses, and sparse `EntityBuffer` replication over remotes in the author's own project.

> **Plain Lua note:** Strip `--!strict`, `--!native`, `export type`, and type casts if you run it outside Luau, and provide stand-ins for Luau/Roblox globals (`buffer`, `bit32`, `Vector2`, `Vector3`, `CFrame`, `Color3`).

## Usage

Put the contents of `src/scxr` into a folder named `LuaTrigintaduonions` in `ReplicatedStorage` (via Rojo/`sourcemap.json` or manually in Studio) and require it:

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

| Group | Module | Role |
|---|---|---|
| Entry | `init.luau` | Public API and types (`BatchPackMode`, `BatchPrecision`) |
| Core | `Trigintaduonions.luau` | 32D C.D. math, norms, exp/log/slerp, sqrt, powInteger, FNV-1a hash, copyInto/addInto |
| Core | `AlgebraTools.luau` | Associators, Jordan/Akivis/Moufang, linear and nullspace solvers, SVD/cond, 1,260 zero-divisors, 105 box-kites |
| Springs | `Spring.luau` | Damped harmonic oscillator (number, Vector2/3, CFrame, trig), StepInto, half-life/settle |
| Springs | `TrigintaduonionsSpring.luau` | 32D harmonic oscillator, scratch buffers, impulses |
| Springs | `GeodesicSpring.luau` | Unit S31 geodesic spring, substeps, atan2 logMap/angle, state pack/load/migrate |
| Springs | `PoseSpring.luau` | CFrame pose + 25 channels, short-arc align, atan2 GetError |
| Springs | `RadianSpring.luau` | Shortest-arc angle spring, wrapped to [-pi, pi) |
| IO | `Bridge.luau` | 32D to Vector3 / CFrame / quaternion, scaled division |
| IO | `EntityBuffer.luau` | Dense/Sparse v1, f32/quantized v2, lazy checks |
| IO | `BufferRemote.luau` | Safe RemoteEvent buffer I/O, warns/returns false on invalid or NaN |
| IO | `Batch.luau` | Zero-alloc batch operations and EntityBuffer pack/unpack |
| Bench | `Benchmarks.luau` | Identity sweeps, Batch throughput, frame-spike profiling |

## Recent Changes (`v1.41.0` to `v2.0.0`)

`PoseSpring` now pairs a `CFrame` with 25 extra channels for poses and blends, with short-arc target alignment and `atan2`-based error checks. `EntityBuffer` packs entity-major 32D arrays with a 4-byte header in `"Dense"` or `"Sparse"` mode, where a `u32` bitmask flags non-zero components so only those `f64` values get written, plus `v2` `f32` and quantized modes with lazy validation.

Springs step in place now. `Spring:StepInto(delta, destPosition?, destVelocity?)` writes directly into caller buffers instead of allocating new tables every step, and `copyInto`, `addInto`, scratch buffers and `Batch` cut down per-frame allocations in hot paths. `BufferRemote` got safer too, `ConnectServer` and `ConnectClient` warn on non-buffer payloads or failed unpacks instead of silently dropping them, and `Unpack` returns `false` on `NaN`, `inf`, or out-of-range trig values.

Because `CFrame` rotations wrap past pi, `spring.AngularVelocity` and `PeekAngularVelocity()` use a `Vector3` when the rotation magnitude passes pi, setting `Velocity` with a `CFrame` still works for backwards compatibility. Keep refurbished springs paired with the `v2` core via internal `fromArrayAdopt` scratch views rather than mixing old `v1.41.0` springs with the `v2` core. Commits copy state cleanly to avoid double-counted motion, `MigrateState` handles `v0 -> v1` `GeodesicSpring` buffers, and `atan2` replaces `math.acos` clamping floors in `GeodesicSpring` and `PoseSpring:GetError()`.

## Gotchas and Rules

Trigintaduonions aren't associative, alternative, or norm-multiplicative, and two non-zero elements can multiply to `0`. Don't assume division-algebra or associativity identities without testing them, see the [Trigintaduonion properties][trig-props] for details.

Basis indices run `1..32` in C.D. order. `isZero(x)` checks exact `0`, `Trigintaduonions.Tolerances` sets comparison thresholds (`rel = 1e-9`, `perp = 1e-12`, `slerpSmall = 1e-6`, `expSmall = 1e-9`), and functions only error on undefined results or IEEE-754 overflow.

Methods and getters that reuse scratch or cached state can be overwritten by later uncached calls. Use `GetPositionCopy`, `GetVelocityCopy`, `GetTargetCopy`, or `copyInto` when you need a snapshot, and only pass internal 32-element scratch tables to `Trigintaduonions.fromArrayAdopt`. Roblox Studio may flush subnormal arithmetic results to zero, so the subnormal and 1e308 self-tests can fail there. Don't rely on that precision range in Studio or in game.

## Verification & Benchmarks

Full suite: 4,293 checks per mode, 34/34 runs exit 0, interpreted and with codegen, Luau 0.749 strict analyze clean. On top of that it was stress tested for a week in heavy environments, 400+ concurrent usages in 100k+ part maps, guns and cars running at the same time on modified delta times and Open Ballistics.

### Independent Math Oracles (`tools/oracle`)

Want to check the math yourself without trusting a single Luau run? Read [`tools/oracle/README.md`](tools/oracle/README.md) for what's proven vs. tested vs. refuted. The oracle scripts reimplement the math in stdlib-only Python and cross-check it against deterministic dumps from `src/scxr/`. `python_crosscheck.py` rebuilds 32D C.D. math via recursive pair-doubling instead of the core's `SIGN` table and compares `mul`, `exp`, `log`, `slerp`, and the zero-divisor census against seed `0xC0FFEE`. `exact_oracle.py` uses exact rational math with `fractions.Fraction`, so no float error, to check all 1,024 basis sign pairs, flexibility, power-associativity, a norm non-multiplicativity counterexample, and all 1,260 primitive zero-divisor pairs. `log_oracle.py` is a 60-digit `Decimal` reference checking `log`, `slerp`, `pow`, and `areZeroDivisors`, including near-negative-real branch behavior.

### Further Benchmarking

Extend `Benchmarks.luau` to check C.D. doubling identities, zero-divisor and box-kite incidence, unit sphere norm and energy drift over long runs, and substep convergence against smaller `dt`. Compare `Spring:TimeSkip` vs `Spring:StepInto` at scale, measure `"Dense"` vs `"Sparse"` `EntityBuffer` sizes across sparsity levels, verify `PoseSpring` channel round-trips and `GeodesicSpring` state migration, and test `CFrame` and `RemoteEvent` behavior directly in Roblox Studio.

## License

MIT , see `LICENSE`.

[trig-props]: https://en.wikipedia.org/wiki/Trigintaduonion#Properties
