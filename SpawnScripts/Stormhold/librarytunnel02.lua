--[[
    Script Name    : SpawnScripts/Stormhold/librarytunnel02.lua
    Script Author  : Eternal Pigs
    Script Date    : 2026.12.30
    Script Purpose : library_tunnel02: the Library end of the sewer tunnel (Stormhold)
                   : "crawl through the tunnel" takes the player back to the sewer grate room (library_tunnel01).
                   : Landing spot checked against the zone collision map (the wiki gives /loc 5, -26, -121 there).
--]]

function spawn(NPC)
end

function respawn(NPC)
    spawn(NPC)
end

function casted_on(NPC, Spawn, Message)
    if Message == "crawl through the tunnel" then
        SetPosition(Spawn, 3.75, -26.55, -124.03)
    end
end
