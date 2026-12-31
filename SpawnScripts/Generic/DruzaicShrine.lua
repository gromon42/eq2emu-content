--[[
    Script Name    : SpawnScripts/Generic/DruzaicShrine.lua
    Script Author  : Eternal Pigs
    Script Date    : 2026.12.31
    Script Purpose : The four Druzaic shrines of "Words of Pure Magic" (5572). Inspecting a shrine completes
                   : its step: Vul'Zet (Thundering Steppes) 1, Vul'Myr (Enchanted Lands, Zek) 2,
                   : Vul'Uzu (Lavastorm) 3, Vul'Kab (Feerrott) 4.
--]]

local WordsOfPureMagic = 5572

local STEP_BY_SPAWN = {
	[2490617] = 1, [1790462] = 1,
	[390471] = 2, [1900347] = 2,
	[1710304] = 3,
	[1210264] = 4,
}

function spawn(NPC)
end

function respawn(NPC)
	spawn(NPC)
end

function casted_on(NPC, Spawn, SpellName)
	if SpellName ~= "inspect" then
		return
	end

	local Step = STEP_BY_SPAWN[GetSpawnID(NPC)]
	if Step ~= nil and HasQuest(Spawn, WordsOfPureMagic) and not QuestStepIsComplete(Spawn, WordsOfPureMagic, Step) then
		SendMessage(Spawn, "Light dances over the shrine and its song fills your mind. You commit the Druzaic words carved on it to memory.", "white")
		SetStepComplete(Spawn, WordsOfPureMagic, Step)
		return
	end

	SendMessage(Spawn, "Brilliant lights dance around the shrine, humming a song in a language of pure magic.", "white")
end
