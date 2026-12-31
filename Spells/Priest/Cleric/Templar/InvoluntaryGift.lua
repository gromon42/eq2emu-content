--[[
    Script Name    : Spells/Priest/Cleric/Templar/InvoluntaryGift.lua
    Script Author  : neatz09
    Script Date    : 2020.10.26 10:10:33
    Script Purpose : 
                   : 
--]]

-- On an enemy: each of its melee or spell hits has 20 % to make the one hit cast CureID (Involuntary Cure).
function cast(Caster, Target, Levels, Low, High, CureID)
    AddProc(Target, 1, 20)
end

function proc(Caster, Target, Type, Levels, Low, High, CureID)
    if Type == 1 and Target ~= nil and IsAlive(Target) then
        CastSpell(Target, CureID, GetSpellTier(), Target)
    end
end

function remove(Caster, Target)
    RemoveProc(Target)
end
