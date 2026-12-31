--[[
    Script Name    : Spells/Scout/Rogue/Brigand/Rake.lua
    Script Author  : LordPazuzu
    Script Date    : 2024.12.02 08:12:18
    Script Purpose : 
                   : 
--]]

--[[ Info from spell_display_effects (remove from script when done)

*Inflicts 82 - 137 melee damage on target
*Decreases Combat Mitigation of target by 11.16
*Decreases Mitigation of target vs elemental, noxious and arcane damage by 360
*Must be flanking or behind

--]]


function precast(Caster, Target)
    -- Must be flanking or behind
    if not IsFlanking(Caster, Target) then
        SendMessage(Caster, "Must be flanking or behind", "yellow")
        return false
    end
    return true
end

function cast(Caster, Target, DmgType, MinVal, MaxVal, Mit)
    -- Inflicts 82 - 137 melee damage on target
    SpellDamage(Target, DmgType, MinVal, MaxVal)
    -- Decreases Mitigation of target vs elemental, noxious and arcane damage by 360
    AddSpellBonus(Target, 201, Mit)
    AddSpellBonus(Target, 202, Mit)
    AddSpellBonus(Target, 203, Mit)
end

function remove(Caster, Target)
    RemoveSpellBonus(Target)
    RemoveSkillBonus(Target)
end
