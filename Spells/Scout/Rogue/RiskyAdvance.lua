--[[
    Script Name    : Spells/Scout/Rogue/RiskyAdvance.lua
    Script Author  : LordPazuzu
    Script Date    : 2024.12.04 03:12:56
    Script Purpose : 
                   : 
--]]

--[[ Info from spell_display_effects (remove from script when done)

*On a melee hit this spell may cast Interrupt on target of attack.  Triggers about 6.0 times per minute. 
	*Interrupts target
	*Inflicts 23 melee damage on target
*On a hostile ability cast this spell will cast Interrupt on target of spell.  
	*Interrupts target
	*Inflicts 114 melee damage on target
*Increases Fervor of caster by 5.0
*Decreases Defense of caster by 8.1
*Increases Piercing, Slashing, Ranged and Crushing of caster by 10.9

--]]


function cast(Caster, Target, Def, Skills, DmgType, AbilityDmg, HitDmg)
    -- Decreases Defense of caster by 8.1 (Fervor is not from 2006)
    AddSkillBonus(Target, GetSkillIDByName("Defense"), Def)
    -- Increases Piercing, Slashing, Ranged and Crushing of caster by 10.9
    AddSkillBonus(Target, GetSkillIDByName("Piercing"), Skills)
    AddSkillBonus(Target, GetSkillIDByName("Slashing"), Skills)
    AddSkillBonus(Target, GetSkillIDByName("Ranged"), Skills)
    AddSkillBonus(Target, GetSkillIDByName("Crushing"), Skills)
    -- On a melee hit this spell may cast Interrupt on target of attack (about 6 times a minute)
    AddProc(Target, 3, 24)
    -- On a hostile ability cast this spell will cast Interrupt on target of spell
    AddProc(Target, 5, 100)
end

function proc(Self, Victim, Type, Def, Skills, DmgType, AbilityDmg, HitDmg)
    if Victim == nil or not IsAlive(Victim) then
        return
    end
    if Type == 3 then
        Interrupt(Self, Victim)
        if HitDmg ~= nil then
            ProcDamage(Self, Victim, "Interrupt", DmgType, HitDmg, HitDmg)
        end
    elseif Type == 5 then
        Interrupt(Self, Victim)
        ProcDamage(Self, Victim, "Interrupt", DmgType, AbilityDmg, AbilityDmg)
    end
end

function remove(Caster, Target)
    RemoveSkillBonus(Target)
    RemoveProc(Target)
end
