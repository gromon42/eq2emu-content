--[[
    Script Name    : Spells/Commoner/VerdantTrinity.lua
    Script Author  : neatz09
    Script Date    : 2021.01.22 01:01:19
    Script Purpose : 
                   : 
--]]


-- Group Heal: each group member in the zone gets Val1-Val2 % of their max health.
-- Target is the mob the heroic opportunity was finished on, so the heal goes to the finisher's group.
function cast(Caster, Target, Val1, Val2)
    local Percentage = MakeRandomFloat(Val1, Val2)
    local Members = GetGroup(Caster)
    if Members == nil then
        Members = { Caster }
    end

    for _, Member in ipairs(Members) do
        if IsAlive(Member) and GetZoneID(GetZone(Member)) == GetZoneID(GetZone(Caster)) and GetDistance(Caster, Member) <= 50 then
            SpellHealPct("Heal", Percentage, false, false, Member, 2)
        end
    end
end