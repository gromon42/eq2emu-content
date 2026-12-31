--[[
    Script Name    : Spells/Mage/Summoner/Conjuror/ProtectServant.lua
    Script Purpose : Protect Servant (5871), cast by Minion's Intervention
    Script Author  : classspells (Eternal Pigs, group 2)
    Script Date    : 2026.12.31
--]]

-- Cures one trauma, arcane, noxious and elemental effect each, up to Levels levels, and heals Heal.
function cast(Caster, Target, Levels, Heal)
    for DetType = 1, 4 do
        CureByType(1, DetType, "", Levels, Caster)
    end
    SpellHeal("Heal", Heal, Heal, Caster)
end
