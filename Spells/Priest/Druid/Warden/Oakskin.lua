--[[
    Script Name    : Spells/Priest/Druid/Warden/Oakskin.lua
    Script Author  : LordPazuzu
    Script Date    : 2024.11.16 08:11:12
    Script Purpose : 
                   : 
--]]

--[[ Info from spell_display_effects (remove from script when done)

*Increases STA of target by 23.4
*Increases WIS of target by 31.0
*Increases Mitigation of target vs elemental, noxious and arcane damage by 207

--]]


function cast(Caster, Target, Sta, Wis, Mit)
    AddSpellBonus(Target, 1, Sta)
    AddSpellBonus(Target, 3, Wis)
    AddSpellBonus(Target, 201, Mit)
    AddSpellBonus(Target, 202, Mit)
    AddSpellBonus(Target, 203, Mit)
end

function remove(Caster, Target)
    RemoveSpellBonus(Target)
end
