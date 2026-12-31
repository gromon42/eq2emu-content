--[[
    Script Name    : Spells/Mage/Summoner/Necromancer/GrislyBrace.lua
    Script Author  : LordPazuzu
    Script Date    : 2024.11.14 02:11:53
    Script Purpose : 
                   : 
--]]

--[[ Info from spell_display_effects (remove from script when done)

*Applies Grisly Protection to qualifying pets.
	*Decreases Haste of target by 25.0
	*Increases Max Health of target by 9.0%
	*Increases Hate Gain of target by 16.2%
	*Increases Aggression of target by 3.8
	*Increases Mitigation of target vs elemental, noxious and arcane damage by 252
	*On any combat or spell hit this spell will cast Shout on target of attack.  
		*Increases Threat to target encounter by 206 - 252 
	*When damaged this spell will cast Grisly Feedback on target's attacker.  
		*Inflicts 8 disease damage on target
		*Heals caster for 6

--]]


function cast(Caster, Target, Agg, ProcDmgType, ProcDmg, ProcHeal, AtkSpeed, MaxHP, HateGain, SpellMit, HateMin, HateMax)
    AddSkillBonus(Target, GetSkillIDByName("Aggression"), Agg)
    AddSpellBonus(Target, 617, AtkSpeed)
    AddSpellBonus(Target, 607, MaxHP)
    AddSpellBonus(Target, 624, HateGain)
    AddSpellBonus(Target, 201, SpellMit)
    AddSpellBonus(Target, 202, SpellMit)
    AddSpellBonus(Target, 203, SpellMit)
    -- On any combat or spell hit: Shout (threat); when damaged: Grisly Feedback
    AddProc(Target, 1, 100)
    AddProc(Target, 2, 100)
end

function proc(Owner, Other, Type, Agg, ProcDmgType, ProcDmg, ProcHeal, AtkSpeed, MaxHP, HateGain, SpellMit, HateMin, HateMax)
    if Other == nil then
        return
    end
    if Type == 1 then
        ProcHate(Owner, Other, math.random(HateMin, HateMax), "Shout")
    elseif Type == 2 then
        ProcDamage(Owner, Other, "Grisly Feedback", ProcDmgType, ProcDmg)
        SpellHeal("Heal", ProcHeal, 0, Owner)
    end
end

function remove(Caster, Target)
    RemoveSpellBonus(Target)
    RemoveSkillBonus(Target)
    RemoveProc(Target)
end
