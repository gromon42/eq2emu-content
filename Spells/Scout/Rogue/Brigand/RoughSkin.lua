--[[
    Script Name    : Spells/Scout/Rogue/Brigand/RoughSkin.lua
    Script Author  : LordPazuzu
    Script Date    : 2024.12.04 03:12:42
    Script Purpose : 
                   : 
--]]

--[[ Info from spell_display_effects (remove from script when done)

*Increases AGI of caster by 28.2
*Adds 14.0% to base avoidance.
*Increases Mitigation of caster vs physical damage by 377
*Increases Mitigation of caster vs elemental, noxious and arcane damage by 379

--]]


function cast(Caster, Target, Agi, Avoid, PhysMit, ElemMit)
    -- Increases AGI of caster by 28.2
    AddSpellBonus(Target, 2, Agi)
    -- Adds 14.0% to base avoidance.
    AddSpellBonus(Target, 696, Avoid)
    -- Increases Mitigation of caster vs physical damage by 377, vs elemental, noxious and arcane by 379
    AddSpellBonus(Target, 200, PhysMit)
    AddSpellBonus(Target, 201, ElemMit)
    AddSpellBonus(Target, 202, ElemMit)
    AddSpellBonus(Target, 203, ElemMit)
end

function remove(Caster, Target)
    RemoveSpellBonus(Target)
end
