--[[
    Script Name    : SpawnScripts/WillowWood/zonetoqeyelddar.lua
    Script Author  : Dorbin
    Script Date    : 2022.11.04 01:11:52
    Script Purpose : 
                   : 
--]]

function casted_on(NPC, Spawn,SpellName)
local invul = IsInvulnerable(Spawn)
     if SpellName == 'Enter The Elddar Grove' then  
    -- Eternal Pigs: cities are open to everyone; citizenship quests stay optional.
    if HasQuest(Spawn,5761) and GetQuestStep(Spawn,5761)==10 then
    SetStepComplete(Spawn,5761,10)
    end
    if false then
  
    
    PlaySound(Spawn,"sounds/ui/ui_warning.wav", GetX(NPC), GetY(NPC), GetZ(NPC))
    SendPopUpMessage(Spawn,"Only citizens may enter the city of Qeynos.",255,50,50)
    SendMessage(Spawn,"Only citizens may enter the city of Qeynos.","red")
    
    else
    if false and invul == true and GetFactionAmount(Spawn,11) < 30000 then
    SendMessage(Spawn,"Your GM invulnerability allows you to bypass citizenship.","white")
    end     
        ZoneRef = GetZone("ElddarGrove")
        Zone(ZoneRef,Spawn,809.22, -21.51, -562.41, 154.8)        
    end    
end     
end    