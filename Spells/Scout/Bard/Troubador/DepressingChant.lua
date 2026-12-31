--[[
    Script Name    : Spells/Scout/Bard/Troubador/DepressingChant.lua
    Script Author  : neatz09
    Script Date    : 2020.09.19 03:09:13
    Script Purpose : 
                   : 
--]]

-- Applies Snare.  Lasts for 24.0 seconds.
--     Slows target by 28.3%
--     5% chance to dispel when target receives hostile action
--     5% chance to dispel when target takes damage
-- Decreases Mitigation of target vs arcane damage by 197

function cast(Caster, Target, SlowAmt, HostileChance, DmgChance, DebuffAmt)
	-- Slows target; 5% chance to dispel when target receives hostile action or takes damage
	SetSpellSnareValue(SlowAmt, Target)
	AddControlEffect(Target, 11)
	AddProc(Target, 2, math.max(HostileChance or 0, DmgChance or 0))
	-- Decreases Mitigation of target vs noxious damage
	AddSpellBonus(Target, 202, DebuffAmt)
end

function proc(Caster, Target, Type)
	if Type == 2 then
		CancelSpell()
	end
end

function remove(Caster, Target)
	RemoveControlEffect(Target, 11)
	RemoveSpellBonus(Target)
	RemoveProc(Target)
end
