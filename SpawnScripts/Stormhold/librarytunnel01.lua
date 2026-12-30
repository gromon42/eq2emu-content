--[[
    Script Name    : SpawnScripts/Stormhold/librarytunnel01.lua
    Script Author  : Eternal Pigs
    Script Date    : 2026.12.30
    Script Purpose : library_tunnel01: the sewer grate on Stormhold's second level
                   : "crawl through the tunnel" takes the player to the other end (library_tunnel02, the Library).
                   : 2006: "The Library can only be reached by teleporting through a sewer from Stormhold on level 2"
                   : (eq2 wiki, The Library (Stormhold)). Landing spot checked against the zone collision map.
                   : No quest check: the Stormhold quests (A Key to the Past...) may add one later.
--]]

function spawn(NPC)
end

function respawn(NPC)
    spawn(NPC)
end

function casted_on(NPC, Spawn, Message)
    if Message == "crawl through the tunnel" then
        SetPosition(Spawn, -74.92, -32.00, -129.51)
    end
end
