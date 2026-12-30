--[[
    Script Name    : Spells/Scout/Predator/Assassin/Caltrops.lua
    Script Author  : Jabantiz
    Script Date    : 2014.04.17 04:04:10
    Script Purpose : 
                   : 
--]]

function cast(Caster, Target, Snare, Resist)
    -- Applies Snare. Lasts for 24.0 seconds; 5% chance to dispel when target receives hostile action or takes damage
    SetSpellSnareValue(Snare, Target)
    AddControlEffect(Target, 11)
    AddProc(Target, 2, 5)
    -- Decreases Mitigation of target vs noxious damage
    AddSpellBonus(Target, 202, Resist)
end

function proc(Caster, Target, Type)
    if Type == 2 then
        CancelSpell()
    end
end

function remove(Caster, Target)
    RemoveControlEffect(Target, 11)
    RemoveSpellBonus(Target)
    RemoveProc(Target)
end
