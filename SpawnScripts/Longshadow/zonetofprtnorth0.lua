--[[
    Script Name    : SpawnScripts/Longshadow/zonetofprtnorth0.lua
    Script Author  : Dorbin
    Script Date    : 2023.06.29 12:06:51
    Script Purpose : 
                   : 
--]]

function casted_on(NPC, Spawn,SpellName)
   local invul = IsInvulnerable(Spawn)
 if SpellName == 'Enter North Freeport' then  
    -- Eternal Pigs: cities are open to everyone; citizenship quests stay optional.
    if HasQuest(Spawn,5862) and GetQuestStep(Spawn,5862)==10 then
    SetStepComplete(Spawn,5862,10)
    end
    if false then
  
    
    PlaySound(Spawn,"sounds/ui/ui_warning.wav", GetX(NPC), GetY(NPC), GetZ(NPC))
    SendPopUpMessage(Spawn,"Only Freeport citizens may enter the city.",255,50,50)
    SendMessage(Spawn,"Only Freeport citizens may enter the city.","red")
    
    else
    if false and invul == true and GetFactionAmount(Spawn,12) < 30000 then
    SendMessage(Spawn,"Your GM invulnerability allows you to bypass citizenship.","white")
    end     
    ZoneRef = GetZone("NorthFreeport")
        Zone(ZoneRef,Spawn,-79.65, -34.58, -369.01, 181.78)        
    end    
end     
end    
