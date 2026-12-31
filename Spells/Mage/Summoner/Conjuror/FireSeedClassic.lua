--[[
    Script Name    : Spells/Mage/Summoner/Conjuror/FireSeedClassic.lua
    Script Author  : LordPazuzu
    Script Date    : 2024.11.13 10:11:18
    Script Purpose : 
                   : 
--]]

-- On an ally: each melee (3) or ranged (18) hit has a 20 % chance to put Seed of Fire (5851) on the enemy hit.
function cast(Caster, Target)
    AddProc(Target, 3, 20)
    AddProc(Target, 18, 20)
end

function proc(Caster, Target, Type)
    if (Type == 3 or Type == 18) and Target ~= nil and IsAlive(Target) then
        CastSpell(Target, 5851, GetSpellTier(), Caster)
    end
end

function remove(Caster, Target)
    RemoveProc(Target)
end
