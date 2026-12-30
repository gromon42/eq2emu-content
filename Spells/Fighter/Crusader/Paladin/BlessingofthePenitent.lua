--[[
    Script Name    : Spells/Fighter/Crusader/Paladin/BlessingofthePenitent.lua
    Script Author  : LordPazuzu
    Script Date    : 2024.11.09 09:11:14
    Script Purpose : 
                   : 
--]]

function cast(Caster, Target, Sta, Str, Mit)
    AddSpellBonus(Target, 1, Sta)
    AddSpellBonus(Target, 0, Str)
    -- Increases Mitigation of caster vs elemental, noxious and arcane damage
    AddSpellBonus(Target, 201, Mit)
    AddSpellBonus(Target, 202, Mit)
    AddSpellBonus(Target, 203, Mit)
end

function remove(Caster, Target)
    RemoveSpellBonus(Target)
end
