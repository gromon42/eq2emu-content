--[[
    Script Name    : SpawnScripts/ScaleYard/zonetofprtsouth.lua
    Script Author  : Dorbin
    Script Date    : 2023.06.29 01:06:36
    Script Purpose : 
                   : 
--]]

function casted_on(NPC, Spawn,SpellName)
local invul = IsInvulnerable(Spawn)
     if SpellName == 'Enter South Freeport' then  
    -- Eternal Pigs: cities are open to everyone; citizenship quests stay optional.
    if HasQuest(Spawn,5863) and GetQuestStep(Spawn,5863)==10 then
    SetStepComplete(Spawn,5863,10)
    end
    if false then
  
    
    PlaySound(Spawn,"sounds/ui/ui_warning.wav", GetX(NPC), GetY(NPC), GetZ(NPC))
    SendPopUpMessage(Spawn,"Only Freeport citizens may enter the city.",255,50,50)
    SendMessage(Spawn,"Only Freeport citizens may enter the city.","red")
    
    else
    if false and invul == true and GetFactionAmount(Spawn,12) < 30000 then
    SendMessage(Spawn,"Your GM invulnerability allows you to bypass citizenship.","white")
    end     
        ZoneRef = GetZone("SouthFreeport")
        Zone(ZoneRef,Spawn,-61.19, -25.02, 284.33, 24.62)        
    end    
end     
end    