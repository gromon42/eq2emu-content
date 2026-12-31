--[[
    Script Name    : SpawnScripts/Generic/ClassSkillCheck.lua
    Script Author  : Dorbin
    Script Date    : 2023.05.23 12:05:54
    Script Purpose : SkillCheck(NPC, Spawn): the general skills every adventure class keeps (combat basics,
                   : Alcohol Tolerance, Swimming, Focus, harvesting). Only adds a skill that is missing; never
                   : removes one. Class, armour and weapon skills come from starting_skills, which the server
                   : grants itself on every class change (Player::AddClassChangeSkills).
--]]

-- {skill id, starting value, message}; the maximum is five times the level.
-- Every character, commoner included.
local BASIC_SKILLS = {
    {609880714, 30, "You have learned the Defense skill"},
    {2072844078, 1, "You have learned the Magic Affinity skill"},
    {2383540775, 30, "You have learned the Spell Avoidance skill"},
    {3539032716, 1, "You are now more proficient with Very Light Armor"},
    {540022425, 1, "You have learned the Parry skill"},
}

-- Every adventure class; a commoner does not get them.
local CLASS_SKILLS = {
    {4250045746, 1, "You have learned the Alcohol Tolerance skill"},
    {2037831821, 1, "You have learned the Swimming skill"},
    {2638198038, 1, "You have learned the Focus skill"},
    {3659699625, 1, nil}, -- Mining
    {688591146, 1, nil},  -- Foresting
    {1048513601, 1, nil}, -- Gathering
    {4158365743, 1, nil}, -- Trapping
    {2319450178, 1, nil}, -- Fishing
}

local function AddMissingSkills(Spawn, skills)
    local level = GetLevel(Spawn) * 5
    for _, entry in ipairs(skills) do
        local skill_id, start_value, message = entry[1], entry[2], entry[3]
        if not HasSkill(Spawn, skill_id) then
            AddSkill(Spawn, skill_id, start_value, level)
            if message then
                SendMessage(Spawn, message)
            end
        end
    end
end

function GeneralSkills(NPC, Spawn)
    AddMissingSkills(Spawn, BASIC_SKILLS)
    if GetClass(Spawn) ~= 0 then
        AddMissingSkills(Spawn, CLASS_SKILLS)
    end
end

function SkillCheck(NPC, Spawn)
    GeneralSkills(NPC, Spawn)
end
