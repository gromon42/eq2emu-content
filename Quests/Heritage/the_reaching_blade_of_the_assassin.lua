--[[
	Script Name	: Quests/Heritage/the_reaching_blade_of_the_assassin.lua
	Script Purpose	: Heritage Quest "The Reaching Blade of the Assassin" (2005 version)
	Zone		: Enchanted Lands (steps in Freeport, Qeynos, the Crypt of Betrayal, Antonica,
			  the Thundering Steppes and Rivervale)
	Quest Giver	: Leelav Yekl (390107)
	Reward		: Serrated Bone Dirk (86253) and coin, from quest_details
	Notes		: The assassins of steps 3, 5 and 6 are spawned by invisible trigger spawns when a player on
			  that step comes near; Lodo Bightn and his henchmen (step 8) are spawned by Leelav's script.
--]]

local QUEST = 9009
local LEELAV = 390107
local KREGLEBOP = 1680019
local LODO_QEYNOS = 2220099
local HIRED_ASSASSIN = 99005010
local HIRED_ASSASSIN_LEADER = 99005011
local VERISHU = 99005013
local ETHRUIA = 99005016
local LODO = 390520
local LODO_QUEST = 99005019
local PARCHMENT = 1469
local ANTONICA = 12

function Init(Quest)
	SetQuestFeatherColor(Quest, 1)
	SetQuestPrereqLevel(Quest, 35)
	SetQuestRewardStatus(Quest, 44800)
	AddQuestStepChat(Quest, 1, "I need to speak with Kreglebop Yekl in West Freeport.", 1, "Leelav Yekl, a gnome tinkerer from Freeport, fled to the Enchanted Lands after an assassin leapt over the counter of his workshop. His cousin Kreglebop may know where the assassin went.", 11, KREGLEBOP)
	AddQuestStepCompleteAction(Quest, 1, "Step1Complete")
end

function Accepted(Quest, QuestGiver, Player)
end

function Declined(Quest, QuestGiver, Player)
end

function Deleted(Quest, QuestGiver, Player)
	if HasItem(Player, PARCHMENT, 1) then
		RemoveItem(Player, PARCHMENT)
	end
end

-- Steps after each completed step. Reload calls only these.

function AddStep2(Quest)
	UpdateQuestStepDescription(Quest, 1, "I spoke with Kreglebop Yekl.")
	UpdateQuestTaskGroupDescription(Quest, 1, "Kreglebop Yekl saw the brute at the Blood Haze. He was bragging about collecting his pay from a halfling who drinks below Irontoes East in Qeynos.")
	AddQuestStepChat(Quest, 2, "I need to speak with Lodo Bightn in the basement of Irontoes East in North Qeynos.", 1, "A halfling named Lodo Bightn drinks in the basement of Irontoes East, behind the curtain past Bouncer Johbal. He may have seen the assassin.", 11, LODO_QEYNOS)
	AddQuestStepCompleteAction(Quest, 2, "Step2Complete")
end

function AddStep3(Quest)
	UpdateQuestStepDescription(Quest, 2, "I spoke with Lodo Bightn.")
	UpdateQuestTaskGroupDescription(Quest, 2, "Lodo Bightn says the brutish stranger had business down in the crypt.")
	AddQuestStepKill(Quest, 3, "I need to slay the hired assassins in the Crypt of Betrayal.", 2, 100, "The assassin's trail leads into the Crypt of Betrayal below Qeynos. Hired blades lurk along a passage deep inside.", 611, HIRED_ASSASSIN, HIRED_ASSASSIN_LEADER)
	AddQuestStepCompleteAction(Quest, 3, "Step3Complete")
end

function AddStep4(Quest)
	UpdateQuestStepDescription(Quest, 3, "I slew the hired assassins.")
	UpdateQuestTaskGroupDescription(Quest, 3, "I slew the hired assassins in the Crypt of Betrayal. One of them carried a note naming the tavern in Windstalker Village as a meeting place.")
	AddQuestStepZoneLoc(Quest, 4, "I need to search the tavern in Windstalker Village, in Antonica.", 8, "The hired assassins were to meet someone at the tavern in Windstalker Village, on the western shore of Antonica.", 11, -1922, -36, -608, ANTONICA)
	AddQuestStepCompleteAction(Quest, 4, "Step4Complete")
end

function AddStep5(Quest)
	UpdateQuestStepDescription(Quest, 4, "I found a crudely scrawled parchment in the Windstalker tavern.")
	UpdateQuestTaskGroupDescription(Quest, 4, "In a corner of the Windstalker tavern I found a crudely scrawled parchment. It names two more killers on the contract: Verishu, waiting at the Dead River Docks in the Thundering Steppes, and Ethruia Aj'dora, hiding in a lodge in Rivervale.")
	AddQuestStepKill(Quest, 5, "I need to slay the assassin Verishu at the Dead River Docks in the Thundering Steppes.", 1, 100, "Verishu waits at the beach end of the Dead River Docks in the Thundering Steppes.", 611, VERISHU)
	AddQuestStepCompleteAction(Quest, 5, "Step5Complete")
end

function AddStep6(Quest)
	UpdateQuestStepDescription(Quest, 5, "I slew Verishu.")
	UpdateQuestTaskGroupDescription(Quest, 5, "I slew the assassin Verishu and the warriors she held in her thrall.")
	AddQuestStepKill(Quest, 6, "I need to slay the assassin Ethruia Aj'dora in Rivervale.", 1, 100, "Ethruia Aj'dora hides in the back room of a lodge in western Rivervale.", 611, ETHRUIA)
	AddQuestStepCompleteAction(Quest, 6, "Step6Complete")
end

function AddStep7(Quest)
	UpdateQuestStepDescription(Quest, 6, "I slew Ethruia Aj'dora.")
	UpdateQuestTaskGroupDescription(Quest, 6, "I slew the assassin Ethruia Aj'dora in Rivervale.")
	AddQuestStepChat(Quest, 7, "I should return to Leelav Yekl in the Enchanted Lands.", 1, "Leelav Yekl is hiding on the southern beach of the Enchanted Lands.", 11, LEELAV)
	AddQuestStepCompleteAction(Quest, 7, "Step7Complete")
end

function AddStep8(Quest)
	UpdateQuestStepDescription(Quest, 7, "I returned to Leelav Yekl.")
	UpdateQuestTaskGroupDescription(Quest, 7, "As I spoke with Leelav, the real assassin came for him: the brutish halfling Lodo Bightn.")
	AddQuestStepKill(Quest, 8, "I need to slay Lodo Bightn.", 1, 100, "Lodo Bightn and his henchmen attacked Leelav on the beach.", 611, LODO, LODO_QUEST)
	AddQuestStepCompleteAction(Quest, 8, "Step8Complete")
end

function AddStep9(Quest)
	UpdateQuestStepDescription(Quest, 8, "I slew Lodo Bightn.")
	UpdateQuestTaskGroupDescription(Quest, 8, "I slew Lodo Bightn, the assassin who hunted Leelav Yekl.")
	AddQuestStepChat(Quest, 9, "I should speak with Leelav Yekl.", 1, "Leelav Yekl is safe at last.", 11, LEELAV)
	AddQuestStepCompleteAction(Quest, 9, "QuestComplete")
end

function Step1Complete(Quest, QuestGiver, Player)
	AddStep2(Quest)
end

function Step2Complete(Quest, QuestGiver, Player)
	AddStep3(Quest)
end

function Step3Complete(Quest, QuestGiver, Player)
	AddStep4(Quest)
end

function Step4Complete(Quest, QuestGiver, Player)
	AddStep5(Quest)
	if not HasItem(Player, PARCHMENT, 1) then
		SummonItem(Player, PARCHMENT, 1)
	end
end

function Step5Complete(Quest, QuestGiver, Player)
	AddStep6(Quest)
end

function Step6Complete(Quest, QuestGiver, Player)
	AddStep7(Quest)
end

function Step7Complete(Quest, QuestGiver, Player)
	AddStep8(Quest)
end

function Step8Complete(Quest, QuestGiver, Player)
	AddStep9(Quest)
end

function QuestComplete(Quest, QuestGiver, Player)
	UpdateQuestStepDescription(Quest, 9, "I spoke with Leelav Yekl.")
	UpdateQuestTaskGroupDescription(Quest, 9, "Leelav Yekl gave me the assassin's own serrated bone blade.")
	UpdateQuestDescription(Quest, "I hunted down the killers hired to murder Leelav Yekl, from the Crypt of Betrayal to the Thundering Steppes and Rivervale, and slew the one behind the contract, the halfling Lodo Bightn, when he came for Leelav in the Enchanted Lands. Leelav gave me the assassin's blade.")
	if HasItem(Player, PARCHMENT, 1) then
		RemoveItem(Player, PARCHMENT)
	end
	GiveQuestReward(Quest, Player)
end

function Reload(Quest, QuestGiver, Player, Step)
	if Step == 1 then
		AddStep2(Quest)
	elseif Step == 2 then
		AddStep3(Quest)
	elseif Step == 3 then
		AddStep4(Quest)
	elseif Step == 4 then
		AddStep5(Quest)
	elseif Step == 5 then
		AddStep6(Quest)
	elseif Step == 6 then
		AddStep7(Quest)
	elseif Step == 7 then
		AddStep8(Quest)
	elseif Step == 8 then
		AddStep9(Quest)
	end
end
