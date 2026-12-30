--[[
    Script Name    : Spells/Mage/Enchanter/Coercer/Sibyllant.lua
    Script Author  : LordPazuzu
    Script Date    : 2024.11.09 10:11:38
    Script Purpose : 
                   : 
--]]

--[[ Info from spell_display_effects (remove from script when done)

*When damaged with a melee weapon this spell will cast Convulsions on target.  
	*Inflicts 88 - 107 mental damage on target
	*Grants a total of 3 triggers of the spell.

--]]


function cast(Caster, Target, DmgType, MinVal, MaxVal)
    SetSpellTriggerCount(3, 1)
    AddProc(Target, 4, 100)
end

function proc(Owner, Attacker, Type, DmgType, MinVal, MaxVal)
    if Type == 4 and Owner ~= nil and IsAlive(Owner) then
        local Source = GetSpellCaster()
        if Source == nil then
            Source = Attacker
        end
        ProcDamage(Source, Owner, "Convulsions", DmgType, MinVal, MaxVal)
        RemoveTriggerFromSpell()
    end
end

function remove(Caster, Target)
    RemoveProc(Target)
end
