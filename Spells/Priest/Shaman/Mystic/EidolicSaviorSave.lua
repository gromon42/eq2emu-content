--[[
    Script Name    : Spells/Priest/Shaman/Mystic/EidolicSaviorSave.lua
    Script Purpose : Eidolic Savior (5869), cast by Eidolic Savior
    Script Author  : classspells (Eternal Pigs, group 2)
    Script Date    : 2026.12.31
--]]

-- Wards Ward points of all damage, heals Heal at once, power + Power every 6 s for 36 s
-- (the ward is kept at 0 so the power keeps coming).
function cast(Caster, Target, Ward, Heal, Power)
    AddWard(Ward, 1)
    SpellHeal("Heal", Heal, Heal, Caster)
end

function tick(Caster, Target, Ward, Heal, Power)
    SpellHeal("Power", Power, Power, Caster)
end

function remove(Caster, Target)
    RemoveWard()
end
