--[[
    Script Name    : Spells/Priest/Shaman/Mystic/UrsineElder.lua
    Script Author  : LordPazuzu
    Script Date    : 2024.11.20 12:11:49
    Script Purpose : 
                   : 
--]]

--[[ Info from spell_display_effects (remove from script when done)

*Shapechanges caster into a bear
*Increases STA of caster by 7.7
*Increases WIS of caster by 28.8
*Grants See Stealth to caster
*Increases Mitigation of caster vs elemental, noxious and arcane damage by 428

--]]


function cast(Caster, Target, Sta, Wis, Resist)
    AddSpellBonus(Target, 1, Sta)
    AddSpellBonus(Target, 3, Wis)
    AddSpellBonus(Target, 201, Resist)
    AddSpellBonus(Target, 202, Resist)
    AddSpellBonus(Target, 203, Resist)
    SetSeeHide(Target, true)
end

function remove(Caster, Target)
    RemoveSpellBonus(Target)
    SetSeeHide(Target, false)
end
