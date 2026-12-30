--[[
    Script Name    : Spells/Mage/Enchanter/Illusionist/PrismaticDiscord.lua
    Script Author  : LordPazuzu
    Script Date    : 2024.11.12 11:11:08
    Script Purpose : 
                   : 
--]]

--[[ Info from spell_display_effects (remove from script when done)

*On a combat hit this spell will cast Prismatic Shock on target of attack.  
	*Inflicts 103 - 126 mental damage on target
	*Grants a total of 3 triggers of the spell.

--]]


function cast(Caster, Target, DmgType, MinVal, MaxVal)
    SetSpellTriggerCount(3, 1)
    AddProc(Target, 3, 100)
end

function proc(Owner, Enemy, Type, DmgType, MinVal, MaxVal)
    if Type == 3 and Enemy ~= nil and IsAlive(Enemy) then
        ProcDamage(Owner, Enemy, "Prismatic Shock", DmgType, MinVal, MaxVal)
        RemoveTriggerFromSpell()
    end
end

function remove(Caster, Target)
    RemoveProc(Target)
end
