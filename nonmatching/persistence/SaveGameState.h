// Declarations shared by the parts of SaveGame that read and write the whole game state. The views of
// other classes are partial; members called unknown_* have no confirmed meaning.
#ifndef GAME_PERSISTENCE_SAVE_GAME_STATE_H
#define GAME_PERSISTENCE_SAVE_GAME_STATE_H

#include "../../src/game/core/LibraryContainers.h"

extern "C" void *memcpy(void *destination, const void *source, unsigned int size);

void InitEncryptionKey();

namespace std {
struct _Bit_iterator {
    bool operator!=(const _Bit_iterator &other) const { return !(other.word == word && other.offset == offset); }
    _Bit_iterator &operator++()
    {
        if (offset++ == 31) {
            offset = 0;
            ++word;
        }
        return *this;
    }

    unsigned int *word;
    unsigned int offset;
};

template <class Allocator> class vector<bool, Allocator> {
public:
    _Bit_iterator begin() const { return first; }
    _Bit_iterator end() const { return last; }

private:
    _Bit_iterator first;
    _Bit_iterator last;
    unsigned int *capacityEnd;
};
}

typedef std::basic_string<char, std::char_traits<char>, GameAllocator<char> > GameString;
typedef std::vector<bool, GameAllocator<bool> > BitVector;

GameString md5(GameString text);

namespace glitch {
namespace core {
template <class T> class vector3d {
public:
    vector3d() : X(0), Y(0), Z(0) {}
    vector3d &operator=(const vector3d &other)
    {
        X = other.X;
        Y = other.Y;
        Z = other.Z;
        return *this;
    }

    T X;
    T Y;
    T Z;
};

class quaternion {
public:
    quaternion &operator=(const quaternion &other)
    {
        X = other.X;
        Y = other.Y;
        Z = other.Z;
        W = other.W;
        return *this;
    }

    float X;
    float Y;
    float Z;
    float W;
};
}
}

class LevelObject;

class Stream {
public:
    virtual ~Stream() {}

protected:
    bool isOpen;
};

class DataStream : public Stream {
public:
    enum endian { LittleEndian, BigEndian };

    DataStream(Stream &stream, endian order);
    virtual ~DataStream() {}

    int ReadInt();
    float ReadFloat();
    signed char ReadByte();
    void WriteInt(int value);
    void WriteFloat(float value);
    void WriteByte(int value);

private:
    Stream *stream;
    bool swapBytes;
};

class FileStream : public Stream {
public:
    FileStream(const char *name, int flags);
    virtual ~FileStream();

    void Close();
    bool IsValid() const;
    bool IsOpen() const { return isOpen; }
    int Size();
    int Read(void *destination, int size);
    int Write(const void *source, int size);
    static void Delete(const char *name, int flags);

private:
    unsigned int unknown_08[8];
    char path[1024]; // position taken from Miami
    unsigned int unknown_428[85];
};

class BufferStream : public Stream {
public:
    BufferStream(int flags, int size, void *buffer);
    virtual ~BufferStream();

    char *getData() { return data; }
    char *getCurrent() { return data + position; }
    int getSize() const { return size; }
    int getPosition() const { return position; }
    int getRemaining() const { return size - position; }

private:
    char localBuffer[1024]; // +0x005
    int mode;               // +0x408
    char *data;             // +0x40c
    int size;               // +0x410
    int capacity;           // +0x414
    int position;           // +0x418
    bool ownBuffer;         // +0x41c
};

namespace glf {
unsigned long long GetTicks();
class Console {
public:
    static void Println(const char *format, ...);
};
}

namespace glot {
const char *GetDeviceUDID();
const char *GetDeviceHDIDFV();
}

struct EncryptionKey {
    unsigned int words[4];
};
extern EncryptionKey gEncryptionKey;
void Decrypt(char *data, int size, int unknown, unsigned char *key);

class Weapon {
public:
    bool isLocked() const;
    int getClipSize() const;
    int getWeaponType() const;

    unsigned char unknown_00[156];
    int clip;
};

struct WeaponInfos;

class Character {
public:
    virtual void unknown_00();
    virtual void unknown_04();
    virtual void unknown_08();
    virtual void unknown_0c();
    virtual void unknown_10();
    virtual void unknown_14();
    virtual void unknown_18();
    virtual void unknown_1c();
    virtual void unknown_20();
    virtual void unknown_24();
    virtual void unknown_28();
    virtual void unknown_2c();
    virtual void unknown_30();
    virtual void unknown_34();
    virtual void unknown_38();
    virtual void unknown_3c();
    virtual void unknown_40();
    virtual void unknown_44();
    virtual void unknown_48();
    virtual void unknown_4c();
    virtual void unknown_50();
    virtual void unknown_54();
    virtual void unknown_58();
    virtual void unknown_5c();
    virtual void unknown_60();
    virtual void unknown_64();
    virtual void unknown_68();
    virtual glitch::core::vector3d<float> getPosition();
    virtual const glitch::core::quaternion &getRotation();
    virtual void unknown_74();
    virtual void unknown_78();
    virtual void setPosition(const glitch::core::vector3d<float> &position);
    virtual void unknown_80();
    virtual void setRotation(const glitch::core::quaternion &rotation);
    virtual void unknown_88();
    virtual void unknown_8c();
    virtual void unknown_90();
    virtual void unknown_94();
    virtual void unknown_98();
    virtual void unknown_9c();
    virtual void unknown_a0();
    virtual void unknown_a4();
    virtual void unknown_a8();
    virtual void unknown_ac();
    virtual void unknown_b0();
    virtual void unknown_b4();
    virtual void unknown_b8();
    virtual void unknown_bc();
    virtual void unknown_c0();
    virtual void unknown_c4();
    virtual void unknown_c8();
    virtual void unknown_cc();
    virtual void unknown_d0();
    virtual void unknown_d4();
    virtual void unknown_d8();
    virtual void unknown_dc();
    virtual void unknown_e0();
    virtual void unknown_e4();
    virtual void unknown_e8();
    virtual void unknown_ec();
    virtual void unknown_f0();
    virtual void unknown_f4();
    virtual void unknown_f8();
    virtual void unknown_fc();
    virtual void unknown_100();
    virtual void unknown_104();
    virtual void unknown_108();
    virtual void unknown_10c();
    virtual void unknown_110();
    virtual void unknown_114();
    virtual void unknown_118();
    virtual void unknown_11c();
    virtual void unknown_120();
    virtual void unknown_124();
    virtual void unknown_128();
    virtual void unknown_12c();
    virtual void unknown_130();
    virtual void unknown_134();
    virtual void unknown_138();
    virtual void unknown_13c();
    virtual void unknown_140();
    virtual void unknown_144();
    virtual void unknown_148();
    virtual void unknown_14c();
    virtual void unknown_150();
    virtual void unknown_154();
    virtual void unknown_158();
    virtual void unknown_15c();
    virtual void unknown_160();
    virtual Weapon *getCurrentWeapon();

    void reparentToWorld(bool unknown);
    int getNameStrID() const;
};

struct CustomPart {
    int unknown_00;
    int id;
};

// The parts of the outfit that are saved.
struct PlayerCustoms {
    unsigned char unknown_00[16];
    CustomPart *unknown_10;
    CustomPart *unknown_14;
    CustomPart *unknown_18;
};

struct Skill {
    int unknown_00;
    int level;
};

class Skills {
public:
    int GetAvailableSkillPoints();
    const Skill &GetSkill(const GameString &name) const;

    unsigned char unknown_00[44];
};

class ConsumableItem {
public:
    int getAmount();
};

class Player : public Character {
public:
    enum eContext { ContextAny = -1, ContextLast = 0x7fffffff };

    int getCash();
    int getReputation();
    const PlayerCustoms *getCustoms() const;
    WeaponInfos *getWeaponInfos() const { return weaponInfos; }
    void decode();
    int getNitro()
    {
        decode();
        return nitro;
    }

    unsigned char unknown_004[1544];
    int unknown_60c;
    unsigned char unknown_610[108];
    int level;
    unsigned char unknown_680[128];
    WeaponInfos *weaponInfos;
    unsigned char unknown_704[412];
    int armor;
    unsigned char unknown_8a4[620];
    Skills skills;
    int nitro; // name inferred from the tag NITR
    unsigned char unknown_b40[20];
    ConsumableItem *consumables[4];
    unsigned char unknown_b64[176];
    int context;

    static Player *s_player;
    static bool s_weaponTutoPopped;
    static bool s_minisaveTutoPopped;
    static bool s_coverTutoPopped;
};

class Script {
public:
    void run();
    void update(int time);

    unsigned int unknown_00[2];
    int state;
};

class Mission {
public:
    bool startSilent(int state);
    void decode();

    // The counters of the finished missions are protected.
    int getDone()
    {
        decode();
        return done;
    }
    int getSideDone()
    {
        decode();
        return sideDone;
    }
    int getSkipped()
    {
        decode();
        return skipped;
    }

    unsigned int unknown_00[5];
    int state;
    unsigned int unknown_18[4];
    int unknown_28;
    int done;
    unsigned int unknown_30;
    int sideDone;
    int skipped;
    unsigned int unknown_3c[27];
    int unknown_a8;
};

class ScriptManager {
public:
    static bool s_bTutoCallContact;

    static ScriptManager *getInstance();
    void freezeRunningScripts(const Script *except, Player::eContext context, int unknown);
};

// The player, script and mission as they were at the last checkpoint.
struct MiniSave {
    glitch::core::vector3d<float> position;
    glitch::core::quaternion rotation;
    Script *script;
    int scriptState;
    Mission *mission;
    int missionState;
    bool valid;
};

extern MiniSave minisave;

class Persistence {
public:
    struct Block {
        virtual ~Block() {}
        virtual void Read(DataStream *stream);
        virtual void Write(DataStream *stream) const;
        virtual int Size() const;

        int id;
        int payloadSize;
    };

    struct BlockInt : public Block {
        virtual ~BlockInt() {}
        virtual void Read(DataStream *stream);
        virtual void Write(DataStream *stream) const;
        virtual int Size() const;

        int value;
    };

    struct BlockIntPair : public Block {
        virtual ~BlockIntPair() {}
        virtual void Read(DataStream *stream);
        virtual void Write(DataStream *stream) const;
        virtual int Size() const;

        int first;
        int second;
    };

    struct BlockByte : public Block {
        virtual ~BlockByte() {}
        virtual void Read(DataStream *stream);
        virtual void Write(DataStream *stream) const;
        virtual int Size() const;

        signed char value;
    };

    struct BlockBool : public Block {
        virtual ~BlockBool() {}
        virtual void Read(DataStream *stream);
        virtual void Write(DataStream *stream) const;
        virtual int Size() const;

        bool value;
    };

    struct BlockHeader : public Block {
        virtual ~BlockHeader() {}
        virtual void Read(DataStream *stream);
        virtual void Write(DataStream *stream) const;
        virtual int Size() const;

        int version;
        int unknown_10;
        long long time;
    };

    struct BlockHeader3 : public BlockHeader {
        virtual ~BlockHeader3() {}
        virtual void Read(DataStream *stream);
        virtual void Write(DataStream *stream) const;
        virtual int Size() const;

        unsigned char key[16];
    };

    struct BlockTime : public Block {
        virtual ~BlockTime() {}
        virtual void Read(DataStream *stream);
        virtual void Write(DataStream *stream) const;
        virtual int Size() const;

        long value;
    };

    struct BlockString : public Block {
        BlockString();
        virtual ~BlockString();
        virtual void Read(DataStream *stream);
        virtual void Write(DataStream *stream) const;
        virtual int Size() const;

        GameString value;
    };

    Persistence();
    virtual ~Persistence();

    void SetDataStream(DataStream *stream);
    bool WriteBlock(const Block &block);
    bool PeekBlock(Block &block);
    bool ReadBlock(Block &block);

private:
    DataStream *stream;
};

class SaveGame : public Persistence {
public:
    struct BlockWeapon : public Block {
        virtual ~BlockWeapon() {}
        virtual void Read(DataStream *stream);
        virtual void Write(DataStream *stream) const;
        virtual int Size() const;
        int weaponId;
        int context;
        int clipSize;
        int clip;
        signed char locked;
    };

    struct BlockWeaponEquip : public Block {
        virtual ~BlockWeaponEquip() {}
        virtual void Read(DataStream *stream);
        virtual void Write(DataStream *stream) const;
        virtual int Size() const;
        int unknown_0c;
        signed char unknown_10;
        signed char unknown_11;
    };

    struct BlockAmmo : public Block {
        virtual ~BlockAmmo() {}
        virtual void Read(DataStream *stream);
        virtual void Write(DataStream *stream) const;
        virtual int Size() const;
        int type;
        int context;
        int count;
    };

    struct BlockJump : public Block {
        virtual ~BlockJump() {}
        virtual void Read(DataStream *stream);
        virtual void Write(DataStream *stream) const;
        virtual int Size() const;
        int unknown_0c;
        unsigned char unknown_10;
    };

    struct BlockV3D : public Block {
        virtual ~BlockV3D() {}
        virtual void Read(DataStream *stream);
        virtual void Write(DataStream *stream) const;
        virtual int Size() const;
        float x;
        float y;
        float z;
    };

    struct BlockCustoms : public Block {
        virtual ~BlockCustoms() {}
        virtual void Read(DataStream *stream);
        virtual void Write(DataStream *stream) const;
        virtual int Size() const;
        int unknown_0c;
        int unknown_10;
        int unknown_14;
    };

    struct BlockSkills : public Block {
        virtual ~BlockSkills() {}
        virtual void Read(DataStream *stream);
        virtual void Write(DataStream *stream) const;
        virtual int Size() const;
        int unknown_0c;
        int unknown_10;
        int unknown_14;
        int unknown_18;
        int unknown_1c;
        int unknown_20;
    };

    // Tags of the blocks that stand outside the saved values.
    enum {
        UnknownTag_46414f47 = 0x46414f47,
        UnknownTag_5045474f = 0x5045474f,
        DeviceIdTag = 0x44465620,
        EndTag = 0x454e4458
    };

    SaveGame();
    virtual ~SaveGame();

    void SampleObject(LevelObject *object);
    bool TimeLauchGame(bool save, unsigned int &value);
    bool DateLaunchGame(bool save, long &value);
    bool DateResumeGame(bool save, long &value);
    bool LoadValueFromFile(const char *name, int &cash, int &level);
    static char *GetDefaultFilename();
    static char *GetDefaultScriptsFilename();
    bool SampleAndSave(const char *name);
    int LoadAndApply(const char *name);
    static bool Exists();
    static void ResetCollectibles();
    void DeleteFile(const char *name);
    static MiniSave *GetMiniSave();
    bool MiniSaveExists() const;
    int MiniSaveCurrentMissionID() const;
    void MiniSaveSave(Script *script, Mission *mission);
    bool MiniSaveLoad();
    void MiniSaveErase();
    void CheckDeviceId(GameString deviceId);
    void DoDeviceIdVerification();
    bool GetDeviceId(BlockString &deviceId);

    static BitVector s_ballCollectibleSwitch;
    static BitVector s_carCollectibleSwitch;
    static BitVector s_cashCollectibleSwitch;
    static BitVector s_parrotCollectibleSwitch;
};

#endif
