--[[
    Script Name    : Spells/Priest/Shaman/Mystic/AncestralWardClassic.lua
    Script Author  : LordPazuzu
    Script Date    : 2024.11.20 12:11:13
    Script Purpose : 
                   : 
--]]

--[[ Info from spell_display_effects (remove from script when done)

*Wards target against 318 points of all damage

--]]


function cast(Caster, Target, Ward)
    AddWard(Ward)
end

function remove(Caster, Target)
    RemoveWard()
end
