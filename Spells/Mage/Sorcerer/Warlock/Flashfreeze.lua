--[[
    Script Name    : Spells/Mage/Sorcerer/Warlock/Flashfreeze.lua
    Script Author  : LordPazuzu
    Script Date    : 2024.11.13 06:11:12
    Script Purpose : 
                   : 
--]]

--[[ Info from spell_display_effects (remove from script when done)

*Inflicts 124 - 230 poison damage on target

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
