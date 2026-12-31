--[[
    Script Name    : Spells/Scout/Rogue/Brigand/CussClassic.lua
    Script Author  : LordPazuzu
    Script Date    : 2024.12.28 11:12:43
    Script Purpose : 
                   : 
--]]

--[[ Info from spell_display_effects (remove from script when done)

*Dispels 38 levels of arcane beneficial effects on target
*Interrupts target
*Increases Threat to target by 1,456 

--]]


function cast(Caster, Target, DispelLevel, Hate)
    -- Interrupts target
    Interrupt(Caster, Target)
    -- Increases Threat to target by 1,456
    AddHate(Caster, Target, Hate, 1)
    -- "Dispels 38 levels of arcane beneficial effects on target": no dispel of beneficial effects in the scripts
end
