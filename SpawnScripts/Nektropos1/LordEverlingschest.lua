--[[
    Script Name    : SpawnScripts/Nektropos1/LordEverlingschest.lua
    Script Author  : Eternal Pigs
    Script Date    : 2026.12.12
    Script Purpose : The chest in Lord Everling's secret laboratory (99001104), last step of "A Missing Mask" (9005).
--]]

local A_MISSING_MASK = 9005

function spawn(NPC)
end

function respawn(NPC)
	spawn(NPC)
end

function casted_on(NPC, Player, SpellName)
	if GetQuestStep(Player, A_MISSING_MASK) == 13 then
		SendMessage(Player, "Beneath a pile of surgical tools you find a mask, its face shifting each time you look away.", "white")
		SetStepComplete(Player, A_MISSING_MASK, 13)
		return
	end

	if HasQuest(Player, A_MISSING_MASK) and not QuestStepIsComplete(Player, A_MISSING_MASK, 12) then
		SendMessage(Player, "The chest is locked tight. Lord Everling must carry the key.", "white")
		return
	end

	SendMessage(Player, "The chest holds nothing but rusted surgical tools.", "white")
end
