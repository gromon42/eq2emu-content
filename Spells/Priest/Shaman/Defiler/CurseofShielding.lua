--[[
    Script Name    : Spells/Priest/Shaman/Defiler/CurseofShielding.lua
    Script Author  : LordPazuzu
    Script Date    : 2024.11.20 12:11:04
    Script Purpose : 
                   : 
--]]

-- On an enemy: each of its melee or spell hits has a 10 % chance (about 2 a minute) to ward the one it hit with
-- WardID (Curse of Shielding: 5852; Bane of Shielding: 5854).
function cast(Caster, Target, WardID)
    AddProc(Target, 1, 10)
end

function proc(Caster, Target, Type, WardID)
    if Type == 1 and Target ~= nil and IsAlive(Target) then
        CastSpell(Target, WardID, GetSpellTier(), Target)
    end
end

function remove(Caster, Target)
    RemoveProc(Target)
end
