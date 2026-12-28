--[[
	Script Name		:	Quests/Heritage/by_hook_or_by.lua
	Script Purpose	:	Handles the Heritage Quest "By Hook or by..." (2005 version)
	Script Author	:	Eternal Pigs
	Script Date		:	2026.12.12

	Zone			:	Rivervale
	Quest Giver		:	Rukir Pineleaf (2390179)
	Preceded by		:	None
	Followed by		:	None
--]]

local ByHookOrBy = 9013

local RUKIR_PINELEAF = 2390179
local FRANNY = 2390084
local ASAJJ_ANDUUTH = 99004000
local RUKIR_HOSTILE = 99004003

local TOWER_OF_THE_DRAFLING = 38

-- Rivervale: harrower, shadowrage, tormentor, firefury; Enchanted Lands: hatecaller, scourge, cleaver
local NIGHTBLOODS = { 2390139, 2390143, 2390150, 2390151, 390196, 390204, 390205 }

function Init(Quest)
	SetQuestFeatherColor(Quest, 1)

	AddQuestStepKill(Quest, 1, "I need to collect horns from nightbloods.", 100, 100, "Rukir Pineleaf wants a hundred nightblood horns. Nightbloods roam the hills of Rivervale and the Enchanted Lands.", 611, table.unpack(NIGHTBLOODS))
	AddQuestStepCompleteAction(Quest, 1, "Step1Complete")
end

function Accepted(Quest, QuestGiver, Player)
end

function Declined(Quest, QuestGiver, Player)
end

function Deleted(Quest, QuestGiver, Player)
	SetTempVariable(Player, "hq9013_vegetables", nil)
end

function Step1Complete(Quest, QuestGiver, Player)
	UpdateQuestStepDescription(Quest, 1, "I collected a hundred nightblood horns.")
	UpdateQuestTaskGroupDescription(Quest, 1, "I collected the nightblood horns Rukir asked for.")
	UpdateQuestZone(Quest, "Rivervale")

	AddQuestStepChat(Quest, 2, "I should bring the horns to Rukir Pineleaf.", 1, "I should bring the nightblood horns to Rukir Pineleaf in Rivervale.", 11, RUKIR_PINELEAF)
	AddQuestStepCompleteAction(Quest, 2, "Step2Complete")
end

function Step2Complete(Quest, QuestGiver, Player)
	UpdateQuestStepDescription(Quest, 2, "I brought the horns to Rukir.")
	UpdateQuestTaskGroupDescription(Quest, 2, "Rukir now wants some Jum Jum Juice from the Tower of the Drafling.")
	UpdateQuestZone(Quest, "Tower of the Drafling")

	AddQuestStep(Quest, 3, "I need to fill a flask of Jum Jum Juice in the Tower of the Drafling.", 1, 100, "Rukir wants Jum Jum Juice. There is a keg of it in the Tower of the Drafling; I should use its tap.", 11)
	AddQuestStepCompleteAction(Quest, 3, "Step3Complete")
end

function Step3Complete(Quest, QuestGiver, Player)
	UpdateQuestStepDescription(Quest, 3, "I filled a flask of Jum Jum Juice.")
	UpdateQuestZone(Quest, "Rivervale")

	AddQuestStepChat(Quest, 4, "I should bring the Jum Jum Juice to Rukir Pineleaf.", 1, "I should bring the Jum Jum Juice to Rukir Pineleaf in Rivervale.", 11, RUKIR_PINELEAF)
	AddQuestStepCompleteAction(Quest, 4, "Step4Complete")
end

function Step4Complete(Quest, QuestGiver, Player)
	UpdateQuestStepDescription(Quest, 4, "I brought the Jum Jum Juice to Rukir.")
	UpdateQuestTaskGroupDescription(Quest, 3, "I brought Rukir the Jum Jum Juice. He sent me back into the tower.")
	UpdateQuestZone(Quest, "Tower of the Drafling")

	AddQuestStepZoneLoc(Quest, 5, "I need to find the Queen's Chamber in the Tower of the Drafling.", 15, "Rukir wants me to find the Queen's Chamber at the top of the Tower of the Drafling.", 11, 477.45, 34.15, -27.65, TOWER_OF_THE_DRAFLING)
	AddQuestStepCompleteAction(Quest, 5, "Step5Complete")
end

function Step5Complete(Quest, QuestGiver, Player)
	UpdateQuestStepDescription(Quest, 5, "I found the Queen's Chamber.")
	UpdateQuestZone(Quest, "Rivervale")

	AddQuestStepChat(Quest, 6, "I should tell Rukir Pineleaf about the Queen's Chamber.", 1, "I found the Queen's Chamber and caught the scent of a lamia there. I should tell Rukir.", 11, RUKIR_PINELEAF)
	AddQuestStepCompleteAction(Quest, 6, "Step6Complete")
end

function Step6Complete(Quest, QuestGiver, Player)
	UpdateQuestStepDescription(Quest, 6, "I told Rukir about the Queen's Chamber.")
	UpdateQuestTaskGroupDescription(Quest, 4, "Asajj An'duuth followed me to Rukir's house.")

	AddQuestStepKill(Quest, 7, "I need to kill Asajj An'duuth.", 1, 100, "The lamia Asajj An'duuth and her assassins followed me to Rukir's house. I must kill her.", 611, ASAJJ_ANDUUTH)
	AddQuestStepCompleteAction(Quest, 7, "Step7Complete")
end

function Step7Complete(Quest, QuestGiver, Player)
	UpdateQuestStepDescription(Quest, 7, "I killed Asajj An'duuth.")

	AddQuestStepChat(Quest, 8, "I should speak to Rukir Pineleaf.", 1, "Asajj An'duuth is dead. I should speak to Rukir.", 11, RUKIR_PINELEAF)
	AddQuestStepCompleteAction(Quest, 8, "Step8Complete")
end

function Step8Complete(Quest, QuestGiver, Player)
	UpdateQuestStepDescription(Quest, 8, "I spoke to Rukir.")
	UpdateQuestTaskGroupDescription(Quest, 5, "Rukir asked me to deliver fresh vegetables to Franny at the Fool's Gold.")

	AddQuestStepChat(Quest, 9, "I need to deliver the vegetables to Franny quickly.", 1, "Rukir gave me a basket of vegetables for Franny at the Fool's Gold in Rivervale. They won't stay fresh for long. If they spoil, Rukir will give me another basket.", 11, FRANNY)
	AddQuestStepCompleteAction(Quest, 9, "Step9Complete")
end

function Step9Complete(Quest, QuestGiver, Player)
	UpdateQuestStepDescription(Quest, 9, "I delivered the vegetables to Franny.")
	UpdateQuestTaskGroupDescription(Quest, 6, "Franny fell ill after eating the vegetables. They were poisoned!")

	AddQuestStepChat(Quest, 10, "I should question Rukir Pineleaf.", 1, "Rukir's vegetables made Franny ill. I should question him.", 11, RUKIR_PINELEAF)
	AddQuestStepCompleteAction(Quest, 10, "Step10Complete")
end

function Step10Complete(Quest, QuestGiver, Player)
	UpdateQuestStepDescription(Quest, 10, "I questioned Rukir.")
	UpdateQuestTaskGroupDescription(Quest, 7, "Rukir admitted poisoning Franny to hide his dealings with Asajj, and attacked me.")

	AddQuestStepKill(Quest, 11, "I need to kill Rukir Pineleaf.", 1, 100, "Rukir Pineleaf turned on me. I must kill him.", 611, RUKIR_HOSTILE)
	AddQuestStepCompleteAction(Quest, 11, "QuestComplete")
end

function QuestComplete(Quest, QuestGiver, Player)
	UpdateQuestStepDescription(Quest, 11, "I killed Rukir Pineleaf.")
	UpdateQuestTaskGroupDescription(Quest, 8, "Rukir Pineleaf is dead and his crook is mine.")

	UpdateQuestDescription(Quest, "I gathered nightblood horns and Jum Jum Juice for Rukir Pineleaf, and killed the lamia Asajj An'duuth when she came for him. But Rukir used them to poison Franny of the Fool's Gold, and when I questioned him he attacked me. I killed him and took his Hierophant's Crook.")
	GiveQuestReward(Quest, Player)
end

function Reload(Quest, QuestGiver, Player, Step)
	if Step == 1 then
		Step1Complete(Quest, QuestGiver, Player)
	elseif Step == 2 then
		Step2Complete(Quest, QuestGiver, Player)
	elseif Step == 3 then
		Step3Complete(Quest, QuestGiver, Player)
	elseif Step == 4 then
		Step4Complete(Quest, QuestGiver, Player)
	elseif Step == 5 then
		Step5Complete(Quest, QuestGiver, Player)
	elseif Step == 6 then
		Step6Complete(Quest, QuestGiver, Player)
	elseif Step == 7 then
		Step7Complete(Quest, QuestGiver, Player)
	elseif Step == 8 then
		Step8Complete(Quest, QuestGiver, Player)
	elseif Step == 9 then
		Step9Complete(Quest, QuestGiver, Player)
	elseif Step == 10 then
		Step10Complete(Quest, QuestGiver, Player)
	end
end
