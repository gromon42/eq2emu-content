--[[
    Script Name    : ItemScripts/scryingstone.lua
    Script Author  : Eternal Pigs
    Script Date    : 2026.12.30
    Script Purpose : scrying stone (12019). 2006 scrying (eq2 wiki, A Scrying Shame): use a stone while standing in
                   : the rainbow lights ("a rainbow shimmer" 99100101, Thundering Steppes). The stone is used up and
                   : finds an ancient silver coin, a piece of treasure for the merchants, an angry undead, or
                   : nothing. A spot takes 4 to 6 stones, then fades and comes back later (placement respawn).
--]]

local SCRYING_STONE = 12019
local ANCIENT_SILVER_COIN = 3513
local TREASURE = 4877 -- Celestial Quartz, looted precious treasure for the merchants
local SHIMMER = 99100101
local RANGE = 6

-- Thundering Steppes undead, by level: {min level, spawn id}
local UNDEAD = {
    {19, 2490322}, -- an undead settler
    {20, 2490155}, -- a skeletal protector
    {23, 2490320}, -- an undead caretaker
    {24, 2490136}, -- a skeletal lieutenant
    {25, 2490217}, -- a skeletal footsoldier
    {27, 2490120}, -- a Deathbone knight
    {29, 2490297}, -- a skeletal veteran
}

local function UndeadFor(Player)
    local level = GetLevel(Player)
    local pick = UNDEAD[1][2]
    for _, entry in ipairs(UNDEAD) do
        if entry[1] <= level + 1 then
            pick = entry[2]
        end
    end
    return pick
end

function used(Item, Player)
    local spot = GetSpawn(Player, SHIMMER)
    if spot == nil or GetDistance(Player, spot) > RANGE then
        SendMessage(Player, "Nothing happens. You must stand within the shimmering rainbow lights to scry.", "yellow")
        return
    end

    RemoveItem(Player, SCRYING_STONE, 1)

    local roll = MakeRandomInt(1, 100)
    if roll <= 30 then
        SendMessage(Player, "The scrying stone flares and crumbles. You find an ancient silver coin in the dirt!", "yellow")
        SummonItem(Player, ANCIENT_SILVER_COIN, 1)
    elseif roll <= 50 then
        SendMessage(Player, "The scrying stone flares and crumbles, revealing a piece of lost treasure.", "yellow")
        SummonItem(Player, TREASURE, 1)
    elseif roll <= 65 then
        SendMessage(Player, "The scrying stone shatters and something claws its way up out of the ground!", "red")
        local mob = SpawnMob(GetZone(Player), UndeadFor(Player), false, GetX(Player) + 2, GetY(Player), GetZ(Player) + 2, GetHeading(Player))
        if mob ~= nil then
            Attack(mob, Player)
            Despawn(mob, 300000)
        end
    else
        SendMessage(Player, "The scrying stone crumbles to dust. You find nothing.", "yellow")
    end

    local uses = tonumber(GetTempVariable(spot, "scry_uses")) or 0
    uses = uses + 1
    SetTempVariable(spot, "scry_uses", tostring(uses))
    if uses >= MakeRandomInt(4, 6) then
        SendMessage(Player, "The rainbow lights fade away.", "yellow")
        Despawn(spot)
    end
end
