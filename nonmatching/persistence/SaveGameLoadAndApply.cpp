// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fstack-protector
// Not matching: 8,304 bytes, retail has 8,292. The head is exact; the order of the blocks from TIME on differs, and
//   with it the code that GCC shares between cases.
// Section table: one section per case (named after the tag of the block) and one for the code before the
//   switch, 54 in all. Branch targets, literal pool offsets and the position of a section are ignored. A
//   section runs up to the next case, so a case that is followed by other code counts as different.
// Exact (42): the head, ARAB, PNID, TCOV, CFAL, RDON, PCUS, ARMR, MEDK, LVL, WAVE, TWEP, USHP, PPOS, SMDN, NITR, DFV,
//   CSMB, MDON, AMMO, -1, REVE, BCOL, CASH, TMOT, CBUS, CCOL, TSAV, TSNI, STAT, TCAM, OCLT, PCOL, PCON, ENDX, FAOG,
//   WEPV, WEQU, WLIM, RCAR, -2, -3.
// Same shape, other registers (1): WEPN.
// Different (11): SKIP, TIME, CACO, ECAR, PEGO, THEL, CDIE, TWAN, TCON, JUMP, PSKI.
// The order of the cases follows the registers of the reloaded stack slots: reload takes r0-r3, ip and lr in
//   turn, in the order of the source, so retail shows that BCOL, CCOL, CACO, PCOL and PEGO stand together.
//   The flag is set before the four clear() calls; that gives the head of retail.
// The order of the blocks: a replay of the heap of GCC's block reordering gives the order of retail when the
//   body of TWEP, TCOV or PCUS has twice its estimated frequency, or is not a block of its own.
// Round 8, attempts: the head 4, the order of the cases 2, the frequencies of the blocks 4.
// Round 9, three attempts on the frequencies: the three parts of PCUS as an unrolled loop, as in SampleAndSave, makes the
//   frame 24 bytes smaller than retail's, so they are three statements here. The tests of TWEP, TSAV, TCOV, TMOT,
//   THEL and PCUS with continue, a named result, an early break or the read inside the condition (33 variants) leave the
//   first different block where it is. An early break in all seven tutorial cases makes one more section exact (40).
// Round 10, one attempt: 26 other orders with the level, collectible and mission blocks moved as in SampleAndSave and
//   LoadValueFromFile. The level blocks before the weapons are further away (27 to 36 exact sections), the
//   collectibles before RDON too (32). Other moves change nothing, so the order here stays.
// Round 11, six attempts: 36 other orders of the cases (no gain); one Println with a conditional text at the end, which
//   gives the end of retail; the order of the local variables, which makes the head exact; other forms of TWEP, TCOV and
//   PCUS; and nested ifs in place of && in one or more cases. Nested ifs in WEPV and WEPN bring the code closest (831
//   instead of 1,169 differing lines of the listing); in most other cases they change only the numbers of the labels.
// Adapted from gangstar-mv-decomp, src/game/persistence/SaveGame.cpp.
// Declarations shared by the parts of SaveGame that read and write the whole game state. The views of
// other classes are partial; members called unknown_* have no confirmed meaning.
#ifndef GAME_PERSISTENCE_SAVE_GAME_H
#define GAME_PERSISTENCE_SAVE_GAME_H

#include "../../src/game/core/LibraryContainers.h"

extern "C" void *memcpy(void *destination, const void *source, unsigned int size);

void InitEncryptionKey();

namespace std {
typedef unsigned long _Bit_type;
enum { _S_word_bit = 32 };

struct _Bit_reference {
    _Bit_type *_M_p;
    _Bit_type _M_mask;

    _Bit_reference(_Bit_type *word, _Bit_type mask) : _M_p(word), _M_mask(mask) {}
    _Bit_reference() : _M_p(0), _M_mask(0) {}
    operator bool() const { return !!(*_M_p & _M_mask); }
    _Bit_reference &operator=(bool value)
    {
        if (value)
            *_M_p |= _M_mask;
        else
            *_M_p &= ~_M_mask;
        return *this;
    }
};

struct random_access_iterator_tag {};

template <class Category, class T>
struct iterator {};

struct _Bit_iterator_base : iterator<random_access_iterator_tag, bool> {
    _Bit_type *_M_p;
    unsigned int _M_offset;

    _Bit_iterator_base(_Bit_type *word, unsigned int offset) : _M_p(word), _M_offset(offset) {}
};

inline int operator-(const _Bit_iterator_base &left, const _Bit_iterator_base &right)
{
    return int(_S_word_bit) * (left._M_p - right._M_p) + left._M_offset - right._M_offset;
}

struct _Bit_iterator : _Bit_iterator_base {
    _Bit_iterator() : _Bit_iterator_base(0, 0) {}
    _Bit_iterator(_Bit_type *word, unsigned int offset) : _Bit_iterator_base(word, offset) {}
    _Bit_reference operator*() const { return _Bit_reference(_M_p, 1UL << _M_offset); }
};

struct _Bit_const_iterator : _Bit_iterator_base {
    _Bit_const_iterator() : _Bit_iterator_base(0, 0) {}
    _Bit_const_iterator(_Bit_type *word, unsigned int offset) : _Bit_iterator_base(word, offset) {}
    _Bit_const_iterator(const _Bit_iterator &other) : _Bit_iterator_base(other._M_p, other._M_offset) {}
};

template <class Alloc>
struct _Bvector_base {
    typedef typename Alloc::template rebind<_Bit_type>::other _Bit_alloc_type;

    struct _Bvector_impl : _Bit_alloc_type {
        _Bit_iterator _M_start;
        _Bit_iterator _M_finish;
        _Bit_type *_M_end_of_storage;

        _Bvector_impl() : _Bit_alloc_type(), _M_start(), _M_finish(), _M_end_of_storage(0) {}
        _Bvector_impl(const _Bit_alloc_type &allocator)
            : _Bit_alloc_type(allocator), _M_start(), _M_finish(), _M_end_of_storage(0)
        {
        }
    };

    const _Bit_alloc_type &_M_get_Bit_allocator() const { return *static_cast<const _Bit_alloc_type *>(&_M_impl); }

    _Bvector_base() : _M_impl() {}
    _Bvector_base(const _Bit_alloc_type &allocator) : _M_impl(allocator) {}
    ~_Bvector_base() { this->_M_deallocate(); }

    void _M_deallocate()
    {
        if (_M_impl._M_start._M_p)
            _M_impl.deallocate(_M_impl._M_start._M_p, _M_impl._M_end_of_storage - _M_impl._M_start._M_p);
    }

    _Bvector_impl _M_impl;
};

template <class Alloc>
class vector<bool, Alloc> : protected _Bvector_base<Alloc> {
    typedef _Bvector_base<Alloc> _Base;

public:
    typedef _Bit_iterator iterator;
    typedef _Bit_const_iterator const_iterator;
    typedef _Bit_reference reference;

    vector() : _Base() {}
    vector(const vector &other) : _Base(other._M_get_Bit_allocator())
    {
        _M_initialize(other.size());
        _M_copy_aligned(other.begin(), other.end(), this->_M_impl._M_start);
    }
    ~vector() {}
    vector &operator=(const vector &other);

    iterator begin() { return this->_M_impl._M_start; }
    const_iterator begin() const { return this->_M_impl._M_start; }
    iterator end() { return this->_M_impl._M_finish; }
    const_iterator end() const { return this->_M_impl._M_finish; }
    size_t size() const { return size_t(end() - begin()); }
    reference operator[](size_t index)
    {
        return *iterator(this->_M_impl._M_start._M_p + index / int(_S_word_bit), index % int(_S_word_bit));
    }

    void push_back(bool value);
    void clear() { _M_erase_at_end(begin()); }

protected:
    void _M_erase_at_end(iterator position) { this->_M_impl._M_finish = position; }
    void _M_initialize(size_t count);
    iterator _M_copy_aligned(const_iterator first, const_iterator last, iterator result);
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
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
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
    void setClipSize(int size);
    int getWeaponType() const;

    unsigned char unknown_00[80];
    int nameId;
    unsigned char unknown_54[72];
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
    virtual int unknown_90();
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
    void setNameStrID(int id);
    void setHealth(int health);
};

struct CustomPart {
    int unknown_00;
    int id;
};

// The parts of the outfit that are saved.
struct PlayerCustoms {
    void Equip(const GameString &name);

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
    void ResetSkills();
    void LoadSkill(int level, const GameString &name);
    void AddSkillPoint(int points);
    const Skill &GetSkill(const GameString &name) const;

    unsigned char unknown_00[44];
};

class ConsumableItem {
public:
    int getAmount();
    void setAmount(int amount);
};

class Player : public Character {
public:
    enum eContext { ContextAny = -1, ContextLast = 0x7fffffff };

    void setCash(int cash);
    void setArmor(int armor);
    void setLevel(int level, bool unknown);
    void Respawn(int animation, bool unknown);
    void miniReset();
    void LoadReputation(int reputation);
    void updateFollowers();
    void switchContext(eContext context, bool unknown);
    void addWeapon(int id, bool unlocked);
    PlayerCustoms *getCustoms() { return const_cast<PlayerCustoms *>(static_cast<const Player *>(this)->getCustoms()); }
    void encode();
    void setNitro(int value)
    {
        decode();
        nitro = value;
        encode();
    }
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
    void encode();
    void setDone(int value)
    {
        decode();
        done = value;
        encode();
    }
    void setSideDone(int value)
    {
        decode();
        sideDone = value;
        encode();
    }
    void addSkipped(int value)
    {
        decode();
        skipped += value;
        if (skipped > 99)
            skipped = 99;
        encode();
    }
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

    static bool s_isLoadingSaveGame;
    static BitVector s_ballCollectibleSwitch;
    static BitVector s_carCollectibleSwitch;
    static BitVector s_cashCollectibleSwitch;
    static BitVector s_parrotCollectibleSwitch;
};

#endif

namespace std {
// Called out of line in retail.
template <> GameString &GameString::operator=(const GameString &other);
}

class Item {
public:
    void lock();
    void unlock();
    int getId() const;

    unsigned char unknown_00[156];
    unsigned char unknown_9c;

    static std::vector<Item *, GameAllocator<Item *> > s_ballCollectibles;
    static std::vector<Item *, GameAllocator<Item *> > s_carCollectibles;
    static std::vector<Item *, GameAllocator<Item *> > s_cashCollectibles;
};

namespace std {
// Called out of line in retail.
template <> unsigned int vector<Item *, GameAllocator<Item *> >::size() const;
}

class CustomItem {
public:
    unsigned char unknown_00[12];
    int id;
    bool owned;
};

class CarRentalItem {
public:
    unsigned char unknown_00[12];
    int id;
    bool owned;
};

class ShopItemManager {
public:
    void GetAllOwnedClothes(std::vector<CustomItem *, GameAllocator<CustomItem *> > &items);
    void GetAllOwnedVehicles(std::vector<CarRentalItem *, GameAllocator<CarRentalItem *> > &items);
    CarRentalItem *GetRentedCar();
    void Buy(int id, Player *player);
    CustomItem *getCustomItem(int id);
    CarRentalItem *getCarRentalItem(int id);
    CarRentalItem *GetRentedBoat();
    CarRentalItem *GetRentedAir();
};

class StringManager {
public:
    const char *getString(int id) const;
};

class Application {
public:
    static bool isGameLoaded();

    unsigned char unknown_00000[97000];
    StringManager *stringManager;
    ShopItemManager *shopItemManager;

    static Application *s_application;
    static bool s_reviewPopup_update;
};

class WeaponManager {
public:
    WeaponManager();
    ~WeaponManager();
    static WeaponManager *getInstance();

    int getAmmo(int type, WeaponInfos &infos);
    void setAmmo(int type, int count, WeaponInfos &infos);
    int getWeaponIndexFromID(int id, WeaponInfos &infos);
    Weapon *getWeaponInList(int id, WeaponInfos &infos);
    unsigned long getWeaponID(const Weapon &weapon) const;
    bool hasWeapon(int id, WeaponInfos &infos) const;

    unsigned char unknown_00[4]; // the real size is not known here
};

class AchievementManager {
public:
    class Stat {
    public:
        int getValue();
        void setValue(int value);

        unsigned char unknown_00[36];
    };

    static AchievementManager *getInstance()
    {
        static AchievementManager s_achievementManager;
        return &s_achievementManager;
    }
    void updateStat(int stat);
    void recordStunt();

    static Stat *s_stats;
    static int s_statCount;
};

class Race {
public:
    // Name inferred: keeps the quotient of the two protected numbers.
    int getCount()
    {
        const int value = scaled / scale;
        if (value != count)
            count = value;
        return value;
    }

    void encode();
    void setCount(int value)
    {
        getCount();
        count = value;
        encode();
    }

    unsigned char unknown_00[40];
    int count;
    int scale;
    int scaled;
};

class StoryManager {
public:
    static StoryManager *getInstance();
    int getBestWavesSurvived() const;
    void setBestWavesSurvived(int waves);
    void gameReset(bool unknown, int unknown2);
    void LockAllSafeHouses() const;
    void LockAllShopItem();
    void UnlockAllShopItemWithLevel(int level, bool unknown);
    void UnlockAllSafeHousesWithLevel(int level) const;
    void UnlockSpecialLevelFeatures();

    unsigned char unknown_00[4];
    Mission *mission;
    Race *progress;

    static bool s_reviewPopup;
};

class MainMenuLayout {
public:
    void showAlert(int id);
};

class MenuMgr {
public:
    static MenuMgr *getInstance();

    unsigned char unknown_00[16];
    MainMenuLayout *mainMenu;
};

class ObjectAttributes {
public:
    unsigned char unknown_00[24];
    unsigned long long flags;
};

class GameObject {
public:
    virtual void unknown_slot_00();
    virtual void unknown_slot_04();
    virtual void unknown_slot_08();
    virtual void unknown_slot_0c();
    virtual void unlock();
    virtual void lock();
    virtual void unknown_slot_18();
    virtual void unknown_slot_1c();
    virtual void unknown_slot_20();
    virtual void unknown_slot_24();
    virtual void unknown_slot_28();
    virtual void unknown_slot_2c();
    virtual void unknown_slot_30();
    virtual void unknown_slot_34();
    virtual void unknown_slot_38();
    virtual void unknown_slot_3c();
    virtual void unknown_slot_40();
    virtual void unknown_slot_44();
    virtual void unknown_slot_48();
    virtual void unknown_slot_4c();
    virtual void unknown_slot_50();
    virtual void unknown_slot_54();
    virtual void unknown_slot_58();
    virtual void unknown_slot_5c();
    virtual void unknown_slot_60();
    virtual void unknown_slot_64();
    virtual void unknown_slot_68();
    virtual void unknown_slot_6c();
    virtual void unknown_slot_70();
    virtual void unknown_slot_74();
    virtual void unknown_slot_78();
    virtual void unknown_slot_7c();
    virtual void unknown_slot_80();
    virtual void unknown_slot_84();
    virtual void unknown_slot_88();
    virtual void unknown_slot_8c();
    virtual void unknown_slot_90();
    virtual void unknown_slot_94();
    virtual void unknown_slot_98();
    virtual void unknown_slot_9c();
    virtual void unknown_slot_a0();
    virtual void unknown_slot_a4();
    virtual void unknown_slot_a8();
    virtual void unknown_slot_ac();
    virtual void unknown_slot_b0();
    virtual void unknown_slot_b4();
    virtual void unknown_slot_b8();
    virtual void unknown_slot_bc();
    virtual void unknown_slot_c0();
    virtual void unknown_slot_c4();
    virtual void unknown_slot_c8();
    virtual void unknown_slot_cc();
    virtual void unknown_slot_d0();
    virtual void unknown_slot_d4();
    virtual void unknown_slot_d8();
    virtual void unknown_slot_dc();
    virtual void unknown_slot_e0();
    virtual void unknown_slot_e4();
    virtual void unknown_slot_e8();
    virtual void unknown_slot_ec();
    virtual void unknown_slot_f0();
    virtual void unknown_slot_f4();
    virtual void unknown_slot_f8();
    virtual void unknown_slot_fc();
    virtual void unknown_slot_100();
    virtual void unknown_slot_104();
    virtual void unknown_slot_108();
    virtual void unknown_slot_10c();
    virtual void unknown_slot_110();
    virtual void unknown_slot_114();
    virtual float unknown_slot_118();
    virtual float unknown_slot_11c();

    virtual void unknown_slot_120();
    virtual void unknown_slot_124();
    virtual void unknown_slot_128();
    virtual void unknown_slot_12c();
    virtual void unknown_slot_130();
    virtual void unknown_slot_134();
    virtual void unknown_slot_138();
    virtual void unknown_slot_13c();
    virtual void setOwned(bool owned);

    unsigned char unknown_04[16];
    GameObject *next;
    unsigned char unknown_18[24];
    const char *name;
    unsigned char unknown_34[24];
    ObjectAttributes *attributes;
    unsigned char unknown_50[168];
    int unknown_f8;
    unsigned char unknown_fc;

    static std::vector<GameObject *, GameAllocator<GameObject *> > s_parrotCollectibles;
};

class GameObjectManager {
public:
    GameObject *GetFirst(int list) const;

    static GameObjectManager sGom;
};

class WantedLevelManager {
public:
    static bool s_bTutoWantedLevel;
};

class GSFailure {
public:
    static bool s_bCutsceneDie;
    static bool s_bCutsceneBusted;
    static bool s_bCutsceneMissionFailed;
};

class CControlManager {
public:
    static bool s_cameraTutorial;
    static bool s_sniperTutorial;
};

class Moto {
public:
    static bool s_motoTutorial;
};

class Helicopter {
public:
    static bool s_helicopterTutorial;
};

extern int g_JumpCount;
extern bool *g_isJumpCompleted;

unsigned int Hash(const void *data, int size, int seed);
void Encrypt(char *data, int size, int unknown, unsigned char *key);

int translateWeaponTypeFromGoldToUpdate1(int type);
void Decrypt(char *data, int size, int unknown, unsigned char *key);
extern "C" int strcmp(const char *left, const char *right);
extern "C" char *strstr(const char *text, const char *part);

// Unnamed in the retail symbol table (0x101f995); the name is inferred.
extern __attribute__((visibility("hidden"))) bool g_scriptsSaved;

template <class T> inline T clamp(T value, T low, T high)
{
    if (value > high)
        return high;
    if (value < low)
        return low;
    return value;
}

// Reads the blocks of a save file and applies them to the running game.
int SaveGame::LoadAndApply(const char *name)
{
    FileStream file(name, 129);
    if (!file.IsValid())
        return false;
    BufferStream buffer(3, file.Size(), 0);
    file.Read(buffer.getData(), file.Size());
    file.Close();
    DataStream stream(buffer, DataStream::LittleEndian);
    SetDataStream(&stream);
    s_isLoadingSaveGame = true;
    s_carCollectibleSwitch.clear();
    s_ballCollectibleSwitch.clear();
    s_cashCollectibleSwitch.clear();
    s_parrotCollectibleSwitch.clear();
    WeaponManager *weapons = 0;
    if (Application::isGameLoaded())
        weapons = WeaponManager::getInstance();
    glf::Console::Println("SaveGame::LoadAndApply ");
    int equipped = 1;
    int weaponVersion = 1;
    bool encrypted = false;
    int version = -1;
    bool loaded = false;
    bool corrupted = false;
    if (buffer.getSize() > 0) {
        if (Application::isGameLoaded())
            StoryManager::getInstance()->gameReset(true, -1);
        Block next;
        bool finished = false;
        loaded = true;
        while (!finished && loaded && PeekBlock(next)) {
            switch (next.id) {
            case -1: { // the file version
                BlockInt block;
                loaded = ReadBlock(block);
                if (loaded) {
                    version = block.value;
                    glf::Console::Println("version %d.%d.%d.%d ", static_cast<unsigned int>(version) >> 24, (version >> 16) & 0xff, (version >> 8) & 0xff, version & 0xff);
                }
                break;
            }
            case -3: {
                BlockHeader3 block;
                loaded = ReadBlock(block);
                if (loaded) {
                    int size = buffer.getSize() - buffer.getPosition();
                    if (size != 0)
                        size = (size + 7) & ~7;
                    encrypted = true;
                    Decrypt(buffer.getData() + buffer.getPosition(), size, block.unknown_10, block.key);
                    memcpy(&gEncryptionKey, block.key, sizeof(gEncryptionKey));
                }
                break;
            }
            case -2: {
                BlockHeader block;
                loaded = ReadBlock(block);
                if (loaded) {
                    encrypted = true;
                    Decrypt(buffer.getData() + buffer.getPosition(), buffer.getSize() - buffer.getPosition(), block.unknown_10, 0);
                }
                break;
            }
            case 0x44465620: { // DFV 
                BlockString block;
                loaded = ReadBlock(block);
                const char *const saved = block.value.data();
                const char *const current = glot::GetDeviceHDIDFV();
                if (loaded && !strstr(saved, current)) {
                    DeleteFile(GetDefaultFilename());
                    MenuMgr::getInstance()->mainMenu->showAlert(16391);
                    return false;
                }
                break;
            }
            case 0x46414f47: { // FAOG
                BlockString block;
                loaded = ReadBlock(block);
                glot::GetDeviceUDID();
                break;
            }
            case 0x43415348: { // CASH
                BlockInt block;
                loaded = ReadBlock(block);
                if (loaded && Application::isGameLoaded()) {
                    Player::s_player->setCash(block.value);
                }
                break;
            }
            case 0x57455056: { // WEPV
                BlockInt block;
                loaded = ReadBlock(block);
                if (loaded) {
                    if (Application::isGameLoaded()) {
                        weaponVersion = block.value;
                    }
                }
                break;
            }
            case 0x5745504e: { // WEPN
                BlockWeapon block;
                loaded = ReadBlock(block);
                if (loaded) {
                    if (Application::isGameLoaded()) {
                        WeaponInfos &infos = *Player::s_player->getWeaponInfos();
                        if (weaponVersion == 1)
                            block.weaponId = translateWeaponTypeFromGoldToUpdate1(block.weaponId);
                        else
                            block.weaponId = WeaponManager::getInstance()->getWeaponIndexFromID(block.weaponId, infos);
                        if (block.weaponId != -1) {
                            Weapon *const weapon = weapons->getWeaponInList(block.weaponId, infos);
                            weapon->clip = block.clip;
                            weapon->setClipSize(block.clipSize);
                            if (!block.locked)
                                Player::s_player->addWeapon(block.weaponId, false);
                        }
                    }
                }
                break;
            }
            case 0x57455155: { // WEQU
                BlockWeaponEquip block;
                loaded = ReadBlock(block);
                if (loaded && Application::isGameLoaded()) {
                    WeaponInfos &infos = *Player::s_player->getWeaponInfos();
                    block.unknown_0c = weapons->getWeaponIndexFromID(block.unknown_0c, infos);
                    if (block.unknown_0c != -1) {
                        Weapon *const weapon = weapons->getWeaponInList(block.unknown_0c, infos);
                        if (block.unknown_10 && weapon->nameId != 326 && weapon->nameId != 268 && weapon->nameId != 248) {
                            Player::s_player->addWeapon(block.unknown_0c, true);
                            if (block.unknown_11)
                                equipped = block.unknown_0c;
                        }
                    }
                }
                break;
            }
            case 0x414d4d4f: { // AMMO
                BlockAmmo block;
                loaded = ReadBlock(block);
                if (loaded && Application::isGameLoaded()) {
                    weapons->setAmmo(block.type, block.count, *Player::s_player->getWeaponInfos());
                }
                break;
            }
            case 0x50504f53: { // PPOS
                BlockV3D block;
                loaded = ReadBlock(block);
                if (loaded && Application::isGameLoaded()) {
                    const float x = block.x;
                    const float y = block.y;
                    const float z = block.z;
                    glitch::core::vector3d<float> position(clamp(x, -200000.0f, 200000.0f), clamp(y, -200000.0f, 200000.0f), clamp(z, -200000.0f, 200000.0f));
                    Player::s_player->setPosition(position);
                    Player::s_player->Respawn(386, true);
                    Player::s_player->miniReset();
                }
                break;
            }
            case 0x55534850: { // USHP
                BlockString block;
                loaded = ReadBlock(block);
                break;
            }
            case 0x54434f4e: { // TCON
                BlockInt block;
                loaded = ReadBlock(block);
                if (loaded && Application::isGameLoaded()) {
                    ScriptManager::s_bTutoCallContact = block.value > 0;
                }
                break;
            }
            case 0x5457414e: { // TWAN
                BlockInt block;
                loaded = ReadBlock(block);
                if (loaded && Application::isGameLoaded()) {
                    WantedLevelManager::s_bTutoWantedLevel = block.value > 0;
                }
                break;
            }
            case 0x53544154: { // STAT
                BlockIntPair block;
                loaded = ReadBlock(block);
                if (loaded) {
                    if (block.first < AchievementManager::s_statCount) {
                        AchievementManager::s_stats[block.first].setValue(block.second);
                        AchievementManager::getInstance()->updateStat(block.first);
                    }
                }
                break;
            }
            case 0x43444945: { // CDIE
                BlockInt block;
                loaded = ReadBlock(block);
                if (loaded && Application::isGameLoaded()) {
                    GSFailure::s_bCutsceneDie = block.value > 0;
                }
                break;
            }
            case 0x43425553: { // CBUS
                BlockInt block;
                loaded = ReadBlock(block);
                if (loaded && Application::isGameLoaded()) {
                    GSFailure::s_bCutsceneBusted = block.value > 0;
                }
                break;
            }
            case 0x4346414c: { // CFAL
                BlockInt block;
                loaded = ReadBlock(block);
                if (loaded && Application::isGameLoaded()) {
                    GSFailure::s_bCutsceneMissionFailed = block.value > 0;
                }
                break;
            }
            case 0x50434f4e: { // PCON
                BlockInt block;
                loaded = ReadBlock(block);
                if (loaded && Application::isGameLoaded()) {
                    Player::s_player->switchContext(static_cast<Player::eContext>(block.value), false);
                }
                break;
            }
            case 0x574c494d: { // WLIM
                BlockInt block;
                loaded = ReadBlock(block);
                if (loaded && Application::isGameLoaded()) {
                    // Obsolete block.
                }
                break;
            }
            case 0x54574550: { // TWEP
                BlockInt block;
                loaded = ReadBlock(block);
                if (loaded && Application::isGameLoaded()) {
                    Player::s_weaponTutoPopped = true;
                }
                break;
            }
            case 0x54534156: { // TSAV
                BlockInt block;
                loaded = ReadBlock(block);
                if (loaded && Application::isGameLoaded()) {
                    Player::s_minisaveTutoPopped = true;
                }
                break;
            }
            case 0x41524d52: { // ARMR
                BlockIntPair block;
                loaded = ReadBlock(block);
                if (loaded && Application::isGameLoaded()) {
                    Player::s_player->setArmor(block.second);
                }
                break;
            }
            case 0x5443414d: { // TCAM
                BlockInt block;
                loaded = ReadBlock(block);
                if (loaded && Application::isGameLoaded()) {
                    CControlManager::s_cameraTutorial = block.value > 0;
                }
                break;
            }
            case 0x54534e49: { // TSNI
                BlockInt block;
                loaded = ReadBlock(block);
                if (loaded && Application::isGameLoaded()) {
                    CControlManager::s_sniperTutorial = block.value > 0;
                }
                break;
            }
            case 0x544d4f54: { // TMOT
                BlockInt block;
                loaded = ReadBlock(block);
                if (loaded && Application::isGameLoaded()) {
                    Moto::s_motoTutorial = block.value > 0;
                }
                break;
            }
            case 0x5448454c: { // THEL
                BlockInt block;
                loaded = ReadBlock(block);
                if (loaded && Application::isGameLoaded()) {
                    Helicopter::s_helicopterTutorial = block.value > 0;
                }
                break;
            }
            case 0x54434f56: { // TCOV
                BlockInt block;
                loaded = ReadBlock(block);
                if (loaded && Application::isGameLoaded()) {
                    Player::s_coverTutoPopped = block.value > 0;
                }
                break;
            }
            case 0x52455645: { // REVE
                BlockBool block;
                loaded = ReadBlock(block);
                if (loaded) {
                    StoryManager::s_reviewPopup = block.value;
                }
                break;
            }
            case 0x534b4950: { // SKIP
                BlockInt block;
                loaded = ReadBlock(block);
                if (loaded) {
                    StoryManager::getInstance()->mission->addSkipped(block.value);
                }
                break;
            }
            case 0x4d444f4e: { // MDON
                BlockInt block;
                loaded = ReadBlock(block);
                if (loaded) {
                    StoryManager::getInstance()->mission->setDone(block.value);
                }
                break;
            }
            case 0x534d444e: { // SMDN
                BlockInt block;
                loaded = ReadBlock(block);
                if (loaded) {
                    StoryManager::getInstance()->mission->setSideDone(block.value);
                }
                break;
            }
            case 0x52444f4e: { // RDON
                BlockInt block;
                loaded = ReadBlock(block);
                if (loaded) {
                    StoryManager::getInstance()->progress->setCount(block.value);
                }
                break;
            }
            case 0x4c564c20: { // LVL 
                BlockInt block;
                loaded = ReadBlock(block);
                if (loaded) {
                    Player::s_player->setLevel(block.value, true);
                    if (block.value >= 0) {
                        StoryManager::getInstance()->LockAllSafeHouses();
                        StoryManager::getInstance()->LockAllShopItem();
                        for (int i = 0; i <= block.value; ++i) {
                            StoryManager::getInstance()->UnlockAllShopItemWithLevel(i, false);
                            StoryManager::getInstance()->UnlockAllSafeHousesWithLevel(i);
                        }
                    } else {
                        StoryManager::getInstance()->UnlockSpecialLevelFeatures();
                    }
                }
                break;
            }
            case 0x50435553: { // PCUS
                BlockCustoms block;
                loaded = ReadBlock(block);
                if (loaded && Application::isGameLoaded()) {
                    StringManager *const strings = Application::s_application->stringManager;
                    Player::s_player->getCustoms()->Equip(strings->getString(block.unknown_0c));
                    Player::s_player->getCustoms()->Equip(strings->getString(block.unknown_10));
                    Player::s_player->getCustoms()->Equip(strings->getString(block.unknown_14));
                }
                break;
            }
            case 0x50534b49: { // PSKI
                BlockSkills block;
                loaded = ReadBlock(block);
                if (loaded && Application::isGameLoaded()) {
                    Skills &skills = Player::s_player->skills;
                    skills.ResetSkills();
                    skills.LoadSkill(block.unknown_0c, "health");
                    skills.LoadSkill(block.unknown_10, "strength");
                    skills.LoadSkill(block.unknown_18, "shooting");
                    skills.LoadSkill(block.unknown_14, "driving");
                    skills.AddSkillPoint(block.unknown_1c);
                    Player::s_player->LoadReputation(block.unknown_20);
                    Player::s_player->updateFollowers();
                    Player *const player = Player::s_player;
                    player->setHealth(player->unknown_90());
                }
                break;
            }
            case 0x4f434c54: { // OCLT
                BlockInt block;
                loaded = ReadBlock(block);
                if (loaded) {
                    Application::s_application->shopItemManager->getCustomItem(block.value)->owned = true;
                }
                break;
            }
            case 0x52434152: { // RCAR
                BlockInt block;
                loaded = ReadBlock(block);
                if (loaded) {
                    CarRentalItem *const item = Application::s_application->shopItemManager->getCarRentalItem(block.value);
                    if (item)
                        item->owned = true;
                }
                break;
            }
            case 0x45434152: { // ECAR
                BlockInt block;
                loaded = ReadBlock(block);
                if (loaded) {
                    Application::s_application->shopItemManager->Buy(block.value, Player::s_player);
                }
                break;
            }
            case 0x42434f4c: { // BCOL
                BlockInt block;
                loaded = ReadBlock(block);
                if (loaded) {
                    s_ballCollectibleSwitch.push_back(block.value & 1);
                }
                break;
            }
            case 0x43434f4c: { // CCOL
                BlockInt block;
                loaded = ReadBlock(block);
                if (loaded) {
                    s_carCollectibleSwitch.push_back(block.value & 1);
                }
                break;
            }
            case 0x4341434f: { // CACO
                BlockInt block;
                loaded = ReadBlock(block);
                if (loaded) {
                    s_cashCollectibleSwitch.push_back(block.value & 1);
                }
                break;
            }
            case 0x50434f4c: { // PCOL
                BlockInt block;
                loaded = ReadBlock(block);
                if (loaded) {
                    s_parrotCollectibleSwitch.push_back(block.value & 1);
                }
                break;
            }
            case 0x5045474f: { // PEGO
                BlockString block;
                loaded = ReadBlock(block);
                if (loaded) {
                    const char *const name = block.value.data();
                    bool found = false;
                    for (GameObject *it = GameObjectManager::sGom.GetFirst(0); !found && it; it = it->next) {
                        if ((it->attributes->flags & 8) && !strcmp(it->name, name)) {
                            it->setOwned(true);
                            found = true;
                        }
                    }
                    for (GameObject *it = GameObjectManager::sGom.GetFirst(1); !found && it; it = it->next) {
                        if ((it->attributes->flags & 8) && !strcmp(it->name, name)) {
                            it->setOwned(true);
                            found = true;
                        }
                    }
                    for (GameObject *it = GameObjectManager::sGom.GetFirst(2); !found && it; it = it->next) {
                        if ((it->attributes->flags & 8) && !strcmp(it->name, name)) {
                            it->setOwned(true);
                            found = true;
                        }
                    }
                }
                break;
            }
            case 0x4a554d50: { // JUMP
                BlockJump block;
                loaded = ReadBlock(block);
                if (loaded && Application::isGameLoaded()) {
                    if (block.unknown_0c < g_JumpCount) {
                        g_isJumpCompleted[block.unknown_0c] = block.unknown_10;
                        if (block.unknown_10)
                            AchievementManager::getInstance()->recordStunt();
                    }
                }
                break;
            }
            case 0x504e4944: { // PNID
                BlockInt block;
                loaded = ReadBlock(block);
                if (loaded && Application::isGameLoaded()) {
                    Player::s_player->setNameStrID(block.value);
                }
                break;
            }
            case 0x41524142: { // ARAB
                BlockInt block;
                loaded = ReadBlock(block);
                if (loaded && Application::isGameLoaded()) {
                    Player::s_player->unknown_60c = block.value;
                }
                break;
            }
            case 0x4e495452: { // NITR
                BlockInt block;
                loaded = ReadBlock(block);
                if (loaded && Application::isGameLoaded()) {
                    Player::s_player->setNitro(block.value);
                }
                break;
            }
            case 0x43534d42: { // CSMB
                BlockInt block;
                loaded = ReadBlock(block);
                if (loaded && Application::isGameLoaded()) {
                    Player::s_player->consumables[block.value & 0xffff]->setAmount(static_cast<unsigned int>(block.value) >> 16);
                }
                break;
            }
            case 0x4d45444b: { // MEDK
                BlockInt block;
                loaded = ReadBlock(block);
                if (loaded && Application::isGameLoaded()) {
                    Player::s_player->consumables[0]->setAmount(block.value);
                }
                break;
            }
            case 0x57415645: { // WAVE
                BlockInt block;
                loaded = ReadBlock(block);
                if (loaded) {
                    StoryManager::getInstance()->setBestWavesSurvived(block.value);
                }
                break;
            }
            case 0x54494d45: { // TIME
                BlockInt block;
                loaded = ReadBlock(block);
                break;
            }
            case EndTag: {
                BlockInt block;
                if (encrypted) {
                    PeekBlock(block);
                    corrupted = Hash(buffer.getData(), buffer.getPosition(), 0) != static_cast<unsigned int>(block.value);
                }
                ReadBlock(block);
                finished = true;
                break;
            }
            default:
                loaded = false;
                break;
            }
        }
    }
    if (equipped > 0 && equipped < 44)
        Player::s_player->addWeapon(equipped, true);
    for (int i = 0; s_carCollectibleSwitch.size() > i; ++i) {
        const bool locked = s_carCollectibleSwitch[i];
        Item *const item = Item::s_carCollectibles[i];
        if (locked) {
            item->lock();
            item->unknown_9c = 1;
        } else {
            item->unlock();
            item->unknown_9c = 0;
        }
    }
    for (int i = 0; s_cashCollectibleSwitch.size() > i; ++i) {
        const bool locked = s_cashCollectibleSwitch[i];
        Item *const item = Item::s_cashCollectibles[i];
        if (locked) {
            item->lock();
            item->unknown_9c = 1;
        } else {
            item->unlock();
            item->unknown_9c = 0;
        }
    }
    for (int i = 0; s_parrotCollectibleSwitch.size() > i; ++i) {
        const bool locked = s_parrotCollectibleSwitch[i];
        GameObject *const item = GameObject::s_parrotCollectibles[i];
        if (locked) {
            item->lock();
            item->unknown_fc = 1;
        } else {
            item->unlock();
            item->unknown_fc = 0;
        }
    }
    for (int i = 0; s_ballCollectibleSwitch.size() > i; ++i) {
        const bool locked = s_ballCollectibleSwitch[i];
        Item *const item = Item::s_ballCollectibles[i];
        if (locked) {
            item->lock();
            item->unknown_9c = 1;
        } else {
            item->unlock();
            item->unknown_9c = 0;
        }
    }
    SetDataStream(0);
    glf::Console::Println(version == -1 ? "version UNKNOWN " : "");
    glf::Console::Println(loaded ? "OK\n" : "FAILED\n");
    s_isLoadingSaveGame = false;
    return loaded && !corrupted;
}
