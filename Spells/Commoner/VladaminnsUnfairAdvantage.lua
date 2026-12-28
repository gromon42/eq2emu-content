--[[
    Script Name    : Spells/Commoner/VladaminnsUnfairAdvantage.lua
    Script Author  : LordPazuzu
    Script Date    : 2024.05.27 10:05:01
    Script Purpose : 
                   : 
--]]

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
