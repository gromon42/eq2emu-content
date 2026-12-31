--[[
    Script Name    : Spells/Mage/Summoner/Conjuror/RepairServant.lua
    Script Author  : LordPazuzu
    Script Date    : 2024.11.13 10:11:11
    Script Purpose : 
                   : 
--]]

--[[ Info from spell_display_effects (remove from script when done)

*Dispels 25 levels of any hostile effects on target
*Heals target for 230

--]]


function cast(Caster, Target, Heal, CureLevels)
    SpellHeal("Heal", Heal)
    CureByType(1, 1, "", CureLevels)
    CureByType(1, 2, "", CureLevels)
    CureByType(1, 3, "", CureLevels)
    CureByType(1, 4, "", CureLevels)
end
