--[[
    Script Name    : Spells/Priest/Druid/Warden/Wisp.lua
    Script Author  : LordPazuzu
    Script Date    : 2024.11.16 08:11:54
    Script Purpose : 
                   : 
--]]

--[[ Info from spell_display_effects (remove from script when done)

*Interrupts targets in Area of Effect
*Decreases threat priority of targets in Area of Effect by 1 position
*Decreases Threat to targets in Area of Effect by 2,593 
*Roots targets in Area of Effect
	*If Target is not Epic

--]]


function cast(Caster, Target, Hate)
    Interrupt(Caster, Target)
    if Hate ~= nil then
        AddHate(Caster, Target, -math.abs(Hate), 1)
    end
    if not IsEpic(Target) then
        AddControlEffect(Target, 5)
    end
end

function remove(Caster, Target)
    RemoveControlEffect(Target, 5)
end
