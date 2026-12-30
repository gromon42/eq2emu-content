--[[
    Script Name    : Spells/Mage/Enchanter/Coercer/DespoticMind.lua
    Script Author  : LordPazuzu
    Script Date    : 2024.11.09 10:11:46
    Script Purpose : 
                   : 
--]]

--[[ Info from spell_display_effects (remove from script when done)

*On a damage spell hit this spell will cast Despotic Mind on target of spell.  
	*Inflicts 109 - 134 mental damage on target
	*Grants a total of 3 triggers of the spell.

--]]


function cast(Caster, Target, DmgType, MinVal, MaxVal)
    SetSpellTriggerCount(3, 1)
    AddProc(Target, 5, 100)
end

function proc(Owner, Enemy, Type, DmgType, MinVal, MaxVal)
    if Type == 5 and Enemy ~= nil and IsAlive(Enemy) then
        ProcDamage(Owner, Enemy, "Despotic Mind", DmgType, MinVal, MaxVal)
        RemoveTriggerFromSpell()
    end
end

function remove(Caster, Target)
    RemoveProc(Target)
end
