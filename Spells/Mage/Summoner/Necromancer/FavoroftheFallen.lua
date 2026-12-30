--[[
    Script Name    : Spells/Mage/Summoner/Necromancer/FavoroftheFallen.lua
    Script Author  : LordPazuzu
    Script Date    : 2024.11.14 02:11:01
    Script Purpose : 
                   : 
--]]

--[[ Info from spell_display_effects (remove from script when done)

*Increases Max Power of group members (AE) by 64.8
*Increases Mitigation of group members (AE) vs noxious damage by 151

--]]


function cast(Caster, Target, MaxPower, Mit)
    -- Increases Max Power of group members
    AddSpellBonus(Target, 501, MaxPower)
    -- Increases Mitigation of group members
    AddSpellBonus(Target, 202, Mit)
end

function remove(Caster, Target)
    RemoveSpellBonus(Target)
end
