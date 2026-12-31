--[[
    Script Name    : Spells/Scout/Bard/Dirge/MelancholyMelody.lua
    Script Purpose : Melancholy Melody: flute, the group looks sad
    Script Author  : classspells (Eternal Pigs, item 13)
    Script Date    : 2026.12.30
--]]

function cast(Caster, Target)
    PlayAnimationString(Caster, "cast_instrument_flute", nil, true)
    PlayAnimationString(Caster, "sad", nil, true, true, true)
end
