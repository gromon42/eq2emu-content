--[[
    Script Name    : Spells/Priest/Cleric/Inquisitor/TormentingConversion.lua
    Script Author  : neatz09
    Script Date    : 2020.03.02 08:03:10
    Script Purpose : 
                   : 
--]]

-- Mesmerize (not epic targets) and threat lowered by Hate at once and every 1.8 s.
function precast(Caster, Target)
    if IsEpic(Target) then
        return false, 43
    end
    return true
end

function cast(Caster, Target, Hate, HateTick)
    AddControlEffect(Target, 1)
    AddHate(Caster, Target, -Hate, 1)
end

function tick(Caster, Target, Hate, HateTick)
    AddHate(Caster, Target, -HateTick, 1)
end

function remove(Caster, Target)
    RemoveControlEffect(Target, 1)
end
