--[[
    Script Name    : Spells/Fighter/Warrior/Guardian/StoneskinAll.lua
    Script Purpose : Stoneskin, all damage (5855), cast by Guardian Sphere
    Script Author  : classspells (Eternal Pigs, item 13)
    Script Date    : 2026.12.31
--]]

-- Absorbs the next hit of any kind entirely (1 hit, 10 s); the one hit casts it on themselves (castable stunned).
function cast(Caster, Target)
    AddWard(0, 0, 0, 0, 0, 0, 0, 1)
end

function remove(Caster, Target)
    RemoveWard()
end
