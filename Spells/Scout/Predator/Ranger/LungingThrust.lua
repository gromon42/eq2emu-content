--[[
    Script Name    : Spells/Scout/Predator/Ranger/LungingThrust.lua
    Script Author  : LordPazuzu
    Script Date    : 2024.12.02 08:12:11
    Script Purpose : 
                   : 
--]]

--[[ Info from spell_display_effects (remove from script when done)

*Inflicts 71 - 118 melee damage on target
*Roots target
	*If Target is not Epic
*Resistibility increases against targets higher than level 29.

--]]


function cast(Caster, Target, DmgType, MinVal, MaxVal)
    -- Inflicts 71 - 118 melee damage on target
    SpellDamage(Target, DmgType, MinVal, MaxVal)
    -- Roots target, if Target is not Epic
    if not IsEpic(Target) then
        AddControlEffect(Target, 5)
    end
end

function remove(Caster, Target)
    RemoveControlEffect(Target, 5)
end
