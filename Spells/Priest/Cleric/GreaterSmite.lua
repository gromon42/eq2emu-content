--[[
    Script Name    : Spells/Priest/Cleric/GreaterSmite.lua
    Script Author  : LordPazuzu
    Script Date    : 2022.11.30 01:11:56
    Script Purpose : 
                   : 
--]]

-- Inflicts 25 - 31 divine damage on target

function cast(Caster, Target, DmgType, MinVal, MaxVal)
	-- Damage must land before the break-on-damage proc exists: a proc fired from
	-- inside this cast() would wait on this spell's own script lock forever.
	SpellDamage(Target, DmgType, MinVal, MaxVal)
	if not IsEpic(Target) then
		AddControlEffect(Target, 3)
		AddProc(Target, 15, 100)
	end
end

function proc(Caster, Target, Type)
	if Type == 15 then
		CancelSpell()
	end
end

function remove(Caster, Target)
    RemoveControlEffect(Target, 3)
end
