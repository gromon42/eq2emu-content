--[[
    Script Name    : Spells/Mage/Enchanter/Coercer/MuddledThinking.lua
    Script Author  : LordPazuzu
    Script Date    : 2024.11.09 10:11:46
    Script Purpose : 
                   : 
--]]

--[[ Info from spell_display_effects (remove from script when done)

*Inflicts 86 - 105 mental damage on target encounter
*Dazes target encounter
*Epic targets gain an immunity to Daze effects of 12.0 seconds and duration is reduced to 1.3 seconds.
*Resistibility increases against targets higher than level 29.

--]]


function cast(Caster, Target, DmgType, MinVal, MaxVal)
    SpellDamage(Target, DmgType, MinVal, MaxVal)
    if not IsEpic(Target) then
        AddControlEffect(Target, 3, 1)
    end
end

function remove(Caster, Target)
    RemoveControlEffect(Target, 3, 1)
end
