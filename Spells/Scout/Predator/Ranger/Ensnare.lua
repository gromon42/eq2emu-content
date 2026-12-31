--[[
    Script Name    : Spells/Scout/Predator/Ranger/Ensnare.lua
    Script Author  : Jabantiz
    Script Date    : 2014.03.10 06:03:27
    Script Purpose : 
                   : 
--]]

function cast(Caster, Target, Mit, Snare)
    -- Decreases Mitigation of target vs elemental damage
    AddSpellBonus(Target, 201, Mit)
    -- Applies Snare. Lasts for 24.0 seconds; 5% chance to dispel when target receives hostile action or takes damage
    SetSpellSnareValue(Snare, Target)
    AddControlEffect(Target, 11)
    AddProc(Target, 2, 5.0)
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
