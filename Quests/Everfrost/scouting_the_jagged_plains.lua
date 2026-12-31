--[[
    Script Name    : Quests/Everfrost/scouting_the_jagged_plains.lua
    Script Author  : Flunklesnarkin
    Script Date    : 2016.01.13 02:01:35
    Script Purpose : "Scouting the Jagged Plains" (172), level 44. Six scouting points in any order, then
                   : back to Thyr Stormhammer (his script completes step 7).

        Zone       : Everfrost
        Quest Giver: Thyr Stormhammer
        Preceded by: Supplies for the Pioneers (Not a requirement though)
        Followed by: Peace with the Valkyries
--]]

local ThyrStormhammer = 410068

local POINTS = {
	{ "one point", 125, 20, -422 },
	{ "a second point", -41, 20, -380 },
	{ "a third point", -132, 20, -465 },
	{ "a fourth point", 47, 30, -510 },
	{ "a fifth point", 130, 20, -651 },
	{ "a sixth point", 79, 24, -633 },
}

function Init(Quest)
	AddQuestRewardCoin(Quest, math.random(20,60), math.random(30,90), math.random(3,5), 0)

	for Step, Point in ipairs(POINTS) do
		AddQuestStepLocation(Quest, Step, "I need to survey " .. Point[1] .. " in the Jagged Plains.", 30, "I need to hit a number of locations within the Jagged Plains to ensure that I have scouted the whole area.", 11, Point[2], Point[3], Point[4])
		AddQuestStepCompleteAction(Quest, Step, "PointScouted")
	end
end

function Accepted(Quest, QuestGiver, Player)
	FaceTarget(QuestGiver, Player)
	conversation = CreateConversation()

	AddConversationOption(conversation, "Sounds easy enough.")
	StartConversation(conversation, QuestGiver, Player, "Do a thorough sweep of the valley, and then return to me.")
end

function Declined(Quest, QuestGiver, Player)
end

function Deleted(Quest, QuestGiver, Player)
end

function PointScouted(Quest, QuestGiver, Player)
	for Step = 1, #POINTS do
		if not QuestStepIsComplete(Player, 172, Step) then
			return
		end
	end
	Visited_Locations(Quest, QuestGiver, Player)
end

function Visited_Locations(Quest, QuestGiver, Player)
	UpdateQuestTaskGroupDescription(Quest, 1, "I have scouted the whole of the Jagged Plains, searching for a liveable space.")
	AddQuestStepChat(Quest, 7, "I need to speak with Thyr Stormhammer.", 1, "I need to return to Thyr Stormhammer at the Bitterwind Pioneer Camp and report what I have observed.", 11, ThyrStormhammer)
	AddQuestStepCompleteAction(Quest, 7, "Quest_Complete")
end

function Quest_Complete(Quest, QuestGiver, Player)
	UpdateQuestStepDescription(Quest, 7, "I reported to Thyr Stormhammer.")
	UpdateQuestTaskGroupDescription(Quest, 2, "I told Thyr Stormhammer what I saw in the Jagged Plains.")
	UpdateQuestDescription(Quest, "I scouted the Jagged Plains for Thyr Stormhammer and reported back to him.")
	GiveQuestReward(Quest, Player)
end

function Reload(Quest, QuestGiver, Player, Step)
	if Step >= 1 and Step <= #POINTS then
		PointScouted(Quest, QuestGiver, Player)
	elseif Step == 7 then
		Quest_Complete(Quest, QuestGiver, Player)
	end
end
