--[[
    Script Name    : Spells/Priest/Shaman/Defiler/EerieAvengerSave.lua
    Script Purpose : Eerie Avenger (5870), cast by Eerie Avenger
    Script Author  : classspells (Eternal Pigs, group 2)
    Script Date    : 2026.12.31
--]]

-- Wards Ward points of all damage for 15 s and heals Heal at once.
function cast(Caster, Target, Ward, Heal)
    AddWard(Ward)
    SpellHeal("Heal", Heal, Heal, Caster)
end

function remove(Caster, Target)
    RemoveWard()
end
