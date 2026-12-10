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
▐░░      ▐░░  ▐░░ ▐░░  ▐░░    ▐░░    ▐░░  ▐░░ ▐░░ ▐░░  ▐░░ ▐░░ ▐░░  ▐░░    ▐░░    ▐░░  ▐░░ ▐░░  ▐░░ ▐░░  ▐░░ ▐░░  ▐░░ ▐░░  ▐░░ ▐░░ ▐░░  ▐░░ ▐░░  ▐░░ ▐░░  ▐░░
▐░░      ▐░░  ▐░░ ▐░░  ▐░░    ▐░░    ▐░░  ▐░░ ▐░░ ▐░░  ▐░░ ▐░░ ▐░░  ▐░░    ▐░░    ▐░░  ▐░░ ▐░░  ▐░░ ▐░░  ▐░░ ▐░░  ▐░░ ▐░░  ▐░░ ▐░░ ▐░░  ▐░░ ▐░░  ▐░░ ▐░░  ▐░░
▐▒▒  ▐▒▒ ▐▒▒  ▐▒▒ ▐▒▒  ▐▒▒    ▐▒▒    ▐▒▒  ▐▒▒ ▐▒▒ ▐▒▒  ▐▒▒ ▐▒▒ ▐▒▒  ▐▒▒    ▐▒▒    ▐▒▒  ▐▒▒ ▐▒▒  ▐▒▒  ▐▒▒  ▐▒▒▐▒▒  ▐▒▒  ▐▒▒  ▐▒▒  ▐▒▒▐▒▒  ▐▒▒  ▐▒▒ ▐▒▒  ▐▒▒
▐▓▓▓▓▓   ▐▓▓▓▓▓  ▐▓▓  ▐▓▓    ▐▓▓    ▐▓▓  ▐▓▓ ▐▓▓  ▐▓▓▓▓▓▓ ▐▓▓ ▐▓▓  ▐▓▓    ▐▓▓    ▐▓▓  ▐▓▓ ▐▓▓▓▒▒    ▐▓▓▓▓▓    ▐▓▓▓   ▐▓▓  ▐▓▓ ▐▓▓   ▐▓▓▓   ▐▓▓  ▐▓▓ ▐▓▓▓▓▓▓

32-dimensional hypercomplex numbers (trigintaduonions / pathions), algebra tools,
and harmonic/geodesic springs in Luau.

Created by CRIMOFD (2026). Released under the MIT License.

Developed alongside academic thesis work; this package is
provided independently without official university endorsement or warranty.

Spring modules draw from Quenty's "NevermoreEngine" spring and "LuaQuaternion"'s
RadianSpring / QuaternionSpring (MIT License).

]]

local Trigintaduonions = require("./Trigintaduonions")
type Trigintaduonion = Trigintaduonions.Trigintaduonion

local DIM = Trigintaduonions.Dimension
local ERROR_FORMAT = "%q is not a valid member of TrigintaduonionsSpring."

local EVAL_POS_ARRAY: { number } = table.create(DIM, 0)
local EVAL_VEL_ARRAY: { number } = table.create(DIM, 0)
local EVAL_POS_TRIG: Trigintaduonion = Trigintaduonions.fromArray(EVAL_POS_ARRAY)
local EVAL_VEL_TRIG: Trigintaduonion = Trigintaduonions.fromArray(EVAL_VEL_ARRAY)
local IMPULSE_VEL_TRIG: Trigintaduonion = Trigintaduonions.new()

local function copyTrig(x: Trigintaduonion): Trigintaduonion
return Trigintaduonions.new(x)
end

export type TrigintaduonionsSpring = {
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

Reset: (self: TrigintaduonionsSpring, target: Trigintaduonion?) -> (),
Impulse: (self: TrigintaduonionsSpring, velocity: Trigintaduonion) -> (),
TimeSkip: (self: TrigintaduonionsSpring, delta: number) -> (),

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
_statePosBuf: Trigintaduonion,
_stateVelBuf: Trigintaduonion,


}

local TrigintaduonionsSpring = {} :: {
_type: string,
new: (
initial: Trigintaduonion?,
damping: number?,
speed: number?,
clock: (() -> number)?
) -> TrigintaduonionsSpring,
Reset: (self: TrigintaduonionsSpring, target: Trigintaduonion?) -> (),
Impulse: (self: TrigintaduonionsSpring, velocity: Trigintaduonion) -> (),
TimeSkip: (self: TrigintaduonionsSpring, delta: number) -> (),
__index: (self: TrigintaduonionsSpring, index: string) -> any,
__newindex: (self: TrigintaduonionsSpring, index: string, value: any) -> (),
}

TrigintaduonionsSpring._type = "TrigintaduonionsSpring"

local function evaluateTrigintaduonionStateInto(
outPos: { number },
outVel: { number },
currentPosition: Trigintaduonion,
currentVelocity: Trigintaduonion,
targetPosition: Trigintaduonion,
dampingFactor: number,
speed: number,
dt: number
): boolean
if dt <= 0 or speed <= 0 then
return false
end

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

local positionDecay = angFreq * cosTheta + dampingFactor * sinTheta
local pullToTarget = 1 - positionDecay
local velPosPush = sinTheta / speed
local velPushRate = speed * sinTheta
local velocityDecay = angFreq * cosTheta - dampingFactor * sinTheta

for i = 1, DIM do
	local pi = currentPosition[i]
	local vi = currentVelocity[i]
	local ti = targetPosition[i]
	outPos[i] = pi * positionDecay + ti * pullToTarget + vi * velPosPush
	outVel[i] = (ti - pi) * velPushRate + vi * velocityDecay
end

return true


end

local function _positionVelocity(
self: TrigintaduonionsSpring,
now: number
): (Trigintaduonion, Trigintaduonion)
local rawSelf = self :: any
if now == rawSelf._cachedTime then
return rawSelf._cachedPosition :: Trigintaduonion, rawSelf._cachedVelocity :: Trigintaduonion
end

local stepped = evaluateTrigintaduonionStateInto(
	EVAL_POS_ARRAY,
	EVAL_VEL_ARRAY,
	rawSelf._position,
	rawSelf._velocity,
	rawSelf._target,
	rawSelf._damping,
	rawSelf._speed,
	now - rawSelf._time
)

if not stepped then
	rawSelf._cachedTime = now
	rawSelf._cachedPosition = rawSelf._position
	rawSelf._cachedVelocity = rawSelf._velocity
	return rawSelf._position :: Trigintaduonion, rawSelf._velocity :: Trigintaduonion
end

local posBuf: Trigintaduonion = rawSelf._statePosBuf
local velBuf: Trigintaduonion = rawSelf._stateVelBuf
Trigintaduonions.copyInto(posBuf, EVAL_POS_TRIG)
Trigintaduonions.copyInto(velBuf, EVAL_VEL_TRIG)

rawSelf._cachedTime = now
rawSelf._cachedPosition = posBuf
rawSelf._cachedVelocity = velBuf

return posBuf, velBuf


end

local function commitState(rawSelf: any, pos: Trigintaduonion, vel: Trigintaduonion, now: number)
rawSelf._position = copyTrig(pos)
rawSelf._velocity = copyTrig(vel)
rawSelf._time = now
rawSelf._cachedTime = now
rawSelf._cachedPosition = rawSelf._position
rawSelf._cachedVelocity = rawSelf._velocity
end

function TrigintaduonionsSpring.new(
initial: Trigintaduonion?,
damping: number?,
speed: number?,
clock: (() -> number)?
): TrigintaduonionsSpring
local l_initial = initial or Trigintaduonions.identity
local l_damping = if damping ~= nil then math.max(0, damping) else 1
local l_speed = if speed ~= nil then math.max(0, speed) else 1
local l_clock = clock or os.clock
local now = l_clock()

local initialCopy = copyTrig(l_initial)
local statePosBuf = Trigintaduonions.new()
local stateVelBuf = Trigintaduonions.new()
Trigintaduonions.copyInto(statePosBuf, initialCopy)
local zeroVel = Trigintaduonions.new()

local self = {
	_clock = l_clock,
	_time = now,
	_position = copyTrig(initialCopy),
	_velocity = zeroVel,
	_target = copyTrig(initialCopy),
	_damping = l_damping,
	_speed = l_speed,
	_initial = initialCopy,
	_cachedTime = now,
	_cachedPosition = copyTrig(initialCopy),
	_cachedVelocity = zeroVel,
	_statePosBuf = statePosBuf,
	_stateVelBuf = stateVelBuf,
}

return (setmetatable(self, TrigintaduonionsSpring) :: any) :: TrigintaduonionsSpring


end

local function Reset(self: TrigintaduonionsSpring, target: Trigintaduonion?)
local rawSelf = self :: any
local now = rawSelf._clock()
local setTo: Trigintaduonion = if target ~= nil then copyTrig(target :: Trigintaduonion) else copyTrig(rawSelf._initial)
commitState(rawSelf, setTo, Trigintaduonions.new(), now)
rawSelf._target = copyTrig(setTo)
end

TrigintaduonionsSpring.Reset = Reset

local function Impulse(self: TrigintaduonionsSpring, velocity: Trigintaduonion)
local rawSelf = self :: any
local now = rawSelf._clock()
local pos, vel = _positionVelocity(self, now)

Trigintaduonions.addInto(IMPULSE_VEL_TRIG, vel, velocity)
Trigintaduonions.copyInto(rawSelf._stateVelBuf, IMPULSE_VEL_TRIG)

commitState(rawSelf, pos, rawSelf._stateVelBuf, now)


end

TrigintaduonionsSpring.Impulse = Impulse

local function TimeSkip(self: TrigintaduonionsSpring, delta: number)
local rawSelf = self :: any
local now = rawSelf._clock()
local position, velocity = _positionVelocity(self, now + delta)
commitState(rawSelf, position, velocity, now)
end

TrigintaduonionsSpring.TimeSkip = TimeSkip

function TrigintaduonionsSpring.__index(self: TrigintaduonionsSpring, index: string): any
local rawSelf = self :: any
local member = (TrigintaduonionsSpring :: any)[index]
if member ~= nil then
return member
elseif index == "Position" or index == "p" then
local position, _ = _positionVelocity(self, rawSelf._clock())
return copyTrig(position)
elseif index == "Velocity" or index == "v" then
local _, velocity = _positionVelocity(self, rawSelf._clock())
return copyTrig(velocity)
elseif index == "Target" or index == "t" then
return copyTrig(rawSelf._target)
elseif index == "Damping" or index == "d" then
return rawSelf._damping
elseif index == "Speed" or index == "s" then
return rawSelf._speed
elseif index == "Clock" then
return rawSelf._clock
end
error(string.format(ERROR_FORMAT, tostring(index)), 2)
end

function TrigintaduonionsSpring.__newindex(self: TrigintaduonionsSpring, index: string, value: any)
local rawSelf = self :: any
local now = rawSelf._clock()
if index == "Position" or index == "p" then
local _, velocity = _positionVelocity(self, now)
commitState(rawSelf, value, velocity, now)
elseif index == "Velocity" or index == "v" then
local position, _ = _positionVelocity(self, now)
commitState(rawSelf, position, value, now)
elseif index == "Target" or index == "t" then
local position, velocity = _positionVelocity(self, now)
commitState(rawSelf, position, velocity, now)
rawSelf._target = copyTrig(value)
elseif index == "Damping" or index == "d" then
local position, velocity = _positionVelocity(self, now)
commitState(rawSelf, position, velocity, now)
rawSelf._damping = math.max(0, value)
elseif index == "Speed" or index == "s" then
local position, velocity = _positionVelocity(self, now)
commitState(rawSelf, position, velocity, now)
rawSelf._speed = if value < 0 then 0 else value
elseif index == "Clock" then
local position, velocity = _positionVelocity(self, now)
local newTime = value()
rawSelf._clock = value
commitState(rawSelf, position, velocity, newTime)
else
error(string.format(ERROR_FORMAT, tostring(index)), 2)
end
end

return TrigintaduonionsSpring