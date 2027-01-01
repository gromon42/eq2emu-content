--[[
	Script Name	: Spells/Scout/Rogue/Brigand/Holdup.lua
	Script Purpose	: Brigand snare + elemental mitigation debuff (Tie, Snag, Corral, Secure, Holdup)
	Script Author	: Zcoretri
	Script Date	: 14.March.2014
	Script Notes	: classspells (Eternal Pigs) 2027.01.01: the snare was never applied (commented-out
	              	  tick with call_frequency 0); now the same as Tie Up: snare value, control effect 11,
	              	  5% chance to dispel on a hostile hit.
--]]

function cast(Caster, Target, Slow, Mitigation)
    -- Slows target by Slow %
    SetSpellSnareValue(Slow, Target)
    AddControlEffect(Target, 11)
    -- 5% chance to dispel when target receives hostile action / takes damage
    AddProc(Target, 2, 5)
    -- Decreases Mitigation of target vs elemental damage
    AddSpellBonus(Target, 201, Mitigation)
end

function proc(Self, Attacker, Type)
    if Type == 2 then
        CancelSpell()
    end
end

function remove(Caster, Target)
    RemoveControlEffect(Target, 11)
    RemoveProc(Target)
    RemoveSpellBonus(Target)
end
