--[[
    Script Name    : Spells/Scout/Rogue/Brigand/Cuss.lua
    Script Author  : neatz09
    Script Date    : 2019.10.07 03:10:21
    Script Purpose : Upbraid (Brigand)
                   :
--]]

-- Interrupts the target, dispels CureAmt levels of its arcane beneficial effects and increases threat by Hate.
function cast(Caster, Target, CureAmt, Hate)
    Interrupt(Caster, Target)

    -- DispelByType comes with the 31/12 server build; before it the dispel is skipped
    if DispelByType ~= nil and CureAmt ~= nil then
        DispelByType(CureAmt, 2, Target)
    end

    AddHate(Caster, Target, Hate, 1)
end
