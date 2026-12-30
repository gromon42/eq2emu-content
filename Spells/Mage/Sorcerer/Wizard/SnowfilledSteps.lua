--[[
    Script Name    : Spells/Mage/Sorcerer/Wizard/SnowfilledSteps.lua
    Script Author  : neatz09
    Script Date    : 2019.11.04 10:11:03
    Script Purpose : 
                   : 
--]]

-- Info from spell_display_effects (remove from script when done)
-- Grants See Invisibility to group members (AE)
-- Grants Fish Vision to group members (AE)

function cast(Caster, Target)
    SetSeeInvis(Target, 1)
    SetVision(Target, 4)
end

function remove(Caster, Target)
    SetSeeInvis(Target, 0)
    SetVision(Target, 0)
end
