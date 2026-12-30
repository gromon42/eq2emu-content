--[[
    Script Name    : Spells/Mage/Enchanter/Coercer/Melancholy.lua
    Script Author  : LordPazuzu
    Script Date    : 2024.11.09 10:11:08
    Script Purpose : 
                   : 
--]]

--[[ Info from spell_display_effects (remove from script when done)

*Applies Forceful Headache on termination.
	*Inflicts 122 - 203 mental damage on target
		*If over 50% power
*Inflicts 49 - 59 mental damage on target instantly and every 6 seconds
*Decreases Mitigation of target vs arcane damage by 252

--]]


function cast(Caster, Target, DmgType, MinVal, MaxVal, DoTType, DoTMin, DoTMax, Mit)
    SpellDamage(Target, DmgType, MinVal, MaxVal)
    AddSpellBonus(Target, 203, Mit)
    if OverHalfPower(Target) then
        SpellDamage(Target, DoTType, DoTMin, DoTMax)
    end
end

function tick(Caster, Target, DmgType, MinVal, MaxVal, DoTType, DoTMin, DoTMax, Mit)
    if OverHalfPower(Target) then
        SpellDamage(Target, DoTType, DoTMin, DoTMax)
    end
end

function remove(Caster, Target)
    RemoveSpellBonus(Target)
end

function OverHalfPower(Target)
    local Half = GetPCTOfPower(Target, 50)
    return Half ~= nil and GetPower(Target) > Half
end
