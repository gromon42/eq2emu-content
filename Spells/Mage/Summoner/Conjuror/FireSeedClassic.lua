--[[
    Script Name    : Spells/Mage/Summoner/Conjuror/FireSeedClassic.lua
    Script Author  : LordPazuzu
    Script Date    : 2024.11.13 10:11:18
    Script Purpose : 
                   : 
--]]

-- On an ally: each melee (3) or ranged (18) hit has a 20 % chance to put SeedID on the enemy hit
-- (Fire Seed: Seed of Fire 5851; Infernus Seed: 5853).
function cast(Caster, Target, SeedID)
    AddProc(Target, 3, 20)
    AddProc(Target, 18, 20)
end

function proc(Caster, Target, Type, SeedID)
    if (Type == 3 or Type == 18) and Target ~= nil and IsAlive(Target) then
        CastSpell(Target, SeedID, GetSpellTier(), Caster)
    end
end

function remove(Caster, Target)
    RemoveProc(Target)
end
