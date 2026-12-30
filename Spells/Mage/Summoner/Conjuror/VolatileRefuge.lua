--[[
    Script Name    : Spells/Mage/Summoner/Conjuror/VolatileRefuge.lua
    Script Author  : LordPazuzu
    Script Date    : 2024.11.13 10:11:58
    Script Purpose : 
                   : 
--]]

--[[ Info from spell_display_effects (remove from script when done)

*Applies Defensive Haven to qualifying pets.
	*Wards target against 26 points of all damage
	*Decreases Haste of target by 25.0
	*Increases Max Health of target by 9.0%
	*Increases Hate Gain of target by 16.2%
	*Increases Aggression of target by 3.8
	*Increases Mitigation of target vs elemental, noxious and arcane damage by 252
	*On any combat or spell hit this spell will cast Shout on target of attack.  
		*Increases Threat to target encounter by 206 - 252 

--]]


function cast(Caster, Target, AtkSpeed, MaxHP, HateGain, Agg, Resist, HateMin, HateMax, Ward)
    AddSpellBonus(Target, 617, AtkSpeed)
    AddSpellBonus(Target, 607, MaxHP)
    AddSpellBonus(Target, 624, HateGain)
    AddSkillBonus(Target, GetSkillIDByName("Aggression"), Agg)
    AddSpellBonus(Target, 201, Resist)
    AddSpellBonus(Target, 202, Resist)
    AddSpellBonus(Target, 203, Resist)
    -- On any combat or spell hit this spell will cast Shout on target of attack
    AddProc(Target, 1, 100)
    -- Wards target against all damage
    AddWard(Ward, 1)
end

function proc(Owner, Other, Type, AtkSpeed, MaxHP, HateGain, Agg, Resist, HateMin, HateMax, Ward)
    if Type == 1 and Other ~= nil then
        ProcHate(Owner, Other, math.random(HateMin, HateMax), "Shout")
    end
end

function remove(Caster, Target)
    RemoveSpellBonus(Target)
    RemoveSkillBonus(Target)
    RemoveProc(Target)
    RemoveWard()
end
