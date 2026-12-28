--[[
    Script Name    : SpawnScripts/Commonlands/questmournedstatuelightstone.lua
    Script Author  : Premierio015
    Script Date    : 2021.05.30 11:05:17
    Script Purpose : 
                   : 2026.12.13 Eternal Pigs (heritage-quests 0485-the_return_of_the_light): the statue tested
                   : GetQuestStep == 2, the first open step, so the Forgotten (step 3) ignored a player who touched
                   : it before the Mourned (step 2). Both statues now accept their touch in either order.
--]]

local TheReturnOfTheLight = 485

function spawn(NPC)
    SetRequiredQuest(NPC,TheReturnOfTheLight,3,0,0,1)
    SetRequiredQuest(NPC,TheReturnOfTheLight,2,0,0,1)
--SetPlayerProximityFunction(NPC, 5, "InRange")
end

-- steps 2 (the Mourned) and 3 (the Forgotten) are open together and can be done in either order
function TouchIsOpen(Spawn)
	return QuestStepIsComplete(Spawn, TheReturnOfTheLight, 1) and not QuestStepIsComplete(Spawn, TheReturnOfTheLight, 2)
end

function InRange(NPC, Spawn)
if TouchIsOpen(Spawn) then
SpawnSet(NPC, "display_hand_icon", 1)
SpawnSet(NPC, "show_command_icon", 1)
end
end


function casted_on(NPC, Spawn, SpellName)
		if SpellName == 'Touch burned out lightstone to statue' then
		    if TouchIsOpen(Spawn) then
		    SetStepComplete(Spawn, TheReturnOfTheLight, 2)
		    
		 local con = CreateConversation()
		  AddConversationOption(con, "[Put stone away]")
	    StartDialogConversation(con, 1, NPC, Spawn, "Touching the lightstone to the statue causes the small orb to flicker with light and grow warm in your hand.")
        end
    end	
end


function respawn(NPC)
	spawn(NPC)
end