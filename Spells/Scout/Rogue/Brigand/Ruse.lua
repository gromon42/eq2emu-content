--[[
    Script Name    : Spells/Scout/Rogue/Brigand/Ruse.lua
    Script Author  : LordPazuzu
    Script Date    : 2024.12.02 08:12:08
    Script Purpose : 
                   : 
--]]

--[[ Info from spell_display_effects (remove from script when done)

*Increases threat priority of target by 2 positions
*Decreases Defense and Parry of caster by 90.0
*Stuns caster
*When damaged with a melee weapon this spell will cast Surprise Attack on target's attacker.  
	*Inflicts 241 - 401 piercing damage on target
	*Grants a total of 1 trigger of the spell.

--]]


function cast(Caster, Target, DefMod, DmgType, MinVal, MaxVal, Triggers)
    -- Decreases Defense and Parry of caster by 90.0
    AddSkillBonus(Target, GetSkillIDByName("Defense"), DefMod)
    AddSkillBonus(Target, GetSkillIDByName("Parry"), DefMod)
    -- Stuns caster
    AddControlEffect(Target, 4)
    -- When damaged with a melee weapon this spell will cast Surprise Attack on target's attacker (1 trigger)
    SetSpellTriggerCount(Triggers or 1, 1)
    AddProc(Target, 4, 100)
    -- "Increases threat priority of target by 2 positions" needs the server (threat position)
end

function proc(Self, Attacker, Type, DefMod, DmgType, MinVal, MaxVal, Triggers)
    if Type == 4 and Attacker ~= nil then
        ProcDamage(Self, Attacker, "Surprise Attack", DmgType, MinVal, MaxVal)
        RemoveTriggerFromSpell()
    end
end

function remove(Caster, Target)
    RemoveControlEffect(Target, 4)
    RemoveSkillBonus(Target)
    RemoveProc(Target)
end
