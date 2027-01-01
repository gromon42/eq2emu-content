--[[
	Script Name	: Spells/Scout/Rogue/Brigand/BumRush.lua
	Script Purpose	: Bum Rush, Gambit: Brigand positional melee attack + interrupt
	Script Author	: Zcoretri
	Script Date	: 13.March.2014
	Script Notes	: classspells (Eternal Pigs) 2027.01.01: damage first; the interrupt only when the hit landed.
--]]

function precast(Caster, Target)
    if IsFlanking(Caster, Target) then
        return true
    else
        SendMessage(Caster, "You must be flanking or behind your target to use this ability!", "yellow")
        return false
    end
end

function cast(Caster, Target, DmgType, MinDmg, MaxDmg)
    -- Inflicts melee damage on target
    SpellDamage(Target, DmgType, MinDmg, MaxDmg)

    -- Interrupts the target
    if LastSpellAttackHit() then
        Interrupt(Caster, Target)
    end
end
