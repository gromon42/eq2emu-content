--[[
    Script Name    : Spells/Priest/Shaman/Mystic/Spirits.lua
    Script Author  : Jabantiz
    Script Date    : 2013.12.13 07:12:26
    Script Purpose : 
                   : 
--]]

function cast(Caster, Target, Hate)
    -- Decreases Threat to targets in Area of Effect
    if Hate ~= nil then
        AddHate(Caster, Target, -math.abs(Hate), 1)
    end
    -- Mesmerizes targets in Area of Effect, if Target is not Epic; dispelled when target takes damage
    if not IsEpic(Target) then
        AddControlEffect(Target, 1)
        AddProc(Target, 2, 100)
    end
    -- "Decreases threat priority by 1 position" needs the server (threat position), not in the script
end

function proc(Caster, Target, Type)
    if Type == 2 then
        CancelSpell()
    end
end

function remove(Caster, Target)
    RemoveControlEffect(Target, 1)
    RemoveProc(Target)
end
