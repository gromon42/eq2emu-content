--[[
    Script Name    : SpawnScripts/Kugup/puzzlestones.lua
    Script Author  : neatz09, Eternal Pigs
    Script Date    : 2023.11.23 02:11:03
    Script Purpose : The five platforms (pedistal 1, 1230027) where the troll totems go for "The Puzzled
                   : Tactician" (5930). Examining a platform tells which place it is; a player on the quest
                   : chooses the totem to set on it (kept per player until Timrek resets the puzzle).
                   : Timrek checks the order: Brunk, Barzan, Vrack, Kraznar, Krunk (most to least cats).
--]]

local ThePuzzledTactician = 5930

local PLATFORMS = {
	[459551] = "the troll who ate the most cats",
	[459552] = "the troll who ate the second most cats",
	[459553] = "the troll who ate the third most cats",
	[459554] = "the troll who ate the fourth most cats",
	[459555] = "the troll who ate the least cats",
}

local TROLLS = { "Brunk", "Barzan", "Vrack", "Kraznar", "Krunk" }

function spawn(NPC)
end

function respawn(NPC)
	spawn(NPC)
end

function casted_on(NPC, Spawn, Message)
	if Message ~= "Examine" then
		return
	end

	local Place = PLATFORMS[GetSpawnLocationID(NPC)]
	if Place == nil then
		return
	end

	local Text = "This is where I am supposed to place the totem for " .. Place .. "..."
	if GetQuestStep(Spawn, ThePuzzledTactician) ~= 1 then
		SendMessage(Spawn, Text, "white")
		return
	end

	local Current = GetTempVariable(Spawn, "kugup_platform_" .. GetSpawnLocationID(NPC))
	if Current ~= nil and Current ~= "" then
		Text = Text .. " The totem of " .. Current .. " stands on it now."
	end

	local con = CreateConversation()
	for _, Troll in ipairs(TROLLS) do
		AddConversationOption(con, "Place the totem of " .. Troll .. " here.", "Place" .. Troll)
	end
	AddConversationOption(con, "Leave the platform as it is.")
	StartDialogConversation(con, 1, NPC, Spawn, Text)
end

function Place(NPC, Spawn, Troll)
	if GetQuestStep(Spawn, ThePuzzledTactician) ~= 1 then
		return
	end

	local Here = GetSpawnLocationID(NPC)
	for Location, _ in pairs(PLATFORMS) do
		if Location ~= Here and GetTempVariable(Spawn, "kugup_platform_" .. Location) == Troll then
			SetTempVariable(Spawn, "kugup_platform_" .. Location, "")
		end
	end

	SetTempVariable(Spawn, "kugup_platform_" .. Here, Troll)
	SendMessage(Spawn, "You set the totem of " .. Troll .. " on the platform.", "white")
	CloseConversation(NPC, Spawn)
end

function PlaceBrunk(NPC, Spawn)
	Place(NPC, Spawn, "Brunk")
end

function PlaceBarzan(NPC, Spawn)
	Place(NPC, Spawn, "Barzan")
end

function PlaceVrack(NPC, Spawn)
	Place(NPC, Spawn, "Vrack")
end

function PlaceKraznar(NPC, Spawn)
	Place(NPC, Spawn, "Kraznar")
end

function PlaceKrunk(NPC, Spawn)
	Place(NPC, Spawn, "Krunk")
end
