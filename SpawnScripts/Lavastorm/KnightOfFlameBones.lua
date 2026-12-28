--[[
    Script Name    : SpawnScripts/Lavastorm/KnightOfFlameBones.lua
    Script Author  : Eternal Pigs heritage quests
    Script Date    : 2026.12.12
    Script Purpose : The ten "Bones of a Knight of the Swords of Flame" for "The Lost Legend of Lavastorm" (9015),
                   : steps 28-37. One script for all ten, whatever zone they are in: inspecting the bones
                   : collects them.
--]]

local LostLegend = 9015

-- spawn id = { quest step, knight }
local BONES = {
	[120936] = { 28, "Narisin" }, -- Antonica, underwater cave below Windstalker Village
	[330845] = { 29, "Desdarn" }, -- The Commonlands
	[2490592] = { 30, "Weldin" }, -- The Thundering Steppes, roekillik caves
	[99007002] = { 31, "Hogosh" }, -- Nektulos Forest, bear cave (new spawn)
	[1900315] = { 32, "Karysin" }, -- Zek, on the bridge
	[390443] = { 33, "Jartellin" }, -- Enchanted Lands, lamia cave
	[1210237] = { 34, "Edgarin" }, -- The Feerrott
	[410175] = { 35, "Mortanis" }, -- Everfrost
	[1710333] = { 36, "Liantis" }, -- Lavastorm, crevasse
	[1710267] = { 37, "Usalin" }, -- Lavastorm
}

function prespawn(NPC)
	-- The Antonica bones were imported as untargetable; the inspect command needs a target.
	if GetSpawnID(NPC) == 120936 then
		SpawnSet(NPC, "targetable", "1", true)
	end
end

function spawn(NPC)
end

function respawn(NPC)
end

function casted_on(NPC, Player, Message)
	if Message ~= "inspect" then
		return
	end

	local bones = BONES[GetSpawnID(NPC)]
	if bones == nil then
		return
	end

	local step, knight = bones[1], bones[2]
	local current = 0
	if HasQuest(Player, LostLegend) then
		current = GetQuestStep(Player, LostLegend)
	end

	if current >= 28 and current <= 37 and not QuestStepIsComplete(Player, LostLegend, step) then
		SetStepComplete(Player, LostLegend, step)
		SendMessage(Player, "Among the charred bones lies a tarnished tabard of the Swords of Flame, stitched with the name " .. knight .. ". You gather up the knight's remains.")
	elseif current >= 28 and current <= 38 then
		SendMessage(Player, "You have already gathered the remains of " .. knight .. ".")
	else
		SendMessage(Player, "Old bones in the scorched remains of red armor. Whoever this was died far from home.")
	end
end
