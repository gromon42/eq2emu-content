--[[
    Script Name    : Spells/Mage/Summoner/Necromancer/MendBones.lua
    Script Author  : LordPazuzu
    Script Date    : 2024.11.14 02:11:05
    Script Purpose : 
                   : 
--]]

--[[ Info from spell_display_effects (remove from script when done)

*Dispels 30 levels of any hostile effects on target
*Heals target for 120
*Heals target for 20 every second

--]]


function cast(Caster, Target, Heal, CureLevels, HoT)
    SpellHeal("Heal", Heal)
    CureByType(1, 1, "", CureLevels)
    CureByType(1, 2, "", CureLevels)
    CureByType(1, 3, "", CureLevels)
    CureByType(1, 4, "", CureLevels)
end

function tick(Caster, Target, Heal, CureLevels, HoT)
    SpellHeal("Heal", HoT)
end
