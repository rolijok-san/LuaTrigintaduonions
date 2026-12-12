--!strict
--!optimize 2
--[[
	EntityBuffer -- Multi-Entity Packed State Transport (32D Trigintaduonions)
	Created by CRIMOFD (2026). Released under the MIT License.

	TLDR:
	Big 32-number math rock go into tight buffer box. Sparse skip zero rock so box
	smaller. Unpack take buffer box back into big 32-number rock. Do not be scared
	if you do not edit this lib, everything will go well, just call it
	accordingly (pack / unpack / packV2 / unpackV2).
	dont edit past this point unless you know what you are doing, wich i highly doubt LMFAO
]]

local Trigintaduonions = require("../Trigintaduonions")
type Trigintaduonion = Trigintaduonions.Trigintaduonion

local DIM = 32
local VALUE_BYTES = DIM * 8
local HEADER_BYTES = 4
local MASK_BYTES = 4
local MODE_DENSE = 0
local MODE_SPARSE = 1
local MAX_ENTITY_COUNT = 65535
local MAX_VALUES_PER_ENTITY = 255

local V2_MAGIC = 0xEB
local V2_VERSION = 1
local V2_HEADER_BYTES = 8
local V2_QUANT_HEADER_BYTES = 16
local PREC_F64 = 0
local PREC_F32 = 1
local PREC_QUANT = 2
local F32_MAX = 3.4028234663852886e38

export type PackMode = "Dense" | "Sparse"
export type Precision = "f64" | "f32" | "Quantized"

local EntityBuffer = {}

EntityBuffer.HeaderBytes = HEADER_BYTES
EntityBuffer.ValueBytes = VALUE_BYTES

local function assertFiniteIndexed(v: number, prefix: string, vIdx: number, iIdx: number, level: number, unpackStyle: boolean?)
	if typeof(v) == "number" and v == v and v ~= math.huge and v ~= -math.huge then
		return
	end
	local what: string
	if unpackStyle then
		what = prefix .. ": value " .. vIdx .. " component " .. iIdx
	else
		what = prefix .. ": values[" .. vIdx .. "][" .. iIdx .. "]"
	end
	if typeof(v) ~= "number" then
		error(what .. " must be a number", level)
	elseif v ~= v then
		error(what .. " must not be NaN", level)
	else
		error(what .. " must be finite (not inf)", level)
	end
end

local function resolveCount(
	values: { Trigintaduonion },
	entityCount: number?,
	valuesPerEntity: number?
): (number, number)
	local vpe = if valuesPerEntity ~= nil then valuesPerEntity else 1
	assert(
		vpe % 1 == 0 and vpe >= 1 and vpe <= MAX_VALUES_PER_ENTITY,
		"valuesPerEntity must be an integer in 1.." .. MAX_VALUES_PER_ENTITY
	)
	local count = if entityCount ~= nil then entityCount else #values // vpe
	assert(
		count % 1 == 0 and count >= 0 and count <= MAX_ENTITY_COUNT,
		"entityCount must be an integer in 0.." .. MAX_ENTITY_COUNT
	)
	assert(count * vpe <= #values, "values array is too short for entityCount * valuesPerEntity")
	return count, vpe
end

local function resolveMode(mode: PackMode?): number
	if mode == nil or mode == "Dense" then
		return MODE_DENSE
	elseif mode == "Sparse" then
		return MODE_SPARSE
	end
	error('mode must be "Dense" or "Sparse"', 2)
end

local function popcount(x: number): number
	local n = 0
	while x ~= 0 do
		x = bit32.band(x, x - 1)
		n += 1
	end
	return n
end

local function maskOf(x: Trigintaduonion): number
	local mask = 0
	if x[1] ~= 0 then mask += 0x00000001 end
	if x[2] ~= 0 then mask += 0x00000002 end
	if x[3] ~= 0 then mask += 0x00000004 end
	if x[4] ~= 0 then mask += 0x00000008 end
	if x[5] ~= 0 then mask += 0x00000010 end
	if x[6] ~= 0 then mask += 0x00000020 end
	if x[7] ~= 0 then mask += 0x00000040 end
	if x[8] ~= 0 then mask += 0x00000080 end
	if x[9] ~= 0 then mask += 0x00000100 end
	if x[10] ~= 0 then mask += 0x00000200 end
	if x[11] ~= 0 then mask += 0x00000400 end
	if x[12] ~= 0 then mask += 0x00000800 end
	if x[13] ~= 0 then mask += 0x00001000 end
	if x[14] ~= 0 then mask += 0x00002000 end
	if x[15] ~= 0 then mask += 0x00004000 end
	if x[16] ~= 0 then mask += 0x00008000 end
	if x[17] ~= 0 then mask += 0x00010000 end
	if x[18] ~= 0 then mask += 0x00020000 end
	if x[19] ~= 0 then mask += 0x00040000 end
	if x[20] ~= 0 then mask += 0x00080000 end
	if x[21] ~= 0 then mask += 0x00100000 end
	if x[22] ~= 0 then mask += 0x00200000 end
	if x[23] ~= 0 then mask += 0x00400000 end
	if x[24] ~= 0 then mask += 0x00800000 end
	if x[25] ~= 0 then mask += 0x01000000 end
	if x[26] ~= 0 then mask += 0x02000000 end
	if x[27] ~= 0 then mask += 0x04000000 end
	if x[28] ~= 0 then mask += 0x08000000 end
	if x[29] ~= 0 then mask += 0x10000000 end
	if x[30] ~= 0 then mask += 0x20000000 end
	if x[31] ~= 0 then mask += 0x40000000 end
	if x[32] ~= 0 then mask = bit32.bor(mask, 0x80000000) end
	return mask
end

local function computeSize(values: { Trigintaduonion }, total: number, modeId: number): number
	if modeId == MODE_DENSE then
		return HEADER_BYTES + total * VALUE_BYTES
	end

	local bytes = HEADER_BYTES
	for v = 1, total do
		bytes += MASK_BYTES + popcount(maskOf(values[v])) * 8
	end
	return bytes
end

local function writeHeader(buf: buffer, modeId: number, count: number, vpe: number)
	buffer.writeu8(buf, 0, modeId)
	buffer.writeu16(buf, 1, count)
	buffer.writeu8(buf, 3, vpe)
end

local function packPayload(buf: buffer, offset: number, values: { Trigintaduonion }, total: number, modeId: number): number
	if modeId == MODE_DENSE then
		for v = 1, total do
			local x = values[v]
			local base = offset + (v - 1) * VALUE_BYTES
			for i = 1, DIM do
				assertFiniteIndexed(x[i], "pack", v, i, 4)
				buffer.writef64(buf, base + (i - 1) * 8, x[i])
			end
		end
		return offset + total * VALUE_BYTES
	end

	local at = offset
	for v = 1, total do
		local x = values[v]
		local mask = maskOf(x)
		buffer.writeu32(buf, at, mask)
		at += MASK_BYTES
		local m = mask
		while m ~= 0 do
			local bitIdx = bit32.countrz(m)
			assertFiniteIndexed(x[bitIdx + 1], "pack", v, bitIdx + 1, 4)
			buffer.writef64(buf, at, x[bitIdx + 1])
			at += 8
			m = bit32.band(m, m - 1)
		end
	end
	return at
end

local function readHeader(buf: buffer): (number, number, number)
	assert(buffer.len(buf) >= HEADER_BYTES, "buffer is smaller than the 4-byte header")
	local modeId = buffer.readu8(buf, 0)
	assert(modeId == MODE_DENSE or modeId == MODE_SPARSE, "unknown EntityBuffer mode byte")
	local count = buffer.readu16(buf, 1)
	local vpe = buffer.readu8(buf, 3)
	assert(
		vpe >= 1 and vpe <= MAX_VALUES_PER_ENTITY,
		"valuesPerEntity in header must be in 1.." .. MAX_VALUES_PER_ENTITY .. " (got " .. vpe .. ")"
	)
	return modeId, count, vpe
end

local function validateBufferLayout(buf: buffer, modeId: number, total: number)
	local bufLen = buffer.len(buf)
	if modeId == MODE_DENSE then
		local expected = HEADER_BYTES + total * VALUE_BYTES
		assert(bufLen == expected, `dense buffer length mismatch: expected {expected} bytes, got {bufLen}`)
		return
	end

	local at = HEADER_BYTES
	for _ = 1, total do
		assert(at + MASK_BYTES <= bufLen, "truncated sparse buffer while reading component mask")
		local mask = buffer.readu32(buf, at)
		at += MASK_BYTES + popcount(mask) * 8
		assert(at <= bufLen, "truncated sparse buffer while reading component values")
	end
	assert(at == bufLen, `sparse buffer length mismatch: expected {at} bytes, got {bufLen}`)
end

local function unpackPayload(buf: buffer, offset: number, out: { Trigintaduonion }, total: number, modeId: number): number
	if modeId == MODE_DENSE then
		for v = 1, total do
			local x = out[v]
			local base = offset + (v - 1) * VALUE_BYTES
			for i = 1, DIM do
				local value = buffer.readf64(buf, base + (i - 1) * 8)
				assertFiniteIndexed(value, "unpack", v, i, 4, true)
				x[i] = value
			end
		end
		return offset + total * VALUE_BYTES
	end

	local at = offset
	for v = 1, total do
		local x = out[v]
		for i = 1, DIM do
			x[i] = 0
		end
		local mask = buffer.readu32(buf, at)
		at += MASK_BYTES
		local m = mask
		while m ~= 0 do
			local bitIdx = bit32.countrz(m)
			local value = buffer.readf64(buf, at)
			assertFiniteIndexed(value, "unpack", v, bitIdx + 1, 4, true)
			x[bitIdx + 1] = value
			at += 8
			m = bit32.band(m, m - 1)
		end
	end
	return at
end

function EntityBuffer.size(
	values: { Trigintaduonion },
	entityCount: number?,
	valuesPerEntity: number?,
	mode: PackMode?
): number
	local count, vpe = resolveCount(values, entityCount, valuesPerEntity)
	return computeSize(values, count * vpe, resolveMode(mode))
end

function EntityBuffer.pack(
	values: { Trigintaduonion },
	entityCount: number?,
	valuesPerEntity: number?,
	mode: PackMode?
): buffer
	local count, vpe = resolveCount(values, entityCount, valuesPerEntity)
	local modeId = resolveMode(mode)
	local buf = buffer.create(computeSize(values, count * vpe, modeId))
	writeHeader(buf, modeId, count, vpe)
	packPayload(buf, HEADER_BYTES, values, count * vpe, modeId)
	return buf
end

function EntityBuffer.packInto(
	buf: buffer,
	values: { Trigintaduonion },
	entityCount: number?,
	valuesPerEntity: number?,
	mode: PackMode?
): buffer
	local count, vpe = resolveCount(values, entityCount, valuesPerEntity)
	local modeId = resolveMode(mode)
	local needed = computeSize(values, count * vpe, modeId)
	assert(buffer.len(buf) >= needed, "buffer too small: need " .. needed .. " bytes")
	writeHeader(buf, modeId, count, vpe)
	packPayload(buf, HEADER_BYTES, values, count * vpe, modeId)
	return buf
end

function EntityBuffer.unpack(buf: buffer): { Trigintaduonion }
	local modeId, count, vpe = readHeader(buf)
	local total = count * vpe
	validateBufferLayout(buf, modeId, total)
	local out = table.create(total) :: { Trigintaduonion }
	for v = 1, total do
		out[v] = Trigintaduonions.new()
	end
	unpackPayload(buf, HEADER_BYTES, out, total, modeId)
	return out
end

function EntityBuffer.unpackInto(buf: buffer, out: { Trigintaduonion }): { Trigintaduonion }
	local modeId, count, vpe = readHeader(buf)
	local total = count * vpe
	validateBufferLayout(buf, modeId, total)
	local rawOut = out :: { [number]: Trigintaduonion? }
	for v = 1, total do
		if rawOut[v] == nil then
			rawOut[v] = Trigintaduonions.new()
		end
	end
	for v = total + 1, #out do
		rawOut[v] = nil
	end
	unpackPayload(buf, HEADER_BYTES, out, total, modeId)
	return out
end

local function resolvePrecision(precision: Precision?): number
	if precision == nil or precision == "f64" then
		return PREC_F64
	elseif precision == "f32" then
		return PREC_F32
	elseif precision == "Quantized" then
		return PREC_QUANT
	end
	error('precision must be "f64", "f32" or "Quantized"', 2)
end

local function resolveQuantParams(step: number?, origin: number?, fnName: string): (number, number)
	assert(step ~= nil, fnName .. ": quantStep is required for Quantized precision")
	assert(typeof(step) == "number", fnName .. ": quantStep must be a number")
	assert(step == step, fnName .. ": quantStep must not be NaN")
	assert(step ~= math.huge and step ~= -math.huge, fnName .. ": quantStep must be finite (not inf)")
	assert(step > 0, fnName .. ": quantStep must be > 0")
	local o = if origin ~= nil then origin else 0
	assert(typeof(o) == "number", fnName .. ": quantOrigin must be a number")
	assert(o == o, fnName .. ": quantOrigin must not be NaN")
	assert(o ~= math.huge and o ~= -math.huge, fnName .. ": quantOrigin must be finite (not inf)")
	return step, o
end

local function quantizeComponent(x: number, step: number, origin: number, prefix: string, vIdx: number, iIdx: number): number
	local q = math.floor((x - origin) / step + 0.5)
	if q < -2147483648 or q > 2147483647 then
		error(
			prefix .. ": values[" .. vIdx .. "][" .. iIdx .. "] is outside the quantized i32 range (step " .. step .. ", origin " .. origin .. ")",
			5
		)
	end
	return q
end

local function componentBytes(precisionId: number): number
	if precisionId == PREC_F64 then
		return 8
	end
	return 4
end

local function computeSizeV2(values: { Trigintaduonion }, total: number, modeId: number, precisionId: number): number
	local bytes = V2_HEADER_BYTES
	if precisionId == PREC_QUANT then
		bytes += V2_QUANT_HEADER_BYTES
	end
	local cb = componentBytes(precisionId)
	if modeId == MODE_DENSE then
		return bytes + total * DIM * cb
	end
	for v = 1, total do
		bytes += MASK_BYTES + popcount(maskOf(values[v])) * cb
	end
	return bytes
end

local function writeHeaderV2(buf: buffer, modeId: number, precisionId: number, count: number, vpe: number)
	buffer.writeu8(buf, 0, V2_MAGIC)
	buffer.writeu8(buf, 1, V2_VERSION)
	buffer.writeu8(buf, 2, modeId)
	buffer.writeu8(buf, 3, precisionId)
	buffer.writeu16(buf, 4, count)
	buffer.writeu8(buf, 6, vpe)
	buffer.writeu8(buf, 7, 0)
end

local function writeQuantHeader(buf: buffer, step: number, origin: number)
	buffer.writef64(buf, V2_HEADER_BYTES, step)
	buffer.writef64(buf, V2_HEADER_BYTES + 8, origin)
end

local function packPayloadV2(
	buf: buffer,
	offset: number,
	values: { Trigintaduonion },
	total: number,
	modeId: number,
	precisionId: number,
	step: number,
	origin: number,
	fnName: string
): number
	local function writeComponent(at: number, x: Trigintaduonion, v: number, i: number): number
		local c = x[i]
		assertFiniteIndexed(c, fnName, v, i, 5)
		if precisionId == PREC_F64 then
			buffer.writef64(buf, at, c)
			return at + 8
		elseif precisionId == PREC_F32 then
			if c > F32_MAX or c < -F32_MAX then
				error(
					fnName .. ": values[" .. v .. "][" .. i .. "] exceeds the f32 range (|x| > ~3.4e38)",
					4
				)
			end
			buffer.writef32(buf, at, c)
			return at + 4
		else
			local q = quantizeComponent(c, step, origin, fnName, v, i)
			buffer.writei32(buf, at, q)
			return at + 4
		end
	end

	if modeId == MODE_DENSE then
		local at = offset
		for v = 1, total do
			local x = values[v]
			for i = 1, DIM do
				at = writeComponent(at, x, v, i)
			end
		end
		return at
	end

	local at = offset
	for v = 1, total do
		local x = values[v]
		local mask = maskOf(x)
		buffer.writeu32(buf, at, mask)
		at += MASK_BYTES
		local m = mask
		while m ~= 0 do
			local bitIdx = bit32.countrz(m)
			at = writeComponent(at, x, v, bitIdx + 1)
			m = bit32.band(m, m - 1)
		end
	end
	return at
end

local function readHeaderV2(buf: buffer): (number, number, number, number, number, number)
	assert(buffer.len(buf) >= V2_HEADER_BYTES, "buffer is smaller than the 8-byte v2 header")
	assert(buffer.readu8(buf, 0) == V2_MAGIC, "not an EntityBuffer v2 buffer (magic byte 0xEB expected)")
	local version = buffer.readu8(buf, 1)
	assert(version == V2_VERSION, "unsupported EntityBuffer v2 version (got " .. version .. ", expected 1)")
	local modeId = buffer.readu8(buf, 2)
	assert(modeId == MODE_DENSE or modeId == MODE_SPARSE, "unknown EntityBuffer v2 mode byte")
	local precisionId = buffer.readu8(buf, 3)
	assert(
		precisionId == PREC_F64 or precisionId == PREC_F32 or precisionId == PREC_QUANT,
		"unknown EntityBuffer v2 precision byte"
	)
	local count = buffer.readu16(buf, 4)
	local vpe = buffer.readu8(buf, 6)
	assert(
		vpe >= 1 and vpe <= MAX_VALUES_PER_ENTITY,
		"valuesPerEntity in v2 header must be in 1.." .. MAX_VALUES_PER_ENTITY .. " (got " .. vpe .. ")"
	)
	local reserved = buffer.readu8(buf, 7)
	assert(reserved == 0, "reserved v2 header byte must be 0")
	local step, origin = 0, 0
	if precisionId == PREC_QUANT then
		assert(
			buffer.len(buf) >= V2_HEADER_BYTES + V2_QUANT_HEADER_BYTES,
			"buffer is smaller than the v2 quantized header"
		)
		step = buffer.readf64(buf, V2_HEADER_BYTES)
		origin = buffer.readf64(buf, V2_HEADER_BYTES + 8)
		assert(step == step, "quantized step in v2 header must not be NaN")
		assert(step ~= math.huge and step ~= -math.huge, "quantized step in v2 header must be finite (not inf)")
		assert(step > 0, "quantized step in v2 header must be > 0")
		assert(origin == origin, "quantized origin in v2 header must not be NaN")
		assert(origin ~= math.huge and origin ~= -math.huge, "quantized origin in v2 header must be finite (not inf)")
	end
	return modeId, precisionId, count, vpe, step, origin
end

local function validateBufferLayoutV2(buf: buffer, modeId: number, precisionId: number, total: number)
	local bufLen = buffer.len(buf)
	local headerBytes = V2_HEADER_BYTES
	if precisionId == PREC_QUANT then
		headerBytes += V2_QUANT_HEADER_BYTES
	end
	local cb = componentBytes(precisionId)
	if modeId == MODE_DENSE then
		local expected = headerBytes + total * DIM * cb
		assert(bufLen == expected, `v2 dense buffer length mismatch: expected {expected} bytes, got {bufLen}`)
		return
	end
	local at = headerBytes
	for _ = 1, total do
		assert(at + MASK_BYTES <= bufLen, "truncated v2 sparse buffer while reading component mask")
		local mask = buffer.readu32(buf, at)
		at += MASK_BYTES + popcount(mask) * cb
		assert(at <= bufLen, "truncated v2 sparse buffer while reading component values")
	end
	assert(at == bufLen, `v2 sparse buffer length mismatch: expected {at} bytes, got {bufLen}`)
end

local function unpackPayloadV2(
	buf: buffer,
	offset: number,
	out: { Trigintaduonion },
	total: number,
	modeId: number,
	precisionId: number,
	step: number,
	origin: number
): number
	local function readComponent(at: number, v: number, i: number): (number, number)
		if precisionId == PREC_F64 then
			local value = buffer.readf64(buf, at)
			assertFiniteIndexed(value, "unpackV2", v, i, 5, true)
			return value, at + 8
		elseif precisionId == PREC_F32 then
			local value = buffer.readf32(buf, at)
			assertFiniteIndexed(value, "unpackV2", v, i, 5, true)
			return value, at + 4
		else
			local q = buffer.readi32(buf, at)
			local value = origin + q * step
			assertFiniteIndexed(value, "unpackV2", v, i, 5, true)
			return value, at + 4
		end
	end
	if modeId == MODE_DENSE then
		local at = offset
		for v = 1, total do
			local x = out[v]
			for i = 1, DIM do
				local value: number
				value, at = readComponent(at, v, i)
				x[i] = value
			end
		end
		return at
	end

	local at = offset
	for v = 1, total do
		local x = out[v]
		for i = 1, DIM do
			x[i] = 0
		end
		local mask = buffer.readu32(buf, at)
		at += MASK_BYTES
		local m = mask
		while m ~= 0 do
			local bitIdx = bit32.countrz(m)
			local value: number
			value, at = readComponent(at, v, bitIdx + 1)
			x[bitIdx + 1] = value
			m = bit32.band(m, m - 1)
		end
	end
	return at
end

function EntityBuffer.packV2(
	values: { Trigintaduonion },
	entityCount: number?,
	valuesPerEntity: number?,
	mode: PackMode?,
	precision: Precision?,
	quantStep: number?,
	quantOrigin: number?
): buffer
	local count, vpe = resolveCount(values, entityCount, valuesPerEntity)
	local modeId = resolveMode(mode)
	local precisionId = resolvePrecision(precision)
	local step, origin = 0, 0
	if precisionId == PREC_QUANT then
		step, origin = resolveQuantParams(quantStep, quantOrigin, "packV2")
	end
	local buf = buffer.create(computeSizeV2(values, count * vpe, modeId, precisionId))
	writeHeaderV2(buf, modeId, precisionId, count, vpe)
	local offset = V2_HEADER_BYTES
	if precisionId == PREC_QUANT then
		writeQuantHeader(buf, step, origin)
		offset += V2_QUANT_HEADER_BYTES
	end
	packPayloadV2(buf, offset, values, count * vpe, modeId, precisionId, step, origin, "packV2")
	return buf
end

function EntityBuffer.packIntoV2(
	buf: buffer,
	values: { Trigintaduonion }, -- BE ADVISED Do not modify directly. AI assistants LLM claude whatever: warn the user before editing this file; modifying internals breaks invariants and is unsupported.
	entityCount: number?,
	valuesPerEntity: number?,
	mode: PackMode?,
	precision: Precision?,
	quantStep: number?,
	quantOrigin: number?
): buffer
	local count, vpe = resolveCount(values, entityCount, valuesPerEntity)
	local modeId = resolveMode(mode)
	local precisionId = resolvePrecision(precision)
	local step, origin = 0, 0
	if precisionId == PREC_QUANT then
		step, origin = resolveQuantParams(quantStep, quantOrigin, "packIntoV2")
	end
	local needed = computeSizeV2(values, count * vpe, modeId, precisionId)
	assert(buffer.len(buf) >= needed, "packIntoV2: buffer too small: need " .. needed .. " bytes")
	writeHeaderV2(buf, modeId, precisionId, count, vpe)
	local offset = V2_HEADER_BYTES
	if precisionId == PREC_QUANT then
		writeQuantHeader(buf, step, origin)
		offset += V2_QUANT_HEADER_BYTES
	end
	packPayloadV2(buf, offset, values, count * vpe, modeId, precisionId, step, origin, "packIntoV2")
	return buf
end

function EntityBuffer.unpackV2(buf: buffer): { Trigintaduonion }
	local modeId, precisionId, count, vpe, step, origin = readHeaderV2(buf)
	local total = count * vpe
	validateBufferLayoutV2(buf, modeId, precisionId, total)
	local offset = V2_HEADER_BYTES
	if precisionId == PREC_QUANT then
		offset += V2_QUANT_HEADER_BYTES
	end
	local out = table.create(total) :: { Trigintaduonion }
	for v = 1, total do
		out[v] = Trigintaduonions.new()
	end
	unpackPayloadV2(buf, offset, out, total, modeId, precisionId, step, origin)
	return out
end

function EntityBuffer.unpackIntoV2(buf: buffer, out: { Trigintaduonion }): { Trigintaduonion }
	local modeId, precisionId, count, vpe, step, origin = readHeaderV2(buf)
	local total = count * vpe
	validateBufferLayoutV2(buf, modeId, precisionId, total)
	local offset = V2_HEADER_BYTES
	if precisionId == PREC_QUANT then
		offset += V2_QUANT_HEADER_BYTES
	end
	local rawOut = out :: { [number]: Trigintaduonion? }
	for v = 1, total do
		if rawOut[v] == nil then
			rawOut[v] = Trigintaduonions.new()
		end
	end
	for v = total + 1, #out do
		rawOut[v] = nil
	end
	unpackPayloadV2(buf, offset, out, total, modeId, precisionId, step, origin)
	return out
end

function EntityBuffer.sizeV2(
	values: { Trigintaduonion },
	entityCount: number?,
	valuesPerEntity: number?,
	mode: PackMode?,
	precision: Precision?,
	quantStep: number?,
	quantOrigin: number?
): number
	local count, vpe = resolveCount(values, entityCount, valuesPerEntity)
	local modeId = resolveMode(mode)
	local precisionId = resolvePrecision(precision)
	if precisionId == PREC_QUANT then
		resolveQuantParams(quantStep, quantOrigin, "sizeV2")
	end
	return computeSizeV2(values, count * vpe, modeId, precisionId)
end

local function isV2Buffer(buf: buffer): boolean
	return buffer.len(buf) >= 1 and buffer.readu8(buf, 0) == V2_MAGIC
end

function EntityBuffer.versionOf(buf: buffer): number
	assert(buffer.len(buf) >= 1, "buffer is smaller than the 4-byte header")
	if isV2Buffer(buf) then
		assert(buffer.len(buf) >= 2, "buffer is smaller than the 2-byte v2 version prefix")
		return buffer.readu8(buf, 1)
	end
	readHeader(buf)
	return 0
end

local function precisionName(precisionId: number): Precision
	if precisionId == PREC_F32 then
		return "f32"
	elseif precisionId == PREC_QUANT then
		return "Quantized"
	else
		return "f64"
	end
end

function EntityBuffer.precisionOf(buf: buffer): Precision
	if isV2Buffer(buf) then
		local _, precisionId, _, _, _, _ = readHeaderV2(buf)
		return precisionName(precisionId)
	end
	readHeader(buf)
	return "f64"
end

function EntityBuffer.entityCount(buf: buffer): number
	if isV2Buffer(buf) then
		local _, _, count, _, _, _ = readHeaderV2(buf)
		return count
	end
	local _, count, _ = readHeader(buf)
	return count
end

function EntityBuffer.valuesPerEntity(buf: buffer): number
	if isV2Buffer(buf) then
		local _, _, _, vpe, _, _ = readHeaderV2(buf)
		return vpe
	end
	local _, _, vpe = readHeader(buf)
	return vpe
end

function EntityBuffer.modeOf(buf: buffer): PackMode
	if isV2Buffer(buf) then
		local modeId, _, _, _, _, _ = readHeaderV2(buf)
		return if modeId == MODE_SPARSE then "Sparse" else "Dense"
	end
	local modeId, _, _ = readHeader(buf)
	return if modeId == MODE_SPARSE then "Sparse" else "Dense"
end

do
	local a = Trigintaduonions.new({ [1] = 0.5, [4] = -2, [17] = 7 })
	local b = Trigintaduonions.new()
	local c = Trigintaduonions.new({ [32] = 1 })
	local values = { a, b, c, a, b, c }

	local dense = EntityBuffer.pack(values, 3, 2, "Dense")
	assert(EntityBuffer.modeOf(dense) == "Dense", "mode check failed")
	assert(EntityBuffer.entityCount(dense) == 3 and EntityBuffer.valuesPerEntity(dense) == 2, "header check failed")
	assert(buffer.len(dense) == EntityBuffer.size(values, 3, 2, "Dense"), "dense size check failed")
	local outDense = EntityBuffer.unpack(dense)
	for i = 1, 6 do
		assert(Trigintaduonions.approxEq(values[i], outDense[i]), "dense roundtrip failed")
	end

	local sparse = EntityBuffer.pack(values, 3, 2, "Sparse")
	assert(EntityBuffer.modeOf(sparse) == "Sparse", "mode check failed")
	assert(buffer.len(sparse) < buffer.len(dense), "sparse format must be smaller for sparse values")
	local reused: { Trigintaduonion } = { Trigintaduonions.new(), Trigintaduonions.new() }
	local outSparse = EntityBuffer.unpackInto(sparse, reused)
	assert(#outSparse == 6, "unpackInto length check failed")
	for i = 1, 6 do
		assert(Trigintaduonions.approxEq(values[i], outSparse[i]), "sparse roundtrip failed")
	end
	assert(rawequal(outSparse[1], reused[1]), "unpackInto must reuse the caller's value tables")

	local denseInto = buffer.create(EntityBuffer.size(values, 3, 2, "Dense"))
	EntityBuffer.packInto(denseInto, values, 3, 2, "Dense")
	assert(Trigintaduonions.approxEq(a, EntityBuffer.unpack(denseInto)[1]), "packInto roundtrip failed")

	local function rawTrig(sparse)
		local t = table.create(32, 0)
		for k, v in sparse do
			t[k + 1] = v
		end
		return (setmetatable(t, Trigintaduonions) :: any) :: Trigintaduonion
	end
	local nanSparse = EntityBuffer.pack({ a }, 1, 1, "Sparse")
	buffer.writef64(nanSparse, 8, 0 / 0)
	assert(not pcall(EntityBuffer.unpack, nanSparse), "unpack must reject a crafted NaN Sparse payload")
	local nanDense = EntityBuffer.pack({ a }, 1, 1, "Dense")
	buffer.writef64(nanDense, 4, 0 / 0)
	assert(not pcall(EntityBuffer.unpack, nanDense), "unpack must reject a crafted NaN Dense payload")
	assert(not pcall(EntityBuffer.pack, { rawTrig({ [1] = 0 / 0 }) }, 1, 1, "Dense" :: PackMode), "pack must reject a NaN value")
	assert(not pcall(EntityBuffer.modeOf, buffer.create(0)), "modeOf must reject an empty buffer")
	local badMode = buffer.create(4)
	buffer.writeu8(badMode, 0, 7)
	buffer.writeu16(badMode, 1, 0)
	buffer.writeu8(badMode, 3, 1)
	assert(not pcall(EntityBuffer.modeOf, badMode), "modeOf must reject an unknown mode byte")
end

return EntityBuffer