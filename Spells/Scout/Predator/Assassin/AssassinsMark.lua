--[[
    Script Name    : Spells/Scout/Predator/Assassin/AssassinsMark.lua
    Script Author  : LordPazuzu
    Script Date    : 2024.11.22 04:11:17
    Script Purpose : 
                   : 
--]]

--[[ Info from spell_display_effects (remove from script when done)

*When damaged with a melee weapon this spell has a 5% chance to cast Marked on target.  Lasts for 36.0 seconds.  
	*When damaged with a melee weapon this spell will cast Agonizing Pain on target.  
		*Inflicts 45 - 75 piercing damage on target
		*Grants a total of 5 triggers of the spell.
	*Grants a total of 1 trigger of the spell.

--]]


-- When damaged with a melee weapon: 5% chance to mark the target; once marked, the next 5 melee hits on it
-- inflict Agonizing Pain, then the mark is used up
function cast(Caster, Target, DmgType, MinVal, MaxVal)
    Marks = 0
    AddProc(Target, 4, 100)
end

function proc(Self, Attacker, Type, DmgType, MinVal, MaxVal)
    if Type ~= 4 or Attacker == nil then
        return
    end
    if Marks ~= nil and Marks > 0 then
        ProcDamage(Attacker, Self, "Agonizing Pain", DmgType, MinVal, MaxVal)
        Marks = Marks - 1
        if Marks == 0 then
            CancelSpell()
        end
    elseif math.random(100) <= 5 then
        Marks = 5
    end
end

function remove(Caster, Target)
    RemoveProc(Target)
end
