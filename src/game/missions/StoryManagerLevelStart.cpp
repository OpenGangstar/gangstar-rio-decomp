// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fstack-protector
// The part of StoryManager that reads the start of a level.
#include "StoryManager.h"

class Stream {
public:
    virtual ~Stream() {}
    virtual void Close();
    virtual int Read(void *destination, int size) = 0;
    virtual int Write(const void *source, int size) = 0;
    virtual void Seek(int offset, int origin) = 0;
    virtual int Tell() const = 0;
    virtual void Write(Stream &source, int size);
    virtual int Peek(void *destination, int size);

protected:
    bool isOpen;
};

class BufferStream : public Stream {
public:
    virtual ~BufferStream();
    virtual void Close();
    virtual int Read(void *destination, int size);
    virtual int Write(const void *source, int size);
    virtual void Seek(int offset, int origin);
    virtual int Tell() const;
    virtual void Write(Stream &source, int size);

private:
    char localBuffer[1024];
    int mode;
    char *data;
    int size;
    int capacity;
    int position;
    bool ownsBuffer;
};

class ResStream : public BufferStream {
public:
    ResStream(const char *file, int mode);
    virtual ~ResStream();
};

class DataStream : public Stream {
public:
    enum endian { LittleEndian, BigEndian };

    DataStream(Stream &stream, endian order);
    virtual ~DataStream() {}
    virtual int Read(void *destination, int size);
    virtual int Write(const void *source, int size);
    virtual void Seek(int offset, int origin);
    virtual int Tell() const;
    void Skip(int count);
    int ReadInt();
    void ReadString(GameString &text);

private:
    Stream *stream;
    bool swapBytes;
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
    DataStream stream(file, DataStream::LittleEndian);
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
