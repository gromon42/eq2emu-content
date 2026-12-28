--[[
    Script Name    : SpawnScripts/RuinsVarsoon/HrathTvol.lua
    Script Author  : Eternal Pigs
    Script Date    : 2026.12.12
    Script Purpose : Hrath T'vol, skeletal dark elf sorcerer in the Workshop of the Sorcerer
                   : (level 32 ^^^ heroic). Target of "Hadden's Earring" (9004).
--]]
require "SpawnScripts/Generic/NPCModule"

function spawn(NPC, Spawn)
	NPCModule(NPC, Spawn)
	Named(NPC, Spawn)
end

function respawn(NPC)
	spawn(NPC)
end

function hailed(NPC, Spawn)
	FaceTarget(NPC, Spawn)
end

function aggro(NPC, Spawn)
	Say(NPC, "My journal! You have read my journal! Then you know what I did to the last fool who came for that earring!")
end

function death(NPC, Spawn)
	Say(NPC, "Varsoon... promised... forever...")
end
