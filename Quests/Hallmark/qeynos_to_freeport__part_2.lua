--[[
    Script Name    : Quests/Hallmark/qeynos_to_freeport__part_2.lua
    Script Author  : Dorbin
    Script Date    : 2023.09.28 11:09:33
    Script Purpose : 

        Zone       : Hallmark
        Quest Giver: Cryptcleaner Remy (Vermin's Snye)
        Preceded by: Qeynos to Freeport - Part 1
        Followed by: Qeynos to Freeport - Exile
--]]
require "SpawnScripts/Generic/DialogModule"

function Init(Quest)
	AddQuestPrereqQuest(Quest, 5894)
	AddQuestStepKill(Quest, 1, "I need to kill the Queen's bodyguard before it's too late.", 1, 100, "I need to find the bodyguard who holds the key to the Queen's vaults and kill her quickly.  She'll probably be found deep inside the mansion.  Hopefully she won't have guards of her own.", 11, 99100023)
	AddQuestStepCompleteAction(Quest, 1, "QuestComplete")
	UpdateQuestZone(Quest, "The Queen's Private Chamber")
end

function Accepted(Quest, QuestGiver, Player)
	FaceTarget(QuestGiver, Player)
	Dialog.New(QuestGiver, Player)
	Dialog.AddDialog("Good.  The Queen's bodyguard carries the only key to the royal vaults.  I'll get you inside the palace.  Find her, kill her quickly and take the key.  Cordun and I will handle the rest.")
	PlayFlavor(QuestGiver, "", "", "nod", 0, 0, Player)
	Dialog.AddOption("I'm ready.", "Ready")
	Dialog.Start()
end

function Declined(Quest, QuestGiver, Player)
	FaceTarget(QuestGiver, Player)
	PlayFlavor(QuestGiver, "", "Then keep your mouth shut and get out of my sewer.", "glare", 0, 0, Player)
end

function Deleted(Quest, QuestGiver, Player)
	-- Remove any quest specific items here when the quest is deleted
end

function QuestComplete(Quest, QuestGiver, Player)
	-- The following UpdateQuestStepDescription and UpdateTaskGroupDescription are not needed, parser adds them for completion in case stuff needs to be moved around
	UpdateQuestStepDescription(Quest, 1, "I fought my way to the room where the Queen awaited me.")
	UpdateQuestTaskGroupDescription(Quest, 1, "I've reached the bodyguard only to find out I was sent to assassinate the Queen herself... with every bodyguard present.")

	UpdateQuestDescription(Quest, "I've been set up by Cordun and Remy.  They backstabbed me by setting me up for the fall, all the while getting a reward for their &quot;heroic&quot; actions.  I'll likely be given a life sentence for trying to assassinate the Queen.  My life of evil was short and swift. <br> <br>")
	GiveQuestReward(Quest, Player)
end

function Reload(Quest, QuestGiver, Player, Step)
	if Step == 1 then
		QuestComplete(Quest, QuestGiver, Player)
	end
end

