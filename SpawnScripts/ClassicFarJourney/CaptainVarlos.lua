--[[
    Script Name    : SpawnScripts/ClassicFarJourney/CaptainVarlos.lua
    Script Author  : Eternal Pigs
    Script Date    : 2026.12.30
    Script Purpose : Captain Varlos (Classic Far Journey)
                   : Faces whoever hails him. The zone holds only him and no route leads there; the working
                   : tutorial captains are FarJourneyFreeport/, IsleRefuge1/, QueensColony/ and OutpostOverlord/.
--]]

function spawn(NPC)
end

function respawn(NPC)
    spawn(NPC)
end

function hailed(NPC, Spawn)
    FaceTarget(NPC, Spawn)
end
