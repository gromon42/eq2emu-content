--[[
    Script Name    : SpawnScripts/BeggarsCourt/zonetofprtnorth.lua
    Script Author  : Dorbin
    Script Date    : 2023.06.29 01:06:29
    Script Purpose : 
                   : 
--]]

function casted_on(NPC, Spawn,SpellName)
    local invul = IsInvulnerable(Spawn)
if SpellName == 'Enter North Freeport' then  
    -- Eternal Pigs: cities are open to everyone; citizenship quests stay optional.
    if HasQuest(Spawn,5861) and GetQuestStep(Spawn,5861)==10 then
    SetStepComplete(Spawn,5861,10)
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
        Zone(ZoneRef,Spawn,-149.38, -50.6, -376.76, 204.84)        
    end    
end     
end    