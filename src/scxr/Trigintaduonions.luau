--!strict
--!native
--[[
 ▓▓      ▐▓▓  ▐▓▓   ▐▓▓▓   ▐▓▓▓▓▓▓▓▓ ▐▓▓▓▓▓▓▄ ▐▓▓  ▐▓▓▓▓▓▓ ▐▓▓ ▐▓▓▓▓▄   ▐▓▓▓▓▓▓▓▓   ▐▓▓▓   ▐▓▓▓▓▓   ▐▓▓  ▐▓▓   ▐▓▓▓   ▐▓▓▓▓▄   ▐▓▓   ▐▓▓▓   ▐▓▓▓▓▄    ▐▓▓▓▓▓▓
▐▓▓      ▐▓▓  ▐▓▓  ▐▓▓▐▓▓     ▐▓▓    ▐▓▓  ▐▓▓ ▐▓▓ ▐▓▓  ▐▓▓ ▐▓▓ ▐▓▓ ▐▓▓     ▐▓▓     ▐▓▓▐▓▓  ▐▓▓ ▐▓▓  ▐▓▓  ▐▓▓  ▐▓▓▐▓▓  ▐▓▓ ▐▓▓  ▐▓▓  ▐▓▓▐▓▓  ▐▓▓ ▐▓▓  ▐▓▓  ▐▓▓
▐▓▓      ▐▓▓  ▐▓▓ ▐▓▓  ▐▓▓    ▐▓▓    ▐▓▓  ▐▓▓ ▐▓▓ ▐▓▓      ▐▓▓ ▐▓▓  ▐▓▓    ▐▓▓    ▐▓▓  ▐▓▓ ▐▓▓  ▐▓▓ ▐▓▓  ▐▓▓ ▐▓▓  ▐▓▓ ▐▓▓  ▐▓▓ ▐▓▓  ▐▓▓ ▐▓▓  ▐▓▓ ▐▓▓  ▐▓▓
▐▓▓      ▐▓▓  ▐▓▓ ▐▓▓  ▐▓▓    ▐▓▓    ▐▓▓  ▐▓▓ ▐▓▓ ▐▓▓      ▐▓▓ ▐▓▓  ▐▓▓    ▐▓▓    ▐▓▓  ▐▓▓ ▐▓▓  ▐▓▓ ▐▓▓  ▐▓▓ ▐▓▓  ▐▓▓ ▐▓▓  ▐▓▓ ▐▓▓  ▐▓▓ ▐▓▓  ▐▓▓ ▐▓▓  ▐▓▓
▐▓▓      ▐▓▓  ▐▓▓ ▐▓▓  ▐▓▓    ▐▓▓    ▐▓▓  ▐▓▓ ▐▓▓ ▐▓▓▐▓▓▓▓ ▐▓▓ ▐▓▓  ▐▓▓    ▐▓▓    ▐▓▓  ▐▓▓ ▐▓▓  ▐▓▓ ▐▓▓  ▐▓▓ ▐▓▓  ▐▓▓ ▐▓▓  ▐▓▓ ▐▓▓  ▐▓▓ ▐▓▓  ▐▓▓ ▐▓▓     
▐▓▓      ▐▓▓  ▐▓▓ ▐▓▓▓▓▓▓▓    ▐▓▓    ▐▓▓▓▓▓▓▀ ▐▓▓ ▐▓▓  ▐▓▓ ▐▓▓ ▐▓▓  ▐▓▓    ▐▓▓    ▐▓▓▓▓▓▓▓ ▐▓▓  ▐▓▓ ▐▓▓  ▐▓▓ ▐▓▓  ▐▓▓ ▐▓▓  ▐▓▓ ▐▓▓  ▐▓▓ ▐▓▓  ▐▓▓  ▐▓▓▓▓▓ 
▐▒▒      ▐▒▒  ▐▒▒ ▐▒▒  ▐▒▒    ▐▒▒    ▐▒▒  ▐▒▒ ▐▒▒ ▐▒▒  ▐▒▒ ▐▒▒ ▐▒▒  ▐▒▒    ▐▒▒    ▐▒▒  ▐▒▒ ▐▒▒  ▐▒▒ ▐▒▒  ▐▒▒ ▐▒▒  ▐▒▒ ▐▒▒  ▐▒▒ ▐▒▒ ▐▒▒  ▐▒▒ ▐▒▒  ▐▒▒      ▐▒▒
▐░░      ▐░░  ▐░░ ▐░░  ▐░░    ▐░░    ▐░░  ▐░░ ▐░░ ▐░░  ▐░░ ▐░░ ▐░░  ▐░░    ▐░░    ▐░░  ▐░░ ▐░░  ▐░░ ▐░░  ▐░░ ▐░░  ▐░░ ▐░░  ▐░░ ▐░░  ▐░░ ▐░░  ▐░░ ▐░░  ▐░░
▐░░      ▐░░  ▐░░ ▐░░  ▐░░    ▐░░    ▐░░  ▐░░ ▐░░ ▐░░  ▐░░ ▐░░ ▐░░  ▐░░    ▐░░    ▐░░  ▐░░ ▐░░  ▐░░ ▐░░  ▐░░ ▐░░  ▐░░ ▐░░  ▐░░ ▐░░  ▐░░ ▐░░  ▐░░ ▐░░  ▐░░
▐▒▒  ▐▒▒ ▐▒▒  ▐▒▒ ▐▒▒  ▐▒▒    ▐▒▒    ▐▒▒  ▐▒▒ ▐▒▒ ▐▒▒  ▐▒▒ ▐▒▒ ▐▒▒  ▐▒▒    ▐▒▒    ▐▒▒  ▐▒▒ ▐▒▒  ▐▒▒  ▐▒▒  ▐▒▒▐▒▒  ▐▒▒  ▐▒▒ ▐▒▒  ▐▒▒▐▒▒  ▐▒▒  ▐▒▒ ▐▒▒  ▐▒▒
 ▐▓▓▓▓▓   ▐▓▓▓▓▓  ▐▓▓  ▐▓▓    ▐▓▓    ▐▓▓  ▐▓▓ ▐▓▓  ▐▓▓▓▓▓▓ ▐▓▓ ▐▓▓  ▐▓▓    ▐▓▓    ▐▓▓  ▐▓▓ ▐▓▓▓▒▒    ▐▓▓▓▓▓    ▐▓▓▓   ▐▓▓  ▐▓▓ ▐▓▓   ▐▓▓▓   ▐▓▓  ▐▓▓ ▐▓▓▓▓▓▓ 

Trigintaduonions -- 32D hypercomplex arithmetic, exp/log/slerp, scalar div, buffer I/O.

Created by CRIMOFD (2025). Released under the MIT License.
]]

--[[
    AUTHOR: CRIMOFD
	Trigintaduonions  (a.k.a. Pathions)  -- 32-dimensional hypercomplex numbers

	A single trigintaduonion is e0 + x1*e1 + ... + x31*e31: 32 real components,
	one real unit and 31 distinct imaginary units (2^5 = 32). It is obtained by
	applying the Cayley-Dickson construction to the 16-dimensional sedenions.
	(64D numbers are a different algebra, the chingons / sexagintaquattuornions;
	this module stops at 32D.)

	Algebraic facts encoded here:
- Power-associative: x^n is unambiguous, so Pow works with any parentheses.
- Flexible: x*(y*x) = (x*y)*x.
- Every non-zero element has a multiplicative inverse: x^-1 = conj(x)/|x|^2,
	    because x*conj(x) = |x|^2 * e0 holds in every Cayley-Dickson algebra.
- NOT associative, NOT alternative, and the norm is NOT multiplicative:
	    |x*y| = |x||y| fails completely.
- Zero divisors exist: two non-zero numbers can multiply to zero, and in 32D
	    they form large geometric networks ("box-kites"). Use areZeroDivisors to test pairs.

	Cost: multiplying two elements directly performs 1,024 separate real
	multiplications (32x32 basis-sign table lookups), exactly as the algebra demands.

	---Documentation---
	Trigintaduonions.new(...): Trigintaduonion        -- 32 numbers (varargs or one array); missing parts are 0.
	    Every value must be a finite number; more than 32 values, non-number values,
	    NaN/inf, and extra table keys throw. A single table is read by raw keys only.
	Trigintaduonions.identity: Trigintaduonion         -- e0 (the real unit 1); frozen, never returned directly
	Trigintaduonions.basis(Index: number): Trigintaduonion  -- e_Index, Index 0..31 (must be a finite integer)

	Trigintaduonions.add(A, B)   Trigintaduonions.sub(A, B)   -- also A + B, A - B, -A
	Trigintaduonions.mul(A, B)   -- also A * B; number * X and X * number scale
	Trigintaduonions.scale(X, K: number)                     -- K must be finite
	Trigintaduonions.divScalar(X, K: number)                 -- also X / K for scalar divisor K; K must be finite and non-zero
	Trigintaduonions.fromArray(components: { number }): Trigintaduonion
	    -- COPIES exactly 32 finite numbers; missing entries, extra keys, non-number
	    -- or non-finite values throw. The input table is never adopted or mutated.
	Trigintaduonions.fromArrayAdopt(components: { number }): Trigintaduonion
	    -- ADOPTS `components` as-is: the returned value IS that table (same
	    -- identity), with NO length, type, or finiteness checks -- see
	    -- PRODUCTION NOTES (e). For internal scratch views ONLY (the spring
	    -- modules' module-level scratch arrays). NEVER call it on untrusted
	    -- input, a caller-owned table, or a table you do not control for the
	    -- lifetime of the value: anyone holding the table can mutate the
	    -- trigintaduonion behind your back, and a short/NaN table silently
	    -- produces a broken value. Prefer fromArray for everything else.
	Trigintaduonions.copyInto(dest, src)   Trigintaduonions.addInto(dest, A, B)
	Trigintaduonions.subInto(dest, A, B)   Trigintaduonions.scaleInto(dest, X, K)
	Trigintaduonions.mulInto(dest, A, B)   Trigintaduonions.normalizeInto(dest, X)
	    -- FAST hot path: only O(1) checks (dest writable, k finite); inputs are
	    -- never validated and results never checked -- see PRODUCTION NOTES.
	    -- dest must be a Trigintaduonion you own, never the frozen identity
	Trigintaduonions.toBuffer(X, buf?, offset?): buffer      -- writes 32 f64s (256 bytes)
	Trigintaduonions.fromBuffer(buf, offset?): Trigintaduonion -- reads 32 f64s (256 bytes); NaN/inf components throw
	Trigintaduonions.conjugate(X)   Trigintaduonions.inverse(X)   Trigintaduonions.normalize(X)
	  -- inverse/normalize/normalizeInto/divScalar throw on invalid/zero/non-finite input or when the true
	  -- result is not representable in IEEE-754 (see PRODUCTION NOTES (f)); a small-but-finite nonzero
	  -- vector is always accepted. normalize accepts any exactly non-zero vector (exact-zero test).
	Trigintaduonions.dot(A, B)   Trigintaduonions.normSq(X)   Trigintaduonions.norm(X)
	  -- dot and normSq may return +inf on overflow (documented, not hidden); norm is scaled and does not overflow for finite inputs
	Trigintaduonions.isZero(X): boolean   -- norm(X) == 0 EXACTLY (a predicate, not a tolerance; see (f))
	Trigintaduonions.approxEq(A, B, eps?): boolean   -- the honest equals: |A-B| <= eps per component (default Tolerances.rel = 1e-9).
	  -- eps, when given, must be finite and >= 0; __eq stays exact for a reason
	Trigintaduonions.toArray(X): { number }   -- a FRESH plain 32-array copy (no metatable); -0 normalised to +0
	Trigintaduonions.hash(X): number   -- deterministic FNV-1a 32-bit hash of the exact f64 bit patterns (-0 normalised to +0);
	  -- NOT scale-aware by design: 1e-12*e0 and e0 hash differently. Use approxEq for fuzzy equality.
	Trigintaduonions.pow(X, P: number): Trigintaduonion    -- whole P (|P| < 2^53): the fast exact route. fractional P: exp(P*log(X))
	  -- P must be finite; 0^0 throws; pow(X, 0) returns a FRESH copy of the identity, never the shared singleton
	Trigintaduonions.powInteger(X, N: number): Trigintaduonion -- integer powers via the Cayley-Hamilton
	  -- recurrence x^(n+2) = 2*Re(x)*x^(n+1) - |x|^2*x^n (power-associativity). N must be an integer with
	  -- 0 <= N <= 1e6; 0^0 throws; powInteger(X, 0) returns a FRESH identity. O(N) work: use pow for huge N.
	Trigintaduonions.sqrt(X): Trigintaduonion            -- PRINCIPAL square root: Re(sqrt) >= 0, imaginary
	  -- direction = input imaginary direction; sqrt of a negative real takes the same +e1 branch as log.
	  -- sqrt(X)^2 == X (to rounding) for every finite X, including 0. Never throws on a finite input
	  -- unless the true root overflows the double range.
	Trigintaduonions.projection(A, B): Trigintaduonion   -- A projected onto B: B * dot(A,B)/|B|^2 (B ~= 0)
	Trigintaduonions.rejection(A, B): Trigintaduonion    -- A - projection(A, B); orthogonal to B
	Trigintaduonions.splitSedenion(X): (Trigintaduonion, Trigintaduonion)  -- X = lo + hi, lo on components
	  -- 1..16 (the sedenion subalgebra), hi on 17..32 (the complementary Cayley-Dickson half)
	Trigintaduonions.splitOctonion(X): 4 parts           -- blocks of 8 components (1..8, 9..16, 17..24, 25..32)
	Trigintaduonions.splitQuaternion(X): 8 parts         -- blocks of 4 components (1..4, 5..8, ..., 29..32)
	Trigintaduonions.joinSedenion(lo, hi) / joinOctonion(a, b, c, d) / joinQuaternion(q1..q8)
	  -- inverse of the matching split; each part must be supported on its own block, else throws.
	  -- Only the FIRST block of each split is a subalgebra (e0..e15 / e0..e7 / e0..e3); the other
	  -- blocks are the complementary halves of the Cayley-Dickson doubling, not subalgebras.
	Trigintaduonions.toArray(X): { number }             -- a FRESH plain table of the 32 components (no metatable)
	Trigintaduonions.hash(X): number                    -- stable deterministic hash: FNV-1a over the canonical
	  -- little-endian f64 bytes of the components (-0 canonicalised to +0, so equal vectors hash equal).
	  -- Returns an integer in [0, 2^32). Deterministic across runs on one Luau/buffer implementation;
	  -- not a wire contract across Luau versions. Use for caches, dedup, and hash tables, not for security.
	Trigintaduonions.exp(X): Trigintaduonion              -- Euler's formula, works here exactly like it does for you-know-who
	Trigintaduonions.log(X): Trigintaduonion              -- the undo of exp; negative reals pick the e1 branch, deal with it
	Trigintaduonions.slerp(A, B, t): Trigintaduonion      -- the classic great-arc interpolation, t in [0, 1] (validated);
	  -- t == 0 returns normalize(A) and t == 1 returns normalize(B)
	Trigintaduonions.divRight(A, B): Trigintaduonion      -- A * B^-1
	Trigintaduonions.divLeft(A, B): Trigintaduonion       -- B^-1 * A. no __div on purpose: a/b is ambiguous, pick a side
	Trigintaduonions.real(X): number                      -- the scalar part (coefficient of e0)
	Trigintaduonions.imag(X): Trigintaduonion            -- same number, real part zeroed
	Trigintaduonions.unpack(X): ...                       -- all 32 components, one per return
	Trigintaduonions.areZeroDivisors(A, B): boolean       -- A and B non-zero, yet A*B = 0 (tested relative to |A|*|B|)
	Trigintaduonions.setValidationEnabled(enabled: boolean)   Trigintaduonions.isValidationEnabled(): boolean
	Trigintaduonions.runSelfTests(): boolean   -- full built-in suite (gated; see PRODUCTION NOTES)

	There's also an exported type 'Trigintaduonion', so after
	local T = require(...) you can write T.Trigintaduonion in your
	annotations and get autocomplete for everything above.

Components are stored 1-based: X[1] is the real part (coefficient of e0),
	X[i] is the coefficient of e_(i-1). Elements are immutable in spirit: every
	non-Into function returns a new one; the Into variants mutate `dest` (never
	the frozen identity) and return it.
]]

--[[
	PRODUCTION NOTES (added 2026-12-08, revised 2026-12-08; the original CRIMOFD header and API above are unchanged)
	(a) No reciprocal scaling anywhere in the arithmetic. Every division is a
	    per-component division x[i]/d: normalize, normalizeInto, inverse
	    (((conj[i]/m)/m)/(s^2), three successive divisions -- see below),
	    log (((x[i]/m)/vScaled)*theta), exp (ea*(sin(v)/v)), slerp and the
	    antipodal fallback. A reciprocal 1/d overflows to inf for subnormal d
	    and underflows to a subnormal for huge d, losing precision twice over
	    in inverse; per-component division keeps every intermediate in
	    [-1, 1] (or bounded by theta/pi). divScalar already divided per
	    component for the same reason.
	    Max-scale first: normalize, normalizeInto, inverse and log all work
	    from scaledNormParts(x) = (m, s) with m = max|x[i]| and s = |x/m|
	    in [1, sqrt(32)], and NEVER divide by norm() or form m*s. norm()
	    itself is correctly rounded, but it is the wrong divisor: for
	    multi-component subnormal vectors the true norm is unrepresentable
	    and rounds to a wrong subnormal (F1: normalize((5e-324, 5e-324))
	    used to return (1, 1, ...) of norm sqrt(2)), and for huge vectors
	    it overflows to +inf (F2: k >= 4 equal 1e308 components threw,
	    although direction, log|x| ~= 710.9 and the inverse are
	    representable). The scaled norm s is always representable, so
	    (x[i]/m)/s is a unit vector at any finite scale. log|x| is
	    log(m) + log(s); inverse/log have NO magnitude gate (see (f)):
	    they throw only for x == 0 or a non-representable result.
	    slerp needs no change of its own: it
	    normalizes its inputs (fixed transitively) and its other norms
	    (perp, antipodal candidate) are of vectors with components in
	    [-2, 2], so they can neither overflow nor lose a direction to
	    subnormal rounding. log also works around a Luau runtime bug:
	    math.atan2(y, -0.0) returns pi/2 instead of pi (IEEE), so the
	    angle uses atan2NegZero (F3: log(-0, 1e-6)[2] is pi, not pi/2).
	(b) Two validation tiers.
	    - Constructors (new, fromArray, fromBuffer) ALWAYS validate, whatever
	      the toggle says: they are the trust boundary for untrusted
	      tables/buffers.
	    - Allocating functions (add, sub, mul, scale, divScalar, normalize,
	      inverse, exp, log, pow, powInteger, sqrt, projection, rejection,
	      slerp, dot, norm, normSq, conjugate, real, imag, unpack, toArray,
	      hash, approxEq, areZeroDivisors, splitSedenion, splitOctonion,
	      splitQuaternion, joinSedenion, joinOctonion, joinQuaternion)
	      validate by default and skip the 32-element input checks and
	      per-result checks when validation is off. Toggle with
	      setValidationEnabled(boolean) / isValidationEnabled(). The setter
	      mutates a local upvalue, never a module field, so it works after
	      the module table is frozen. Internal composition may re-validate
	      while the toggle is on.
	    - Into variants (copyInto, addInto, subInto, scaleInto, mulInto,
	      normalizeInto) are the FAST hot path: only O(1) checks (dest is a
	      writable Trigintaduonion, scalar k finite). They never validate
	      inputs and never check results. Passing a hand-built NaN vector to
	      an Into variant is caller error and may propagate NaN, by design.
	      Produce inputs with validated constructors / allocating functions,
	      then use Into variants in tight loops.
	    - normalize accepts any exactly non-zero vector: its zero test is
	      m == 0 (m = max|x[i]|), and it divides by the max-scaled norm,
	      so it returns a unit vector at every finite scale, including
	      multi-component subnormal vectors (5e-324, 5e-324) -> (1, 1)/sqrt(2)
	      and 32 components at 1e308. The earlier claim that dividing by
	      the magnitude is "exact for any non-zero magnitude, including
	      subnormal ones" was FALSE for multi-component vectors (F1) and
	      has been corrected; likewise the blanket "normalize at 1e308
	      works" is true only with max-scaling (F2: without it, k >= 4
	      equal 1e308 components threw). inverse and log accept any
	      exactly non-zero vector too, and throw only when the true result
	      is undefined (a == 0) or not representable (inverse overflows,
	      e.g. |a| < ~5.6e-309; log's result is finite for every finite
	      non-zero a) -- see (f). isZero is the exact-zero predicate
	      (norm == 0), not a tolerance.
	(c) Tests are gated. On require, only the SIGN asserts run. The full
	    suite (algebra checks, both sets of trap regressions, operator
	    tests) lives in runSelfTests(), which forces validation on while it
	    runs and restores the previous setting afterwards. Flip
	    RUN_SELF_TESTS_ON_REQUIRE to true in development to run it on
	    require, or run Trigintaduonions.spec.lua (luau Trigintaduonions.spec.lua
	    from this directory, or require it from Roblox Studio as documented
	    in that file).
	(d) Still deliberately left: dot()/normSq() may return +inf on overflow
	    (documented scalar overflow; norm() is the scaled alternative);
	    MUL_SCRATCH shared state is safe only because Luau is single-threaded.
	    Slerp computes its angle with atan2(|perp|, cos(theta)), not acos:
	    acos resolves angles only to ~1.5e-8 (a normalized vector has
	    |a|^2 = 1 +/- 1e-16, so dot(a, a) reads as 1 - 1e-16 and acos gives
	    ~1.5e-8 instead of 0; near pi it returns exactly pi below a gap
	    of ~1.5e-8), while atan2 is accurate to ~1e-16 across the whole
	    range — measured 2026-12-08: at a gap delta = 1e-6 acos errs by
	    4.4e-11 and at delta = 1e-8 / 1e-12 it returns exactly pi, while
	    atan2 matches pi - delta to the last printed digit at all three
	    (see Phase1.spec.lua task 2). The midpoint error from the old
	    acos angle was at most delta/2, and the perp DIRECTION error
	    (~1e-16/|perp|) still bounds near-antipodal accuracy, so the
	    antipodal threshold stays at TOL.perp = 1e-12 (see the PERP
	    comment above); atan2 removes the angle floor, it does not move
	    the threshold. The lerp branch (theta < TOL.slerpSmall = 1e-6)
	    has error O(theta^2), about 1e-12 at the threshold.
	    divRight/divLeft do not cancel (non-associativity, not a bug).
	(e) fromArrayAdopt (added 2026-12-08, refurbishment): the ONLY adopting
	    constructor. It exists for one purpose -- the spring modules'
	    module-level scratch views (Spring.luau SCRATCH_POS_TRIG /
	    SCRATCH_VEL_TRIG, TrigintaduonionsSpring.luau EVAL_POS_TRIG /
	    EVAL_VEL_TRIG, and the equivalent views other spring modules keep).
	    Those arrays are module-private, created with exactly 32 finite
	    numbers, and never escape the module, so adopting them is safe; the
	    alternative (rewriting the springs to new() + copyInto) would
	    allocate per evaluation and defeat the springs' zero-allocation
	    design for no correctness gain. fromArrayAdopt skips ALL validation
	    by design -- length, element types, finiteness -- and returns the
	    input table itself with the Trigintaduonions metatable. It must
	    never be called on untrusted input, caller-owned tables, or tables
	    whose lifetime the caller does not control. fromArray keeps copying
	    and validating (user trap 3); nothing else in this module adopts.
	    A test in spec/CoreSpring.spec.lua asserts the aliasing contract
	    (mutating the scratch array changes the view) and that fromArray
	    still copies.
	- Verification: type-checked with luau-analyze --mode=strict and executed
	  with the standalone Luau 0.749 CLI (which provides buffer, math.clamp
	  and bit32), in both interpreted and --codegen (native) modes, including
	  runSelfTests() and the spec file. Run the asserts in Roblox Studio as
	  well before relying on this module in production.
	(f) ONE EPSILON POLICY (user decision, 2026-12-08 — this resolves the
	    open solver/core asymmetry recorded in PROGRESS.md; reversible only
	    by changing the policy everywhere at once, core + solver + Bridge
	    + springs, in a single commit):
	    "A function errors ONLY when its result is undefined or not
	    representable in IEEE-754 double precision."
	    Consequences, all enforced by tests in Phase1.spec.lua:
	    - inverse/log accept every exactly non-zero finite vector whose
	      true result is representable: inverse(1e-12*e0) = 1e12*e0,
	      inverse(1e-300*e0) = 1e300*e0, log(5e-324*e0) = -744.44... .
	      They throw only for a == 0 (undefined) or when the true result
	      overflows (inverse with |a| below ~5.6e-309, i.e. 1/|a| above
	      ~1.8e308). log/inverse of 32 components at 1e308 SUCCEED
	      (max-scaled arithmetic, F2): log|x| ~= 710.9 and the inverse
	      (~1e-308/component) are representable. No magnitude threshold
	      anywhere.
	    - The linear solver (AlgebraTools) already worked this way
	      (scale-invariant relative eps); it now agrees with the core:
	      solveRight(1e-12*e0, e1) = divLeft(e1, 1e-12*e0) = 1e12*e1,
	      and rightNullspace/leftNullspace scale the operator before
	      the RREF, so nullity(1e-12*e0) = 0 instead of 32.
	    - isZero(x) means norm(x) == 0 EXACTLY. It is a predicate about
	      exact zero, not a tolerance: isZero(1e-10*e0) is false.
	      Callers that need "small" must say so with approxEq(x, 0, eps).
	    - Tolerances (TOL above) are comparison / rank / branch-switch
	      values only, never error thresholds. approxEq's default eps,
	      areZeroDivisors' unit-product test, the solver's pivot eps,
	      and the slerp/exp branch switches all draw from TOL.
	    - Bridge.toCFrame already followed this policy (exact-zero test
	      for the quaternion, per-component division); the springs'
	      normalize uses must follow it too (their files are not edited
	      here — see the Phase 1 report).
	(g) NEGATIVE ZERO. -0 behaves as 0 everywhere, and no function
	    produces a -0 component where the math gives +0. Constructors
	    (new/fromArray/fromBuffer) normalise -0 to +0 at the trust
	    boundary; the arithmetic (add/sub/scale/divScalar/normalize/
	    inverse/log/exp, and the Into variants) adds +0 to results
	    (-0 + 0 == +0, exact for every finite value); conjugate uses
	    0 - x[i]. mul/mulInto are safe by construction (accumulators
	    start at +0, and -0 factors are skipped by the ai ~= 0 test).
	    imag/copyInto/real/unpack/toBuffer are faithful copies and may
	    pass a hand-built -0 through unchanged — that is preservation,
	    not production. tostring never prints "-0". See Phase1.spec.lua
	    task 4.
]]

local DIM = 32
local BUFFER_BYTES = DIM * 8
local NORM_UNIT_BAND = 2.220446049250313e-16
local TOL = {
	rel = 1e-9,
	perp = 1e-12,
	slerpSmall = 1e-6,
	expSmall = 1e-9,
}
if table.freeze then
	table.freeze(TOL)
end
local RUN_SELF_TESTS_ON_REQUIRE = false
local validationEnabled = true
local SIGN: { [number]: number }

do
	local n = 1
	local s: { [number]: number } = { [0] = 1 }

	while n < DIM do
		local big: { [number]: number } = table.create(4 * n * n, 0)

		for i = 0, 2 * n - 1 do
			local highI = i >= n
			local ii = i % n

			for j = 0, 2 * n - 1 do
				local highJ = j >= n
				local jj = j % n
				local sign: number

				if not highI and not highJ then
					sign = s[ii * n + jj]
				elseif not highI and highJ then
					sign = s[jj * n + ii]
				elseif highI and not highJ then
					sign = (jj == 0 and 1 or -1) * s[ii * n + jj]
				else
					sign = (jj == 0 and -1 or 1) * s[jj * n + ii]
				end

				big[i * 2 * n + j] = sign
			end
		end

		s = big
		n *= 2
	end

	SIGN = s

	assert(SIGN[1 * DIM + 2] == 1 and SIGN[2 * DIM + 1] == -1, "Trigintaduonions: basis table: i*j must be k")
	assert(SIGN[1 * DIM + 1] == -1 and SIGN[3 * DIM + 3] == -1, "Trigintaduonions: basis table: i^2 must be -1")
	assert(SIGN[2 * DIM + 3] == 1 and SIGN[3 * DIM + 2] == -1, "Trigintaduonions: basis table: j*k must be i")
	assert(SIGN[1 * DIM + 4] == 1, "Trigintaduonions: basis table: e1*e4 must be e5")

	for i = 1, DIM - 1 do
		assert(SIGN[i * DIM + i] == -1, "Trigintaduonions: basis table: e" .. i .. "^2 must be -1")
	end

	assert(SIGN[8 * DIM + 16] == 1 and SIGN[16 * DIM + 8] == -1, "Trigintaduonions: basis table: e8*e16 must be e24")
	assert(SIGN[16 * DIM + 24] == 1 and SIGN[24 * DIM + 16] == -1, "Trigintaduonions: basis table: e16*e24 must be e8")
	assert(SIGN[8 * DIM + 24] == -1 and SIGN[24 * DIM + 8] == 1, "Trigintaduonions: basis table: e8*e24 must be -e16")

	assert(SIGN[15 * DIM + 16] == 1 and SIGN[16 * DIM + 15] == -1, "Trigintaduonions: basis table: e15*e16 must be e31")
end

local Trigintaduonions = {}
Trigintaduonions.__index = Trigintaduonions
Trigintaduonions.Dimension = DIM
Trigintaduonions.BufferBytes = BUFFER_BYTES
Trigintaduonions.Tolerances = TOL

export type Trigintaduonion = typeof(setmetatable({} :: { [number]: number }, Trigintaduonions))

local function make(components: { number }): Trigintaduonion
	return (setmetatable(components, Trigintaduonions) :: any) :: Trigintaduonion
end

local function assertFiniteNumber(v: any, name: string)
	assert(typeof(v) == "number", name .. " must be a number")
	assert(v == v, name .. " must not be NaN")
	assert(v ~= math.huge and v ~= -math.huge, name .. " must be finite (not inf)")
end

local function assertTrig(x: any, name: string)
	assert(typeof(x) == "table", name .. " must be a Trigintaduonion")
	assert(rawequal(getmetatable(x), Trigintaduonions), name .. " must be a Trigintaduonion")
end

local function assertFiniteVector(x: Trigintaduonion, name: string)
	assertTrig(x, name)
	for i = 1, DIM do
		assertFiniteNumber(x[i], name .. "[" .. i .. "]")
	end
end

local function assertAllFinite(t: { number }, name: string)
	for i = 1, DIM do
		assertFiniteNumber(t[i], name .. "[" .. i .. "]")
	end
end

local function checkFiniteNumber(v: any, name: string)
	if validationEnabled then
		assertFiniteNumber(v, name)
	end
end

local function checkFiniteVector(x: Trigintaduonion, name: string)
	if validationEnabled then
		assertFiniteVector(x, name)
	else
		assertTrig(x, name)
	end
end

local function checkAllFinite(t: { number }, name: string)
	if validationEnabled then
		assertAllFinite(t, name)
	end
end

local function normUnchecked(x: Trigintaduonion): number
	local m = 0
	for i = 1, DIM do
		local av = math.abs(x[i])
		if av > m then
			m = av
		end
	end
	if m == 0 then
		return 0
	end
	local sum = 0
	for i = 1, DIM do
		local r = x[i] / m
		sum += r * r
	end
	return m * math.sqrt(sum)
end

local function scaledNormParts(x: Trigintaduonion): (number, number)
	local m = 0
	for i = 1, DIM do
		local av = math.abs(x[i])
		if av > m then
			m = av
		end
	end
	if m == 0 then
		return 0, 0
	end
	local sum = 0
	for i = 1, DIM do
		local r = x[i] / m
		sum += r * r
	end
	return m, math.sqrt(sum)
end

local function atan2NegZero(y: number, x: number): number
	if x == 0 and 1 / x == -math.huge then
		return math.pi
	end
	return math.atan2(y, x)
end

function Trigintaduonions.setValidationEnabled(enabled: boolean)
	assert(typeof(enabled) == "boolean", "Trigintaduonions.setValidationEnabled: expects a boolean")
	validationEnabled = enabled
end

function Trigintaduonions.isValidationEnabled(): boolean
	return validationEnabled
end

local function freshIdentity(): Trigintaduonion
	local t = table.create(DIM, 0)
	t[1] = 1
	return make(t)
end

Trigintaduonions.identity = freshIdentity()

if table.freeze then
	table.freeze(Trigintaduonions.identity)
end

local function assertWritableDest(dest: Trigintaduonion, fn: string)
	assertTrig(dest, "Trigintaduonions." .. fn .. ": dest")
	assert(
		not rawequal(dest, Trigintaduonions.identity),
		"Trigintaduonions." .. fn .. ": cannot write into the shared identity; use a fresh Trigintaduonion as dest"
	)
	local okFrozen, isFrozen = pcall(table.isfrozen, dest :: any)
	if okFrozen and isFrozen then
		error("Trigintaduonions." .. fn .. ": cannot write into a frozen Trigintaduonion")
	end
end

function Trigintaduonions.new(...: any): Trigintaduonion
	local nargs = select("#", ...)

	if nargs == 1 and typeof((...)) == "table" then
		local source = (...) :: { number }
		local t = table.create(DIM, 0)
		local count = 0
		for k, v in pairs(source) do
			assert(
				typeof(k) == "number" and k % 1 == 0 and k >= 1 and k <= DIM,
				"Trigintaduonions.new: table key out of range 1..32"
			)
			assertFiniteNumber(v, "Trigintaduonions.new: component")
			count += 1
			-- -0 + 0 == +0: normalise negative zero at the trust boundary
			-- (see PRODUCTION NOTES (g)); exact for every finite value.
			t[k] = v + 0
		end
		assert(count <= DIM, "Trigintaduonions.new: too many components")
		return make(t)
	end

	assert(nargs <= DIM, "Trigintaduonions.new: at most 32 components")
	local t = table.create(DIM, 0)
	for i = 1, nargs do
		local v = select(i, ...)
		assertFiniteNumber(v, "Trigintaduonions.new: component " .. i)
		t[i] = v + 0 -- -0 normalised to +0 (see PRODUCTION NOTES (g))
	end

	return make(t)
end

function Trigintaduonions.basis(index: number): Trigintaduonion
	assertFiniteNumber(index, "Trigintaduonions.basis: index")
	assert(index % 1 == 0 and index >= 0 and index < DIM, "Trigintaduonions.basis: index must be an integer in 0..31")

	local t = table.create(DIM, 0)
	t[index + 1] = 1

	return make(t)
end

function Trigintaduonions.add(a: Trigintaduonion, b: Trigintaduonion): Trigintaduonion
	checkFiniteVector(a, "Trigintaduonions.add: a")
	checkFiniteVector(b, "Trigintaduonions.add: b")
	local t = table.create(DIM, 0)

	for i = 1, DIM do
		local s = a[i] + b[i]
		checkFiniteNumber(s, "Trigintaduonions.add: result")
		t[i] = s + 0 -- -0 normalised to +0 (see PRODUCTION NOTES (g))
	end

	return make(t)
end

function Trigintaduonions.sub(a: Trigintaduonion, b: Trigintaduonion): Trigintaduonion
	checkFiniteVector(a, "Trigintaduonions.sub: a")
	checkFiniteVector(b, "Trigintaduonions.sub: b")
	local t = table.create(DIM, 0)

	for i = 1, DIM do
		local d = a[i] - b[i]
		checkFiniteNumber(d, "Trigintaduonions.sub: result")
		t[i] = d + 0 -- -0 normalised to +0 (see PRODUCTION NOTES (g))
	end

	return make(t)
end

function Trigintaduonions.scale(x: Trigintaduonion, k: number): Trigintaduonion
	checkFiniteVector(x, "Trigintaduonions.scale: x")
	checkFiniteNumber(k, "Trigintaduonions.scale: k")
	local t = table.create(DIM, 0)

	for i = 1, DIM do
		local v = x[i] * k
		checkFiniteNumber(v, "Trigintaduonions.scale: result")
		t[i] = v + 0 -- -0 normalised to +0 (see PRODUCTION NOTES (g))
	end

	return make(t)
end

-- Unambiguous scalar division X / K (distinguished from non-commutative element division).
-- Divide per component instead of scaling by 1/K: for a subnormal K the
-- reciprocal 1/K overflows to inf and would wrongly zero the result, while
-- x[i]/K stays representable whenever the true quotient is representable.
function Trigintaduonions.divScalar(x: Trigintaduonion, k: number): Trigintaduonion
	checkFiniteVector(x, "Trigintaduonions.divScalar: x")
	checkFiniteNumber(k, "Trigintaduonions.divScalar: k")
	assert(k ~= 0, "Trigintaduonions.divScalar: cannot divide a trigintaduonion by zero")
	local t = table.create(DIM, 0)

	for i = 1, DIM do
		local v = x[i] / k
		checkFiniteNumber(v, "Trigintaduonions.divScalar: result")
		t[i] = v + 0 -- -0 normalised to +0 (see PRODUCTION NOTES (g))
	end

	return make(t)
end

-- Serializes all 32 components as little-endian float64s (256 bytes) into `buf` (or a new buffer)
function Trigintaduonions.toBuffer(x: Trigintaduonion, buf: buffer?, byteOffset: number?): buffer
	checkFiniteVector(x, "Trigintaduonions.toBuffer: x")
	local offset = if byteOffset ~= nil then byteOffset else 0
	assertFiniteNumber(offset, "Trigintaduonions.toBuffer: byteOffset")
	assert(offset % 1 == 0 and offset >= 0, "Trigintaduonions.toBuffer: byteOffset must be a non-negative integer")

	local target: buffer
	if buf ~= nil then
		assert(typeof(buf) == "buffer", "Trigintaduonions.toBuffer: buf must be a buffer")
		target = buf
	else
		target = buffer.create(offset + BUFFER_BYTES)
	end
	assert(offset + BUFFER_BYTES <= buffer.len(target), "Trigintaduonions.toBuffer: buffer is too small to hold 32 f64 components")

	for i = 1, DIM do
		buffer.writef64(target, offset + (i - 1) * 8, x[i])
	end

	return target
end

-- Deserializes 32 float64 components (256 bytes) from `buf` starting at `byteOffset` (default 0)
function Trigintaduonions.fromBuffer(buf: buffer, byteOffset: number?): Trigintaduonion
	assert(typeof(buf) == "buffer", "Trigintaduonions.fromBuffer: buf must be a buffer")
	local offset = if byteOffset ~= nil then byteOffset else 0
	assertFiniteNumber(offset, "Trigintaduonions.fromBuffer: byteOffset")
	assert(offset % 1 == 0 and offset >= 0, "Trigintaduonions.fromBuffer: byteOffset must be a non-negative integer")
	assert(offset + BUFFER_BYTES <= buffer.len(buf), "Trigintaduonions.fromBuffer: buffer does not contain 256 bytes from offset")

	local t = table.create(DIM, 0)
	for i = 1, DIM do
		t[i] = buffer.readf64(buf, offset + (i - 1) * 8)
	end
	-- A buffer is untrusted input: a stored NaN/inf must not become a vector.
	assertAllFinite(t, "Trigintaduonions.fromBuffer: result")
	-- Normalise -0 to +0 (see PRODUCTION NOTES (g)): a stored -0 is the
	-- same value as +0, and no result of this module carries -0.
	for i = 1, DIM do
		t[i] = t[i] + 0
	end

	return make(t)
end

function Trigintaduonions.mul(a: Trigintaduonion, b: Trigintaduonion): Trigintaduonion
	checkFiniteVector(a, "Trigintaduonions.mul: a")
	checkFiniteVector(b, "Trigintaduonions.mul: b")
	local t = table.create(DIM, 0)

	for i = 0, DIM - 1 do
		local ai = a[i + 1]

		if ai ~= 0 then
			local row = i * DIM

			for j = 0, DIM - 1 do
				local bj = b[j + 1]

				if bj ~= 0 then
					local k = bit32.bxor(i, j) + 1
					t[k] = t[k] + SIGN[row + j] * ai * bj
				end
			end
		end
	end

	-- Check the finished result, not the running sums: intermediate partial
	-- sums can legitimately exceed the final value and cancel back down.
	checkAllFinite(t, "Trigintaduonions.mul: result")

	return make(t)
end

-- COPIES `components` (exactly 32 finite numbers) into a fresh Trigintaduonion.
-- The old version adopted the caller's table without copying or checking it, so
-- a short table, a string, a NaN, or a later mutation of the input silently
-- produced a broken value. None of that is possible any more.
function Trigintaduonions.fromArray(components: { number }): Trigintaduonion
	assert(typeof(components) == "table", "Trigintaduonions.fromArray: expects a table of 32 finite numbers")
	local count = 0
	for k, v in pairs(components) do
		assert(
			typeof(k) == "number" and k % 1 == 0 and k >= 1 and k <= DIM,
			"Trigintaduonions.fromArray: key out of range 1..32"
		)
		assertFiniteNumber(v, "Trigintaduonions.fromArray: component")
		count += 1
	end
	assert(count == DIM, "Trigintaduonions.fromArray: expects exactly 32 components")

	local t = table.create(DIM, 0)
	for i = 1, DIM do
		t[i] = components[i] + 0 -- -0 normalised to +0 (see PRODUCTION NOTES (g))
	end
	return make(t)
end

-- ADOPTING constructor -- internal scratch views ONLY. See PRODUCTION NOTES (e).
-- Why this exists at all: the spring modules keep module-level scratch arrays
-- (e.g. SCRATCH_POS in Spring.luau) and need a Trigintaduonion VIEW over the
-- array -- writing the array must change the view, with zero allocation per
-- evaluation. fromArray cannot do that: it copies (trap 3 fix), so a view
-- built from it detaches and the springs silently return stale zeros.
-- Why adopt instead of rewriting the springs to new() + copyInto: the springs'
-- whole design is zero-allocation evaluation through shared scratch buffers
-- (evaluateState writes the arrays, copyInto moves them into per-instance
-- buffers). A new()+copyInto rewrite would allocate a fresh 32-number table
-- on every evaluation and touch every call site in four spring modules, for
-- no correctness gain -- the scratch arrays are module-private, created here
-- with exactly 32 finite numbers, and never escape. The adopting constructor
-- is the minimal change that restores the v1 aliasing contract for internal
-- use while keeping fromArray's copying behaviour (and its trap-3 fix) for
-- every caller-facing path. It is deliberately NOT a general constructor:
-- it skips validation by design, and the name says "Adopt" so the aliasing
-- is visible at every call site.
function Trigintaduonions.fromArrayAdopt(components: { number }): Trigintaduonion
	assert(typeof(components) == "table", "Trigintaduonions.fromArrayAdopt: expects a table of 32 numbers")
	-- Deliberately NO length / type / finiteness checks (see note above).
	-- The caller guarantees a 32-element finite-number table it owns for
	-- the lifetime of the returned value. Never pass untrusted input here.
	return make(components)
end

-- Mutating variants: write into a destination you own and reuse, so hot loops allocate zero tables.
-- All return `dest`. dest may alias an input (rawequal-checked in mulInto; the others are elementwise-safe).
-- FAST PATH: these do ONLY O(1) checks (dest is a writable Trigintaduonion,
-- scalar k finite). They never validate inputs and never check results, so a
-- hand-built NaN vector passed here propagates NaN by design. Produce inputs
-- with the validated constructors / allocating functions, then use these in
-- tight loops. MUL_SCRATCH below is shared mutable state, which is safe only
-- because Luau is single-threaded and mulInto never calls back into user code
-- while using it.
local MUL_SCRATCH: { number } = table.create(DIM, 0)

function Trigintaduonions.copyInto(dest: Trigintaduonion, src: Trigintaduonion): Trigintaduonion
	-- Fast path: only the O(1) destination check. src is NOT validated here;
	-- the caller guarantees finite inputs.
	assertWritableDest(dest, "copyInto")
	for i = 1, DIM do
		dest[i] = src[i]
	end

	return dest
end

function Trigintaduonions.addInto(dest: Trigintaduonion, a: Trigintaduonion, b: Trigintaduonion): Trigintaduonion
	-- Fast path: only the O(1) destination check.
	assertWritableDest(dest, "addInto")
	for i = 1, DIM do
		dest[i] = a[i] + b[i] + 0 -- -0 normalised to +0 (see PRODUCTION NOTES (g))
	end

	return dest
end

function Trigintaduonions.subInto(dest: Trigintaduonion, a: Trigintaduonion, b: Trigintaduonion): Trigintaduonion
	-- Fast path: only the O(1) destination check.
	assertWritableDest(dest, "subInto")
	for i = 1, DIM do
		dest[i] = a[i] - b[i] + 0 -- -0 normalised to +0 (see PRODUCTION NOTES (g))
	end

	return dest
end

function Trigintaduonions.scaleInto(dest: Trigintaduonion, x: Trigintaduonion, k: number): Trigintaduonion
	-- Fast path: only O(1) checks (dest writable, k finite). The vector is
	-- not validated and the result is not checked.
	assertWritableDest(dest, "scaleInto")
	assert(typeof(k) == "number" and k == k and k ~= math.huge and k ~= -math.huge, "Trigintaduonions.scaleInto: k must be a finite number")
	for i = 1, DIM do
		dest[i] = x[i] * k + 0 -- -0 normalised to +0 (see PRODUCTION NOTES (g))
	end

	return dest
end

function Trigintaduonions.mulInto(dest: Trigintaduonion, a: Trigintaduonion, b: Trigintaduonion): Trigintaduonion
	-- Fast path: only the O(1) destination check. Inputs and result are not
	-- validated; the caller guarantees finite inputs.
	assertWritableDest(dest, "mulInto")
	-- rawequal, not ==: __eq compares all 32 components and would flag equal-valued distinct tables
	local aliased = rawequal(dest, a) or rawequal(dest, b)
	local acc: { number } = if aliased then MUL_SCRATCH else (dest :: any) :: { number }

	for i = 1, DIM do
		acc[i] = 0
	end

	for i = 0, DIM - 1 do
		local ai = a[i + 1]

		if ai ~= 0 then
			local row = i * DIM

			for j = 0, DIM - 1 do
				local bj = b[j + 1]

				if bj ~= 0 then
					local k = bit32.bxor(i, j) + 1
					acc[k] = acc[k] + SIGN[row + j] * ai * bj
				end
			end
		end
	end

	if aliased then
		for i = 1, DIM do
			dest[i] = acc[i]
		end
	end

	return dest
end

function Trigintaduonions.dot(a: Trigintaduonion, b: Trigintaduonion): number
	checkFiniteVector(a, "Trigintaduonions.dot: a")
	checkFiniteVector(b, "Trigintaduonions.dot: b")
	local sum = 0

	for i = 1, DIM do
		sum += a[i] * b[i]
	end

	-- Documented: the sum may overflow to +inf for huge inputs. Callers that
	-- need a finite answer should use norm() (scaled) instead.
	return sum
end

function Trigintaduonions.normSq(x: Trigintaduonion): number
	checkFiniteVector(x, "Trigintaduonions.normSq: x")
	local sum = 0

	for i = 1, DIM do
		sum += x[i] * x[i]
	end

	-- Documented: may return +inf when |x|^2 overflows the double range
	-- (any component with |x[i]| above ~1e154). inverse/normalize/log/isZero
	-- never use normSq; they use the scaled norm() below.
	return sum
end

function Trigintaduonions.norm(x: Trigintaduonion): number
	checkFiniteVector(x, "Trigintaduonions.norm: x")
	return normUnchecked(x)
end

-- Orthogonal projection of `a` onto `b` and the complementary rejection.
-- proj = b * dot(a, b) / |b|^2, rej = a - proj, so proj + rej == a (to
-- rounding) and dot(rej, b) == 0 (to rounding). Pure Euclidean geometry on
-- R^32: no algebra is involved, so no associativity caveat applies.
-- The computation is scaled on both sides (max-abs components of `a` and
-- `b`), so it is exact-ish across the whole double range: proj(1e100*a,
-- 1e-100*b) == 1e100*proj(a, b) to rounding, where the naive dot/normSq
-- route would overflow in dot or in |b|^2. `b` must be non-zero; the result
-- throws if it genuinely overflows the double range (|proj| <= |a|, so that
-- only happens when |a| itself is near the overflow edge).
function Trigintaduonions.projection(a: Trigintaduonion, b: Trigintaduonion): Trigintaduonion
	checkFiniteVector(a, "a")
	checkFiniteVector(b, "b")
	local bMax = 0
	for i = 1, DIM do
		local av = math.abs(b[i])
		if av > bMax then
			bMax = av
		end
	end
	assert(bMax ~= 0, "projection: cannot project onto the zero vector")
	local aMax = 0
	for i = 1, DIM do
		local av = math.abs(a[i])
		if av > aMax then
			aMax = av
		end
	end
	if aMax == 0 then
		return make(table.create(DIM, 0))
	end
	-- c = dot(a/maxA, b/maxB) / |b/maxB|^2, in [-32, 32]; proj[i] =
	-- (b[i]/maxB) * maxA * c, each factor finite, evaluated left to right so
	-- no intermediate exceeds |a| by more than the (bounded) factor c.
	local dotScaled = 0
	local bNormSqScaled = 0
	for i = 1, DIM do
		local bs = b[i] / bMax
		dotScaled += (a[i] / aMax) * bs
		bNormSqScaled += bs * bs
	end
	local c = dotScaled / bNormSqScaled
	local t = table.create(DIM, 0)
	for i = 1, DIM do
		t[i] = (b[i] / bMax) * aMax * c
	end
	checkAllFinite(t, "projection result")
	return make(t)
end

function Trigintaduonions.rejection(a: Trigintaduonion, b: Trigintaduonion): Trigintaduonion
	-- Reuse projection (which validates and throws on b == 0), then subtract.
	-- a - proj is computed per component, so proj + rej reconstructs a to
	-- one rounding per component.
	return Trigintaduonions.sub(a, Trigintaduonions.projection(a, b))
end

function Trigintaduonions.conjugate(x: Trigintaduonion): Trigintaduonion
	checkFiniteVector(x, "Trigintaduonions.conjugate: x")
	local t = table.create(DIM, 0)
	t[1] = x[1]

	for i = 2, DIM do
		-- 0 - x[i], not -x[i]: -(0) is -0, while 0 - 0 and 0 - (-0) are
		-- both +0 (see PRODUCTION NOTES (g)).
		t[i] = 0 - x[i]
	end

	return make(t)
end

function Trigintaduonions.normalize(x: Trigintaduonion): Trigintaduonion
	checkFiniteVector(x, "Trigintaduonions.normalize: x")
	-- Max-scale FIRST, then divide by the scaled norm: (x[i]/m)/s with
	-- s in [1, sqrt(32)]. Dividing by norm() instead is wrong in both
	-- extreme regimes (see scaledNormParts): for multi-component
	-- subnormal vectors the true norm is unrepresentable and rounds to a
	-- wrong subnormal, and for huge vectors it overflows to +inf. The
	-- old comment claiming per-component division by the magnitude "is
	-- exact for any non-zero magnitude, including subnormal magnitudes
	-- such as 5e-324" was false for multi-component vectors (F1):
	-- normalize((5e-324, 5e-324)) returned (1, 1, ...) of norm sqrt(2).
	-- Exact-zero test, NOT a tolerance: only a truly zero
	-- vector has no direction. (isZero is the exact-zero predicate; that
	-- is a predicate, not an arithmetic contract.) No magnitude
	-- threshold is reintroduced here: any exactly non-zero vector
	-- normalizes, however small, because its direction is representable.
	local m, s = scaledNormParts(x)
	assert(m ~= 0, "Trigintaduonions.normalize: cannot normalize a zero trigintaduonion")
	-- Already-unit fast path (2026-12-09 merge fix): if the computed
	-- norm m*s is within one ulp of 1, the vector is already unit to
	-- within the rounding of the arithmetic, and the division
	-- (x[i]/m)/s would only move components by rounding noise -- and
	-- it is NOT idempotent at the 1-ulp level: normalize((0.6, 0.8))
	-- returns (0.6 - 1ulp, 0.8 + 1ulp), and normalizing THAT returns
	-- (0.6, 0.8 + 1ulp), ping-ponging forever (the two divisions round
	-- independently; 0.6/0.8 is 0.75 - 1ulp). A projection onto the unit
	-- sphere must be the identity on the sphere, so return the
	-- components as-is -- still normalising -0 to +0, and still exact
	-- (this is not an epsilon threshold: it fires only when the vector
	-- is already unit to within one ulp, where dividing cannot improve
	-- it). GeodesicSpring.LoadState relies on this: it normalises on
	-- every load, so a v0-loaded state must re-load bit-exactly, which
	-- the ping-pong broke (Corrections §3).
	local n = m * s
	if math.abs(n - 1) <= NORM_UNIT_BAND then
		local u = table.create(DIM, 0)
		for i = 1, DIM do
			u[i] = x[i] + 0 -- -0 normalised to +0 (see PRODUCTION NOTES (g))
		end
		return make(u)
	end
	local t = table.create(DIM, 0)
	for i = 1, DIM do
		t[i] = (x[i] / m) / s + 0 -- -0 normalised to +0 (see PRODUCTION NOTES (g))
	end
	checkAllFinite(t, "Trigintaduonions.normalize: result")
	return make(t)
end

function Trigintaduonions.normalizeInto(dest: Trigintaduonion, x: Trigintaduonion): Trigintaduonion
	-- Fast path: only O(1) checks. The scaled norm parts come from the
	-- unchecked helper, so no 32-element validation runs here even with
	-- validation on. Same max-scaled division as normalize (F1/F2),
	-- including the already-unit fast path (see normalize).
	assertWritableDest(dest, "normalizeInto")
	local m, s = scaledNormParts(x)
	assert(m ~= 0, "Trigintaduonions.normalizeInto: cannot normalize a zero trigintaduonion")
	local n = m * s
	if math.abs(n - 1) <= NORM_UNIT_BAND then
		for i = 1, DIM do
			dest[i] = x[i] + 0 -- -0 normalised to +0 (see PRODUCTION NOTES (g))
		end
		return dest
	end
	for i = 1, DIM do
		dest[i] = (x[i] / m) / s + 0 -- -0 normalised to +0 (see PRODUCTION NOTES (g))
	end
	return dest
end

function Trigintaduonions.inverse(x: Trigintaduonion): Trigintaduonion
	checkFiniteVector(x, "Trigintaduonions.inverse: x")
	-- Use the scaled norm, not normSq: normSq overflows for |x| > ~1e154.
	-- ONE EPSILON POLICY (f): no magnitude threshold here. inverse throws
	-- only when it is undefined (x == 0 exactly) or the true result is not
	-- representable. The inverse is conj[i] / |x|^2, computed as
	-- ((conj[i]/m)/m)/(s^2) in three per-component divisions, never a
	-- reciprocal and never the overflowing product m*s. Which (m, s)
	-- pair is used depends on whether |x| itself is representable:
	--   * norm() finite: m = norm(x), s = 1 -- the Phase 1 form. The
	--     first quotient lies in [-1, 1] and the second division
	--     overflows exactly when the true inverse overflows, including
	--     the narrow band |x| in (1/DBL_MAX, sqrt(32)/DBL_MAX) where
	--     max|x[i]| alone is below 1/DBL_MAX (there the scaled form
	--     below would throw on an intermediate 1/m overflow although
	--     1/|x| is finite).
	--   * norm() = +inf (32 components near 1e308, F2): (m, s) from
	--     scaledNormParts; here m >= DBL_MAX/sqrt(32), so 1/m cannot
	--     overflow and the result (~1e-308/component) is finite.
	-- 1/magnitude itself would overflow to inf for subnormal magnitudes
	-- and underflow to a subnormal for huge magnitudes, losing precision
	-- twice over; the per-component assert below fires exactly when the
	-- true inverse is not representable.
	local magnitude = Trigintaduonions.norm(x)
	local m = magnitude
	local s = 1
	if magnitude == math.huge then
		m, s = scaledNormParts(x)
	end
	assert(m ~= 0, "Trigintaduonions.inverse: zero trigintaduonions have no inverse")
	local sSq = s * s
	local c = Trigintaduonions.conjugate(x)
	local t = table.create(DIM, 0)
	for i = 1, DIM do
		local v = ((c[i] / m) / m) / sSq
		-- This assert fires exactly when the true inverse is not
		-- representable (|v| would be inf); it is the policy's
		-- overflow branch, not a magnitude threshold.
		assert(v == v and v ~= math.huge and v ~= -math.huge, "Trigintaduonions.inverse: overflow: |x| too small for a finite inverse")
		t[i] = v + 0 -- -0 normalised to +0 (see PRODUCTION NOTES (g))
	end
	return make(t)
end

function Trigintaduonions.isZero(x: Trigintaduonion): boolean
	-- Exact zero, NOT a tolerance (see PRODUCTION NOTES (f)): the norm
	-- is 0 iff every component is exactly 0. The old per-component test
	-- called [9e-10]*32 "zero" (norm 5.1e-9) while normalize() happily
	-- accepted that same vector, and it made areZeroDivisors lie about
	-- tiny vectors. Callers that need "small" must use approxEq(x, 0, eps).
	return Trigintaduonions.norm(x) == 0
end

function Trigintaduonions.pow(x: Trigintaduonion, p: number): Trigintaduonion
	checkFiniteVector(x, "Trigintaduonions.pow: x")
	-- p must be a finite number: NaN and +/-inf used to flow silently into
	-- exp(p*log(x)) and produce a NaN vector. -0 is 0, so p == 0 covers it.
	checkFiniteNumber(p, "Trigintaduonions.pow: p")

	if p == 0 then
		-- 0^0 is undefined. norm() == 0 is the exact-zero test (isZero uses a
		-- tolerance, which would wrongly reject a tiny-but-nonzero x here).
		assert(Trigintaduonions.norm(x) ~= 0, "Trigintaduonions.pow: 0^0 is undefined")
		return freshIdentity()
	end

	if p ~= math.floor(p) then
		return Trigintaduonions.exp(Trigintaduonions.scale(Trigintaduonions.log(x), p))
	end

	-- Integer p: binary exponentiation is only exact while p is exactly
	-- representable as an integer, i.e. |p| < 2^53. Larger integer-valued
	-- floats (e.g. 1e20) cannot be halved exactly and must not reach the loop.
	assert(math.abs(p) < 2 ^ 53, "Trigintaduonions.pow: integer exponent |p| must be < 2^53")
	local n = p

	if n < 0 then
		return Trigintaduonions.pow(Trigintaduonions.inverse(x), -n)
	end

	local result = freshIdentity()
	local base = x

	while n > 0 do
		if n % 2 == 1 then
			result = Trigintaduonions.mul(result, base)
		end

		-- Square base ONLY when another iteration follows. The old code
		-- squared unconditionally, so pow(1e100, 2) also computed
		-- (1e100)^4 = 1e400 and threw "mul result" even though the true
		-- result 1e200 is finite: the last squaring is pure waste, and
		-- for a power of two it is the ONLY squaring that overflows.
		-- Halve first, then square iff n > 0.
		n = n // 2
		if n > 0 then
			base = Trigintaduonions.mul(base, base)
		end
	end

	return result
end

-- Integer powers by the Cayley-Hamilton recurrence. Every trigintaduonion
-- satisfies x^2 - 2*Re(x)*x + |x|^2 = 0 (check: x = a + v with v^2 = -|v|^2,
-- so x^2 = a^2 - |v|^2 + 2*a*v, and 2*a*x - |x|^2 = 2*a^2 + 2*a*v - a^2 -
-- |v|^2), and power-associativity lets the identity be multiplied by x^n:
--   x^(n+2) = 2*Re(x) * x^(n+1) - |x|^2 * x^n.
-- The recurrence is O(n) cheap scale/sub steps (32 components each) instead
-- of O(log n) full 1024-multiply muls, and its error grows like the result
-- itself (both homogeneous roots have modulus |x|), so the relative error
-- stays ~n*eps, comparable to repeated multiplication. It also never
-- squares a base it does not need: powInteger(1e100, 2) = 2e200 - 1e200 =
-- 1e200 exactly, where a binary-exponentiation route must be careful not to
-- form (1e100)^4. The O(n) cost is the reason for the cap: N <= 1e6, use
-- pow (binary exponentiation) for huge exponents. 0^0 throws, like pow.
local POW_INTEGER_MAX = 1000000

function Trigintaduonions.powInteger(x: Trigintaduonion, n: number): Trigintaduonion
	checkFiniteVector(x, "x")
	checkFiniteNumber(n, "n")
	assert(n % 1 == 0, "powInteger: n must be an integer")
	assert(n >= 0, "powInteger: n must be >= 0 (use pow(x, n) or inverse for negative exponents)")
	assert(n <= POW_INTEGER_MAX, "powInteger: n must be <= 1e6 (O(n) recurrence; use pow for huge exponents)")
	if n == 0 then
		assert(Trigintaduonions.norm(x) ~= 0, "0^0 is undefined")
		return freshIdentity()
	end
	if n == 1 then
		-- Fresh copy, not x itself: callers may mutate the result.
		local t = table.create(DIM, 0)
		for i = 1, DIM do
			t[i] = x[i]
		end
		return make(t)
	end
	-- |x|^2, from the scaled norm so it does not overflow while |x| <= ~1e154
	-- (normSq would). If m2 is +inf, x^2 already overflows and n >= 2 must
	-- throw; the check below is the honest form of that.
	local m = Trigintaduonions.norm(x)
	assert(m ~= math.huge, "powInteger: norm overflows the double range")
	local m2 = m * m
	assert(m2 ~= math.huge, "powInteger: |x|^2 overflows the double range")
	local a2 = 2 * x[1]
	-- pPrev = x^(k), pCurr = x^(k+1); advance with the recurrence.
	local pPrev = freshIdentity()
	local pCurrT = table.create(DIM, 0)
	for i = 1, DIM do
		pCurrT[i] = x[i]
	end
	local pCurr = make(pCurrT)
	for _k = 2, n do
		-- pNext = 2*Re(x)*pCurr - |x|^2*pPrev, computed per component with
		-- per-component divisions avoided: this is a scale and a subtract,
		-- both exact-ish; the result is checked finite below.
		local t = table.create(DIM, 0)
		for i = 1, DIM do
			t[i] = a2 * pCurr[i] - m2 * pPrev[i]
		end
		checkAllFinite(t, "powInteger result")
		pPrev, pCurr = pCurr, make(t)
	end
	return pCurr
end

function Trigintaduonions.exp(x: Trigintaduonion): Trigintaduonion
	checkFiniteVector(x, "Trigintaduonions.exp: x")
	local a = x[1]
	-- Scaled imaginary norm: the old vNormSq overflowed to inf for huge
	-- imaginary parts, and its threshold was on the squared norm, which threw
	-- away every imaginary part with |v| < 3.2e-5 (exp(2e-5*e1) wrongly
	-- returned exactly 1 instead of ~1 + 2e-5*e1).
	local vMax = 0
	for i = 2, DIM do
		local av = math.abs(x[i])
		if av > vMax then
			vMax = av
		end
	end
	local vNorm: number
	if vMax == 0 then
		vNorm = 0
	else
		local sum = 0
		for i = 2, DIM do
			local r = x[i] / vMax
			sum += r * r
		end
		vNorm = vMax * math.sqrt(sum)
	end

	local ea = math.exp(a)
	-- Toggle-aware: for a > ~709 ea overflows to inf and must throw instead
	-- of silently producing an inf vector.
	checkFiniteNumber(ea, "Trigintaduonions.exp: real part")
	local t = table.create(DIM, 0)

	if vNorm < TOL.expSmall then
		-- For |v| < TOL.expSmall, sin(|v|)/|v| = 1 to within ~1e-18, so keep ea * x[i].
		-- This is an APPROXIMATION switch (see the TOL comment), not an
		-- error threshold: tiny imaginary parts are kept, not discarded.
		t[1] = ea
		for i = 2, DIM do
			t[i] = ea * x[i] + 0 -- -0 normalised to +0 (see PRODUCTION NOTES (g))
		end
	else
		t[1] = ea * math.cos(vNorm)

		-- ea * (sin(v)/v), not (ea*sin(v))/v: sin(v)/v lies in [-1, 1], so the
	-- factor is bounded and ea is never multiplied by a huge reciprocal.
	local k = ea * (math.sin(vNorm) / vNorm)
		for i = 2, DIM do
			t[i] = x[i] * k + 0 -- -0 normalised to +0 (see PRODUCTION NOTES (g))
		end
	end
	-- |t[i]| <= ea in both branches, so a finite ea gives a finite result;
	-- check anyway: vNorm itself may have overflowed for astronomically large |v|.
	checkAllFinite(t, "Trigintaduonions.exp: result")
	return make(t)
end

function Trigintaduonions.log(x: Trigintaduonion): Trigintaduonion
	checkFiniteVector(x, "Trigintaduonions.log: x")
	-- Max-scaled (F2): |x| = m * s is never formed -- it overflows to
	-- +inf for 32 components at 1e308, although log|x| ~= 710.9 and the
	-- direction are representable. Instead log|x| = log(m) + log(s)
	-- (both finite: m <= DBL_MAX, s in [1, sqrt(32)]), and a / vNorm
	-- are ratios to m, not to |x|. No magnitude threshold (see (f)):
	-- log is defined for every exactly non-zero finite vector; only
	-- x == 0 exactly is undefined.
	local m, s = scaledNormParts(x)
	assert(m ~= 0, "Trigintaduonions.log: is undefined for zero")

	-- a = x[1] / |x| = (x[1]/m)/s, in [-1, 1]; vNorm = |imag| / |x|.
	-- vScaled = |imag| / m is computed first so the imaginary direction
	-- below is (x[i]/m)/vScaled -- no division by |x| anywhere.
	local a = (x[1] / m) / s
	local sum = 0
	for i = 2, DIM do
		local r = x[i] / m
		sum += r * r
	end
	local vScaled = math.sqrt(math.max(sum, 0))
	local vNorm = vScaled / s
	local t = table.create(DIM, 0)
	t[1] = math.log(m) + math.log(s)
	local theta = atan2NegZero(vNorm, a)
	if vNorm == 0 then
		-- Pure real input: a is exactly +1 or -1 (vNorm == 0 iff every
		-- imaginary component is exactly 0, so a = x[1]/|x[1]|). A
		-- positive real has a purely real log; a negative real takes the
		-- documented +e1 branch. The direction is undefined here, so the
		-- branch choice is a convention, not a direction to recover --
		-- and it must NOT go through the formula below, which would
		-- divide by vNorm = 0. The a == -0 arm is unreachable (a == -0
		-- with vNorm == 0 would need m == 0, which throws above), but
		-- it is kept defensively: -0 is a negative real part (F3).
		if a < 0 or (a == 0 and 1 / a == -math.huge) then
			t[2] = math.pi
		end

		checkAllFinite(t, "Trigintaduonions.log: result")
		return make(t)
	end
	-- No small-vNorm shortcut: (x[i]/m)/vScaled is the unit
	-- imaginary direction (each component in [-1, 1]), so this formula is
	-- well-conditioned for ANY vNorm > 0, however small. The old
	-- vNorm < EPSILON branch returned a zero imaginary part for a > 0
	-- (log(1, 5e-10) lost its 5e-10 entirely) and, for a < 0, put all
	-- of pi on the single dominant component (log(-1, 1e-12, 1e-12)
	-- returned pi*e1 instead of (pi/sqrt(2))*(e1+e2), and
	-- log(-1, 3e-12, 4e-12) returned pi*e2 instead of
	-- pi*(0.6*e1 + 0.8*e2)). atan2 gives theta -> pi as a -> -1 and
	-- theta ~= vNorm/a for a > 0, so this one formula covers both cases
	-- exactly; only the vNorm == 0 case above needs a branch.
	for i = 2, DIM do
		-- (x[i]/m)/vScaled is the unit imaginary direction (each
		-- component in [-1, 1]); it equals (x[i]/|x|)/vNorm without
		-- ever dividing by the possibly-overflowing |x|.
		t[i] = ((x[i] / m) / vScaled) * theta + 0 -- -0 normalised to +0 (see PRODUCTION NOTES (g))
	end

	checkAllFinite(t, "Trigintaduonions.log: result")
	return make(t)
end

-- PRINCIPAL square root. For x = a + v (a real, v pure imaginary, |v| = r,
-- |x| = m), the root y = s + u with u parallel to v satisfies y^2 =
-- (s^2 - |u|^2) + 2*s*u, so s^2 = (m + a)/2 and u = v/(2*s). This uses only
-- v^2 = -|v|^2 and that reals commute, so it holds in every Cayley-Dickson
-- algebra, 32D included -- no associativity is needed.
--
-- Branch (documented, and the same convention as log): Re(sqrt) >= 0, and
-- the imaginary direction of the root is the input's imaginary direction.
-- A pure negative real has no imaginary direction to follow, so it takes
-- the +e1 branch, exactly like log(-c) = pi*e1: sqrt(-c) = sqrt(c)*e1.
-- sqrt(0) = 0; sqrt of a positive real is the ordinary real root.
--
-- Numerics: s^2 = (m + a)/2 cancels catastrophically when a < 0 and r << m
-- (m + a = r^2/(m - a) is tiny), so for a < 0 we use the algebraically
-- identical s = r / sqrt(2*(m - a)), where m - a = m + |a| is large and no
-- cancellation occurs. Everything is computed on y = x / max|x_i| (so
-- |y| <= sqrt(32) can never overflow) and rescaled by sqrt(max|x_i|) at the
-- end, so subnormal inputs and vectors of 32 components at 1e308 (whose true
-- norm ~5.7e308 overflows) still give a finite, accurate root.
function Trigintaduonions.sqrt(x: Trigintaduonion): Trigintaduonion
	checkFiniteVector(x, "x")
	-- Scale by c = max|x_i| first and work with y = x/c (components in
	-- [-1, 1]): then |y| <= sqrt(32) can never overflow, and the root is
	-- sqrt(x) = sqrt(c) * sqrt(y). Without the scaling, norm() overflows
	-- for a vector of 32 components at 1e308 (|x| ~ 5.7e308) even though
	-- the true root (~2.4e154 per component) is perfectly finite.
	local c = 0
	for i = 1, DIM do
		local av = math.abs(x[i])
		if av > c then
			c = av
		end
	end
	if c == 0 then
		return make(table.create(DIM, 0))
	end
	local sqrtC = math.sqrt(c)
	-- y[i] = x[i]/c, m = |y|, a = y[1], r = |imag(y)|, all in [-1, sqrt(32)].
	local mSq = 0
	local rSq = 0
	for i = 1, DIM do
		local yi = x[i] / c
		mSq += yi * yi
		if i >= 2 then
			rSq += yi * yi
		end
	end
	local m = math.sqrt(mSq)
	local r = math.sqrt(rSq)
	local a = x[1] / c
	local t = table.create(DIM, 0)
	if r == 0 then
		-- Pure real input: a is exactly +1 or -1 (every imaginary component
		-- is exactly 0, so |y[1]| = 1).
		if a > 0 then
			t[1] = sqrtC
		else
			-- Negative real: the documented +e1 branch.
			t[2] = sqrtC
		end
		checkAllFinite(t, "sqrt result")
		return make(t)
	end
	local s: number
	if a >= 0 then
		s = math.sqrt((m + a) / 2)
	else
		-- m - a = m + |a| > 0; r^2 / (2*(m - a)) == (m + a)/2 with no
		-- cancellation. s > 0 because r > 0 here.
		s = r / math.sqrt(2 * (m - a))
	end
	-- Root of y is s + u with u[i] = y[i]/(2*s); root of x is sqrt(c) times
	-- that. |u[i]| <= sqrt(m) <= sqrt(sqrt(32)), so no product overflows.
	t[1] = s * sqrtC
	local twoS = 2 * s
	for i = 2, DIM do
		t[i] = (x[i] / c / twoS) * sqrtC
	end
	checkAllFinite(t, "sqrt result")
	return make(t)
end

-- Orthogonal direction for a (numerically) exactly antipodal slerp pair.
-- Tries basis vectors in order of increasing |a_i| and takes the first whose
-- orthogonalised vector has norm >= 0.5. The smallest |a_i| is at most
-- 1/sqrt(32) ~= 0.18, so the first candidate already has norm >= 0.98; the
-- loop and the assert exist so that a near-zero orthogonalised vector is
-- NEVER passed to normalize. In particular this is safe when aUnit[minIdx]
-- is exactly 0: that candidate is the basis vector itself, norm 1.
local function antipodalDirection(aUnit: Trigintaduonion): Trigintaduonion
	local tried: { [number]: boolean } = {}
	for _try = 1, DIM do
		local bestIdx = 0
		local bestAbs = math.huge
		for i = 1, DIM do
			if not tried[i] then
				local av = math.abs(aUnit[i])
				if av < bestAbs then
					bestAbs, bestIdx = av, i
				end
			end
		end
		assert(bestIdx ~= 0, "Trigintaduonions.antipodalDirection: slerp: no candidate basis vector")
		tried[bestIdx] = true

		-- basis() returns a real Trigintaduonion, so sub() accepts it (a plain
		-- table would fail the finite-vector check inside sub()).
		local candidate = Trigintaduonions.sub(
			Trigintaduonions.basis(bestIdx - 1),
			Trigintaduonions.scale(aUnit, aUnit[bestIdx])
		)
		local candidateNorm = Trigintaduonions.norm(candidate)
		assert(candidateNorm == candidateNorm, "Trigintaduonions.antipodalDirection: slerp: non-finite orthogonal candidate")
		assert(candidateNorm ~= math.huge, "Trigintaduonions.antipodalDirection: slerp: orthogonal candidate overflows")
		if candidateNorm >= 0.5 then
			-- Per-component division, not a reciprocal scale: candidate[i] /
			-- candidateNorm lies in [-1, 1] because |candidate[i]| <= norm.
			local t = table.create(DIM, 0)
			for i = 1, DIM do
				t[i] = candidate[i] / candidateNorm
			end
			return make(t)
		end
		-- Otherwise keep trying the next-smallest component.
	end
	error("Trigintaduonions.antipodalDirection: slerp: could not find an orthogonal direction for an antipodal pair")
end

function Trigintaduonions.slerp(a: Trigintaduonion, b: Trigintaduonion, t: number): Trigintaduonion
	checkFiniteVector(a, "Trigintaduonions.slerp: a")
	checkFiniteVector(b, "Trigintaduonions.slerp: b")
	-- t is validated, not clamped and not extrapolated: the old code silently
	-- linearly interpolated for t outside [0, 1], which is not a slerp.
	checkFiniteNumber(t, "Trigintaduonions.slerp: t")
	assert(t >= 0 and t <= 1, "Trigintaduonions.slerp: t must be in [0, 1]")

	local aUnit = Trigintaduonions.normalize(a)
	local bUnit = Trigintaduonions.normalize(b)

	if t == 0 then
		return aUnit
	end
	if t == 1 then
		return bUnit
	end

	local cosine = Trigintaduonions.dot(aUnit, bUnit)
	cosine = math.clamp(cosine, -1, 1)
	-- The perpendicular component FIRST: the angle comes from
	-- atan2(|perp|, cos(theta)), not acos(cos(theta)). acos resolves
	-- angles only to ~1.5e-8 (near 0 and near pi alike: cos(pi - d) =
	-- -1 + d^2/2 is indistinguishable from -1 below d ~ 1.5e-8, so
	-- acos returns exactly pi there, and the midpoint loses its whole
	-- (d/2)*a component — measured: at d = 1e-8 the old midpoint had
	-- dot(mid, a) = 6.1e-17 instead of 5e-9). atan2 is accurate to
	-- ~1e-16 across the whole range (measured: at d = 1e-6 acos errs
	-- by 4.4e-11 while atan2 matches pi - d to the last printed digit;
	-- at d = 1e-8 and 1e-12 atan2 is still exact where acos is exactly
	-- pi). The perp direction error (~1e-16/|perp|) still bounds
	-- near-antipodal accuracy — atan2 removes the angle floor, it does
	-- not move the antipodal threshold (TOL.perp, see above).
	local perp = Trigintaduonions.sub(bUnit, Trigintaduonions.scale(aUnit, cosine))
	local perpNorm = Trigintaduonions.norm(perp)
	local theta = math.atan2(perpNorm, cosine)

	if theta < TOL.slerpSmall then
		-- t is inside [0, 1] here, so the lerp-then-normalize path is stable.
		local blended = Trigintaduonions.add(aUnit, Trigintaduonions.scale(Trigintaduonions.sub(bUnit, aUnit), t))
		return Trigintaduonions.normalize(blended)
	end

	-- Use b's real perpendicular component whenever it is resolvable. The old
	-- code switched to an *arbitrary* orthogonal direction as soon as theta was
	-- within 1e-6 of pi, but for merely near-antipodal inputs the true direction
	-- is determined by b: with a ~ (e0+e1)/sqrt(2) and b ~ -a tilted 5e-7 rad
	-- toward e1, the old slerp(a, b, 0.5) returned e2, dot 0.0 with the true
	-- midpoint. The arbitrary direction is only a fallback for (numerically)
	-- exactly antipodal inputs, where any great arc is valid.
	local perpUnit: Trigintaduonion
	local thetaEff = theta
	if perpNorm >= TOL.perp then
		-- Per-component division (same rule as antipodalDirection):
		-- perp[i]/perpNorm lies in [-1, 1].
		local unit = table.create(DIM, 0)
		for i = 1, DIM do
			unit[i] = perp[i] / perpNorm
		end
		perpUnit = make(unit)
	else
		perpUnit = antipodalDirection(aUnit)
		-- The pair is numerically exactly antipodal (|perp| < 1e-12, so
		-- the true angle is pi to within 1e-12 -- well inside the old acos
		-- resolution floor of ~1.5e-8, which bounds the angle error
		-- only). Interpolate on the pi arc: forcing thetaEff = pi costs
		-- at most ~5e-13 in the midpoint, and the computed theta is no
		-- more accurate than that here.
		thetaEff = math.pi
	end
	return Trigintaduonions.add(
		Trigintaduonions.scale(aUnit, math.cos(thetaEff * t)),
		Trigintaduonions.scale(perpUnit, math.sin(thetaEff * t))
	)
end

function Trigintaduonions.divRight(a: Trigintaduonion, b: Trigintaduonion): Trigintaduonion
	return Trigintaduonions.mul(a, Trigintaduonions.inverse(b))
end

function Trigintaduonions.divLeft(a: Trigintaduonion, b: Trigintaduonion): Trigintaduonion
	return Trigintaduonions.mul(Trigintaduonions.inverse(b), a)
end

function Trigintaduonions.real(x: Trigintaduonion): number
	checkFiniteVector(x, "Trigintaduonions.real: x")
	return x[1]
end

function Trigintaduonions.imag(x: Trigintaduonion): Trigintaduonion
	checkFiniteVector(x, "Trigintaduonions.imag: x")
	local t = table.create(DIM, 0)

	for i = 2, DIM do
		t[i] = x[i]
	end
	return make(t)
end

function Trigintaduonions.unpack(x: Trigintaduonion): ...number
	checkFiniteVector(x, "Trigintaduonions.unpack: x")
	return table.unpack((x :: any) :: { number }, 1, DIM)
end

-- A fresh plain 32-array copy of x (no metatable): the escape hatch for
-- callers that need the components as data (serialisation, FFI, tests).
-- The result is a new table on every call; mutating it never affects x,
-- and x is never aliased (contrast fromArrayAdopt). -0 is normalised
-- to +0 (see PRODUCTION NOTES (g)).
function Trigintaduonions.toArray(x: Trigintaduonion): { number }
	checkFiniteVector(x, "Trigintaduonions.toArray: x")
	local t = table.create(DIM, 0)
	for i = 1, DIM do
		t[i] = x[i] + 0
	end
	return t
end

-- Deterministic FNV-1a 32-bit hash of the EXACT f64 bit patterns of the
-- 32 components (via a 256-byte buffer), with -0 normalised to +0, so
-- hash(x) == hash(y) whenever x == y componentwise (including -0 vs
-- +0). The hash is NOT scale-aware by design: 1e-12*e0 and e0 hash
-- differently, and so do values that differ by 1 ulp. A scale-aware
-- hash would need quantisation and would break the contract that
-- distinct values hash distinctly at the resolution the caller chose;
-- use approxEq for fuzzy equality instead. The hash is stable across
-- runs, processes, and buffer round-trips (f64 is exact), and it is
-- not cryptographic — it is a hash-table / cache key, not a checksum.
-- The FNV prime multiply is split (hi/lo 16-bit halves) so every
-- intermediate stays exactly representable in doubles (< 2^53).
function Trigintaduonions.hash(x: Trigintaduonion): number
	checkFiniteVector(x, "Trigintaduonions.hash: x")
	local buf = buffer.create(BUFFER_BYTES)
	for i = 1, DIM do
		buffer.writef64(buf, (i - 1) * 8, x[i] + 0)
	end
	local h = 2166136261
	for i = 0, BUFFER_BYTES - 1 do
		h = bit32.bxor(h, buffer.readu8(buf, i))
		local hi = math.floor(h / 65536)
		local lo = h % 65536
		h = (((hi * 16777619) % 65536) * 65536 + (lo * 16777619)) % 4294967296
	end
	return h
end

-- Cayley-Dickson tower splits. 32D = sedenions x sedenions = (octonions x
-- octonions) x (octonions x octonions) = ...: each split cuts the component
-- list into contiguous blocks, so split followed by the matching join is
-- the identity EXACTLY (components are only copied, never recomputed).
-- Only the FIRST block of each split is a subalgebra (e0..e15 sedenions,
-- e0..e7 octonions, e0..e3 quaternions): the other blocks are the
-- complementary halves of the doubling, not subalgebras -- they are
-- returned as Trigintaduonions supported on their block, so they compose
-- with the rest of this module but must not be mistaken for closed
-- subalgebras (e.g. the product of two vectors supported on 17..32 does
-- not stay in 17..32).
local function splitBlock(x: Trigintaduonion, first: number, last: number): Trigintaduonion
	local t = table.create(DIM, 0)
	for i = first, last do
		t[i] = x[i]
	end
	return make(t)
end

local function assertBlockSupport(x: Trigintaduonion, first: number, last: number, name: string)
	for i = 1, DIM do
		if (i < first or i > last) and x[i] ~= 0 then
			assert(false, name .. " must be supported on components " .. first .. ".." .. last)
		end
	end
end

function Trigintaduonions.splitSedenion(x: Trigintaduonion): (Trigintaduonion, Trigintaduonion)
	checkFiniteVector(x, "x")
	return splitBlock(x, 1, 16), splitBlock(x, 17, 32)
end

function Trigintaduonions.splitOctonion(
	x: Trigintaduonion
): (Trigintaduonion, Trigintaduonion, Trigintaduonion, Trigintaduonion)
	checkFiniteVector(x, "x")
	return splitBlock(x, 1, 8), splitBlock(x, 9, 16), splitBlock(x, 17, 24), splitBlock(x, 25, 32)
end

function Trigintaduonions.splitQuaternion(
	x: Trigintaduonion
): (
	Trigintaduonion,
	Trigintaduonion,
	Trigintaduonion,
	Trigintaduonion,
	Trigintaduonion,
	Trigintaduonion,
	Trigintaduonion,
	Trigintaduonion
)
	checkFiniteVector(x, "x")
	return splitBlock(x, 1, 4),
		splitBlock(x, 5, 8),
		splitBlock(x, 9, 12),
		splitBlock(x, 13, 16),
		splitBlock(x, 17, 20),
		splitBlock(x, 21, 24),
		splitBlock(x, 25, 28),
		splitBlock(x, 29, 32)
end

-- Joins are the exact inverses of the splits above. Each part must be
-- supported on its own block (components outside it exactly 0); a part
-- with stray components throws instead of silently dropping them, because
-- a join that ignored input would hide a caller mixing up the blocks.
function Trigintaduonions.joinSedenion(lo: Trigintaduonion, hi: Trigintaduonion): Trigintaduonion
	checkFiniteVector(lo, "lo")
	checkFiniteVector(hi, "hi")
	assertBlockSupport(lo, 1, 16, "joinSedenion: lo")
	assertBlockSupport(hi, 17, 32, "joinSedenion: hi")
	local t = table.create(DIM, 0)
	for i = 1, 16 do
		t[i] = lo[i]
	end
	for i = 17, 32 do
		t[i] = hi[i]
	end
	return make(t)
end

function Trigintaduonions.joinOctonion(
	a: Trigintaduonion,
	b: Trigintaduonion,
	c: Trigintaduonion,
	d: Trigintaduonion
): Trigintaduonion
	checkFiniteVector(a, "a")
	checkFiniteVector(b, "b")
	checkFiniteVector(c, "c")
	checkFiniteVector(d, "d")
	assertBlockSupport(a, 1, 8, "joinOctonion: a")
	assertBlockSupport(b, 9, 16, "joinOctonion: b")
	assertBlockSupport(c, 17, 24, "joinOctonion: c")
	assertBlockSupport(d, 25, 32, "joinOctonion: d")
	local t = table.create(DIM, 0)
	for i = 1, 8 do
		t[i] = a[i]
	end
	for i = 9, 16 do
		t[i] = b[i]
	end
	for i = 17, 24 do
		t[i] = c[i]
	end
	for i = 25, 32 do
		t[i] = d[i]
	end
	return make(t)
end

function Trigintaduonions.joinQuaternion(
	q1: Trigintaduonion,
	q2: Trigintaduonion,
	q3: Trigintaduonion,
	q4: Trigintaduonion,
	q5: Trigintaduonion,
	q6: Trigintaduonion,
	q7: Trigintaduonion,
	q8: Trigintaduonion
): Trigintaduonion
	checkFiniteVector(q1, "q1")
	checkFiniteVector(q2, "q2")
	checkFiniteVector(q3, "q3")
	checkFiniteVector(q4, "q4")
	checkFiniteVector(q5, "q5")
	checkFiniteVector(q6, "q6")
	checkFiniteVector(q7, "q7")
	checkFiniteVector(q8, "q8")
	assertBlockSupport(q1, 1, 4, "joinQuaternion: q1")
	assertBlockSupport(q2, 5, 8, "joinQuaternion: q2")
	assertBlockSupport(q3, 9, 12, "joinQuaternion: q3")
	assertBlockSupport(q4, 13, 16, "joinQuaternion: q4")
	assertBlockSupport(q5, 17, 20, "joinQuaternion: q5")
	assertBlockSupport(q6, 21, 24, "joinQuaternion: q6")
	assertBlockSupport(q7, 25, 28, "joinQuaternion: q7")
	assertBlockSupport(q8, 29, 32, "joinQuaternion: q8")
	local parts = { q1, q2, q3, q4, q5, q6, q7, q8 }
	local t = table.create(DIM, 0)
	for k = 1, 8 do
		local first = (k - 1) * 4 + 1
		for i = first, first + 3 do
			t[i] = parts[k][i]
		end
	end
	return make(t)
end

function Trigintaduonions.approxEq(a: Trigintaduonion, b: Trigintaduonion, eps: number?): boolean
	checkFiniteVector(a, "Trigintaduonions.approxEq: a")
	checkFiniteVector(b, "Trigintaduonions.approxEq: b")
	if eps ~= nil then
		-- A NaN eps used to make everything "equal" (|diff| > NaN is false);
		-- a negative or infinite eps is equally meaningless.
		checkFiniteNumber(eps, "Trigintaduonions.approxEq: eps")
		assert(eps >= 0, "Trigintaduonions.approxEq: eps must be >= 0")
	end
	local tol = eps or TOL.rel

	for i = 1, DIM do
		if math.abs(a[i] - b[i]) > tol then
			return false
		end
	end
	return true
end


function Trigintaduonions.areZeroDivisors(a: Trigintaduonion, b: Trigintaduonion): boolean
	-- Scale-invariant by construction. First the exact-zero test
	-- (normalize throws on a zero vector, so the guard must come first),
	-- then normalize BOTH factors and test the product of the UNIT
	-- vectors against EPSILON. The old gate used isZero (norm <= 1e-9,
	-- an absolute threshold), so a genuine box-kite pair scaled by 1e-10
	-- was reported "not zero divisors" merely for being small; and a
	-- pair scaled by ~1e-200 would have had its product underflow to
	-- exactly 0 and been reported "zero divisors" whatever it was.
	-- Normalizing first makes the test identical at every scale: the
	-- product of unit vectors is ~0 (floating error ~1e-15) for a
	-- genuine zero-divisor pair and O(1) otherwise. This is the same
	-- relative test as before (|a*b| <= EPSILON*|a|*|b|), evaluated on
	-- unit vectors, where it cannot underflow or be gated by an
	-- absolute size.
	if Trigintaduonions.norm(a) == 0 then
		return false
	end
	if Trigintaduonions.norm(b) == 0 then
		return false
	end
	local product = Trigintaduonions.mul(Trigintaduonions.normalize(a), Trigintaduonions.normalize(b))
	-- TOL.rel is a comparison tolerance on the product of UNIT vectors
	-- (see PRODUCTION NOTES (f)): the test is identical at every scale.
	return Trigintaduonions.norm(product) <= TOL.rel
end

Trigintaduonions.__add = Trigintaduonions.add
Trigintaduonions.__sub = Trigintaduonions.sub

Trigintaduonions.__mul = function(a: Trigintaduonion | number, b: Trigintaduonion | number): Trigintaduonion
	if typeof(a) == "number" then
		return Trigintaduonions.scale(b :: Trigintaduonion, a)
	end
	if typeof(b) == "number" then
		return Trigintaduonions.scale(a, b)
	end
	return Trigintaduonions.mul(a, b)
end

Trigintaduonions.__div = function(a: Trigintaduonion, b: number): Trigintaduonion
	assert(typeof(b) == "number", "Trigintaduonions.__div: Trigintaduonion / X requires a scalar divisor; use divRight or divLeft for element division")
	return Trigintaduonions.divScalar(a, b)
end

Trigintaduonions.__unm = function(x: Trigintaduonion): Trigintaduonion
	return Trigintaduonions.scale(x, -1)
end

Trigintaduonions.__eq = function(a: Trigintaduonion, b: Trigintaduonion): boolean
	if not rawequal(getmetatable(b), Trigintaduonions) then
		return false
	end
	for i = 1, DIM do
		if a[i] ~= b[i] then
			return false
		end
	end
	return true
end

Trigintaduonions.__tostring = function(x: Trigintaduonion): string
	checkFiniteVector(x, "Trigintaduonions.__tostring: tostring")
	local parts = table.create(DIM, "")
	for i = 1, DIM do
		parts[i] = string.format("%.4g", x[i])
	end
	return "Trigintaduonion(" .. table.concat(parts, ", ") .. ")"
end

function Trigintaduonions.runSelfTests(): boolean
	-- Tests always run with validation on, whatever the caller set, so the
	-- "must throw" checks below are meaningful; the previous setting is
	-- restored afterwards, even when a check fails.
	local previousValidation = validationEnabled
	validationEnabled = true
	local ok, err = pcall(function()
do
	local a = Trigintaduonions.new({ [1] = 0.3, [2] = -1, [11] = 0.5, [25] = -0.4 })
	local b = Trigintaduonions.new({ [1] = -0.8, [3] = 1.5, [14] = 0.6, [28] = 0.9 })
	local ab = Trigintaduonions.mul(a, b)
	local ba = Trigintaduonions.mul(b, a)
	assert(
		Trigintaduonions.approxEq(Trigintaduonions.mul(ab, a), Trigintaduonions.mul(a, ba)),
		"Trigintaduonions.runSelfTests: algebra check: flexibility (a*b)*a = a*(b*a) failed"
	)
	local a2 = Trigintaduonions.mul(a, a)
	local a4 = Trigintaduonions.mul(a2, a2)
	assert(Trigintaduonions.approxEq(a4, Trigintaduonions.pow(a, 4)), "Trigintaduonions.runSelfTests: algebra check: (a*a)*(a*a) = a^4 failed")
	assert(
		Trigintaduonions.approxEq(Trigintaduonions.mul(Trigintaduonions.mul(a2, a), a), a4),
		"Trigintaduonions.runSelfTests: algebra check: ((a*a)*a)*a = (a*a)*(a*a) failed"
	)
	local zd1 = Trigintaduonions.add(Trigintaduonions.basis(1), Trigintaduonions.basis(10))
	local zd2 = Trigintaduonions.sub(Trigintaduonions.basis(4), Trigintaduonions.basis(15))
	assert(Trigintaduonions.isZero(Trigintaduonions.mul(zd1, zd2)), "Trigintaduonions.runSelfTests: algebra check: box-kite (e1+e10)*(e4-e15) must be zero")
	assert(Trigintaduonions.areZeroDivisors(zd1, zd2), "Trigintaduonions.runSelfTests: algebra check: box-kite pair must be zero divisors")

	-- Regression checks for the five epsilon traps (each failed on the old code):
	-- 1. exp must keep tiny imaginary parts: exp(2e-5*e1) ~= 1 + 2e-5*e1
	assert(
		Trigintaduonions.approxEq(
			Trigintaduonions.exp(Trigintaduonions.new(0, 2e-5)),
			Trigintaduonions.new(1, 2e-5),
			1e-9
		),
		"Trigintaduonions.runSelfTests: regression: exp discarded a 2e-5 imaginary part"
	)
	-- 2. inverse must accept small-but-nonzero vectors: (1e-6)^-1 = 1e6
	assert(
		math.abs(Trigintaduonions.inverse(Trigintaduonions.new(1e-6))[1] - 1e6) < 1,
		"Trigintaduonions.runSelfTests: regression: inverse rejected a vector of norm 1e-6"
	)
	-- 3. near-antipodal slerp must follow b's true direction, not an arbitrary one
	do
		local sA = Trigintaduonions.normalize(Trigintaduonions.new(1, 1))
		local sPerp = Trigintaduonions.normalize(Trigintaduonions.new(-1, 1))
		local delta = 5e-7
		local sB = Trigintaduonions.add(
			Trigintaduonions.scale(sA, -math.cos(delta)),
			Trigintaduonions.scale(sPerp, math.sin(delta))
		)
		assert(
			Trigintaduonions.approxEq(Trigintaduonions.slerp(sA, sB, 0.5), sPerp, 1e-6),
			"Trigintaduonions.runSelfTests: regression: near-antipodal slerp midpoint left the a-b plane"
		)
	end
	-- 4. tiny basis vectors are not zero divisors: (1e-6*e1)*(1e-6*e2) = 1e-12*e3 /= 0
	assert(
		not Trigintaduonions.areZeroDivisors(
			Trigintaduonions.scale(Trigintaduonions.basis(1), 1e-6),
			Trigintaduonions.scale(Trigintaduonions.basis(2), 1e-6)
		),
		"Trigintaduonions.runSelfTests: regression: areZeroDivisors lied about tiny basis vectors"
	)
	-- 5. log must keep the branch sign: log(-1 - 1e-12*e1) ~= -pi*e1, not +pi*e1
	assert(
		Trigintaduonions.log(Trigintaduonions.new(-1, -1e-12))[2] < 0,
		"Trigintaduonions.runSelfTests: regression: log flipped the branch sign for a tiny negative imaginary part"
	)
	-- Bonus: 0^0 is undefined, not the identity
	assert(
		not pcall(Trigintaduonions.pow, Trigintaduonions.new(), 0),
		"Trigintaduonions.runSelfTests: regression: pow(0, 0) silently returned the identity"
	)

	-- Regression checks for the five intended traps:
	-- User trap 1: antipodal fallback with a zero component (aUnit[minIdx] == 0).
	-- a = e1 has a zero real part; -a is exactly antipodal. The midpoint must be
	-- a unit vector orthogonal to a (the first zero component gives e0).
	do
		local sA = Trigintaduonions.basis(1)
		local sB = Trigintaduonions.scale(sA, -1)
		local mid = Trigintaduonions.slerp(sA, sB, 0.5)
		assert(
			Trigintaduonions.approxEq(mid, Trigintaduonions.basis(0), 1e-9),
			"Trigintaduonions.runSelfTests: regression: antipodal slerp with a zero component did not pick e0"
		)
		assert(
			math.abs(Trigintaduonions.norm(mid) - 1) < 1e-9,
			"Trigintaduonions.runSelfTests: regression: antipodal slerp midpoint is not unit"
		)
		assert(
			math.abs(Trigintaduonions.dot(mid, sA)) < 1e-9,
			"Trigintaduonions.runSelfTests: regression: antipodal slerp midpoint is not orthogonal to a"
		)
		-- a = (e0+e1)/sqrt(2), b = -a exactly; midpoint must be e2 (first zero component).
		local sA2 = Trigintaduonions.normalize(Trigintaduonions.new(1, 1))
		local mid2 = Trigintaduonions.slerp(sA2, Trigintaduonions.scale(sA2, -1), 0.5)
		assert(
			Trigintaduonions.approxEq(mid2, Trigintaduonions.basis(2), 1e-9),
			"Trigintaduonions.runSelfTests: regression: antipodal slerp did not pick the first zero component"
		)
	end
	-- User trap 2: slerp must validate t in [0, 1] and return endpoints exactly.
	do
		local sA = Trigintaduonions.normalize(Trigintaduonions.new(1, 1))
		local sB = Trigintaduonions.normalize(Trigintaduonions.new(1, -1))
		local nan = 0 / 0
		assert(not pcall(Trigintaduonions.slerp, sA, sB, -0.1), "Trigintaduonions.runSelfTests: regression: slerp accepted t < 0")
		assert(not pcall(Trigintaduonions.slerp, sA, sB, 1.5), "Trigintaduonions.runSelfTests: regression: slerp accepted t > 1")
		assert(not pcall(Trigintaduonions.slerp, sA, sB, nan), "Trigintaduonions.runSelfTests: regression: slerp accepted t = NaN")
		assert(not pcall(Trigintaduonions.slerp, sA, sB, math.huge), "Trigintaduonions.runSelfTests: regression: slerp accepted t = inf")
		assert(
			Trigintaduonions.approxEq(Trigintaduonions.slerp(sA, sB, 0), sA, 1e-12),
			"Trigintaduonions.runSelfTests: regression: slerp(a, b, 0) is not a"
		)
		assert(
			Trigintaduonions.approxEq(Trigintaduonions.slerp(sA, sB, 1), sB, 1e-12),
			"Trigintaduonions.runSelfTests: regression: slerp(a, b, 1) is not b"
		)
		assert(
			Trigintaduonions.approxEq(Trigintaduonions.slerp(sA, sA, 0.5), sA, 1e-12),
			"Trigintaduonions.runSelfTests: regression: slerp(a, a, 0.5) is not a"
		)
		-- Small-theta path still interpolates inside [0, 1] and stays unit.
		local near = Trigintaduonions.normalize(Trigintaduonions.new(1, 1 + 1e-10))
		local mid = Trigintaduonions.slerp(sA, near, 0.5)
		assert(
			math.abs(Trigintaduonions.norm(mid) - 1) < 1e-9,
			"Trigintaduonions.runSelfTests: regression: small-theta slerp midpoint is not unit"
		)
	end
	-- User trap 3: fromArray must copy and validate; new must validate too.
	do
		local arr: { [number]: number } = {}
		for i = 1, 32 do
			arr[i] = i * 0.5
		end
		local v = Trigintaduonions.fromArray(arr)
		arr[1] = 999
		assert(v[1] == 0.5, "Trigintaduonions.runSelfTests: regression: fromArray adopted the input table instead of copying it")
		assert(not rawequal(v, arr), "Trigintaduonions.runSelfTests: regression: fromArray returned the input table itself")
		assert(not pcall(Trigintaduonions.fromArray, { 1, 2 }), "Trigintaduonions.runSelfTests: regression: fromArray accepted 2 components")
		local tooMany: { [number]: number } = {}
		for i = 1, 33 do
			tooMany[i] = 1
		end
		assert(not pcall(Trigintaduonions.fromArray, tooMany), "Trigintaduonions.runSelfTests: regression: fromArray accepted 33 components")
		local withString: { [number]: any } = {}
		for i = 1, 32 do
			withString[i] = 1
		end
		withString[5] = "x"
		assert(not pcall(Trigintaduonions.fromArray, withString), "Trigintaduonions.runSelfTests: regression: fromArray accepted a string component")
		local withNaN: { [number]: number } = {}
		for i = 1, 32 do
			withNaN[i] = 1
		end
		withNaN[7] = 0 / 0
		assert(not pcall(Trigintaduonions.fromArray, withNaN), "Trigintaduonions.runSelfTests: regression: fromArray accepted NaN")
		local withInf: { [number]: number } = {}
		for i = 1, 32 do
			withInf[i] = 1
		end
		withInf[9] = math.huge
		assert(not pcall(Trigintaduonions.fromArray, withInf), "Trigintaduonions.runSelfTests: regression: fromArray accepted inf")
		local withExtraKey: { [number]: number } = {}
		for i = 1, 32 do
			withExtraKey[i] = 1
		end
		withExtraKey[33] = 1
		assert(not pcall(Trigintaduonions.fromArray, withExtraKey), "Trigintaduonions.runSelfTests: regression: fromArray accepted an out-of-range key")
		-- new(): too many varargs, non-finite values, extra table keys, sparse tables.
		assert(
			not pcall(Trigintaduonions.new, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33),
			"Trigintaduonions.runSelfTests: regression: new accepted 33 varargs"
		)
		assert(not pcall(Trigintaduonions.new, 0 / 0), "Trigintaduonions.runSelfTests: regression: new accepted NaN")
		assert(not pcall(Trigintaduonions.new, "x"), "Trigintaduonions.runSelfTests: regression: new accepted a string")
		assert(not pcall(Trigintaduonions.new, { [1] = 1, [33] = 2 }), "Trigintaduonions.runSelfTests: regression: new accepted an out-of-range table key")
		local sparse = Trigintaduonions.new({ [1] = 1, [3] = 3 })
		assert(sparse[1] == 1 and sparse[2] == 0 and sparse[3] == 3, "Trigintaduonions.runSelfTests: regression: new mishandled a sparse table")
	end
	-- User trap 4: pow must validate p and never return the shared identity.
	do
		local x = Trigintaduonions.new(2, 1)
		local nan = 0 / 0
		assert(not pcall(Trigintaduonions.pow, x, nan), "Trigintaduonions.runSelfTests: regression: pow accepted p = NaN")
		assert(not pcall(Trigintaduonions.pow, x, math.huge), "Trigintaduonions.runSelfTests: regression: pow accepted p = +inf")
		assert(not pcall(Trigintaduonions.pow, x, -math.huge), "Trigintaduonions.runSelfTests: regression: pow accepted p = -inf")
		assert(not pcall(Trigintaduonions.pow, x, 2 ^ 53), "Trigintaduonions.runSelfTests: regression: pow accepted an integer exponent >= 2^53")
		local r0 = Trigintaduonions.pow(x, -0)
		assert(
			Trigintaduonions.approxEq(r0, Trigintaduonions.identity, 0),
			"Trigintaduonions.runSelfTests: regression: pow(x, -0) is not the identity"
		)
		assert(not rawequal(r0, Trigintaduonions.identity), "Trigintaduonions.runSelfTests: regression: pow(x, 0) returned the shared identity table")
		r0[1] = 5
		assert(Trigintaduonions.identity[1] == 1, "Trigintaduonions.runSelfTests: regression: mutating pow(x, 0) corrupted the shared identity")
		assert(
			Trigintaduonions.approxEq(
				Trigintaduonions.pow(x, 0.5),
				Trigintaduonions.exp(Trigintaduonions.scale(Trigintaduonions.log(x), 0.5)),
				1e-9
			),
			"Trigintaduonions.runSelfTests: regression: fractional pow diverged from exp(p*log(x))"
		)
		assert(
			Trigintaduonions.approxEq(
				Trigintaduonions.pow(x, -2),
				Trigintaduonions.mul(Trigintaduonions.inverse(x), Trigintaduonions.inverse(x)),
				1e-9
			),
			"Trigintaduonions.runSelfTests: regression: pow(x, -2) is not inverse(x)^2"
		)
	end
	-- User trap 5: NaN/inf must throw at every scalar/vector entry point.
	do
		local x = Trigintaduonions.new(1, 2)
		local nan = 0 / 0
		assert(not pcall(Trigintaduonions.divScalar, x, math.huge), "Trigintaduonions.runSelfTests: regression: divScalar accepted k = inf")
		assert(not pcall(Trigintaduonions.divScalar, x, nan), "Trigintaduonions.runSelfTests: regression: divScalar accepted k = NaN")
		assert(not pcall(Trigintaduonions.divScalar, x, 0), "Trigintaduonions.runSelfTests: regression: divScalar accepted k = 0")
		assert(not pcall(Trigintaduonions.scale, x, math.huge), "Trigintaduonions.runSelfTests: regression: scale accepted k = inf")
		assert(not pcall(Trigintaduonions.scale, x, nan), "Trigintaduonions.runSelfTests: regression: scale accepted k = NaN")
		assert(not pcall(Trigintaduonions.exp, Trigintaduonions.new(1000)), "Trigintaduonions.runSelfTests: regression: exp(1000) silently overflowed")
		-- Scaled norm: normalizing a huge-but-finite vector must work, not overflow.
		local big = Trigintaduonions.new(1e200, 1e200)
		local nbig = Trigintaduonions.normalize(big)
		assert(math.abs(Trigintaduonions.norm(nbig) - 1) < 1e-9, "Trigintaduonions.runSelfTests: regression: normalize failed on a 1e200 vector")
		assert(
			math.abs(Trigintaduonions.norm(big) - 1e200 * math.sqrt(2)) < 1e184,
			"Trigintaduonions.runSelfTests: regression: norm overflowed on a 1e200 vector"
		)
		-- fromBuffer must reject NaN components; toBuffer round-trips finite values.
		local buf = Trigintaduonions.toBuffer(x)
		buffer.writef64(buf, 0, nan)
		assert(not pcall(Trigintaduonions.fromBuffer, buf, 0), "Trigintaduonions.runSelfTests: regression: fromBuffer accepted a NaN component")
		assert(
			Trigintaduonions.approxEq(Trigintaduonions.fromBuffer(Trigintaduonions.toBuffer(x)), x, 0),
			"Trigintaduonions.runSelfTests: regression: buffer round-trip changed a value"
		)
	end
	-- Extra audit regressions:
	-- approxEq must reject a NaN, infinite, or negative eps (a NaN eps used to make everything "equal").
	do
		local qa = Trigintaduonions.new(1)
		local nan = 0 / 0
		assert(not pcall(Trigintaduonions.approxEq, qa, qa, nan), "Trigintaduonions.runSelfTests: regression: approxEq accepted eps = NaN")
		assert(not pcall(Trigintaduonions.approxEq, qa, qa, -1), "Trigintaduonions.runSelfTests: regression: approxEq accepted eps < 0")
		assert(not pcall(Trigintaduonions.approxEq, qa, qa, math.huge), "Trigintaduonions.runSelfTests: regression: approxEq accepted eps = inf")
	end
	-- The shared identity is frozen, and the Into variants refuse it as a destination.
	do
		if table.isfrozen then
			assert(table.isfrozen(Trigintaduonions.identity :: any), "Trigintaduonions.runSelfTests: regression: the shared identity is not frozen")
			assert(
				not pcall(function()
					Trigintaduonions.identity[1] = 5
				end),
				"Trigintaduonions.runSelfTests: regression: the shared identity is mutable"
			)
			assert(Trigintaduonions.identity[1] == 1, "Trigintaduonions.runSelfTests: regression: the shared identity was mutated")
		end
		local qa = Trigintaduonions.new(1)
		assert(
			not pcall(Trigintaduonions.addInto, Trigintaduonions.identity, qa, qa),
			"Trigintaduonions.runSelfTests: regression: addInto accepted the shared identity as dest"
		)
		assert(
			not pcall(Trigintaduonions.mulInto, Trigintaduonions.identity, qa, qa),
			"Trigintaduonions.runSelfTests: regression: mulInto accepted the shared identity as dest"
		)
	end
	-- The ALLOCATING mul/add must reject a hand-built non-finite vector
	-- (constructors can no longer make one). The Into variants deliberately
	-- do not: see the fast-path checks in the Point 2 block below.
	do
		local badTable = table.create(DIM, 0)
		badTable[1] = 0 / 0
		local bad = (setmetatable(badTable, Trigintaduonions) :: any) :: Trigintaduonion
		local qa = Trigintaduonions.new(1)
		assert(not pcall(Trigintaduonions.mul, bad, qa), "Trigintaduonions.runSelfTests: regression: mul accepted a NaN vector")
		assert(not pcall(Trigintaduonions.add, bad, qa), "Trigintaduonions.runSelfTests: regression: add accepted a NaN vector")
	end
end

-- Operator tests must run after the metamethods above are assigned: the
-- self-test block runs before them, so `a / b` there would not go through __div.
do
	-- __div with a vector divisor must throw with the documented message.
	local qa = Trigintaduonions.new(2)
	local qb = Trigintaduonions.new(1)
	assert(
		not pcall(function()
			local _ = (qa :: any) / (qb :: any)
		end),
		"Trigintaduonions.runSelfTests: regression: a / b did not throw for a vector divisor"
	)
	assert(
		Trigintaduonions.approxEq(qa / 2, Trigintaduonions.new(1), 0),
		"Trigintaduonions.runSelfTests: regression: a / 2 is not divScalar(a, 2)"
	)
	-- __add / __sub / __mul / __unm route through the validated functions.
	assert(
		Trigintaduonions.approxEq(qa + qb, Trigintaduonions.new(3), 0),
		"Trigintaduonions.runSelfTests: regression: a + b is not add(a, b)"
	)
	assert(
		Trigintaduonions.approxEq(qa - qb, Trigintaduonions.new(1), 0),
		"Trigintaduonions.runSelfTests: regression: a - b is not sub(a, b)"
	)
	assert(
		Trigintaduonions.approxEq(2 * qb, Trigintaduonions.new(2), 0),
		"Trigintaduonions.runSelfTests: regression: 2 * b is not scale(b, 2)"
	)
	assert(
		Trigintaduonions.approxEq(-qb, Trigintaduonions.new(-1), 0),
		"Trigintaduonions.runSelfTests: regression: -b is not scale(b, -1)"
	)
	assert(
		not pcall(function()
			-- A NaN scalar must throw through __mul -> scale, not make a NaN vector.
			local _ = qa * (0 / 0)
		end),
		"Trigintaduonions.runSelfTests: regression: a * NaN did not throw"
	)
end

	-- Point 1 (reciprocal scaling): normalize/inverse at ~1e308 and at subnormal norms.
	do
		local huge1 = Trigintaduonions.new(1e308)
		local nh1 = Trigintaduonions.normalize(huge1)
		assert(
			Trigintaduonions.approxEq(nh1, Trigintaduonions.basis(0), 1e-9),
			"Trigintaduonions.runSelfTests: regression: normalize failed at norm 1e308"
		)
		local huge2 = Trigintaduonions.new(1e308, 1e308)
		local nh2 = Trigintaduonions.normalize(huge2)
		local invSqrt2 = 1 / math.sqrt(2)
		assert(
			math.abs(nh2[1] - invSqrt2) < 1e-9 and math.abs(nh2[2] - invSqrt2) < 1e-9,
			"Trigintaduonions.runSelfTests: regression: normalize(1e308, 1e308) lost precision"
		)
		local ih1 = Trigintaduonions.inverse(huge1)
		assert(
			Trigintaduonions.approxEq(Trigintaduonions.mul(ih1, huge1), Trigintaduonions.identity, 1e-9),
			"Trigintaduonions.runSelfTests: regression: inverse failed at norm 1e308"
		)
		local ih2 = Trigintaduonions.inverse(huge2)
		assert(
			Trigintaduonions.approxEq(Trigintaduonions.mul(ih2, huge2), Trigintaduonions.identity, 1e-9),
			"Trigintaduonions.runSelfTests: regression: inverse failed at norm 1e308*sqrt(2)"
		)
		-- Subnormal norms: normalize returns a unit vector; inverse throws
		-- (the true inverse overflows the double range).
		local sub1 = Trigintaduonions.new(5e-324)
		local nsub = Trigintaduonions.normalize(sub1)
		assert(
			Trigintaduonions.approxEq(nsub, Trigintaduonions.basis(0), 0),
			"Trigintaduonions.runSelfTests: regression: normalize failed at subnormal norm 5e-324"
		)
		local sub2 = Trigintaduonions.new(1e-320, 0)
		local nsub2 = Trigintaduonions.normalize(sub2)
		assert(
			Trigintaduonions.approxEq(nsub2, Trigintaduonions.basis(0), 0),
			"Trigintaduonions.runSelfTests: regression: normalize failed at subnormal norm 1e-320"
		)
		assert(
			not pcall(Trigintaduonions.inverse, sub1),
			"Trigintaduonions.runSelfTests: regression: inverse returned inf/NaN for a subnormal norm instead of throwing"
		)
		assert(
			not pcall(Trigintaduonions.inverse, sub2),
			"Trigintaduonions.runSelfTests: regression: inverse returned inf/NaN for a subnormal norm instead of throwing"
		)
		-- normalizeInto (fast path) agrees with normalize at both extremes.
		local destHuge = Trigintaduonions.new()
		Trigintaduonions.normalizeInto(destHuge, huge2)
		assert(
			Trigintaduonions.approxEq(destHuge, nh2, 1e-9),
			"Trigintaduonions.runSelfTests: regression: normalizeInto disagrees with normalize at 1e308"
		)
		local destSub = Trigintaduonions.new()
		Trigintaduonions.normalizeInto(destSub, sub1)
		assert(
			Trigintaduonions.approxEq(destSub, Trigintaduonions.basis(0), 0),
			"Trigintaduonions.runSelfTests: regression: normalizeInto failed at subnormal norm"
		)
		-- log at huge magnitude keeps the imaginary part (the old k underflowed to 0).
		local logHuge = Trigintaduonions.log(Trigintaduonions.new(1e308, 1e308))
		assert(
			math.abs(logHuge[1] - math.log(1e308 * math.sqrt(2))) < 1e-9,
			"Trigintaduonions.runSelfTests: regression: log real part wrong at huge magnitude"
		)
		assert(
			logHuge[2] > 0.7 and logHuge[2] < 0.8,
			"Trigintaduonions.runSelfTests: regression: log imaginary part lost at huge magnitude"
		)
	end
	-- Point 2 (validation tiers): toggle, constructors-always-validate, Into fast path.
	do
		assert(
			Trigintaduonions.isValidationEnabled(),
			"Trigintaduonions.runSelfTests: regression: validation should be on inside runSelfTests"
		)
		Trigintaduonions.setValidationEnabled(false)
		assert(
			not Trigintaduonions.isValidationEnabled(),
			"Trigintaduonions.runSelfTests: regression: setValidationEnabled(false) did not stick"
		)
		-- With validation off, allocating add no longer throws on a NaN input.
		local badTable2 = table.create(DIM, 0)
		badTable2[1] = 0 / 0
		local bad2 = (setmetatable(badTable2, Trigintaduonions) :: any) :: Trigintaduonion
		local q2 = Trigintaduonions.new(1)
		assert(
			pcall(Trigintaduonions.add, bad2, q2),
			"Trigintaduonions.runSelfTests: regression: validation toggle did not disable input checks"
		)
		-- Constructors still validate with the toggle off (trust boundary).
		assert(
			not pcall(Trigintaduonions.new, 0 / 0),
			"Trigintaduonions.runSelfTests: regression: new() skipped validation with toggle off"
		)
		local nanArr: { [number]: number } = {}
		for i = 1, 32 do
			nanArr[i] = 1
		end
		nanArr[3] = 0 / 0
		assert(
			not pcall(Trigintaduonions.fromArray, nanArr),
			"Trigintaduonions.runSelfTests: regression: fromArray skipped validation with toggle off"
		)
		Trigintaduonions.setValidationEnabled(true)
		assert(
			Trigintaduonions.isValidationEnabled(),
			"Trigintaduonions.runSelfTests: regression: setValidationEnabled(true) did not stick"
		)
		assert(
			not pcall(Trigintaduonions.add, bad2, q2),
			"Trigintaduonions.runSelfTests: regression: re-enabling validation did not restore checks"
		)
		-- Into variants are the unchecked fast path even with validation on:
		-- they propagate a NaN input instead of throwing.
		local intoDest = Trigintaduonions.new()
		assert(
			pcall(Trigintaduonions.addInto, intoDest, bad2, q2),
			"Trigintaduonions.runSelfTests: regression: addInto validated inputs (fast path must not)"
		)
		assert(
			intoDest[1] ~= intoDest[1],
			"Trigintaduonions.runSelfTests: regression: addInto did not propagate the NaN input"
		)
		-- ... but Into variants still agree with the allocating versions on finite inputs.
		local finA = Trigintaduonions.new(1, 2)
		local finB = Trigintaduonions.new(3, 4)
		local dest2 = Trigintaduonions.new()
		Trigintaduonions.addInto(dest2, finA, finB)
		assert(
			Trigintaduonions.approxEq(dest2, Trigintaduonions.add(finA, finB), 0),
			"Trigintaduonions.runSelfTests: regression: addInto disagrees with add"
		)
		Trigintaduonions.mulInto(dest2, finA, finB)
		assert(
			Trigintaduonions.approxEq(dest2, Trigintaduonions.mul(finA, finB), 0),
			"Trigintaduonions.runSelfTests: regression: mulInto disagrees with mul"
		)
		Trigintaduonions.normalizeInto(dest2, finA)
		assert(
			Trigintaduonions.approxEq(dest2, Trigintaduonions.normalize(finA), 0),
			"Trigintaduonions.runSelfTests: regression: normalizeInto disagrees with normalize"
		)
	end
	end)
	validationEnabled = previousValidation
	if not ok then
		error(err, 0)
	end
	return true
end

if RUN_SELF_TESTS_ON_REQUIRE then
	Trigintaduonions.runSelfTests()
end

-- Freeze the module table itself now that every field and metamethod is set.
-- Reads (method lookup, identity access) still work on a frozen table.
if table.freeze then
	table.freeze(Trigintaduonions)
end

return Trigintaduonions
