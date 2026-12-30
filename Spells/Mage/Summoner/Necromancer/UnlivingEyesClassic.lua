--[[
    Script Name    : Spells/Mage/Summoner/Necromancer/UnlivingEyesClassic.lua
    Script Author  : LordPazuzu
    Script Date    : 2024.11.14 02:11:53
    Script Purpose : 
                   : 
--]]

--[[ Info from spell_display_effects (remove from script when done)

*Grants See Invisibility to group members (AE)
*Grants Ultravision to group members (AE)

--]]


function cast(Caster, Target)
    SetSeeInvis(Target, 1)
    SetVision(Target, 1)
end

function remove(Caster, Target)
    SetSeeInvis(Target, 0)
    SetVision(Target, 0)
end
