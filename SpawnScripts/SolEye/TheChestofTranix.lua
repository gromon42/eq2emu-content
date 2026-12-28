--[[
    Script Name    : SpawnScripts/SolEye/TheChestofTranix.lua
    Script Author  : Eternal Pigs heritage quests
    Script Date    : 2026.12.12
    Script Purpose : The Chest of Tranix (2450179), Chamber of the Speaker of Fates in Solusek's Eye. Steps 41 and 46
                   : of "The Lost Legend of Lavastorm" (9015): the chest names the four circlets, then opens with
                   : them and completes the quest.
--]]

local LostLegend = 9015

function spawn(NPC)
end

function respawn(NPC)
end

function casted_on(NPC, Player, Message)
	if Message ~= "inspect" then
		return
	end

	local step = 0
	if HasQuest(Player, LostLegend) then
		step = GetQuestStep(Player, LostLegend)
	end

	if step == 41 then
		SetStepComplete(Player, LostLegend, 41)
		SendMessage(Player, "The Chest of Tranix is sealed by four empty sockets, each shaped like a small circlet. Runes beneath them name the Speaker of Fates, the Castigator, Lord Crana and Onyxlam.")
	elseif step >= 42 and step <= 45 then
		SendMessage(Player, "The chest will not open until all four sockets hold a circlet.")
	elseif step == 46 then
		SetStepComplete(Player, LostLegend, 46)
		SendMessage(Player, "You set the four circlets in their sockets. The lid of the chest swings open, and inside lies the Crown of King Tranix.")
	else
		SendMessage(Player, "A massive chest of black iron, sealed tight.")
	end
end
