--[[
    Script Name    : Spells/Priest/Shaman/Defiler/CurseofShieldingWard.lua
    Script Purpose : Curse of Shielding ward (5852), cast by the curse
    Script Author  : classspells (Eternal Pigs, item 13)
    Script Date    : 2026.12.30
--]]

-- Wards against Ward points of all damage for 24 s; the one hit casts it on themselves (castable stunned).
function cast(Caster, Target, Ward)
    AddWard(Ward)
end

function remove(Caster, Target)
    RemoveWard()
end
