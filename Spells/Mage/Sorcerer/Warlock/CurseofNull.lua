--[[
    Script Name    : Spells/Mage/Sorcerer/Warlock/CurseofNull.lua
    Script Author  : LordPazuzu
    Script Date    : 2024.11.13 06:11:05
    Script Purpose : 
                   : 
--]]

--[[ Info from spell_display_effects (remove from script when done)

*Decreases STR and INT of target by 19.4
*Only affects targets level 20 and above

--]]


function precast(Caster, Target)
    if GetLevel(Target) < 20 then
        return false, 43
    end
    return true
end

function cast(Caster, Target, Stat)
    AddSpellBonus(Target, 0, Stat)
    AddSpellBonus(Target, 4, Stat)
end

function remove(Caster, Target)
    RemoveSpellBonus(Target)
end
