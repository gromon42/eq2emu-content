--[[
	Script Name		:	Quests/SunkenCity/jezranazs_hideous_locket.lua
	Script Purpose	:	Handles the quest "Jezranaz's Hideous Locket"
	Script Author	:	Eternal Pigs (classic 2006 version)
	Script Date		:	2026.12.30
	Script Notes	:	Started by examining "a hideous troll locket" (item 1904), a drop from the cursed Blackshield
					:	pirates of the Sunken City. Repeatable, as in 2006. Jezranaz Rottingskin's spawn script
					:	(SpawnScripts/BigBend/JezranazRottingskin.lua) completes step 1 when hailed.

	Zone			:	Sunken City
	Quest Giver		:	a hideous troll locket (1904)
	Preceded by		:	None
	Followed by		:	None
--]]

local JEZRANAZ = 1340002
local LOCKET = 1904

function Init(Quest)
	SetQuestRepeatable(Quest)
	AddQuestStepChat(Quest, 1, "I should bring this locket to Jezranaz Rottingskin in Big Bend.", 1, "The locket bears the name Jezranaz. Perhaps its owner would pay to have it back.", 11, JEZRANAZ)
	AddQuestStepCompleteAction(Quest, 1, "QuestComplete")
end

function Accepted(Quest, QuestGiver, Player)
end

function Declined(Quest, QuestGiver, Player)
end

function Deleted(Quest, QuestGiver, Player)
end

function QuestComplete(Quest, QuestGiver, Player)
	UpdateQuestStepDescription(Quest, 1, "I gave the locket back to Jezranaz Rottingskin.")
	UpdateQuestTaskGroupDescription(Quest, 1, "Jezranaz Rottingskin was glad to have his locket back.")
	UpdateQuestDescription(Quest, "I returned the hideous locket to Jezranaz Rottingskin, who rewarded me for my trouble.")

	if HasItem(Player, LOCKET) then
		RemoveItem(Player, LOCKET, 1)
	end
	GiveQuestReward(Quest, Player)
end

function Reload(Quest, QuestGiver, Player, Step)
	if Step == 1 then
		QuestComplete(Quest, QuestGiver, Player)
	end
end
