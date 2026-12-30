--[[
    Script Name    : Spells/Scout/Predator/Assassin/SlipAwayClassic.lua
    Script Author  : LordPazuzu
    Script Date    : 2024.11.22 04:11:51
    Script Purpose : 
                   : 
--]]

--[[ Info from spell_display_effects (remove from script when done)

*Grants See Invisibility to caster
*Grants stealth to caster
*Suspends caster's movement speed enhancements
*This effect cancels during combat

--]]


function cast(Caster, Target)
    -- Grants See Invisibility and stealth to caster
    SetSeeInvis(Target, 1)
    Stealth(1)
end

function remove(Caster, Target)
    RemoveStealth()
    SetSeeInvis(Target, 0)
end
