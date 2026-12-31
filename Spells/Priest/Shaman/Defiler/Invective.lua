--[[
    Script Name    : Spells/Priest/Shaman/Defiler/Invective.lua
    Script Author  : neatz09
    Script Date    : 2019.10.10 10:10:04
    Script Purpose : 
                   : 
--]]

-- On an ally: each of their hits has 10 % to put DotID (Deadly Invective) on the enemy hit.
function cast(Caster, Target, DotID)
    AddProc(Target, 1, 10)
end

function proc(Caster, Target, Type, DotID)
    if Type == 1 and Target ~= nil and IsAlive(Target) then
        CastSpell(Target, DotID, GetSpellTier(), Caster)
    end
end

function remove(Caster, Target)
    RemoveProc(Target)
end
