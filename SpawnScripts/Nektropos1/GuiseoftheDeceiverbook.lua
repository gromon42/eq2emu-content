--[[
    Script Name    : SpawnScripts/Nektropos1/GuiseoftheDeceiverbook.lua
    Script Author  : Eternal Pigs
    Script Date    : 2026.12.12
    Script Purpose : "Guise of the Deceiver book" (1780420) in the library's secret room, step 4 of
                   : "A Missing Mask" (9005).
--]]

local A_MISSING_MASK = 9005

function spawn(NPC)
	-- The database row is neither targetable nor usable; make it clickable for this session only.
	SpawnSet(NPC, "targetable", "1")
	SpawnSet(NPC, "show_command_icon", "1")
	SpawnSet(NPC, "display_hand_icon", "1")
end

function respawn(NPC)
	spawn(NPC)
end

function casted_on(NPC, Player, SpellName)
	local conversation = CreateConversation()
	AddConversationOption(conversation, "Close the book", "CloseConversation")

	if GetQuestStep(Player, A_MISSING_MASK) == 4 then
		SetStepComplete(Player, A_MISSING_MASK, 4)
		StartDialogConversation(conversation, 1, NPC, Player, "A journal written in Lord Everling's hand. Most of it is notes on stitching and binding, but one passage is underlined: \"Billy is my finest work. He wanders where he pleases and will not stay broken, but the dolls I need always come to me in the courtyard.\"")
		return
	end

	StartDialogConversation(conversation, 1, NPC, Player, "A journal written in Lord Everling's hand, full of notes on stitching, binding and the making of dolls.")
end
