--[[
    Script Name    : Spells/Mage/Enchanter/Coercer/LysirasForcedMirth.lua
    Script Purpose : Lysira's Forced Mirth: the target laughs
    Script Author  : classspells (Eternal Pigs, item 13)
    Script Date    : 2026.12.30
--]]

function cast(Caster, Target)
    PlayAnimationString(Target, "laugh", nil, true)
end
