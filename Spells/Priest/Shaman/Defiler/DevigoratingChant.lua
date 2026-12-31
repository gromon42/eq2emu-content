--[[
    Script Name    : Spells/Priest/Shaman/Defiler/DevigoratingChant.lua
    Script Author  : LordPazuzu
    Script Date    : 2024.11.20 12:11:51
    Script Purpose : 
                   : 
--]]

--[[ Info from spell_display_effects (remove from script when done)

*Decreases threat priority of targets in Area of Effect by 1 position
*Decreases Threat to targets in Area of Effect by 2,593 
*Makes targets in Area of Effect afraid
	*If Target is not Epic
*30% chance to dispel when target takes damage

--]]


function cast(Caster, Target, Hate)
    if Hate ~= nil then
        AddHate(Caster, Target, -math.abs(Hate), 1)
    end
    if not IsEpic(Target) then
        AddControlEffect(Target, 6)
        AddProc(Target, 2, 30)
    end
end

function proc(Caster, Target, Type)
    if Type == 2 then
        CancelSpell()
    end
end

function remove(Caster, Target)
    RemoveControlEffect(Target, 6)
    RemoveProc(Target)
end
