--[[
    Script Name    : Spells/Mage/Summoner/Necromancer/GraspingBonesClassic.lua
    Script Author  : LordPazuzu
    Script Date    : 2024.11.14 02:11:33
    Script Purpose : 
                   : 
--]]

--[[ Info from spell_display_effects (remove from script when done)

*Stuns target
*Does not affect Epic targets
*Resistibility increases against targets higher than level 29.

--]]


function precast(Caster, Target)
    if IsEpic(Target) then
        return false, 43
    end
    return true
end

function cast(Caster, Target)
    AddControlEffect(Target, 4)
end

function remove(Caster, Target)
    RemoveControlEffect(Target, 4)
end
