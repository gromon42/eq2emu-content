--[[
    Script Name    : Quests/EnchantedLands/start_of_something_big.lua
    Script Author  : Neveruary (stub), Eternal Pigs
    Script Date    : 2026.12.31
    Script Purpose : "Start of Something Big" (5777), level 30, Enchanted Lands. 2005 version (eq2 wiki).
        Zone       : Enchanted Lands
        Quest Giver: Deputy Nettlebrine (390085)
        Preceded by: None
        Followed by: Surveyor Says
    Six artifacts drop from the Mistcallers and the mischievous maidens (quest updates, no items), then back
    to Deputy Nettlebrine (his script completes step 7).
--]]

local Nettlebrine = 390085
local MISTCALLER = 390048
local MAIDEN = 390075
local VERY_MAIDEN = 390065

local ARTIFACTS = {
	{ "an old ranger's mask", { MISTCALLER } },
	{ "an ivy-etched gladius", { MAIDEN, VERY_MAIDEN } },
	{ "a Proudfoot platemail breastplate", { VERY_MAIDEN } },
	{ "an ancient Bravefoot helm", { MISTCALLER } },
	{ "a collectible jumjum flask", { MAIDEN, VERY_MAIDEN } },
	{ "an animal cookie mold", { MAIDEN, VERY_MAIDEN } },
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
	for Step, Artifact in ipairs(ARTIFACTS) do
		AddQuestStepKill(Quest, Step, "I need to recover " .. Artifact[1] .. ".", 1, 25, "I need to recover the artifacts the fairies and sirens took from Deputy Nettlebrine's wagon.", 11, table.unpack(Artifact[2]))
		AddQuestStepCompleteAction(Quest, Step, "ArtifactFound")
	end
end

function Accepted(Quest, QuestGiver, Player)
end

function Declined(Quest, QuestGiver, Player)
end

function Deleted(Quest, QuestGiver, Player)
end

function ArtifactFound(Quest, QuestGiver, Player)
	for Step = 1, #ARTIFACTS do
		if not QuestStepIsComplete(Player, 5777, Step) then
			return
		end
	end
	UpdateQuestTaskGroupDescription(Quest, 1, "I recovered all of the missing artifacts.")
	AddQuestStepChat(Quest, 7, "I need to return the artifacts to Deputy Nettlebrine.", 1, "I should bring the artifacts back to Deputy Nettlebrine at the Lost Village of Bobick.", 11, Nettlebrine)
	AddQuestStepCompleteAction(Quest, 7, "QuestComplete")
end

function QuestComplete(Quest, QuestGiver, Player)
	UpdateQuestStepDescription(Quest, 7, "I returned the artifacts to Deputy Nettlebrine.")
	UpdateQuestTaskGroupDescription(Quest, 2, "Deputy Nettlebrine has his artifacts back for the museum.")
	UpdateQuestDescription(Quest, "I recovered the artifacts the fairies and sirens stole from Deputy Nettlebrine's wagon. Perhaps his museum will be built after all.")
	AddQuestRewardItem(Quest, ArchetypeReward(Player, 148553, 148604, 148533, 148595), 1)
	GiveQuestReward(Quest, Player)
end

function Reload(Quest, QuestGiver, Player, Step)
	if Step >= 1 and Step <= #ARTIFACTS then
		ArtifactFound(Quest, QuestGiver, Player)
	elseif Step == 7 then
		QuestComplete(Quest, QuestGiver, Player)
	end
end
