--[[
    Script Name    : Spells/Commoner/ShowerofDaggers.lua
    Script Author  : neatz09
    Script Date    : 2020.04.12 11:04:09
    Script Purpose : 
                   : 
--]]

-- Heroic opportunity (mage + scout): for 5 minutes the finisher's melee hits may strike the target with
-- Daggers, magic damage, about 5 times per minute.
-- spell_data tier 1 holds only the damage type, so the damage per level of the finisher is set here.
-- The proc chance is per hit: 5 per minute at the main-hand weapon's delay (25% at 3 seconds).

local MIN_PER_LEVEL = 2.0
local MAX_PER_LEVEL = 3.0
local PROCS_PER_MINUTE = 5

function cast(Caster, Target, DmgType)
	local DelayMs = GetInfoStructUInt(Target, "primary_weapon_delay")
	if DelayMs == nil or DelayMs <= 0 then
		DelayMs = 3000
	end
	local Chance = math.min(100, PROCS_PER_MINUTE * DelayMs / 600)
	AddProc(Target, 3, Chance)
end

function proc(Caster, Target, Type, DmgType)
	local Level = GetLevel(Caster) * 1.08
	ProcDamage(Caster, Target, "Daggers", DmgType, Level * MIN_PER_LEVEL, Level * MAX_PER_LEVEL)
end

function remove(Caster, Target)
	RemoveProc(Target)
end
