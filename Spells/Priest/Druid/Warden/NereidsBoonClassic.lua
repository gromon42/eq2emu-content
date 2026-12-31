--[[
    Script Name    : Spells/Priest/Druid/Warden/NereidsBoonClassic.lua
    Script Author  : LordPazuzu
    Script Date    : 2024.11.16 08:11:20
    Script Purpose : 
                   : 
--]]

--[[ Info from spell_display_effects (remove from script when done)

*Allows group members (AE) to breathe under water
*Grants Fish Vision to group members (AE)

--]]


function cast(Caster, Target)
    BreatheUnderwater(Target, true)
    SetVision(Target, 4)
end

function remove(Caster, Target)
    BreatheUnderwater(Target, false)
    SetVision(Target, 0)
end
