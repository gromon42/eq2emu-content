--[[
    Script Name    : Spells/Priest/Druid/Warden/ProtectoroftheForest.lua
    Script Author  : LordPazuzu
    Script Date    : 2024.11.16 08:11:54
    Script Purpose : 
                   : 
--]]

--[[ Info from spell_display_effects (remove from script when done)

*Shapechanges caster into a wolf
*Grants See Invisibility to caster
*Increases Focus of caster by 8.1
*Increases Mitigation of caster vs physical damage by 90
*Increases Mitigation of caster vs elemental, noxious and arcane damage by 342

--]]


function cast(Caster, Target, Focus, PhysMit, Resists)
    SetSeeInvis(Target, 1)
    AddSkillBonus(Target, GetSkillIDByName("Focus"), Focus)
    AddSpellBonus(Target, 200, PhysMit)
    AddSpellBonus(Target, 201, Resists)
    AddSpellBonus(Target, 202, Resists)
    AddSpellBonus(Target, 203, Resists)
    SetIllusion(Target, 216)
end

function remove(Caster, Target)
    RemoveSpellBonus(Target)
    RemoveSkillBonus(Target)
    ResetIllusion(Target)
    SetSeeInvis(Target, 0)
end
