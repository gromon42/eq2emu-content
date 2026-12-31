--[[
    Script Name    : Spells/Scout/Bard/Dirge/ClassicFuneralMarch.lua
    Script Author  : LordPazuzu
    Script Date    : 2024.11.20 05:11:20
    Script Purpose : 
                   : 
--]]

--[[ Info from spell_display_effects (remove from script when done)

*Makes target afraid
*30% chance to dispel when target takes damage
*Does not affect Epic targets
*Resistibility increases against targets higher than level 29.

--]]


function cast(Caster, Target, Chance)
    -- Makes target afraid; does not affect Epic targets
    if IsEpic(Target) then
        return
    end
    AddControlEffect(Target, 6)
    -- 30% chance to dispel when target takes damage
    AddProc(Target, 15, Chance)
end

function proc(Self, Attacker, Type)
    if Type == 15 then
        CancelSpell()
    end
end

function remove(Caster, Target)
    RemoveControlEffect(Target, 6)
    RemoveProc(Target)
end
