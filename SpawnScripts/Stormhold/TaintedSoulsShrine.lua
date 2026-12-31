--[[
    Script Name    : SpawnScripts/Stormhold/TaintedSoulsShrine.lua
    Script Author  : Eternal Pigs
    Script Date    : 2026.12.30
    Script Purpose : the Holy Shrine of Karana (150202), under the balcony of Stormhold's main hall:
                   : "examine shrine" offers "Tainted Souls of Stormhold" (9322) and completes its step 2.
--]]

local TaintedSouls = 9322

function spawn(NPC)
	SpawnSet(NPC, "show_command_icon", "1")
end

function respawn(NPC)
	spawn(NPC)
end

function casted_on(NPC, Spawn, Message)
	if Message ~= "examine shrine" then
		return
	end

	if HasQuest(Spawn, TaintedSouls) then
		if GetQuestStep(Spawn, TaintedSouls) == 2 then
			SendMessage(Spawn, "You place the tainted souls upon the altar. A warm light washes over them and they are gone.", "yellow")
			SetStepComplete(Spawn, TaintedSouls, 2)
		else
			SendMessage(Spawn, "The shrine waits for the tainted souls of those who died in Stormhold.", "white")
		end
		return
	end

	if CanReceiveQuest(Spawn, TaintedSouls) then
		SendMessage(Spawn, "A voice whispers from the shrine: the souls of the fallen are tainted, trapped within the leeches that feed on the dead. Bring them here.", "yellow")
		OfferQuest(NPC, Spawn, TaintedSouls)
		return
	end

	SendMessage(Spawn, "A holy shrine of Karana. It is quiet now.", "white")
end
