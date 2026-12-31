--[[
    Script Name    : Spells/Scout/Bard/Dirge/VerliensEnigmaticFalsetto.lua
    Script Author  : LordPazuzu
    Script Date    : 2024.11.20 04:11:54
    Script Purpose : 
                   : 
--]]

--[[ Info from spell_display_effects (remove from script when done)

*Applies Snare.  Lasts for 24.0 seconds.
	*Slows target by 31.1%
	*5% chance to dispel when target receives hostile action
	*5% chance to dispel when target takes damage
*Decreases Mitigation of target vs noxious damage by 414

--]]


function cast(Caster, Target, Slow, HostileChance, DamageChance, Mit)
    -- Slows target by 31.1%
    SetSpellSnareValue(Slow, Target)
    AddControlEffect(Target, 11)
    -- 5% chance to dispel when target receives hostile action / takes damage
    AddProc(Target, 2, 5)
    -- Decreases Mitigation of target vs noxious damage by 414
    AddSpellBonus(Target, 202, Mit)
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
