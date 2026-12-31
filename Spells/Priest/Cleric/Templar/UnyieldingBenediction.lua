--[[
    Script Name    : Spells/Priest/Cleric/Templar/UnyieldingBenediction.lua
    Script Author  : John Adams
    Script Date    : 2013.08.11 06:08:52
    Script Purpose : 
                   : 
--]]

-- On an ally: each melee hit they take has Chance % to cast ShieldID (Divine Shield) on them: absorbs their next
-- physical hit, 10 s.
function cast(Caster, Target, Chance, ShieldID)
    AddProc(Target, 16, Chance)
end

function proc(Caster, Target, Type, Chance, ShieldID)
    if Type == 16 and IsAlive(Caster) then
        CastSpell(Caster, ShieldID, 1, Caster)
    end
end

function remove(Caster, Target)
    RemoveProc(Target)
end
