--[[
    Script Name    : SpawnScripts/Lavastorm/TheCensorofSouls.lua
    Script Author  : Eternal Pigs heritage quests
    Script Date    : 2026.12.12
    Script Purpose : The Censer of Souls (1710345), Temple of Solusek Ro. Step 38 of "The Lost Legend of
                   : Lavastorm" (9015): inspecting it with the ten knights' bones releases their spirits.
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

	if HasQuest(Player, LostLegend) and GetQuestStep(Player, LostLegend) == 38 then
		SetStepComplete(Player, LostLegend, 38)
		SendMessage(Player, "You lay the bones of the ten knights in the Censer of Souls. The flames flare white, and for a moment you see ten armored figures bow to you before they fade into the smoke.")
	else
		SendMessage(Player, "An ancient censer of blackened iron. A pale flame burns inside it, giving off no heat at all.")
	end
end
