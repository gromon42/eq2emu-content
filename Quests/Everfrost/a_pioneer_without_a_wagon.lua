--[[
    Script Name    : Quests/Everfrost/a_pioneer_without_a_wagon.lua
    Script Author  : Flunklesnarkin, Eternal Pigs
    Script Date    : 2016.02.07 14:18:25
    Script Purpose : "A Pioneer without a Wagon" (168), level 42.

        Zone       : Everfrost
        Quest Giver: Li Ning Ventur (410011)
        Preceded by: The Stories of Everfrost
        Followed by: The Gift of a Token

    Step 1: recover 8 crates from the floor of Everstorm Bay (Nedbryn's crate, its script counts each one).
    Step 2: return to Li Ning Ventur (her script completes it). Reward by archetype, as in 2005.
--]]

local LiNingVentur = 410011

function Init(Quest)
	AddQuestRewardCoin(Quest, math.random(30,70), math.random(50,90), math.random(3,4), 0)

	AddQuestStep(Quest, 1, "I need to retrieve crates of the family's belongings from the ocean floor", 8, 100, "I should recover crates full of the Venturs' possessions from the ocean floor.", 11)
	AddQuestStepCompleteAction(Quest, 1, "GotCrates")
end

function Accepted(Quest, QuestGiver, Player)
	FaceTarget(QuestGiver, Player)
	conversation = CreateConversation()

	AddConversationOption(conversation, "I am glad to help.")
	AddConversationOption(conversation, "I am sure your gratitude will be expressed in some sort of coin reward.")
	StartConversation(conversation, QuestGiver, Player, "You cannot know what it means to hear that.")
end

function Declined(Quest, QuestGiver, Player)
end

function Deleted(Quest, QuestGiver, Player)
end

function GotCrates(Quest, QuestGiver, Player)
	UpdateQuestStepDescription(Quest, 1, "I have recovered the crates of the Venturs' belongings.")
	UpdateQuestTaskGroupDescription(Quest, 1, "I recovered crates full of the Venturs' possessions from the ocean floor.")

	AddQuestStepChat(Quest, 2, "I need to return to Li Ning Ventur.", 1, "I should bring the crates back to Li Ning Ventur on Stormedge Isle.", 11, LiNingVentur)
	AddQuestStepCompleteAction(Quest, 2, "QuestComplete")
end

function ArchetypeReward(Player)
	local Class = GetClass(Player)
	if Class >= 1 and Class <= 10 then
		return 182610 -- Stud of the Frozen Voice (fighters)
	elseif Class >= 11 and Class <= 20 then
		return 146631 -- Earring of the Frozen Voice (priests)
	elseif Class >= 21 and Class <= 30 then
		return 181369 -- Spike of the Frozen Voice (mages)
	end
	return 150973 -- Facet of the Frozen Voice (scouts)
end

function QuestComplete(Quest, QuestGiver, Player)
	UpdateQuestStepDescription(Quest, 2, "I returned to Li Ning Ventur.")
	UpdateQuestTaskGroupDescription(Quest, 2, "I brought the Venturs' belongings back to Li Ning Ventur.")
	UpdateQuestDescription(Quest, "I recovered the Venturs' belongings from the floor of Everstorm Bay and returned them to Li Ning Ventur.")
	AddQuestRewardItem(Quest, ArchetypeReward(Player), 1)
	GiveQuestReward(Quest, Player)
end

function Reload(Quest, QuestGiver, Player, Step)
	if Step == 1 then
		GotCrates(Quest, QuestGiver, Player)
	elseif Step == 2 then
		QuestComplete(Quest, QuestGiver, Player)
	end
end
