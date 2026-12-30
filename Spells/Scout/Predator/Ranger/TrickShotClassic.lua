--[[
    Script Name    : Spells/Scout/Predator/Ranger/TrickShotClassic.lua
    Script Author  : LordPazuzu
    Script Date    : 2024.11.25 09:11:01
    Script Purpose : 
                   : 
--]]

--[[ Info from spell_display_effects (remove from script when done)

*Inflicts 98 - 164 ranged damage on target
*On a melee hit this spell will cast Blamed on target of attack.  Lasts for 10.0 seconds.  
	*Increases Hate Gain of target by 30.0%
	*Grants a total of 1 trigger of the spell.
*Requires bow or aim

--]]


function precast(Caster, Target)
    -- Requires a ranged weapon
    local item = GetEquippedItemBySlot(Caster, 16)
    if not item or GetItemType(item) ~= 2 then
        return false, 68
    end
    return true
end

function cast(Caster, Target, MinVal, MaxVal, HateGain)
    -- Inflicts ranged damage on target
    if MinVal == nil then
        return
    end
    SpellDamage(Target, 2, MinVal, MaxVal)
    -- On a melee hit this spell will cast Blamed on target of attack (10 s, Hate Gain +30%), 1 trigger
    SetSpellTriggerCount(1, 1)
    AddProc(Target, 3, 100)
end

function proc(Self, Victim, Type, MinVal, MaxVal, HateGain)
    if Type ~= 3 or Victim == nil then
        return
    end
    local Spell = GetSpell(5446, 1)
    if Spell ~= nil then
        SetSpellDataIndex(Spell, 0, HateGain)
        CastCustomSpell(Spell, Self, Victim)
    end
    RemoveTriggerFromSpell()
end

function remove(Caster, Target)
    RemoveProc(Target)
end
