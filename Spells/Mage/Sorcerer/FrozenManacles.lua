--[[
    Script Name    : Spells/Mage/Sorcerer/FrozenManacles.lua
    Script Author  : LordPazuzu
    Script Date    : 2022.11.28 10:11:14
    Script Purpose : 
                   : 
--]]

function precast(Caster, Target)
    -- Does not affect Epic targets
    if IsEpic(Target) then
        return false, 43
    end

    return true
end

function cast(Caster, Target, Snare)
        -- Damage component not implemented.  Values not yet available.

    -- Roots target
    AddControlEffect(Target, 5)

    -- 10% chance to dispel when target takes damage
    AddProc(Target, 2, 10.0)
end

function proc(Caster, Target, Type, Snare)
    if Type == 2 then
        CancelSpell()
    end
end

-- remove() gets the reason before the spell data
function remove(Caster, Target, Reason, Snare)
    RemoveControlEffect(Target, 5)
    if Caster == nil or not IsAlive(Caster) or Target == nil or not IsAlive(Target) then
        return
    end

    -- the snare (spell 5501) exists at tier 1 only; it takes this spell's value
    local Spell = GetSpell(5501, 1)
    if Spell ~= nil then
        SetSpellDataIndex(Spell, 0, Snare)
        CastCustomSpell(Spell, Caster, Target)
    end
end