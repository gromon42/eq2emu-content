--[[
    Script Name    : Spells/Scout/Predator/Ranger/ForestersInsight.lua
    Script Author  : LordPazuzu
    Script Date    : 2024.12.02 08:12:00
    Script Purpose : 
                   : 
--]]

--[[ Info from spell_display_effects (remove from script when done)

*Increases AGI of caster by 18.8
*Increases Haste of caster by 16.0
*Increases in-combat movement speed of caster by 4.5%
*Adds 14.0% to base avoidance.
*Increases Mitigation of caster vs physical damage by 292
*Increases Mitigation of caster vs elemental, noxious and arcane damage by 379

--]]


function cast(Caster, Target, Agi, Haste, CombatSpeed, Avoid, PhysMit, ElemMit)
    -- Increases AGI of caster by 18.8
    AddSpellBonus(Target, 2, Agi)
    -- Increases Haste of caster by 16.0
    AddSpellBonus(Target, 617, Haste)
    -- (Increases in-combat movement speed of caster by 4.5%: no in-combat speed stat on this server)
    -- Adds 14.0% to base avoidance.
    AddSpellBonus(Target, 696, Avoid)
    -- Increases Mitigation of caster vs physical damage by 292, vs elemental, noxious and arcane by 379
    AddSpellBonus(Target, 200, PhysMit)
    AddSpellBonus(Target, 201, ElemMit)
    AddSpellBonus(Target, 202, ElemMit)
    AddSpellBonus(Target, 203, ElemMit)
end

function remove(Caster, Target)
    RemoveSpellBonus(Target)
end
