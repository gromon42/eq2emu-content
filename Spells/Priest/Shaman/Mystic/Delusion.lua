--[[
    Script Name    : Spells/Priest/Shaman/Mystic/Delusion.lua
    Script Author  : LordPazuzu
    Script Date    : 2024.11.20 12:11:47
    Script Purpose : 
                   : 
--]]

--[[ Info from spell_display_effects (remove from script when done)

*Decreases STR and AGI of target by 18.8

--]]


function cast(Caster, Target, Stats)
    AddSpellBonus(Target, 0, Stats)
    AddSpellBonus(Target, 2, Stats)
end

function remove(Caster, Target)
    RemoveSpellBonus(Target)
end
