--[[
    Script Name    : SpawnScripts/TempleSt/DarsusTavalin.lua
    Script Author  : Eternal Pigs
    Script Date    : 2026.12.30
    Script Purpose : Darsus Tavalin (Temple Street citizen)
                   : Faces whoever hails him. His 2006 quest (More Money) is not in the database.
--]]

function spawn(NPC)
end

function respawn(NPC)
    spawn(NPC)
end

function hailed(NPC, Spawn)
    FaceTarget(NPC, Spawn)
end
