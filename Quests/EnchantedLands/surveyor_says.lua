--[[
    Script Name    : Quests/EnchantedLands/surveyor_says.lua
    Script Author  : Neveruary (stub), Eternal Pigs
    Script Date    : 2026.12.31
    Script Purpose : "Surveyor Says" (5778), level 31, Enchanted Lands. 2005 version (eq2 wiki).
        Zone       : Enchanted Lands
        Quest Giver: Deputy Nettlebrine (390085)
        Preceded by: Start of Something Big
        Followed by: What's This Thing Do?
    Visit four places in any order, then back to Deputy Nettlebrine (his script completes step 5).
--]]

local Nettlebrine = 390085

local PLACES = {
	{ "the Fae Isle", -517, -3, 71 },
	{ "the Riverwatch", -196, 8, -308 },
	{ "Granary Hill", 225, 3, -284 },
	{ "the Runnyeye Ward", 166, 10, -433 },
}

local function ArchetypeReward(Player, Fighter, Priest, Mage, Scout)
	local Class = GetClass(Player)
	if Class >= 1 and Class <= 10 then
		return Fighter
	elseif Class >= 11 and Class <= 20 then
		return Priest
	elseif Class >= 21 and Class <= 30 then
		return Mage
	end
	return Scout
end

function Init(Quest)
	AddQuestRewardCoin(Quest, 32, 82, 0, 0)
	for Step, Place in ipairs(PLACES) do
		AddQuestStepLocation(Quest, Step, "I need to survey " .. Place[1] .. ".", 30, "Deputy Nettlebrine wants a survey of the Enchanted Lands for the museum committee.", 11, Place[2], Place[3], Place[4])
		AddQuestStepCompleteAction(Quest, Step, "PlaceSurveyed")
	end
end

function Accepted(Quest, QuestGiver, Player)
end

function Declined(Quest, QuestGiver, Player)
end

function Deleted(Quest, QuestGiver, Player)
end

function PlaceSurveyed(Quest, QuestGiver, Player)
	for Step = 1, #PLACES do
		if not QuestStepIsComplete(Player, 5778, Step) then
			return
		end
	end
	UpdateQuestTaskGroupDescription(Quest, 1, "I surveyed the Enchanted Lands.")
	AddQuestStepChat(Quest, 5, "I need to report to Deputy Nettlebrine.", 1, "I should bring my survey back to Deputy Nettlebrine at the Lost Village of Bobick.", 11, Nettlebrine)
	AddQuestStepCompleteAction(Quest, 5, "QuestComplete")
end

function QuestComplete(Quest, QuestGiver, Player)
	UpdateQuestStepDescription(Quest, 5, "I reported to Deputy Nettlebrine.")
	UpdateQuestTaskGroupDescription(Quest, 2, "I gave my survey to Deputy Nettlebrine.")
	UpdateQuestDescription(Quest, "I surveyed the Fae Isle, the Riverwatch, Granary Hill and the Runnyeye Ward for Deputy Nettlebrine.")
	AddQuestRewardItem(Quest, ArchetypeReward(Player, 161721, 161719, 161718, 161720), 1)
	GiveQuestReward(Quest, Player)
end

function Reload(Quest, QuestGiver, Player, Step)
	if Step >= 1 and Step <= #PLACES then
		PlaceSurveyed(Quest, QuestGiver, Player)
	elseif Step == 5 then
		QuestComplete(Quest, QuestGiver, Player)
	end
end
