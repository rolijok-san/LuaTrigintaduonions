--!strict
--!native
--[[
	Batch -- Structure-of-Arrays (SoA) batches of trigintaduonions.
	Phase 3 (Performance), 2026-12-08. MIT License (CRIMOFD 2025, library).
]]

local Trigintaduonions = require("./Trigintaduonions") :: any
type Trigintaduonion = { number }

local DIM = Trigintaduonions.Dimension -- 32
local HEADER_BYTES = 4
local MAX_ENTITY_COUNT = 65535

local F32_MAX = 3.4028234663852886e38

export type PackMode = "Dense" | "Sparse"
export type Precision = "f64" | "f32"

export type Batch = {
	n: number,
	c: { { number } },
	_normMax: { number },
	_normSq: { number },
	_normUnit: { boolean },
}

local Batch = {}

local function assertFiniteNumber(v: number, what: string)
	if v ~= v or v == math.huge or v == -math.huge then
		error(what .. " must be a finite number (got " .. tostring(v) .. ")", 2)
	end
end

local function assertIndex(b: Batch, i: number)
	assert(
		typeof(i) == "number" and i % 1 == 0 and i >= 1 and i <= b.n,
		"Batch index must be an integer in 1.." .. b.n .. " (got " .. tostring(i) .. ")"
	)
end

local function assertComponent(c: number)
	assert(
		typeof(c) == "number" and c % 1 == 0 and c >= 1 and c <= DIM,
		"Batch component must be an integer in 1..32 (got " .. tostring(c) .. ")"
	)
end

local function assertSameSize(a: Batch, b: Batch, what: string)
	assert(a.n == b.n, what .. ": batch sizes differ (" .. a.n .. " vs " .. b.n .. ")")
end

local function allocColumns(n: number): { { number } }
	local c: { { number } } = table.create(DIM) :: { { number } }
	for k = 1, DIM do
		c[k] = table.create(n, 0)
	end
	return c
end

function Batch.new(n: number): Batch
	assert(
		typeof(n) == "number" and n % 1 == 0 and n >= 0,
		"Batch.new: n must be a non-negative integer (got " .. tostring(n) .. ")"
	)
	return {
		n = n,
		c = allocColumns(n),
		_normMax = table.create(n, 0),
		_normSq = table.create(n, 0),
		_normUnit = table.create(n, false),
	}
end

function Batch.size(b: Batch): number
	return b.n
end

function Batch.get(b: Batch, i: number): Trigintaduonion
	assertIndex(b, i)
	local t = Trigintaduonions.new()
	for k = 1, DIM do
		t[k] = b.c[k][i]
	end
	return t
end

function Batch.getInto(b: Batch, i: number, dest: Trigintaduonion): Trigintaduonion
	assertIndex(b, i)
	for k = 1, DIM do
		dest[k] = b.c[k][i]
	end
	return dest
end

function Batch.set(b: Batch, i: number, x: { [number]: number })
	assertIndex(b, i)
	assert(typeof(x) == "table", "Batch.set: value must be a table of 32 finite numbers")
	for k, v in pairs(x) do
		assert(
			typeof(k) == "number" and k % 1 == 0 and k >= 1 and k <= DIM,
			"Batch.set: table key out of range 1..32"
		)
		assertFiniteNumber(v, "Batch.set component " .. k)
	end
	for k = 1, DIM do
		local v = x[k]
		b.c[k][i] = if v == nil then 0 else v
	end
end

function Batch.getComponent(b: Batch, c: number, i: number): number
	assertComponent(c)
	assertIndex(b, i)
	return b.c[c][i]
end

function Batch.setComponent(b: Batch, c: number, i: number, v: number)
	assertComponent(c)
	assertIndex(b, i)
	assertFiniteNumber(v, "Batch.setComponent value")
	b.c[c][i] = v
end

function Batch.fill(b: Batch, x: { [number]: number })
	assert(typeof(x) == "table", "Batch.fill: value must be a table of 32 finite numbers")
	for k, v in pairs(x) do
		assert(
			typeof(k) == "number" and k % 1 == 0 and k >= 1 and k <= DIM,
			"Batch.fill: table key out of range 1..32"
		)
		assertFiniteNumber(v, "Batch.fill component " .. k)
	end
	for k = 1, DIM do
		local v = x[k]
		local col = b.c[k]
		local fill = if v == nil then 0 else v
		for i = 1, b.n do
			col[i] = fill
		end
	end
end

function Batch.fromValues(values: { Trigintaduonion }): Batch
	local b = Batch.new(#values)
	for i = 1, #values do
		Batch.set(b, i, values[i])
	end
	return b
end

function Batch.toValues(b: Batch): { Trigintaduonion }
	local out: { Trigintaduonion } = table.create(b.n) :: { Trigintaduonion }
	for i = 1, b.n do
		out[i] = Batch.get(b, i)
	end
	return out
end

function Batch.equalsExact(a: Batch, b: Batch): boolean
	if a.n ~= b.n then
		return false
	end
	for k = 1, DIM do
		local ak = a.c[k]
		local bk = b.c[k]
		for i = 1, a.n do
			if ak[i] ~= bk[i] then
				return false
			end
		end
	end
	return true
end

function Batch.copyIntoBatch(dest: Batch, src: Batch)
	assertSameSize(dest, src, "copyIntoBatch")
	for k = 1, DIM do
		local dk = dest.c[k]
		local sk = src.c[k]
		for i = 1, dest.n do
			dk[i] = sk[i]
		end
	end
end

function Batch.addIntoBatch(dest: Batch, a: Batch, b: Batch)
	assertSameSize(dest, a, "addIntoBatch")
	assertSameSize(dest, b, "addIntoBatch")
	for k = 1, DIM do
		local dk = dest.c[k]
		local ak = a.c[k]
		local bk = b.c[k]
		for i = 1, dest.n do
			dk[i] = ak[i] + bk[i]
		end
	end
end

function Batch.mulScalarBatch(dest: Batch, a: Batch, k: number)
	assertSameSize(dest, a, "mulScalarBatch")
	assertFiniteNumber(k, "mulScalarBatch scalar")
	for c = 1, DIM do
		local dc = dest.c[c]
		local ac = a.c[c]
		for i = 1, dest.n do
			dc[i] = ac[i] * k
		end
	end
end

function Batch.normalizeBatch(dest: Batch, a: Batch)
	assertSameSize(dest, a, "normalizeBatch")
	local n = dest.n
	local maxArr = dest._normMax
	local sqArr = dest._normSq
	for i = 1, n do
		maxArr[i] = 0
		sqArr[i] = 0
	end
	for k = 1, DIM do
		local ak = a.c[k]
		for i = 1, n do
			local av = math.abs(ak[i])
			if av > maxArr[i] then
				maxArr[i] = av
			end
		end
	end
	local zeroIdx = 0
	for i = 1, n do
		if maxArr[i] == 0 then
			zeroIdx = i
			break
		end
	end
	assert(zeroIdx == 0, "cannot normalizeBatch: element " .. zeroIdx .. " is zero")
	for k = 1, DIM do
		local ak = a.c[k]
		for i = 1, n do
			local r = ak[i] / maxArr[i]
			sqArr[i] += r * r
		end
	end
	for i = 1, n do
		sqArr[i] = math.sqrt(sqArr[i])
	end
	local unitArr = dest._normUnit
	for i = 1, n do
		unitArr[i] = math.abs(maxArr[i] * sqArr[i] - 1) <= 2.220446049250313e-16
	end
	-- Keep already-unit rows within 1 ulp so exact equality matches core normalize.
	for k = 1, DIM do
		local dk = dest.c[k]
		local ak = a.c[k]
		for i = 1, n do
			if unitArr[i] then
				dk[i] = ak[i] + 0
			else
				dk[i] = (ak[i] / maxArr[i]) / sqArr[i] + 0
			end
		end
	end
end

function Batch.timeSkipBatch(
	pos: Batch,
	vel: Batch,
	target: Batch,
	damping: number,
	speed: number,
	dt: number
)
	assertSameSize(pos, vel, "timeSkipBatch")
	assertSameSize(pos, target, "timeSkipBatch")
	assert(not rawequal(pos, vel), "timeSkipBatch: pos and vel must be distinct batches")
	assertFiniteNumber(damping, "timeSkipBatch damping")
	assertFiniteNumber(speed, "timeSkipBatch speed")
	assertFiniteNumber(dt, "timeSkipBatch dt")
	local dampingFactor = math.max(0, damping)
	local clampedSpeed = math.max(0, speed)
	if dt <= 0 or clampedSpeed <= 0 then
		return
	end

	local deltaTime = clampedSpeed * dt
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

	local positionDecay = angFreq * cosTheta + dampingFactor * sinTheta
	local pullToTarget = 1 - positionDecay
	local velPosPush = sinTheta / clampedSpeed
	local velPushRate = clampedSpeed * sinTheta
	local velocityDecay = angFreq * cosTheta - dampingFactor * sinTheta

	for k = 1, DIM do
		local pk = pos.c[k]
		local vk = vel.c[k]
		local tk = target.c[k]
		for i = 1, pos.n do
			local pi = pk[i]
			local vi = vk[i]
			local ti = tk[i]
			pk[i] = pi * positionDecay + ti * pullToTarget + vi * velPosPush
			vk[i] = (ti - pi) * velPushRate + vi * velocityDecay
		end
	end
end

local MODE_DENSE_F64 = 0
local MODE_SPARSE_F64 = 1
local MODE_DENSE_F32 = 2
local MODE_SPARSE_F32 = 3

local function resolveModeId(mode: PackMode?, precision: Precision?): number
	local m = if mode ~= nil then mode else "Dense"
	local p = if precision ~= nil then precision else "f64"
	if m == "Dense" then
		if p == "f64" then
			return MODE_DENSE_F64
		elseif p == "f32" then
			return MODE_DENSE_F32
		end
	elseif m == "Sparse" then
		if p == "f64" then
			return MODE_SPARSE_F64
		elseif p == "f32" then
			return MODE_SPARSE_F32
		end
	end
	error('Batch pack mode must be "Dense" or "Sparse" and precision "f64" or "f32"', 2)
end

local function modeStride(modeId: number): number
	return if modeId == MODE_DENSE_F32 or modeId == MODE_SPARSE_F32 then 4 else 8
end

local function popcount(x: number): number
	local n = 0
	while x ~= 0 do
		x = bit32.band(x, x - 1)
		n += 1
	end
	return n
end

local function maskOfBatch(b: Batch, i: number): number
	local mask = 0
	for k = 1, DIM - 1 do
		if b.c[k][i] ~= 0 then
			mask += bit32.lshift(1, k - 1)
		end
	end
	if b.c[DIM][i] ~= 0 then
		mask = bit32.bor(mask, 0x80000000)
	end
	return mask
end

local function computePackedSize(b: Batch, modeId: number): number
	local stride = modeStride(modeId)
	if modeId == MODE_DENSE_F64 or modeId == MODE_DENSE_F32 then
		return HEADER_BYTES + b.n * DIM * stride
	end
	local bytes = HEADER_BYTES
	for i = 1, b.n do
		bytes += 4 + popcount(maskOfBatch(b, i)) * stride
	end
	return bytes
end

function Batch.packedSize(b: Batch, mode: PackMode?, precision: Precision?): number
	return computePackedSize(b, resolveModeId(mode, precision))
end

local function assertF32Representable(v: number)
	if math.abs(v) > F32_MAX then
		error("Batch.pack: component " .. tostring(v) .. " overflows f32 (max " .. tostring(F32_MAX) .. ")", 2)
	end
end

local function packPayload(buf: buffer, b: Batch, modeId: number): number
	local stride = modeStride(modeId)
	local isF32 = stride == 4
	if modeId == MODE_DENSE_F64 or modeId == MODE_DENSE_F32 then
		for i = 1, b.n do
			local base = HEADER_BYTES + (i - 1) * DIM * stride
			for k = 1, DIM do
				local v = b.c[k][i]
				assertFiniteNumber(v, "Batch.pack component")
				if isF32 then
					assertF32Representable(v)
					buffer.writef32(buf, base + (k - 1) * 4, v)
				else
					buffer.writef64(buf, base + (k - 1) * 8, v)
				end
			end
		end
		return HEADER_BYTES + b.n * DIM * stride
	end

	local at = HEADER_BYTES
	for i = 1, b.n do
		local mask = maskOfBatch(b, i)
		buffer.writeu32(buf, at, mask)
		at += 4
		local m = mask
		while m ~= 0 do
			local bitIdx = bit32.countrz(m)
			local v = b.c[bitIdx + 1][i]
			assertFiniteNumber(v, "Batch.pack component")
			if isF32 then
				assertF32Representable(v)
				buffer.writef32(buf, at, v)
			else
				buffer.writef64(buf, at, v)
			end
			at += stride
			m = bit32.band(m, m - 1)
		end
	end
	return at
end

function Batch.pack(b: Batch, mode: PackMode?, precision: Precision?): buffer
	assert(b.n <= MAX_ENTITY_COUNT, "Batch.pack: batch too large for the EntityBuffer header (max 65535 entities)")
	local modeId = resolveModeId(mode, precision)
	local buf = buffer.create(computePackedSize(b, modeId))
	buffer.writeu8(buf, 0, modeId)
	buffer.writeu16(buf, 1, b.n)
	buffer.writeu8(buf, 3, 1)
	packPayload(buf, b, modeId)
	return buf
end

function Batch.packInto(b: Batch, buf: buffer, mode: PackMode?, precision: Precision?): buffer
	assert(b.n <= MAX_ENTITY_COUNT, "Batch.packInto: batch too large for the EntityBuffer header (max 65535 entities)")
	local modeId = resolveModeId(mode, precision)
	local needed = computePackedSize(b, modeId)
	assert(buffer.len(buf) >= needed, "Batch.packInto: buffer too small: need " .. needed .. " bytes")
	buffer.writeu8(buf, 0, modeId)
	buffer.writeu16(buf, 1, b.n)
	buffer.writeu8(buf, 3, 1)
	packPayload(buf, b, modeId)
	return buf
end

local function readHeader(buf: buffer): (number, number)
	assert(buffer.len(buf) >= HEADER_BYTES, "Batch.unpack: buffer is smaller than the 4-byte header")
	local modeId = buffer.readu8(buf, 0)
	assert(
		modeId == MODE_DENSE_F64
			or modeId == MODE_SPARSE_F64
			or modeId == MODE_DENSE_F32
			or modeId == MODE_SPARSE_F32,
		"Batch.unpack: unknown mode byte " .. modeId
	)
	local count = buffer.readu16(buf, 1)
	local vpe = buffer.readu8(buf, 3)
	assert(vpe == 1, "Batch.unpack: valuesPerEntity in header must be 1 (got " .. vpe .. ")")
	return modeId, count
end

local function validateLayout(buf: buffer, modeId: number, total: number)
	local bufLen = buffer.len(buf)
	local stride = modeStride(modeId)
	if modeId == MODE_DENSE_F64 or modeId == MODE_DENSE_F32 then
		local expected = HEADER_BYTES + total * DIM * stride
		assert(bufLen == expected, "Batch.unpack: dense buffer length mismatch: expected " .. expected .. " bytes, got " .. bufLen)
		return
	end
	local at = HEADER_BYTES
	for _ = 1, total do
		assert(at + 4 <= bufLen, "Batch.unpack: truncated sparse buffer while reading component mask")
		local mask = buffer.readu32(buf, at)
		at += 4 + popcount(mask) * stride
		assert(at <= bufLen, "Batch.unpack: truncated sparse buffer while reading component values")
	end
	assert(at == bufLen, "Batch.unpack: sparse buffer length mismatch: expected " .. at .. " bytes, got " .. bufLen)
end

local function unpackPayload(buf: buffer, b: Batch, modeId: number)
	local stride = modeStride(modeId)
	local isF32 = stride == 4
	if modeId == MODE_DENSE_F64 or modeId == MODE_DENSE_F32 then
		for i = 1, b.n do
			local base = HEADER_BYTES + (i - 1) * DIM * stride
			for k = 1, DIM do
				local value = if isF32
					then buffer.readf32(buf, base + (k - 1) * 4)
					else buffer.readf64(buf, base + (k - 1) * 8)
				assertFiniteNumber(value, "Batch.unpack value " .. i .. " component " .. k)
				b.c[k][i] = value
			end
		end
		return
	end

	local at = HEADER_BYTES
	for i = 1, b.n do
		for k = 1, DIM do
			b.c[k][i] = 0
		end
		local mask = buffer.readu32(buf, at)
		at += 4
		local m = mask
		while m ~= 0 do
			local bitIdx = bit32.countrz(m)
			local value = if isF32 then buffer.readf32(buf, at) else buffer.readf64(buf, at)
			assertFiniteNumber(value, "Batch.unpack value " .. i .. " component " .. (bitIdx + 1))
			b.c[bitIdx + 1][i] = value
			at += stride
			m = bit32.band(m, m - 1)
		end
	end
end

function Batch.unpack(buf: buffer): Batch
	local modeId, count = readHeader(buf)
	validateLayout(buf, modeId, count)
	local b = Batch.new(count)
	unpackPayload(buf, b, modeId)
	return b
end

function Batch.unpackInto(b: Batch, buf: buffer): Batch
	local modeId, count = readHeader(buf)
	validateLayout(buf, modeId, count)
	if count ~= b.n then
		b.n = count
		b.c = allocColumns(count)
		b._normMax = table.create(count, 0)
		b._normSq = table.create(count, 0)
		b._normUnit = table.create(count, false)
	end
	unpackPayload(buf, b, modeId)
	return b
end

return Batch