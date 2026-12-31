--[[
    Script Name    : Spells/Priest/Shaman/Defiler/DistillSoul.lua
    Script Author  : LordPazuzu
    Script Date    : 2024.11.20 12:11:16
    Script Purpose : 
                   : 
--]]

--[[ Info from spell_display_effects (remove from script when done)

*On a kill this spell has a 30% chance to cast Crystallize Soul on caster.  
	*Summon 1 Distilled Soul (Apprentice)

--]]


function cast(Caster, Target, ItemID)
    AddProc(Caster, 14, 30)
end

function proc(Caster, Target, Type, ItemID)
    if Type == 14 and ItemID ~= nil and IsPlayer(Caster) then
        SummonItem(Caster, ItemID, 1)
    end
end

function remove(Caster, Target)
    RemoveProc(Caster)
end
