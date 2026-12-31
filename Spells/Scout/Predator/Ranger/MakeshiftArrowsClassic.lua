--[[
    Script Name    : Spells/Scout/Predator/Ranger/MakeshiftArrowsClassic.lua
    Script Author  : LordPazuzu
    Script Date    : 2024.11.25 09:11:44
    Script Purpose : 
                   : 
--]]

--[[ Info from spell_display_effects (remove from script when done)

*On a ranged hit this spell may cast Makeshift Arrow on target of attack.  Triggers about 14.4 times per minute. 
	*Inflicts 37 piercing damage on target
	*This effect can only trigger once every 0.1 seconds.

--]]


-- On a ranged hit this spell may cast Makeshift Arrow on target of attack (about 14 times a minute)
function cast(Caster, Target, DmgType, Dmg)
    AddProc(Target, 18, 85)
end

function proc(Self, Victim, Type, DmgType, Dmg)
    if Type == 18 and Victim ~= nil then
        ProcDamage(Self, Victim, "Makeshift Arrow", DmgType, Dmg, Dmg)
    end
end

function remove(Caster, Target)
    RemoveProc(Target)
end
