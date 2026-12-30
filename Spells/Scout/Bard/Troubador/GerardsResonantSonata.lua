--[[
    Script Name    : Spells/Scout/Bard/Troubador/GerardsResonantSonata.lua
    Script Author  : LordPazuzu
    Script Date    : 2024.11.22 04:11:43
    Script Purpose : 
                   : 
--]]

--[[ Info from spell_display_effects (remove from script when done)

*Increases Haste of group members (AE) by 9.7

--]]


function cast(Caster, Target, Haste)
    -- Increases Haste of group members (AE) by 9.7
    AddSpellBonus(Target, 617, Haste)
end

function remove(Caster, Target)
    RemoveSpellBonus(Target)
end
