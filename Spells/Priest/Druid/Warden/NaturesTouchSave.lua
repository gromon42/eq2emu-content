--[[
    Script Name    : Spells/Priest/Druid/Warden/NaturesTouchSave.lua
    Script Purpose : Nature's Touch (5868), cast by Nature's Reprieve
    Script Author  : classspells (Eternal Pigs, group 2)
    Script Date    : 2026.12.31
--]]

-- Heals Heal at once, HoT every 2 s for 24 s, WIS + Wis.
function cast(Caster, Target, Heal, HoT, Wis)
    SpellHeal("Heal", Heal, Heal, Caster)
    AddSpellBonus(Caster, 3, Wis)
end

function tick(Caster, Target, Heal, HoT)
    SpellHeal("Heal", HoT, HoT, Caster)
end

function remove(Caster, Target)
    RemoveSpellBonus(Caster)
end
