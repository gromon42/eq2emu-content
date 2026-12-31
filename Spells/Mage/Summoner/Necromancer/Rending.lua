--[[
    Script Name    : Spells/Mage/Summoner/Necromancer/Rending.lua
    Script Author  : neatz09
    Script Date    : 2019.10.19 04:10:50
    Script Purpose : 
                   : 
--]]

-- Info from spell_display_effects (remove from script when done)
-- Applies Rending to qualifying pets.
--     On any combat or spell hit this spell may cast Berserk on caster.  Lasts for 10.0 seconds.  Triggers about 4.0 times per minute. 
--         Increases Haste of target by 16.7
--         Increases DPS of target by 16.7
--     When damaged this spell has a 50% chance to cast Berserk on caster.  Lasts for 10.0 seconds.  
--         Increases Haste of target by 16.7
--         Increases DPS of target by 16.7
--     On a kill this spell will cast Berserk on caster.  Lasts for 10.0 seconds.  
--         Increases Haste of target by 16.7
--         Increases DPS of target by 16.7

function cast(Caster, Target, Haste)
    AddProc(Target, 1, 15)
    AddProc(Target, 2, 50)
    AddProc(Target, 14, 100)
end

function proc(Owner, Other, Type, Haste)
    if Owner == nil or not IsAlive(Owner) then
        return
    end
    local Spell = GetSpell(5172, 1)
    if Spell ~= nil then
        SetSpellDataIndex(Spell, 0, Haste)
        SetSpellDataIndex(Spell, 1, 0)
        CastCustomSpell(Spell, Owner, Owner)
    end
end

function remove(Caster, Target)
    RemoveProc(Target)
end
