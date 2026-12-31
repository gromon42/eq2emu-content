--[[
    Script Name    : Spells/Priest/Druid/Warden/PrimalInstinct.lua
    Script Author  : LordPazuzu
    Script Date    : 2024.11.16 08:11:32
    Script Purpose : 
                   : 
--]]

--[[ Info from spell_display_effects (remove from script when done)

*On a combat hit this spell may cast Primal Instincts on target of attack.  Lasts for 6.0 seconds.  Triggers about 2.4 times per minute. 
	*Inflicts 90 - 109 piercing damage on target
	*Inflicts 45 - 55 piercing damage on target every 3 seconds
	*If target is a player or a mercenary
*On a hostile ability cast this spell may cast Primal Instincts on target of spell.  Lasts for 6.0 seconds.  Triggers about 7.0 times per minute. 
	*Inflicts 90 - 109 piercing damage on target
	*Inflicts 45 - 55 piercing damage on target every 3 seconds
	*This effect can only trigger once every 8.0 seconds.
	*If target is a player or a mercenary
*Increases Crushing, Piercing, Slashing and Ranged of target by 14.0
*Pets cannot trigger Primal Instincts.

--]]


function cast(Caster, Target, DmgType, MinVal, MaxVal, TickType, TickMin, TickMax, Skills)
    AddProc(Target, 3, 2.4)
    AddProc(Target, 5, 7)
    AddSkillBonus(Target, GetSkillIDByName("Slashing"), Skills)
    AddSkillBonus(Target, GetSkillIDByName("Piercing"), Skills)
    AddSkillBonus(Target, GetSkillIDByName("Crushing"), Skills)
    AddSkillBonus(Target, GetSkillIDByName("Ranged"), Skills)
end

function proc(Caster, Target, Type, DmgType, MinVal, MaxVal, TickType, TickMin, TickMax, Skills)
    if Type ~= 3 and Type ~= 5 then
        return
    end
    local Spell = GetSpell(5435, GetSpellTier())
    if Spell == nil then
        Spell = GetSpell(5435, 1)
    end
    if Spell == nil then
        return
    end
    SetSpellDataIndex(Spell, 0, DmgType)
    SetSpellDataIndex(Spell, 1, MinVal)
    SetSpellDataIndex(Spell, 2, MaxVal)
    SetSpellDataIndex(Spell, 3, TickType)
    SetSpellDataIndex(Spell, 4, TickMin)
    SetSpellDataIndex(Spell, 5, TickMax)
    CastCustomSpell(Spell, Caster, Target)
end

function remove(Caster, Target)
    RemoveProc(Target)
    RemoveSkillBonus(Target)
end
