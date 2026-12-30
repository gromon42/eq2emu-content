--[[
    Script Name    : Spells/Commoner/Cripple.lua
    Script Author  : neatz09
    Script Date    : 2020.09.25 01:09:54
    Script Purpose : Subspell for wall of rage
                   : 
--]]

function cast(Caster, Target, Snare)
	SetSpellSnareValue(Snare, Target)
	AddControlEffect(Target, 11)
	AddProc(Target, 2, 5)
end

function proc(Caster, Target, Type)
	if Type == 2 then
		CancelSpell()
	end
end

function remove(Caster, Target)
	RemoveControlEffect(Target, 11)
	RemoveProc(Target)
end
