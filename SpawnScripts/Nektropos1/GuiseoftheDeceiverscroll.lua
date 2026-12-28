--[[
    Script Name    : SpawnScripts/Nektropos1/GuiseoftheDeceiverscroll.lua
    Script Author  : Eternal Pigs
    Script Date    : 2026.12.12
    Script Purpose : "Guise of the Deceiver scroll" (1780419) on the standing bowl in the library's secret room,
                   : step 7 of "A Missing Mask" (9005).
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
	AddConversationOption(conversation, "Put the scroll down", "CloseConversation")

	if GetQuestStep(Player, A_MISSING_MASK) == 7 then
		SetStepComplete(Player, A_MISSING_MASK, 7)
		StartDialogConversation(conversation, 1, NPC, Player, "The scroll describes a ritual of binding. A soul taken in this house is chained to it through three of its master's servants: the archfiend Ivariai, the Swine Lord of the stables, and the Nyth dolls that infest the castle. Slay the archfiend, the Swine Lord and one and twenty of the dolls, and the chains are broken.")
		return
	end

	StartDialogConversation(conversation, 1, NPC, Player, "The scroll describes a ritual of binding, written in a cramped and spidery hand.")
end
