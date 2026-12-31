--[[
    Script Name    : SpawnScripts/Nektulos/AnAgedOldSkeleton.lua
    Script Author  : Premierio015, Eternal Pigs
    Script Date    : 2023.05.06 03:05:36
    Script Purpose : An Aged Old Skeleton on J'Rais Bridge (1790466). "Lean toward the skeleton" whispers the
                   : next clue of "Whispers of Fortune" (5809) step 1: Theeral the nomad has the tome.
--]]

local WhispersOfFortune = 5809

function spawn(NPC)
end

function respawn(NPC)
	spawn(NPC)
end

function casted_on(NPC, Spawn, SpellName)
	if SpellName ~= "Lean toward the skeleton" then
		return
	end

	if GetQuestStep(Spawn, WhispersOfFortune) == 1 then
		SendMessage(Spawn, "A dry whisper rises from the bones: \"The nomad by the road keeps my journal. Go to Theeral... follow the path... the fortune waits...\"", "white")
	else
		SendMessage(Spawn, "You lean toward the skeleton. For a moment you think you hear a whisper, but it is only the wind.", "white")
	end
end
