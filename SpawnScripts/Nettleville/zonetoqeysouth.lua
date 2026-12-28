--[[
    Script Name    : SpawnScripts/Nettleville/zonetoqeysouth.lua
    Script Author  : Dorbin
    Script Date    : 2022.11.04 01:11:55
    Script Purpose : 
                   : 
--]]
function casted_on(NPC, Spawn,SpellName)
local invul = IsInvulnerable(Spawn)
     if SpellName == 'Enter South Qeynos' then  
    -- Eternal Pigs: cities are open to everyone; citizenship quests stay optional.
    if HasQuest(Spawn,5763) and GetQuestStep(Spawn,5763)==10 then
    SetStepComplete(Spawn,5763,10)
    end
    if false then
  
    
    PlaySound(Spawn,"sounds/ui/ui_warning.wav", GetX(NPC), GetY(NPC), GetZ(NPC))
    SendPopUpMessage(Spawn,"Only citizens may enter the city of Qeynos.",255,50,50)
    SendMessage(Spawn,"Only citizens may enter the city of Qeynos.","red")
    
    else
    if false and invul == true and GetFactionAmount(Spawn,11) < 30000 then
    SendMessage(Spawn,"Your GM invulnerability allows you to bypass citizenship.","white")
    end     
        ZoneRef = GetZone("SouthQeynos")
        Zone(ZoneRef,Spawn,678.57, -20.56, 271.52, 289.21)        
    end    
end     
end    