--[[
    Script Name    : Spells/Priest/Shaman/Defiler/BalefulCountenance.lua
    Script Author  : LordPazuzu
    Script Date    : 2024.11.19 06:11:40
    Script Purpose : 
                   : 
--]]

--[[ Info from spell_display_effects (remove from script when done)

*Shapechanges caster into a chaos essence
*Increases STA of caster by 7.7
*Increases WIS of caster by 28.8
*Grants See Invisibility to caster
*Increases Mitigation of caster vs elemental, noxious and arcane damage by 428

--]]


function cast(Caster, Target, Sta, Wis, Resist)
    AddSpellBonus(Target, 1, Sta)
    AddSpellBonus(Target, 3, Wis)
    AddSpellBonus(Target, 201, Resist)
    AddSpellBonus(Target, 202, Resist)
    AddSpellBonus(Target, 203, Resist)
    SetSeeInvis(Target, 1)
    SetIllusion(Target, 3717)
end

function remove(Caster, Target)
    RemoveSpellBonus(Target)
    SetSeeInvis(Target, 0)
    ResetIllusion(Target)
end
