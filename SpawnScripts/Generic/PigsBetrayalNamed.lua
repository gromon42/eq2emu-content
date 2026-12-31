--[[
    Script Name    : SpawnScripts/Generic/PigsBetrayalNamed.lua
    Script Author  : Eternal Pigs (feedback #85)
    Script Purpose : Named targets of the betrayal Exile quests (Dancoed, Sarn, Towyn, Dinas, Dolfor, Glan, Grug):
                   : level and difficulty based stats, nothing else.
--]]
require "SpawnScripts/Generic/NPCModule"

function spawn(NPC, Spawn)
	NPCModule(NPC, Spawn)
end

function respawn(NPC)
	spawn(NPC)
end
