--[[
    Script Name    : Spells/Mage/Sorcerer/Warlock/Nullification.lua
    Script Author  : LordPazuzu
    Script Date    : 2024.11.13 06:11:16
    Script Purpose : 
                   : 
--]]

--[[ Info from spell_display_effects (remove from script when done)

*Interrupts target encounter
*Decreases Threat to target encounter by 618 - 756 
*Dazes target encounter
	*If Target is not Epic
*Resistibility increases against targets higher than level 29.

--]]


function cast(Caster, Target, HateA, HateB)
    Interrupt(Caster, Target)
    if HateA ~= nil and HateB ~= nil then
        AddHate(Caster, Target, math.random(math.min(HateA, HateB), math.max(HateA, HateB)), 1)
    end
    if not IsEpic(Target) then
        AddControlEffect(Target, 3, 1)
    end
end

function remove(Caster, Target)
    RemoveControlEffect(Target, 3, 1)
end
