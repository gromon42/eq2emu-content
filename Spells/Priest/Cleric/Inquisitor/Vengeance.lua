--[[
    Script Name    : Spells/Priest/Cleric/Inquisitor/Vengeance.lua
    Script Author  : neatz09
    Script Date    : 2019.10.04 05:10:46
    Script Purpose : 
                   : 
--]]

function cast(Caster, Target, DmgType, DmgVal)
      AddProc(Target, 1, 100)
 --         Grants a total of 5 triggers of the spell.
    SetSpellTriggerCount(5, 1)
end

function proc(Caster, Target, Type, DmgType, DmgVal)
    -- On a melee hit this spell will cast Vengeance on caster.
    local initial_caster = GetSpellCaster()
    if initial_caster ~= nil and Type == 1 then
        --     --     Inflicts 237 divine damage on target
        ProcDamage(initial_caster, Caster, "Vengeance", DmgType, DmgVal, DmgVal)
        RemoveTriggerFromSpell(1)
    end
end

function remove(Caster, Target)
    RemoveProc(Target)
end
