--[[
    Script Name    : Spells/Mage/Enchanter/BindingLight.lua
    Script Author  : LordPazuzu
    Script Date    : 2024.04.09 08:04:20
    Script Purpose : 
                   : 
--]]

--[[ Info from spell_display_effects (remove from script when done)

*Roots target.
	*Blurs vision of target.
	*Reduces movement speed of target by X.

--]]

function cast(Caster, Target, Snare)
    AddControlEffect(Target, 5)
    AddProc(Target, 2, 5.0)
end

function proc(Caster, Target, Type, Snare)
    if Type == 2 then
        CancelSpell()
    end
end

-- remove() gets the reason before the spell data
function remove(Caster, Target, Reason, Snare)
    RemoveControlEffect(Target, 5)
    RemoveProc()
    if Caster == nil or not IsAlive(Caster) or Target == nil or not IsAlive(Target) or Snare == nil then
        return
    end

    -- Blind (2550412) exists at tier 1 only; it takes this spell's snare value
    local Spell = GetSpell(2550412, 1)
    if Spell ~= nil then
        SetSpellDataIndex(Spell, 0, Snare)
        CastCustomSpell(Spell, Caster, Target)
    end
end

