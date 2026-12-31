--[[
    Script Name    : Spells/Scout/Bard/Troubador/ElisesDitty.lua
    Script Author  : LordPazuzu
    Script Date    : 2024.11.21 05:11:52
    Script Purpose : 
                   : 
--]]

--[[ Info from spell_display_effects (remove from script when done)

*Increases AGI of caster by 47.0
*Increases Fervor of caster by 2.0
*Adds 14.0% to base avoidance.
*Increases Mitigation of caster vs physical damage by 292
*Increases Mitigation of caster vs elemental, noxious and arcane damage by 379
*When damaged with a melee weapon this spell has a 20% chance to cast Song Barrier on target's attacker.  
	*Inflicts 39 - 65 mental damage on target
*When damaged with a spell this spell has a 20% chance to cast Song Barrier on target's attacker.  
	*Inflicts 39 - 65 mental damage on target

--]]


function cast(Caster, Target, Agi, Avoid, PhysMit, ElemMit, DmgType, MinVal, MaxVal)
    -- Increases AGI of caster by 47.0 (Fervor is not from 2006)
    AddSpellBonus(Target, 2, Agi)
    -- Adds 14.0% to base avoidance.
    AddSpellBonus(Target, 696, Avoid)
    -- Increases Mitigation of caster vs physical damage by 292, vs elemental, noxious and arcane by 379
    AddSpellBonus(Target, 200, PhysMit)
    AddSpellBonus(Target, 201, ElemMit)
    AddSpellBonus(Target, 202, ElemMit)
    AddSpellBonus(Target, 203, ElemMit)
    -- When damaged with a melee weapon or a spell: 20% chance to cast Song Barrier on the attacker
    AddProc(Target, 4, 20)
    AddProc(Target, 6, 20)
end

function proc(Self, Attacker, Type, Agi, Avoid, PhysMit, ElemMit, DmgType, MinVal, MaxVal)
    if (Type == 4 or Type == 6) and Attacker ~= nil then
        ProcDamage(Self, Attacker, "Song Barrier", DmgType, MinVal, MaxVal)
    end
end

function remove(Caster, Target)
    RemoveSpellBonus(Target)
    RemoveProc(Target)
end
