--[[
    Script Name    : SpawnScripts/Antonica/wantedposter.lua
    Script Author  : Premierio015
    Script Date    : 2023.04.15 09:04:51
    Script Purpose : The wanted posters nailed to trees in Antonica (spawn 121735, 8 placements).
                     "inspect" offers Wanted by Order of the City of Qeynos (5836).
--]]

local WANTED = 5836

function spawn(NPC)

end

function casted_on(NPC, Spawn, Message)
	if Message ~= "inspect" then
		return
	end

	local conversation = CreateConversation()
	if HasQuest(Spawn, WANTED) or HasCompletedQuest(Spawn, WANTED) then
		AddConversationOption(conversation, "Leave the poster.")
		StartDialogConversation(conversation, 1, NPC, Spawn, "WANTED by order of the City of Qeynos: highwaymen, risen protectors and Sabertooth battlers. A bounty is paid to any citizen who destroys them.")
		return
	end

	AddConversationOption(conversation, "Take up the bounty.", "TakeBounty")
	AddConversationOption(conversation, "Leave the poster.")
	StartDialogConversation(conversation, 1, NPC, Spawn, "WANTED by order of the City of Qeynos: highwaymen, risen protectors and Sabertooth battlers. A bounty is paid to any citizen who destroys them.")
end

function TakeBounty(NPC, Spawn)
	OfferQuest(NPC, Spawn, WANTED)
end

function respawn(NPC)
	spawn(NPC)
end
