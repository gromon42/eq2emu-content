--[[
    Script Name    : Spells/Scout/DirtyTricks.lua
    Script Author  : neatz09
    Script Date    : 2020.01.02 04:01:24
    Script Purpose : 
                   : 
--]]

-- Decreases Defense of target by 2.3
-- If facing target

function precast(Caster, Target)
    if not InFront(Target, Caster) then
        SendMessage(Caster, "You must be facing your target.", "yellow")
        return false, 44
    end
    return true
end

function cast(Caster, Target, SkillAmt)
    if IsPlayer(Target) then
        AddSkillBonus(Target, GetSkillIDByName("Defense"), SkillAmt)
    else
        -- NPCs have no Defense skill: lower their dodge chance instead (10 Defense = 1% dodge)
        AddSpellBonus(Target, 696, SkillAmt / 10)
    end

end


function remove(Caster, Target)
    RemoveSkillBonus(Target)
    RemoveSpellBonus(Target)

end
