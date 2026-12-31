--[[
    Script Name    : Spells/Scout/Bard/Troubador/AlinsSoothingSerenade.lua
    Script Author  : LordPazuzu
    Script Date    : 2024.11.21 05:11:59
    Script Purpose : 
                   : 
--]]

--[[ Info from spell_display_effects (remove from script when done)

*Decreases Hate Gain of group members (AE) by 10.7%
	*If not fighter
*When damaged this spell will cast Serenade on target's attacker.  
	*Decreases Threat to target by 22 
	*If not fighter

--]]


-- Fighters (classes 1-10) are left out
function cast(Caster, Target, HateGain, Threat)
    if GetClass(Target) >= 1 and GetClass(Target) <= 10 then
        return
    end
    -- Decreases Hate Gain of group members (AE) by 10.7%
    AddSpellBonus(Target, 624, HateGain)
    -- When damaged this spell will cast Serenade on target's attacker: Decreases Threat to target by 22
    AddProc(Target, 15, 100)
end

function proc(Self, Attacker, Type, HateGain, Threat)
    if Type == 15 and Attacker ~= nil and Threat ~= nil then
        ProcHate(Self, Attacker, -math.abs(Threat), "Serenade")
    end
end

function remove(Caster, Target)
    RemoveSpellBonus(Target)
    RemoveProc(Target)
end
