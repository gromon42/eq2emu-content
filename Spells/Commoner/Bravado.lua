--[[
    Script Name    : Spells/Commoner/Bravado.lua
    Script Author  : neatz09
    Script Date    : 2020.09.27 11:09:14
    Script Purpose : Cast by Feigned, False and Spurious Bravado on a melee hit
                   : 
--]]

-- Increases Hate Gain of caster by 5.0%
-- Increases Haste of caster by 28.5
-- Dispelled when target takes damage

function cast(Caster, Target, Hate, Haste)
    AddSpellBonus(Target, 624, Hate)
    AddSpellBonus(Target, 617, Haste)
    AddProc(Target, 15, 100)
end

function proc(Caster, Target, Type, Hate, Haste)
    if Type == 15 then
        CancelSpell()
    end
end

function remove(Caster, Target)
    RemoveSpellBonus(Target)
    RemoveProc(Target)
end
