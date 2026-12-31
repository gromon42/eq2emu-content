--[[
    Script Name    : Spells/Mage/Sorcerer/Warlock/CurseofDarknessClassic.lua
    Script Author  : LordPazuzu
    Script Date    : 2024.11.13 05:11:13
    Script Purpose : 
                   : 
--]]

--[[ Info from spell_display_effects (remove from script when done)

*On a hostile spell cast this spell will cast Curse of Darkness on target of spell.  
	*Inflicts 29 - 35 poison damage on target encounter

--]]


function cast(Caster, Target, DmgType, MinVal, MaxVal)
    AddProc(Target, 5, 100)
end

function proc(Owner, Enemy, Type, DmgType, MinVal, MaxVal)
    if Type == 5 and Enemy ~= nil and IsAlive(Enemy) then
        ProcDamage(Owner, Enemy, "Curse of Darkness", DmgType, MinVal, MaxVal)
    end
end

function remove(Caster, Target)
    RemoveProc(Target)
end
