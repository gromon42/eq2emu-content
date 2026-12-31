--[[
    Script Name    : Spells/Scout/Bard/Dirge/DarosDolefulDirge.lua
    Script Author  : LordPazuzu
    Script Date    : 2024.11.21 03:11:44
    Script Purpose : 
                   : 
--]]

--[[ Info from spell_display_effects (remove from script when done)

*Decreases Haste of target encounter by 11.7
*Slows target encounter by 16.2%

--]]


function cast(Caster, Target, Haste, SpeedLeft)
    -- Decreases Haste of target encounter by 11.7
    AddSpellBonus(Target, 617, Haste)
    -- Slows target encounter by 16.2%
    SetSpellSnareValue(100 - SpeedLeft, Target)
    AddControlEffect(Target, 11)
end

function remove(Caster, Target)
    RemoveSpellBonus(Target)
    RemoveControlEffect(Target, 11)
end
