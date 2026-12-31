--[[
    Script Name    : Spells/Fighter/Warrior/Guardian/Sentinel.lua
    Script Author  : neatz09
    Script Date    : 2020.09.05 03:09:38
    Script Purpose : 
                   : 
--]]

-- On a priest or mage ally: when hit in melee, Chance % to cast Stoneskin (5850) on them, which absorbs their next
-- physical hit (10 s). Fighters and scouts cannot receive it.
function precast(Caster, Target)
    local Arch = GetArchetypeName(Target)
    if Arch == "Fighter" or Arch == "Scout" then
        return false, 44
    end
    return true
end

-- Proc type 4 (physical defensive) fires on any melee hit taken; 16 (damaged melee) only when the attacker
-- is a player.
function cast(Caster, Target, Chance)
    AddProc(Target, 4, Chance)
end

function proc(Caster, Target, Type, Chance)
    if Type == 4 and IsAlive(Caster) then
        CastSpell(Caster, 5850, 1, Caster)
    end
end

function remove(Caster, Target)
    RemoveProc(Target)
end
