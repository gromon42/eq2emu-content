--[[
    Script Name    : Spells/Scout/Bard/Troubador/RousingCelebration.lua
    Script Purpose : Rousing Celebration: drum, the group cheers
    Script Author  : classspells (Eternal Pigs, item 13)
    Script Date    : 2026.12.30
--]]

function cast(Caster, Target)
    PlayAnimationString(Caster, "cast_instrument_drum", nil, true)
    PlayAnimationString(Caster, "cheer", nil, true, true, true)
end
