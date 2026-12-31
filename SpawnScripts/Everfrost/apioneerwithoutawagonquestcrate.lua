--[[
    Script Name    : SpawnScripts/Everfrost/apioneerwithoutawagonquestcrate.lua
    Script Author  : Flunklesnarkin, Eternal Pigs
    Script Date    : 2016.02.09 10:02:50
    Script Purpose : Nedbryn's crate (410177), the Venturs' belongings on the floor of Everstorm Bay, for
                   : "A Pioneer without a Wagon" (168). Only players on step 1 see it; "Recover crate" counts
                   : one of the 8 crates and hides this crate from that player.
--]]

local APWOAW = 168

function spawn(NPC)
	AddSpawnAccess(NPC, NPC)
	AddPrimaryEntityCommand(nil, NPC, "Recover crate", 6, "Recover crate", "", 0, 0)
	SpawnSet(NPC, "show_command_icon", 1)
	SpawnSet(NPC, "display_hand_icon", 1)
	SetPlayerProximityFunction(NPC, 50, "QuestCheck", "QuestCheck")
end

function respawn(NPC)
	spawn(NPC)
end

function QuestCheck(NPC, Player)
	if GetQuestStep(Player, APWOAW) == 1 and GetTempVariable(Player, "apwoaw_crate_" .. GetSpawnLocationID(NPC)) ~= "1" then
		AddSpawnAccess(NPC, Player)
	end
end

function casted_on(NPC, Player, SpellName)
	if SpellName ~= "Recover crate" then
		return
	end

	if GetQuestStep(Player, APWOAW) ~= 1 then
		return
	end

	local Key = "apwoaw_crate_" .. GetSpawnLocationID(NPC)
	if GetTempVariable(Player, Key) == "1" then
		return
	end

	SetTempVariable(Player, Key, "1")
	SendMessage(Player, "You pull a waterlogged crate of the Venturs' belongings from the sea floor.", "white")
	AddStepProgress(Player, APWOAW, 1, 1)
	RemoveSpawnAccess(NPC, Player)
end
