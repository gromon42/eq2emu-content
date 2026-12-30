--[[
    Script Name    : Spells/Priest/Druid/Warden/EnsnaringRoots.lua
    Script Author  : LordPazuzu
    Script Date    : 2024.11.16 08:11:35
    Script Purpose : 
                   : 
--]]

--[[ Info from spell_display_effects (remove from script when done)

*Applies Ensnare on termination.  Lasts for 12.0 seconds.
	*Slows target by 30.8%
	*5% chance to dispel when target receives hostile action
	*5% chance to dispel when target takes damage
*Roots target
*5% chance to dispel when target takes damage
*Does not affect Epic targets
*Resistibility increases against targets higher than level 29.

--]]


function cast(Caster, Target, Snare)
    if IsEpic(Target) then
        return
    end
    AddControlEffect(Target, 5)
    AddProc(Target, 15, 5)
end

function proc(Caster, Target, Type, Snare)
    if Type == 15 then
        CancelSpell()
    end
end

function remove(Caster, Target, Reason, Snare)
    RemoveControlEffect(Target, 5)
    RemoveProc(Target)
    if Target == nil or IsEpic(Target) or not IsAlive(Target) or Snare == nil then
        return
    end
    local Spell = GetSpell(5501, 1)
    if Spell ~= nil then
        SetSpellData(Spell, "duration1", 120)
        SetSpellData(Spell, "duration2", 120)
        SetSpellDataIndex(Spell, 0, Snare)
        CastCustomSpell(Spell, Caster, Target)
    end
end
