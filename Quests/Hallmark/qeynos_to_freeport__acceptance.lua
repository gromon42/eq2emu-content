--[[
    Script Name    : Quests/Hallmark/qeynos_to_freeport__acceptance.lua
    Script Author  : Dorbin, finished for Eternal Pigs (feedback #85)
    Script Date    : 2023.09.29 03:09:16
    Script Purpose : Freeport citizenship: sign the registry at a village inn of Freeport. Signing sets the alignment,
                   : the city factions and the bind point (SpawnScripts/Generic/PigsBetrayal.lua).

        Zone       : Hallmark
        Quest Giver: Matthias Siegemaker (Commonlands)
        Preceded by: Qeynos to Freeport - Conversion
        Followed by: None
--]]
require "SpawnScripts/Generic/DialogModule"
require "SpawnScripts/Generic/PigsBetrayal"

local CITY = "Freeport"

function Init(Quest)
	AddQuestPrereqQuest(Quest, 5897)
	UpdateQuestZone(Quest, "Freeport")
	PigsBetrayal.AddInnStep(Quest, 1, "Travel to the inn and sign the registry.", "\"Your new home awaits within the walls of Freeport. I have arranged for a room to be made yours. Sign the book and take what is rightfully yours.\"", 11, CITY)
	AddQuestStepCompleteAction(Quest, 1, "QuestComplete")
end

function Accepted(Quest, QuestGiver, Player)
	PigsBetrayal.WelcomeFactions(Player, CITY)

	if QuestGiver ~= nil then
		FaceTarget(QuestGiver, Player)
		Dialog.New(QuestGiver, Player)
		Dialog.AddDialog("Freeport will open its gates to you now.  I have arranged for a room to be made yours.  Sign the book at the inn and take what is rightfully yours. " .. PigsBetrayal.HomeVillage(Player, CITY) .. " would suit you, but any inn of Freeport will take your name.")
		Dialog.AddOption("Thank you, Matthias.")
		Dialog.Start()
	end
end

function Declined(Quest, QuestGiver, Player)
end

function Deleted(Quest, QuestGiver, Player)
end

function QuestComplete(Quest, QuestGiver, Player)
	UpdateQuestStepDescription(Quest, 1, "I have found the registry.")
	UpdateQuestTaskGroupDescription(Quest, 1, "I have found my new residence within Freeport.")

	UpdateQuestDescription(Quest, "I have begun a new life in Freeport with the help of my mentor, Matthias.  No longer will this world keep from me what is rightfully mine.  Those that stand against me will show themselves to be my enemies.   ...May the gods grant them the mercy that I can not...")
	PigsBetrayal.GrantCitizenship(Player, CITY)
	GiveQuestReward(Quest, Player)
end

function Reload(Quest, QuestGiver, Player, Step)
	if Step == 1 then
		UpdateQuestStepDescription(Quest, 1, "I have found the registry.")
	end
end
