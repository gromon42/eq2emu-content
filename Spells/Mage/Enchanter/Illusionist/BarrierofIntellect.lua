--[[
    Script Name    : Spells/Mage/Enchanter/Illusionist/BarrierofIntellect.lua
    Script Author  : neatz09
    Script Date    : 2020.05.09 06:05:09
    Script Purpose : 
                   : 
--]]


-- Decreases Threat to targets in Area of Effect by 1,850 
-- Mesmerizes targets in Area of Effect
--     If Target is not Epic
-- Dispelled when target takes damage
-- Resistibility increases against targets higher than level 29.

function cast(Caster, Target, Hate)
    -- Decreases Threat to targets in Area of Effect
    if Hate ~= nil then
        AddHate(Caster, Target, -math.abs(Hate), 1)
    end
    -- Mesmerizes targets in Area of Effect, if Target is not Epic; dispelled when target takes damage
    if not IsEpic(Target) then
        AddControlEffect(Target, 1)
        AddProc(Target, 2, 100)
    end
end

function proc(Caster, Target, Type)
    if Type == 2 then
        CancelSpell()
    end
end

function remove(Caster, Target)
    RemoveControlEffect(Target, 1)
    RemoveProc(Target)
end
