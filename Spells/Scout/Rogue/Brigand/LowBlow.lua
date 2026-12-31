--[[
    Script Name    : Spells/Scout/Rogue/Brigand/LowBlow.lua
    Script Author  : LordPazuzu
    Script Date    : 2024.12.04 03:12:26
    Script Purpose : 
                   : 
--]]

--[[ Info from spell_display_effects (remove from script when done)

*Inflicts 116 - 194 melee damage on target
*Stuns target
	*If Target is not Epic
*Resistibility increases against targets higher than level 29.

--]]


function cast(Caster, Target, DmgType, MinVal, MaxVal)
    -- Inflicts 116 - 194 melee damage on target
    SpellDamage(Target, DmgType, MinVal, MaxVal)
    -- Stuns target, if Target is not Epic
    if not IsEpic(Target) then
        AddControlEffect(Target, 4)
    end
end

function remove(Caster, Target)
    RemoveControlEffect(Target, 4)
end
