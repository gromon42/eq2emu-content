--[[
    Script Name    : Spells/Priest/Shaman/Defiler/CurseofShielding.lua
    Script Author  : LordPazuzu
    Script Date    : 2024.11.20 12:11:04
    Script Purpose : 
                   : 
--]]

-- On an enemy: each of its melee or spell hits has a 10 % chance (about 2 a minute) to ward the one it hit (5852).
function cast(Caster, Target)
    AddProc(Target, 1, 10)
end

function proc(Caster, Target, Type)
    if Type == 1 and Target ~= nil and IsAlive(Target) then
        CastSpell(Target, 5852, GetSpellTier(), Target)
    end
end

function remove(Caster, Target)
    RemoveProc(Target)
end
