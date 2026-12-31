--[[
    Script Name    : Spells/Scout/Rogue/Swashbuckler/Tease.lua
    Script Author  : neatz09
    Script Date    : 2019.10.11 09:10:49
    Script Purpose : Tease / Gibe / Reproach (Swashbuckler)
                   :
--]]

-- Interrupts the target, dispels CureAmt levels of its arcane (magic and mental) beneficial effects,
-- and increases threat to the swashbuckler by MinTaunt (to MaxTaunt).
function cast(Caster, Target, CureAmt, MinTaunt, MaxTaunt)
    Interrupt(Caster, Target)

    -- DispelByType comes with the 31/12 server build; before it the dispel is skipped
    if DispelByType ~= nil and CureAmt ~= nil then
        DispelByType(CureAmt, 2, Target)
    end

    if MaxTaunt ~= nil and MinTaunt < MaxTaunt then
        AddHate(Caster, Target, math.random(MinTaunt, MaxTaunt))
    else
        AddHate(Caster, Target, MinTaunt)
    end
end
