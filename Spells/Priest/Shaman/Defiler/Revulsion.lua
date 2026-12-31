--[[
    Script Name    : Spells/Priest/Shaman/Defiler/Revulsion.lua
    Script Author  : LordPazuzu
    Script Date    : 2024.11.19 06:11:22
    Script Purpose : 
                   : 
--]]

--[[ Info from spell_display_effects (remove from script when done)

*Decreases STR, AGI, WIS and INT of target by 2.7
*Decreases Max Health of target by 0.5%

--]]


function cast(Caster, Target, Stats, Health)
    AddSpellBonus(Target, 0, Stats)
    AddSpellBonus(Target, 2, Stats)
    AddSpellBonus(Target, 3, Stats)
    AddSpellBonus(Target, 4, Stats)
    AddSpellBonus(Target, 607, Health)
end

function remove(Caster, Target)
    RemoveSpellBonus(Target)
end
