--[[
    Script Name    : SpawnScripts/QueensColony/TheDarkBlademaster.lua
    Script Author  : Eternal Pigs
    Script Date    : 2026.12.30
    Script Purpose : The Dark Blademaster (2530032), The Source of Evil (164) step 4. ZoneScripts/QueensColony.lua
                   : spawns him on Sapswill Hill and he attacks; the spawn_scripts row pointed at this missing file.
                   : He leaves after 5 minutes out of combat so repeated visits don't pile him up.
--]]

function spawn(NPC)
    AddTimer(NPC, 300000, "LeaveIfIdle")
end

function respawn(NPC)
    spawn(NPC)
end

function LeaveIfIdle(NPC)
    if IsInCombat(NPC) then
        AddTimer(NPC, 60000, "LeaveIfIdle")
    else
        Despawn(NPC)
    end
end
