--[[
    Script Name    : ItemScripts/InertBoneBladedClaymore.lua
    Script Purpose : Inert Bone Bladed Claymore (item 83245): offers and drives the Heritage Quest
                   : "The Bone Bladed Claymore" (9014). The final examine picks the reward.
    Script Author  : Eternal Pigs
    Script Date    : 2026.12.12
--]]

local TheBoneBladedClaymore = 9014

local ELECTRIFIED_CLAYMORE = 76134
local BONE_BLADED_CLAYMORE = 72472
local BERIK_SWORDS = { 71057, 71058 }

function examined(Item, Player)
	local conversation = CreateConversation()

	if HasCompletedQuest(Player, TheBoneBladedClaymore) then
		AddConversationOption(conversation, "[Put the sword away]", "CloseItemConversation")
		StartDialogConversation(conversation, 2, Item, Player, "The sword is silent. You have already awakened the Bone Bladed Claymore.")
		return
	end

	if not HasQuest(Player, TheBoneBladedClaymore) then
		if CanReceiveQuest(Player, TheBoneBladedClaymore) then
			AddConversationOption(conversation, "[Listen to the sword]", "Offer")
		end
		AddConversationOption(conversation, "[Put the sword away]", "CloseItemConversation")
		StartDialogConversation(conversation, 2, Item, Player, "The great blade is carved from a single bone and its hilt is cracked. It is cold and lifeless, yet when you grip it a faint voice whispers of vengeance, of those who wronged its maker.")
		return
	end

	local step = GetQuestStep(Player, TheBoneBladedClaymore)

	if step == 2 then
		AddConversationOption(conversation, "[Listen]", "Step2")
		StartDialogConversation(conversation, 2, Item, Player, "With Opolla dead, the bone of the blade feels warmer. The whisper returns, louder, and an image forms in your mind: a hulking troll kneeling in the ruined chapel of Stormhold.")
	elseif step == 4 then
		AddConversationOption(conversation, "[Look at the hilt]", "Step4")
		StartDialogConversation(conversation, 2, Item, Player, "Redak's death has stirred the sword, but the crack in its hilt leaks whatever strength it gains. Only a forge that has worked ebon could mend it: the Underfoot Forge of the goblins of Runnyeye.")
	elseif step == 6 then
		AddConversationOption(conversation, "[Listen]", "Step6")
		StartDialogConversation(conversation, 2, Item, Player, "The re-forged hilt holds firm. The sword is whole, but it is hungry. You feel that it will not awaken until it has drunk the blood of a thousand foes.")
	elseif step == 8 then
		AddConversationOption(conversation, "[Listen]", "Step8")
		StartDialogConversation(conversation, 2, Item, Player, "The sword is sated, yet something still holds it back. The ringing you felt in Stormhold returns: the sword's previous owner, Gynok Moltar, still clings to it from beyond death. He waits where the sword once rested.")
	elseif step == 10 then
		FinalChoice(Item, Player, conversation)
	else
		AddConversationOption(conversation, "[Put the sword away]", "CloseItemConversation")
		StartDialogConversation(conversation, 2, Item, Player, "The sword is quiet. You have more to do before it will speak to you again.")
	end
end

function Offer(Item, Player)
	if CanReceiveQuest(Player, TheBoneBladedClaymore) then
		OfferQuest(nil, Player, TheBoneBladedClaymore)
	end
	CloseItemConversation(Item, Player)
end

-- the dialog is closed first: completing step 10 removes this item from the player's bags
function CompleteStep(Item, Player, step)
	CloseItemConversation(Item, Player)
	if GetQuestStep(Player, TheBoneBladedClaymore) == step then
		SetStepComplete(Player, TheBoneBladedClaymore, step)
	end
end

function Step2(Item, Player)
	CompleteStep(Item, Player, 2)
end

function Step4(Item, Player)
	CompleteStep(Item, Player, 4)
end

function Step6(Item, Player)
	CompleteStep(Item, Player, 6)
end

function Step8(Item, Player)
	CompleteStep(Item, Player, 8)
end

function HasBerik(Player)
	for _, id in ipairs(BERIK_SWORDS) do
		if HasItem(Player, id) then
			return true
		end
	end
	return false
end

function FinalChoice(Item, Player, conversation)
	local text = "With Gynok Moltar destroyed, the sword is yours at last. The bone blade thrums with power, waiting to awaken."
	if HasBerik(Player) then
		text = text .. " Berik, Sword of Thunder, crackles at your side. If you struck it against the claymore, its lightning would pass into the bone blade, but Berik would be destroyed."
		AddConversationOption(conversation, "[Strike Berik against the claymore]", "ChooseElectrified")
	end
	AddConversationOption(conversation, "[Awaken the claymore]", "ChoosePlain")
	AddConversationOption(conversation, "[Not yet]", "CloseItemConversation")
	StartDialogConversation(conversation, 2, Item, Player, text)
end

function ChoosePlain(Item, Player)
	if GetQuestStep(Player, TheBoneBladedClaymore) ~= 10 then
		CloseItemConversation(Item, Player)
		return
	end
	SetTempVariable(Player, "hq9014_reward", tostring(BONE_BLADED_CLAYMORE))
	CompleteStep(Item, Player, 10)
end

function ChooseElectrified(Item, Player)
	if GetQuestStep(Player, TheBoneBladedClaymore) ~= 10 then
		CloseItemConversation(Item, Player)
		return
	end

	local removed = false
	for _, id in ipairs(BERIK_SWORDS) do
		if not removed and RemoveItem(Player, id) then
			removed = true
		end
	end

	if not removed then
		SendMessage(Player, "You must carry Berik, Sword of Thunder, in your bags (not equipped) to strike it against the claymore.", "red")
		CloseItemConversation(Item, Player)
		return
	end

	SendMessage(Player, "Berik shatters against the bone blade and its lightning races along the claymore!", "yellow")
	SetTempVariable(Player, "hq9014_reward", tostring(ELECTRIFIED_CLAYMORE))
	CompleteStep(Item, Player, 10)
end
