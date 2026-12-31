--[[
    Script Name    : Spells/Priest/Shaman/Defiler/DeadlyInvective.lua
    Script Purpose : Deadly Invective (5857), cast by Dread Invective
    Script Author  : classspells (Eternal Pigs, item 13)
    Script Date    : 2026.12.31
--]]

-- Disease damage at once and every 4 s for 24 s.
function cast(Caster, Target, Dmg)
    SpellDamage(Target, 8, Dmg, Dmg)
end

function tick(Caster, Target, Dmg)
    SpellDamage(Target, 8, Dmg, Dmg)
end
