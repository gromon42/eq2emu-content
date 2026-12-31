--[[
    Script Name    : Spells/Priest/Cleric/Templar/ShieldofFaith.lua
    Script Author  : neatz09
    Script Date    : 2019.10.01 08:10:56
    Script Purpose : 
                   : 
--]]

-- Info from spell_display_effects (remove from script when done)
-- Wards group members (AE) against 13 points of arcane damage
-- Increases Mitigation of group members (AE) vs arcane damage by 769

function cast(Caster, Target, Ward, Mit)
    if Ward ~= nil and Ward > 0 then
        AddWard(Ward, 1, 2)
    end
    AddSpellBonus(Target, 203, Mit)
end

function remove(Caster, Target)
    RemoveWard()
    RemoveSpellBonus(Target)
end
