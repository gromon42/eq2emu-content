--[[
    Script Name    : Spells/Priest/Druid/Warden/Barbcoat.lua
    Script Author  : LordPazuzu
    Script Date    : 2024.11.16 08:11:11
    Script Purpose : 
                   : 
--]]

--[[ Info from spell_display_effects (remove from script when done)

*When damaged with a melee weapon this spell will cast Thorns on target's attacker.  
	*Inflicts 6 - 7 piercing damage on target

--]]


function cast(Caster, Target, DmgType, MinVal, MaxVal)
    AddProc(Target, 4, 100)
end

function proc(Caster, Target, Type, DmgType, MinVal, MaxVal)
    if Type == 4 then
        ProcDamage(Caster, Target, "Thorns", DmgType, MinVal, MaxVal)
    end
end

function remove(Caster, Target)
    RemoveProc(Target)
end
