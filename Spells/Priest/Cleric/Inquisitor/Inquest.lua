--[[
    Script Name    : Spells/Priest/Cleric/Inquisitor/Inquest.lua
    Script Author  : neatz09
    Script Date    : 2020.03.02 07:03:14
    Script Purpose : 
                   : 
--]]

-- On an ally: each of their melee or spell hits has 10 % to take Drain % of the enemy's max power and give the
-- inquisitor Gain % of their own max power.
function cast(Caster, Target, Drain, Gain)
    AddProc(Target, 1, 10)
end

function proc(Caster, Target, Type, Drain, Gain)
    if Type ~= 1 or Target == nil or not IsAlive(Target) then
        return
    end
    local Taken = math.floor(GetMaxPower(Target) * Drain / 100)
    if Taken > 0 then
        ModifyPower(Target, -Taken)
    end
    local Inquisitor = GetSpellCaster()
    if Inquisitor ~= nil and IsAlive(Inquisitor) then
        local Given = math.floor(GetMaxPower(Inquisitor) * Gain / 100)
        if Given > 0 then
            ModifyPower(Inquisitor, Given)
        end
    end
end

function remove(Caster, Target)
    RemoveProc(Target)
end
