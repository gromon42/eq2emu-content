--[[
    Script Name    : Spells/Scout/Bard/Dirge/VerliensKeenofDespair.lua
    Script Author  : Neatz09
    Script Date    : 9/18/2020
    Script Purpose : 
                   : 
--]]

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
