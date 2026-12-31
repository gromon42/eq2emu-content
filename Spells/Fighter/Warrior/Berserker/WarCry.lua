--[[
    Script Name    : Spells/Fighter/Warrior/Berserker/WarCry.lua
    Script Author  : neatz09
    Script Date    : 2020.02.29 01:02:41
    Script Purpose : 
                   : 
--]]

function cast(Caster, Target, Haste, Defense)
    -- On any combat or spell hit (about 3 times a minute), when damaged (5%), on a kill (50%): Berserk
    AddProc(Target, 1, 12.5, nil, 1)
    AddProc(Target, 15, 5, nil, 1)
    AddProc(Target, 14, 50, nil, 1)
end

function proc(Caster, Target, Type, Haste, Defense)
    if Type ~= 1 and Type ~= 15 and Type ~= 14 then
        return
    end
    local Spell = GetSpell(5172, 1)
    if Spell == nil or Haste == nil then
        return
    end
    SetSpellDataIndex(Spell, 0, Haste)
    SetSpellDataIndex(Spell, 1, Defense or 0)
    CastCustomSpell(Spell, Caster, Caster)
end

function remove(Caster, Target)
    RemoveProc()
end
