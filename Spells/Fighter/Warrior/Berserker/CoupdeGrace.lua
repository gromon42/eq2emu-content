--[[
    Script Name    : Spells/Fighter/Warrior/Berserker/CoupdeGrace.lua
    Script Author  : LordPazuzu
    Script Date    : 2024.11.07 04:11:44
    Script Purpose : 
                   : 
--]]

function cast(Caster, Target, DmgType, MinVal, MaxVal, Haste, Defense)
    SpellDamage(Target, DmgType, MinVal, MaxVal)
    AddProc(Caster, 14, 100)
end

function proc(Caster, Target, Type, DmgType, MinVal, MaxVal, Haste, Defense)
    if Type == 14 then
        local Spell = GetSpell(5172, GetSpellTier())
        if Spell ~= nil then
            SetSpellDataIndex(Spell, 0, Haste)
            SetSpellDataIndex(Spell, 1, Defense)
            CastCustomSpell(Spell, Caster, Caster)
        end
        CancelSpell()
    end
end

function remove(Caster, Target)
    RemoveProc(Caster)
end
