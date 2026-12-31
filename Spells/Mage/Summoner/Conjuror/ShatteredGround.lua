--[[
    Script Name    : Spells/Mage/Summoner/Conjuror/ShatteredGround.lua
    Script Author  : LordPazuzu
    Script Date    : 2024.11.13 10:11:15
    Script Purpose : 
                   : 
--]]

--[[ Info from spell_display_effects (remove from script when done)

*Inflicts 41 - 50 magic damage on target encounter instantly and every second
*Dazes target encounter
	*If Target is not Epic
*Resistibility increases against targets higher than level 29.

--]]


function cast(Caster, Target, DmgType, MinVal, MaxVal)
    SpellDamage(Target, DmgType, MinVal, MaxVal)
    if not IsEpic(Target) then
        AddControlEffect(Target, 3, 1)
    end
end

function tick(Caster, Target, DmgType, MinVal, MaxVal)
    SpellDamage(Target, DmgType, MinVal, MaxVal)
end

function remove(Caster, Target)
    RemoveControlEffect(Target, 3, 1)
end
