// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fstack-protector
// The part of StoryManager that reads the start of a level.
#include "StoryManager.h"

class Stream {
public:
    virtual void streamKeyFunction();
    virtual ~Stream() {}
};

class ResStream : public Stream {
public:
    ResStream(const char *file, int mode);
    virtual ~ResStream();

private:
    char buffer[1024];
    int unknown_404[7];
};

class DataStream : public Stream {
public:
    enum endian { ENDIAN_0 };
    DataStream(Stream &stream, endian order);
    virtual void dataStreamKeyFunction();
    virtual ~DataStream() {}
    void Skip(int count);
    int ReadInt();
    void ReadString(GameString &text);

private:
    Stream *stream;
    int order;
    int unknown_0c;
};

// What a level gives the player at its start.
struct LevelStart {
    int level;
    int unknown_04;
    GameString safeHouse;
    GameString secondSafeHouse;
    std::vector<int, GameAllocator<int> > skillLevels; // health, strength, driving, shooting
};

void StoryManager::UnlockSpecialLevelFeatures()
{
    ResStream file("Level.gmap", 1);
    DataStream stream(file, DataStream::ENDIAN_0);
    LevelStart start;
    stream.Skip(8);
    start.level = stream.ReadInt();
    start.unknown_04 = stream.ReadInt();
    stream.ReadString(start.safeHouse);
    stream.ReadString(start.secondSafeHouse);
    start.skillLevels.resize(stream.ReadInt());
    for (int i = 0; i < start.skillLevels.size(); ++i)
        start.skillLevels[i] = stream.ReadInt();

    Player::s_player->level = start.level;
    Player::s_player->skills.ResetSkills();
    for (int level = 0; level <= start.level; ++level)
        getInstance()->UnlockAllShopItemWithLevel(level, true);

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
    getInstance()->UnlockSafeHouse(start.safeHouse.c_str());
    getInstance()->UnlockSafeHouse(start.secondSafeHouse.c_str());
}
