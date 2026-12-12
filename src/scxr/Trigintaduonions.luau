--!strict
-- Trigintaduonions (32D hypercomplex numbers) by CRIMOFD (MIT License).
--[[
 dont edit past this point UNLESS! you have a PHD in abstract algebra/hypercomplex numbers and are a professional mathematician or physicist with a strong background in hypercomplex algebras and their applications.
This is a highly specialized mathematical library
delivered by your dearest friend crimo :D
]]
local DIM = 32 -- if you change this, you must also change the SIGN table below and the buffer size constants.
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
		t[i] = v + 0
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
		t[i] = s + 0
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
		t[i] = d + 0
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
		t[i] = v + 0
	end

	return make(t)
end

function Trigintaduonions.divScalar(x: Trigintaduonion, k: number): Trigintaduonion
	checkFiniteVector(x, "Trigintaduonions.divScalar: x")
	checkFiniteNumber(k, "Trigintaduonions.divScalar: k")
	assert(k ~= 0, "Trigintaduonions.divScalar: cannot divide a trigintaduonion by zero")
	local t = table.create(DIM, 0)

	for i = 1, DIM do
		local v = x[i] / k
		checkFiniteNumber(v, "Trigintaduonions.divScalar: result")
		t[i] = v + 0
	end

	return make(t)
end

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
	assertAllFinite(t, "Trigintaduonions.fromBuffer: result")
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

	checkAllFinite(t, "Trigintaduonions.mul: result")

	return make(t)
end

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
		t[i] = components[i] + 0
	end
	return make(t)
end

function Trigintaduonions.fromArrayAdopt(components: { number }): Trigintaduonion
	assert(typeof(components) == "table", "Trigintaduonions.fromArrayAdopt: expects a table of 32 numbers")
	return make(components)
end

local MUL_SCRATCH: { number } = table.create(DIM, 0)

function Trigintaduonions.copyInto(dest: Trigintaduonion, src: Trigintaduonion): Trigintaduonion
	assertWritableDest(dest, "copyInto")
	for i = 1, DIM do
		dest[i] = src[i]
	end

	return dest
end

function Trigintaduonions.addInto(dest: Trigintaduonion, a: Trigintaduonion, b: Trigintaduonion): Trigintaduonion
	assertWritableDest(dest, "addInto")
	for i = 1, DIM do
		dest[i] = a[i] + b[i] + 0
	end

	return dest
end

function Trigintaduonions.subInto(dest: Trigintaduonion, a: Trigintaduonion, b: Trigintaduonion): Trigintaduonion
	assertWritableDest(dest, "subInto")
	for i = 1, DIM do
		dest[i] = a[i] - b[i] + 0
	end

	return dest
end

function Trigintaduonions.scaleInto(dest: Trigintaduonion, x: Trigintaduonion, k: number): Trigintaduonion
	assertWritableDest(dest, "scaleInto")
	assert(typeof(k) == "number" and k == k and k ~= math.huge and k ~= -math.huge, "Trigintaduonions.scaleInto: k must be a finite number")
	for i = 1, DIM do
		dest[i] = x[i] * k + 0
	end

	return dest
end

function Trigintaduonions.mulInto(dest: Trigintaduonion, a: Trigintaduonion, b: Trigintaduonion): Trigintaduonion
	assertWritableDest(dest, "mulInto")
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

	return sum
end

function Trigintaduonions.normSq(x: Trigintaduonion): number
	checkFiniteVector(x, "Trigintaduonions.normSq: x")
	local sum = 0

	for i = 1, DIM do
		sum += x[i] * x[i]
	end

	return sum
end

function Trigintaduonions.norm(x: Trigintaduonion): number
	checkFiniteVector(x, "Trigintaduonions.norm: x")
	return normUnchecked(x)
end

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
	return Trigintaduonions.sub(a, Trigintaduonions.projection(a, b))
end

function Trigintaduonions.conjugate(x: Trigintaduonion): Trigintaduonion
	checkFiniteVector(x, "Trigintaduonions.conjugate: x")
	local t = table.create(DIM, 0)
	t[1] = x[1]

	for i = 2, DIM do
		t[i] = 0 - x[i]
	end

	return make(t)
end

function Trigintaduonions.normalize(x: Trigintaduonion): Trigintaduonion
	checkFiniteVector(x, "Trigintaduonions.normalize: x")
	local m, s = scaledNormParts(x)
	assert(m ~= 0, "Trigintaduonions.normalize: cannot normalize a zero trigintaduonion")
	local n = m * s
	if math.abs(n - 1) <= NORM_UNIT_BAND then
		local u = table.create(DIM, 0)
		for i = 1, DIM do
			u[i] = x[i] + 0
		end
		return make(u)
	end
	local t = table.create(DIM, 0)
	for i = 1, DIM do
		t[i] = (x[i] / m) / s + 0
	end
	checkAllFinite(t, "Trigintaduonions.normalize: result")
	return make(t)
end

function Trigintaduonions.normalizeInto(dest: Trigintaduonion, x: Trigintaduonion): Trigintaduonion
	assertWritableDest(dest, "normalizeInto")
	local m, s = scaledNormParts(x)
	assert(m ~= 0, "Trigintaduonions.normalizeInto: cannot normalize a zero trigintaduonion")
	local n = m * s
	if math.abs(n - 1) <= NORM_UNIT_BAND then
		for i = 1, DIM do
			dest[i] = x[i] + 0
		end
		return dest
	end
	for i = 1, DIM do
		dest[i] = (x[i] / m) / s + 0
	end
	return dest
end

function Trigintaduonions.inverse(x: Trigintaduonion): Trigintaduonion
	checkFiniteVector(x, "Trigintaduonions.inverse: x")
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
		assert(v == v and v ~= math.huge and v ~= -math.huge, "Trigintaduonions.inverse: overflow: |x| too small for a finite inverse")
		t[i] = v + 0
	end
	return make(t)
end

function Trigintaduonions.isZero(x: Trigintaduonion): boolean
	return Trigintaduonions.norm(x) == 0
end

function Trigintaduonions.pow(x: Trigintaduonion, p: number): Trigintaduonion
	checkFiniteVector(x, "Trigintaduonions.pow: x")
	checkFiniteNumber(p, "Trigintaduonions.pow: p")

	if p == 0 then
		assert(Trigintaduonions.norm(x) ~= 0, "Trigintaduonions.pow: 0^0 is undefined")
		return freshIdentity()
	end

	if p ~= math.floor(p) then
		return Trigintaduonions.exp(Trigintaduonions.scale(Trigintaduonions.log(x), p))
	end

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

		n = n // 2
		if n > 0 then
			base = Trigintaduonions.mul(base, base)
		end
	end

	return result
end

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
		local t = table.create(DIM, 0)
		for i = 1, DIM do
			t[i] = x[i]
		end
		return make(t)
	end
	local m = Trigintaduonions.norm(x)
	assert(m ~= math.huge, "powInteger: norm overflows the double range")
	local m2 = m * m
	assert(m2 ~= math.huge, "powInteger: |x|^2 overflows the double range")
	local a2 = 2 * x[1]
	local pPrev = freshIdentity()
	local pCurrT = table.create(DIM, 0)
	for i = 1, DIM do
		pCurrT[i] = x[i]
	end
	local pCurr = make(pCurrT)
	for _k = 2, n do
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
	checkFiniteNumber(ea, "Trigintaduonions.exp: real part")
	local t = table.create(DIM, 0)

	if vNorm < TOL.expSmall then
		t[1] = ea
		for i = 2, DIM do
			t[i] = ea * x[i] + 0
		end
	else
		t[1] = ea * math.cos(vNorm)

		local k = ea * (math.sin(vNorm) / vNorm)
		for i = 2, DIM do
			t[i] = x[i] * k + 0
		end
	end
	checkAllFinite(t, "Trigintaduonions.exp: result")
	return make(t)
end

function Trigintaduonions.log(x: Trigintaduonion): Trigintaduonion
	checkFiniteVector(x, "Trigintaduonions.log: x")
	local m, s = scaledNormParts(x)
	assert(m ~= 0, "Trigintaduonions.log: is undefined for zero")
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
		if a < 0 or (a == 0 and 1 / a == -math.huge) then
			t[2] = math.pi
		end

		checkAllFinite(t, "Trigintaduonions.log: result")
		return make(t)
	end
	for i = 2, DIM do
		t[i] = ((x[i] / m) / vScaled) * theta + 0
	end

	checkAllFinite(t, "Trigintaduonions.log: result")
	return make(t)
end
function Trigintaduonions.sqrt(x: Trigintaduonion): Trigintaduonion
	checkFiniteVector(x, "x")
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
		if a > 0 then
			t[1] = sqrtC
		else
			t[2] = sqrtC
		end
		checkAllFinite(t, "sqrt result")
		return make(t)
	end
	local s: number
	if a >= 0 then
		s = math.sqrt((m + a) / 2)
	else
		s = r / math.sqrt(2 * (m - a))
	end

	t[1] = s * sqrtC
	local twoS = 2 * s
	for i = 2, DIM do
		t[i] = (x[i] / c / twoS) * sqrtC
	end
	checkAllFinite(t, "sqrt result")
	return make(t)
end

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
		local candidate = Trigintaduonions.sub(
			Trigintaduonions.basis(bestIdx - 1),
			Trigintaduonions.scale(aUnit, aUnit[bestIdx])
		)
		local candidateNorm = Trigintaduonions.norm(candidate)
		assert(candidateNorm == candidateNorm, "Trigintaduonions.antipodalDirection: slerp: non-finite orthogonal candidate")
		assert(candidateNorm ~= math.huge, "Trigintaduonions.antipodalDirection: slerp: orthogonal candidate overflows")
		if candidateNorm >= 0.5 then
			local t = table.create(DIM, 0)
			for i = 1, DIM do
				t[i] = candidate[i] / candidateNorm
			end
			return make(t)
		end
	end
	error("Trigintaduonions.antipodalDirection: slerp: could not find an orthogonal direction for an antipodal pair")
end

function Trigintaduonions.slerp(a: Trigintaduonion, b: Trigintaduonion, t: number): Trigintaduonion
	checkFiniteVector(a, "Trigintaduonions.slerp: a")
	checkFiniteVector(b, "Trigintaduonions.slerp: b")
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
	local perp = Trigintaduonions.sub(bUnit, Trigintaduonions.scale(aUnit, cosine))
	local perpNorm = Trigintaduonions.norm(perp)
	local theta = math.atan2(perpNorm, cosine)

	if theta < TOL.slerpSmall then
		local blended = Trigintaduonions.add(aUnit, Trigintaduonions.scale(Trigintaduonions.sub(bUnit, aUnit), t))
		return Trigintaduonions.normalize(blended)
	end
	local perpUnit: Trigintaduonion
	local thetaEff = theta
	if perpNorm >= TOL.perp then
		local unit = table.create(DIM, 0)
		for i = 1, DIM do
			unit[i] = perp[i] / perpNorm
		end
		perpUnit = make(unit)
	else
		perpUnit = antipodalDirection(aUnit)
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

function Trigintaduonions.toArray(x: Trigintaduonion): { number }
	checkFiniteVector(x, "Trigintaduonions.toArray: x")
	local t = table.create(DIM, 0)
	for i = 1, DIM do
		t[i] = x[i] + 0
	end
	return t
end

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
	if Trigintaduonions.norm(a) == 0 then
		return false
	end
	if Trigintaduonions.norm(b) == 0 then
		return false
	end
	local product = Trigintaduonions.mul(Trigintaduonions.normalize(a), Trigintaduonions.normalize(b))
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

	assert(
		Trigintaduonions.approxEq(
			Trigintaduonions.exp(Trigintaduonions.new(0, 2e-5)),
			Trigintaduonions.new(1, 2e-5),
			1e-9
		),
		"Trigintaduonions.runSelfTests: regression: exp discarded a 2e-5 imaginary part"
	)
	assert(
		math.abs(Trigintaduonions.inverse(Trigintaduonions.new(1e-6))[1] - 1e6) < 1,
		"Trigintaduonions.runSelfTests: regression: inverse rejected a vector of norm 1e-6"
	)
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
	assert(
		not Trigintaduonions.areZeroDivisors(
			Trigintaduonions.scale(Trigintaduonions.basis(1), 1e-6),
			Trigintaduonions.scale(Trigintaduonions.basis(2), 1e-6)
		),
		"Trigintaduonions.runSelfTests: regression: areZeroDivisors lied about tiny basis vectors"
	)
	assert(
		Trigintaduonions.log(Trigintaduonions.new(-1, -1e-12))[2] < 0,
		"Trigintaduonions.runSelfTests: regression: log flipped the branch sign for a tiny negative imaginary part"
	)
	assert(
		not pcall(Trigintaduonions.pow, Trigintaduonions.new(), 0),
		"Trigintaduonions.runSelfTests: regression: pow(0, 0) silently returned the identity"
	)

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
		local sA2 = Trigintaduonions.normalize(Trigintaduonions.new(1, 1))
		local mid2 = Trigintaduonions.slerp(sA2, Trigintaduonions.scale(sA2, -1), 0.5)
		assert(
			Trigintaduonions.approxEq(mid2, Trigintaduonions.basis(2), 1e-9),
			"Trigintaduonions.runSelfTests: regression: antipodal slerp did not pick the first zero component"
		)
	end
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
		local near = Trigintaduonions.normalize(Trigintaduonions.new(1, 1 + 1e-10))
		local mid = Trigintaduonions.slerp(sA, near, 0.5)
		assert(
			math.abs(Trigintaduonions.norm(mid) - 1) < 1e-9,
			"Trigintaduonions.runSelfTests: regression: small-theta slerp midpoint is not unit"
		)
	end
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
	do
		local x = Trigintaduonions.new(1, 2)
		local nan = 0 / 0
		assert(not pcall(Trigintaduonions.divScalar, x, math.huge), "Trigintaduonions.runSelfTests: regression: divScalar accepted k = inf")
		assert(not pcall(Trigintaduonions.divScalar, x, nan), "Trigintaduonions.runSelfTests: regression: divScalar accepted k = NaN")
		assert(not pcall(Trigintaduonions.divScalar, x, 0), "Trigintaduonions.runSelfTests: regression: divScalar accepted k = 0")
		assert(not pcall(Trigintaduonions.scale, x, math.huge), "Trigintaduonions.runSelfTests: regression: scale accepted k = inf")
		assert(not pcall(Trigintaduonions.scale, x, nan), "Trigintaduonions.runSelfTests: regression: scale accepted k = NaN")
		assert(not pcall(Trigintaduonions.exp, Trigintaduonions.new(1000)), "Trigintaduonions.runSelfTests: regression: exp(1000) silently overflowed")
		local big = Trigintaduonions.new(1e200, 1e200)
		local nbig = Trigintaduonions.normalize(big)
		assert(math.abs(Trigintaduonions.norm(nbig) - 1) < 1e-9, "Trigintaduonions.runSelfTests: regression: normalize failed on a 1e200 vector")
		assert(
			math.abs(Trigintaduonions.norm(big) - 1e200 * math.sqrt(2)) < 1e184,
			"Trigintaduonions.runSelfTests: regression: norm overflowed on a 1e200 vector"
		)
		local buf = Trigintaduonions.toBuffer(x)
		buffer.writef64(buf, 0, nan)
		assert(not pcall(Trigintaduonions.fromBuffer, buf, 0), "Trigintaduonions.runSelfTests: regression: fromBuffer accepted a NaN component")
		assert(
			Trigintaduonions.approxEq(Trigintaduonions.fromBuffer(Trigintaduonions.toBuffer(x)), x, 0),
			"Trigintaduonions.runSelfTests: regression: buffer round-trip changed a value"
		)
	end
	do
		local qa = Trigintaduonions.new(1)
		local nan = 0 / 0
		assert(not pcall(Trigintaduonions.approxEq, qa, qa, nan), "Trigintaduonions.runSelfTests: regression: approxEq accepted eps = NaN")
		assert(not pcall(Trigintaduonions.approxEq, qa, qa, -1), "Trigintaduonions.runSelfTests: regression: approxEq accepted eps < 0")
		assert(not pcall(Trigintaduonions.approxEq, qa, qa, math.huge), "Trigintaduonions.runSelfTests: regression: approxEq accepted eps = inf")
	end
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
	do
		local badTable = table.create(DIM, 0)
		badTable[1] = 0 / 0
		local bad = (setmetatable(badTable, Trigintaduonions) :: any) :: Trigintaduonion
		local qa = Trigintaduonions.new(1)
		assert(not pcall(Trigintaduonions.mul, bad, qa), "Trigintaduonions.runSelfTests: regression: mul accepted a NaN vector")
		assert(not pcall(Trigintaduonions.add, bad, qa), "Trigintaduonions.runSelfTests: regression: add accepted a NaN vector")
	end
end

do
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
			local _ = qa * (0 / 0)
		end),
		"Trigintaduonions.runSelfTests: regression: a * NaN did not throw"
	)
end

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
		local badTable2 = table.create(DIM, 0)
		badTable2[1] = 0 / 0
		local bad2 = (setmetatable(badTable2, Trigintaduonions) :: any) :: Trigintaduonion
		local q2 = Trigintaduonions.new(1)
		assert(
			pcall(Trigintaduonions.add, bad2, q2),
			"Trigintaduonions.runSelfTests: regression: validation toggle did not disable input checks"
		)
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
		local intoDest = Trigintaduonions.new()
		assert(
			pcall(Trigintaduonions.addInto, intoDest, bad2, q2),
			"Trigintaduonions.runSelfTests: regression: addInto validated inputs (fast path must not)"
		)
		assert(
			intoDest[1] ~= intoDest[1],
			"Trigintaduonions.runSelfTests: regression: addInto did not propagate the NaN input"
		)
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

if table.freeze then
	table.freeze(Trigintaduonions)
end

return Trigintaduonions