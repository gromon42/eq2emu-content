--[[
    Script Name    : Quests/Hallmark/freeport_to_qeynos__acceptance.lua
    Script Author  : Dorbin, finished for Eternal Pigs (feedback #85)
    Script Date    : 2023.09.28 08:09:23
    Script Purpose : Qeynos citizenship: sign the registry at a village inn of Qeynos. Signing sets the alignment,
                   : the city factions and the bind point (SpawnScripts/Generic/PigsBetrayal.lua).

        Zone       : Hallmark
        Quest Giver: Vishra (Antonica)
        Preceded by: Freeport to Qeynos - Conversion
        Followed by: None
--]]
require "SpawnScripts/Generic/DialogModule"
require "SpawnScripts/Generic/PigsBetrayal"

local CITY = "Qeynos"

function Init(Quest)
	AddQuestPrereqQuest(Quest, 5892)
	UpdateQuestZone(Quest, "Qeynos")
	PigsBetrayal.AddInnStep(Quest, 1, "Travel to the inn and sign the registry.", "\"Your new home awaits within the walls of Qeynos. I have arranged for a room to be made yours to house you. Sign the book and start your new life. Good luck, friend.\"", 11, CITY)
	AddQuestStepCompleteAction(Quest, 1, "QuestComplete")
end

function Accepted(Quest, QuestGiver, Player)
	PigsBetrayal.WelcomeFactions(Player, CITY)

	if QuestGiver ~= nil then
		FaceTarget(QuestGiver, Player)
		Dialog.New(QuestGiver, Player)
		Dialog.AddDialog("Your new home awaits within the walls of Qeynos.  I have arranged for a room to be made yours.  Sign the book at the inn and start your new life.  Good luck, friend. " .. PigsBetrayal.HomeVillage(Player, CITY) .. " would suit you, but any inn of Qeynos will take your name.")
		Dialog.AddOption("Thank you, Vishra.")
		Dialog.Start()
	end
end

function Declined(Quest, QuestGiver, Player)
end

function Deleted(Quest, QuestGiver, Player)
end

function QuestComplete(Quest, QuestGiver, Player)
	UpdateQuestStepDescription(Quest, 1, "I have found the registry.")
	UpdateQuestTaskGroupDescription(Quest, 1, "I have found my new residence within Qeynos.")

	UpdateQuestDescription(Quest, "I have begun my new life in Qeynos with the help of my mentor, Vishra. No longer will I blindly turn away from the evils around me. Perhaps others will follow my example and do the same. If so, I will offer my help to them as others have helped me.")
	PigsBetrayal.GrantCitizenship(Player, CITY)
	GiveQuestReward(Quest, Player)
end

function Reload(Quest, QuestGiver, Player, Step)
	if Step == 1 then
		UpdateQuestStepDescription(Quest, 1, "I have found the registry.")
	end
end
