--[[
    Script Name    : Spells/Scout/Bard/Dirge/HarlsQuickeningEuphony.lua
    Script Author  : LordPazuzu
    Script Date    : 2024.11.20 04:11:34
    Script Purpose : 
                   : 
--]]

--[[ Info from spell_display_effects (remove from script when done)

*Increases STR and AGI of group members (AE) by 16.9
*Adds 1.4% to base avoidance.

--]]


function cast(Caster, Target, Stat, Avoid)
    -- Increases STR and AGI of group members (AE) by 16.9
    AddSpellBonus(Target, 0, Stat)
    AddSpellBonus(Target, 2, Stat)
    -- Adds 1.4% to base avoidance.
    AddSpellBonus(Target, 696, Avoid)
end

function remove(Caster, Target)
    RemoveSpellBonus(Target)
end
