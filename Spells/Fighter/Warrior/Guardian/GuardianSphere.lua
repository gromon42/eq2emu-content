--[[
    Script Name    : Spells/Fighter/Warrior/Guardian/GuardianSphere.lua
    Script Author  : neatz09
    Script Date    : 2020.05.13 09:05:47
    Script Purpose : 
                   : 
--]]

-- Group, 12 s: when damaged, each member has High % (Low % for fighters) to cast ShieldID on themselves: absorbs the
-- next hit of any kind, 10 s.
function cast(Caster, Target, Low, High, ShieldID)
    AddProc(Target, 15, High, nil, 1)
end

function proc(Caster, Target, Type, Low, High, ShieldID)
    if Type ~= 15 or not IsAlive(Caster) then
        return
    end
    if GetArchetypeName(Caster) == "Fighter" and math.random() * High > Low then
        return
    end
    CastSpell(Caster, ShieldID, 1, Caster)
end

function remove(Caster, Target)
    RemoveProc()
end
