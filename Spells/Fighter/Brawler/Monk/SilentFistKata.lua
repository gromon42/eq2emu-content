--[[
    Script Name    : Spells/Fighter/Brawler/Monk/SilentFistKata.lua
    Script Purpose : Silent Fist Kata: a monk kata (animation)
    Script Author  : classspells (Eternal Pigs, item 13)
    Script Date    : 2026.12.30
--]]

function cast(Caster, Target)
    PlayAnimationString(Caster, "monk_defensive_buff", nil, true)
end
