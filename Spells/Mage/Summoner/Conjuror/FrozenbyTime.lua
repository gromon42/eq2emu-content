--[[
    Script Name    : Spells/Mage/Summoner/Conjuror/FrozenbyTime.lua
    Script Author  : LordPazuzu
    Script Date    : 2024.11.13 10:11:53
    Script Purpose : 
                   : 
--]]

--[[ Info from spell_display_effects (remove from script when done)

*Inflicts 131 - 161 magic damage on target
*Stuns target
	*If Target is not Epic
*Resistibility increases against targets higher than level 29.

--]]


function cast(Caster, Target, DmgType, MinVal, MaxVal)
    SpellDamage(Target, DmgType, MinVal, MaxVal)
    if not IsEpic(Target) then
        AddControlEffect(Target, 4)
    end
end

function remove(Caster, Target)
    RemoveControlEffect(Target, 4)
end
