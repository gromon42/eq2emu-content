--[[
    Script Name    : Spells/Fighter/Brawler/Monk/WindWalkClassic.lua
    Script Author  : LordPazuzu
    Script Date    : 2024.11.08 03:11:53
    Script Purpose : 
                   : 
--]]

--[[ Info from spell_display_effects (remove from script when done)

*Grants invisibility to caster
*Suspends caster's movement speed enhancements

--]]

function cast(Caster, Target)
    -- Grants invisibility to caster
    Stealth(2, Target)
end

function tick(Caster, Target)
end

function remove(Caster, Target)
    RemoveInvis(Target)
end
