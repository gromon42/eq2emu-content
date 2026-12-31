--[[
    Script Name    : Spells/Fighter/Warrior/Guardian/SentinelStoneskin.lua
    Script Purpose : Stoneskin (5850), cast by Sentinel's proc
    Script Author  : classspells (Eternal Pigs, item 13)
    Script Date    : 2026.12.30
--]]

-- Absorbs the next physical hit entirely (1 hit, 10 s); the victim casts it on themselves (castable stunned).
function cast(Caster, Target)
    AddWard(0, 0, 1, 0, 0, 0, 0, 1)
end

function remove(Caster, Target)
    RemoveWard()
end
