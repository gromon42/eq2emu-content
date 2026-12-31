--[[
    Script Name    : Spells/Mage/Enchanter/Coercer/LysirasForcedJig.lua
    Script Purpose : Lysira's Forced Jig: the target dances
    Script Author  : classspells (Eternal Pigs, item 13)
    Script Date    : 2026.12.30
--]]

function cast(Caster, Target)
    PlayAnimationString(Target, "dance", nil, true)
end
