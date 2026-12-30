--[[
    Script Name    : Spells/Fighter/Warrior/Guardian/Plant.lua
    Script Author  : neatz09
    Script Date    : 2019.11.14 08:11:36
    Script Purpose : 
                   : 
--]]

-- Info from spell_display_effects (remove from script when done)
-- Forces targets in Area of Effect to change their selected target to caster.
-- Increases Threat to targets in Area of Effect by 44 
-- Prevents targets in Area of Effect from changing targets
function cast(Caster, Target, Hate)
    -- Forces targets in Area of Effect to change their selected target to caster
    if Target ~= nil and GetID(Target) ~= GetID(Caster) and IsAlive(Target) and not IsPlayer(Target) then
        SetTarget(Target, Caster)
    end
    -- Increases Threat to targets in Area of Effect
    AddHate(Caster, Target, Hate, 1)
    -- "Prevents targets from changing targets": needs the server (target lock), not in the script
end
