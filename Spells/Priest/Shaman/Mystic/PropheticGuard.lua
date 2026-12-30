--[[
    Script Name    : Spells/Priest/Shaman/Mystic/PropheticGuard.lua
    Script Author  : LordPazuzu
    Script Date    : 2024.11.20 12:11:39
    Script Purpose : 
                   : 
--]]

--[[ Info from spell_display_effects (remove from script when done)

*Wards group members (AE) against 13 points of noxious damage
*Increases Mitigation of group members (AE) vs noxious damage by 261

--]]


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
