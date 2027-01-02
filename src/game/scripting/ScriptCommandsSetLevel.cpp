// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fstack-protector -fno-early-inlining
// -fno-early-inlining is fitted and stands for other callers or larger helpers in retail's file, which are not known:
// without it ScriptCommands::PlayerSetLevel::setup() has 2184 bytes in place of 2244.
//
// PlayerSetLevel::setup() alone: only this command has the stack guard, and
// retail inlined the destructors in the order that this gives without early inlining.
#include "ScriptCommands.h"

namespace ScriptCommands {

void PlayerSetLevel::setup()
{
    Player::s_player->setLevel(level, true);
    if (level < 0) {
        ResStream file("Level.gmap", 1);
        DataStream stream(file, DataStream::ENDIAN_UNKNOWN);
        Structs::SpecialLevel start;
        stream.Skip(8);
        start.Read(stream);
        Player::s_player->specialLevel = start.level;
        for (int i = 0; i <= start.level; ++i)
            StoryManager::getInstance()->UnlockAllShopItemWithLevel(i, true);

        Player::s_player->setCash(start.cash);
        Player::s_player->skills.ResetSkills();
        Skill *health = Player::s_player->skills.GetSkill("health");
        for (int i = 0; i < start.skillLevels[0]; ++i)
            health->levelUp();
        Skill *strength = Player::s_player->skills.GetSkill("strength");
        for (int i = 0; i < start.skillLevels[1]; ++i)
            strength->levelUp();
        Skill *driving = Player::s_player->skills.GetSkill("driving");
        for (int i = 0; i < start.skillLevels[2]; ++i)
            driving->levelUp();
        Skill *shooting = Player::s_player->skills.GetSkill("shooting");
        for (int i = 0; i < start.skillLevels[3]; ++i)
            shooting->levelUp();
        StoryManager::getInstance()->UnlockSafeHouse(start.safeHouse.c_str());
        StoryManager::getInstance()->UnlockSafeHouse(start.secondSafeHouse.c_str());
    } else {
        Player *player = Player::s_player;
        player->unknown_680 = level;
        player->setNewLevelProgress(0);
        player->setOldLevelProgress(0);

        ResStream file("Level.gmap", 1);
        DataStream stream(file, DataStream::ENDIAN_UNKNOWN);
        Structs::SpecialLevel start;
        stream.Skip(8);
        start.Read(stream);
        StoryManager::getInstance()->LockAllShopItem();
        StoryManager::getInstance()->UnequipAllShopItem();
        StoryManager::getInstance()->ThrowOutAllShopItem();
        Player::s_player->specialLevel = -1;
        for (int i = 0; i <= level; ++i)
            StoryManager::getInstance()->UnlockAllShopItemWithLevel(i, true);

        Player::s_player->setCash(0);
        Skills &skills = Player::s_player->skills;
        skills.ResetSkills();
        Skill *health = Player::s_player->skills.GetSkill("health");
        for (int i = 0; i < start.skillLevels[0]; ++i)
            health->levelDown();
        Skill *strength = Player::s_player->skills.GetSkill("strength");
        for (int i = 0; i < start.skillLevels[1]; ++i)
            strength->levelDown();
        Skill *driving = Player::s_player->skills.GetSkill("driving");
        for (int i = 0; i < start.skillLevels[2]; ++i)
            driving->levelDown();
        Skill *shooting = Player::s_player->skills.GetSkill("shooting");
        for (int i = 0; i < start.skillLevels.start[3]; ++i) // the direct access only sets retail's operand order
            shooting->levelDown();
        skills.LevelUp();
        StoryManager::getInstance()->LockSafeHouse(start.safeHouse.c_str());
        StoryManager::getInstance()->LockSafeHouse(start.secondSafeHouse.c_str());
        for (int i = 0; i <= level; ++i)
            StoryManager::getInstance()->UnlockAllSafeHousesWithLevel(i);
    }
}

}
