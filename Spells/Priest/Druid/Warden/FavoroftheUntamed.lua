--[[
    Script Name    : Spells/Priest/Druid/Warden/FavoroftheUntamed.lua
    Script Author  : LordPazuzu
    Script Date    : 2024.11.16 08:11:43
    Script Purpose : 
                   : 
--]]

--[[ Info from spell_display_effects (remove from script when done)

*Wards group members (AE) against 13 points of elemental damage
*Increases Mitigation of group members (AE) vs elemental damage by 261

--]]


function cast(Caster, Target, Ward, Mit)
    if Ward ~= nil and Ward > 0 then
        AddWard(Ward, 1, 2)
    end
    AddSpellBonus(Target, 201, Mit)
end

function remove(Caster, Target)
    RemoveWard()
    RemoveSpellBonus(Target)
end
