--[[
    Script Name    : SpawnScripts/ThunderingSteppes/CaptainKrieger.lua
    Script Author  : Eternal Pigs
    Script Date    : 2026.12.12
    Script Purpose : Captain Krieger, gnome sea captain on the northern shore of the bay east of the Fallow
                   : Farmlands (level 33 ^^^ heroic). Target of "Hadden's Earring" (9004).
--]]
require "SpawnScripts/Generic/NPCModule"

function spawn(NPC, Spawn)
	NPCModule(NPC, Spawn)
	Named(NPC, Spawn)
	RandomMovement(NPC, Spawn, 8, -8, 1, 10, 20)
end

function respawn(NPC)
	spawn(NPC)
end

function hailed(NPC, Spawn)
	FaceTarget(NPC, Spawn)
end

function aggro(NPC, Spawn)
	Say(NPC, "Ye want my earring, do ye? I pulled it from the deep with my own two hands, and it stays on my ear!")
end

function death(NPC, Spawn)
	Say(NPC, "Should've... stayed... at sea...")
end
