--[[
    Script Name    : Spells/Priest/Shaman/Mystic/PropheticWard.lua
    Script Author  : neatz09
    Script Date    : 2019.10.11 09:10:43
    Script Purpose : 
                   : 
--]]

-- Info from spell_display_effects (remove from script when done)
-- Wards group members (AE) against 13 points of noxious damage
-- Increases Mitigation of group members (AE) vs noxious damage by 261

function cast(Caster, Target, Ward, Mit)
    if Ward ~= nil and Ward > 0 then
        AddWard(Ward, 1, 2)
    end
    AddSpellBonus(Target, 202, Mit)
end

function remove(Caster, Target)
    RemoveWard()
    RemoveSpellBonus(Target)
end
