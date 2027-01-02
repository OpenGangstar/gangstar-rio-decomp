// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fstack-protector
// Not matching: SaveGame::LoadValueFromFile, 2,120 bytes, retail has 2,076. The frame and the registers
//   kept over the loop agree. Only the choice of the merged BlockInt copies is open.
// What was wrong before: BufferStream lacked its last member (ownBuffer, +0x41c). That moved the block by 8
//   bytes in the frame. At -2576 its address takes one instruction, at -2584 two, and GCC moves the more
//   expensive address out of the loop first, as retail does.
// The order of the cases is derived, not fitted (round 10). Retail reloads the vtable addresses of the other block
//   types in r1 and r2 by turns in source order: PSKI r1, WEPN r2, AMMO r1, STAT r2, ARMR r1, REVE r2. That
//   is the order of LoadAndApply with the level and outfit blocks before the weapons, as SampleAndSave writes them.
//   The last BlockInt case keeps its own copy, in retail PNID. The ones before it share a copy with -1, in
//   retail TMOT, THEL, TCOV and SKIP, so these stand after the collectibles, as in Miami Vindication.
// State: 19 of the 21 groups of cases with one common entry agree. SKIP shares with -1 as in retail, but TMOT, THEL
//   and TCOV still go to the large group.
// Round 8, three forms: a separate variable for the padded size made case -3 exact.
// Round 9, six searches scored by the number of differing words found an order with retail's size of 2,076 bytes,
//   200 of 519 words different and 41 of 41 sections exact, but with the registers as the only support:
//   CBUS EndTag LVL PCOL SMDN AMMO PPOS THEL REVE TCOV TMOT ARMR WEPN -2 SKIP FAOG TSAV TSNI TWEP ECAR OCLT MDON TCON
//   CASH CACO CDIE CCOL CFAL WLIM RCAR BCOL PCON -3 RDON TWAN TCAM DFV -1 default STAT USHP PCUS PNID PSKI PEGO.
// Round 10, three searches (9, 48 and 16 orders). The position of PEGO, MDON, SMDN, RDON and the order of CCOL and
//   BCOL change nothing.
// Adapted from gangstar-mv-decomp, src/game/persistence/SaveGame.cpp. Rio adds
// the weapon slot, jump, custom and skill blocks, the time logs and the check of
// the device identifier.
extern "C" {
int memcmp(const void *left, const void *right, unsigned int size);
unsigned int strlen(const char *text);
char *strstr(const char *text, const char *part);
}

void operator delete(void *memory);
void InitEncryptionKey();

template <class T> class GameAllocator {
public:
    GameAllocator() {}
    GameAllocator(const GameAllocator &) {}
    ~GameAllocator() {}
};

namespace std {
template <class T> class allocator {
public:
    allocator() {}
    allocator(const allocator &) {}
    ~allocator() {}
};

template <class C> struct char_traits {
    static unsigned int length(const C *text) { return strlen(text); }
    static int compare(const C *left, const C *right, unsigned int count) { return memcmp(left, right, count); }
};

// The subset of the libstdc++ copy-on-write string that is used here.
template <class C, class Traits, class Allocator>
class basic_string {
public:
    basic_string(const C *text, const Allocator &allocator = Allocator());
    basic_string(const basic_string &other) : data(other.rep()->_M_grab(other.get_allocator(), other.get_allocator())) {}
    ~basic_string() { rep()->_M_dispose(get_allocator()); }

    basic_string &operator=(const C *text);

    Allocator get_allocator() const { return Allocator(); }
    const C *c_str() const { return data; }
    unsigned int size() const { return rep()->length; }

private:
    struct _Rep {
        unsigned int length;
        unsigned int capacity;
        int references;

        C *_M_grab(const Allocator &own, const Allocator &other);
        void _M_dispose(const Allocator &allocator);
    };

    template <class Iterator>
    static C *_S_construct(Iterator first, Iterator last, const Allocator &allocator);

    _Rep *rep() const { return &reinterpret_cast<_Rep *>(data)[-1]; }

    C *data;
};

template <class C, class Traits, class Allocator>
inline basic_string<C, Traits, Allocator>::basic_string(const C *text, const Allocator &allocator)
    : data(_S_construct(text, text ? text + Traits::length(text) : text - 1, allocator))
{
}

template <class C, class Traits, class Allocator>
inline bool operator==(const basic_string<C, Traits, Allocator> &left, const basic_string<C, Traits, Allocator> &right)
{
    return left.size() == right.size() && !Traits::compare(left.c_str(), right.c_str(), left.size());
}

typedef basic_string<char, char_traits<char>, allocator<char> > string;

// Compiled out of line in another file.
template <> string::basic_string(const char *text, const allocator<char> &allocator);
extern template class basic_string<char, char_traits<char>, allocator<char> >;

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

template <class T, class Allocator> class vector;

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

std::string getDeviceIdentifier();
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

    void reparentToWorld(bool unknown);
};

class Player : public Character {
public:
    enum eContext { ContextAny = -1, ContextLast = 0x7fffffff };

    static Player *s_player;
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

    unsigned int unknown_00[5];
    int state;
    unsigned int unknown_18[4];
    int unknown_28;
    unsigned int unknown_2c[31];
    int unknown_a8;
};

class ScriptManager {
public:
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


// Reads the money and the level out of a save file and checks that the file belongs to this device.
bool SaveGame::LoadValueFromFile(const char *name, int &cash, int &level)
{
    cash = 0;
    level = -1;
    glf::Console::Println("LoadValueFromFile");
    FileStream file(name, 129);
    if (!file.IsValid())
        return false;
    BufferStream buffer(3, file.Size(), 0);
    file.Read(buffer.getData(), file.Size());
    file.Close();
    DataStream stream(buffer, DataStream::LittleEndian);
    SetDataStream(&stream);
    bool valid = false;
    if (file.Size() > 0) {
        Block next;
        bool finished = false;
        valid = true;
        while (!finished && valid && PeekBlock(next)) {
            switch (next.id) {
            case -1: {
                BlockInt block;
                valid = ReadBlock(block);
                break;
            }
            case -3: {
                BlockHeader3 block;
                valid = ReadBlock(block);
                if (valid) {
                    const int remaining = buffer.getRemaining();
                    int size = remaining;
                    if (remaining != 0)
                        size = (remaining + 7) & ~7;
                    Decrypt(buffer.getCurrent(), size, block.unknown_10, block.key);
                    gEncryptionKey = reinterpret_cast<EncryptionKey &>(block.key);
                }
                break;
            }
            case -2: {
                BlockHeader block;
                valid = ReadBlock(block);
                if (valid)
                    Decrypt(buffer.getCurrent(), buffer.getRemaining(), block.unknown_10, 0);
                break;
            }
            case 0x44465620 /* DFV  */: {
                BlockString block;
                valid = ReadBlock(block);
                const char *const saved = block.value.c_str();
                const char *const current = glot::GetDeviceHDIDFV();
                if (valid && !strstr(saved, current)) {
                    DeleteFile(GetDefaultFilename());
                    DeleteFile(GetDefaultScriptsFilename());
                }
                break;
            }
            case 0x46414f47 /* FAOG */: {
                BlockString block;
                valid = ReadBlock(block);
                glot::GetDeviceUDID();
                break;
            }
            case 0x43415348 /* CASH */: {
                BlockInt block;
                valid = ReadBlock(block);
                if (valid)
                    cash = block.value;
                break;
            }
            case 0x4c564c20 /* LVL  */: {
                BlockInt block;
                valid = ReadBlock(block);
                if (valid)
                    level = block.value;
                break;
            }
            case 0x50435553 /* PCUS */: {
                BlockCustoms block;
                valid = ReadBlock(block);
                break;
            }
            case 0x50534b49 /* PSKI */: {
                BlockSkills block;
                valid = ReadBlock(block);
                break;
            }
            case 0x4f434c54 /* OCLT */: {
                BlockInt block;
                valid = ReadBlock(block);
                break;
            }
            case 0x52434152 /* RCAR */: {
                BlockInt block;
                valid = ReadBlock(block);
                break;
            }
            case 0x45434152 /* ECAR */: {
                BlockInt block;
                valid = ReadBlock(block);
                break;
            }
            case 0x5745504e /* WEPN */: {
                BlockWeapon block;
                valid = ReadBlock(block);
                break;
            }
            case 0x414d4d4f /* AMMO */: {
                BlockAmmo block;
                valid = ReadBlock(block);
            }
            case 0x50504f53 /* PPOS */: {
                BlockV3D block;
                valid = ReadBlock(block);
                break;
            }
            case 0x55534850 /* USHP */: {
                BlockString block;
                valid = ReadBlock(block);
                break;
            }
            case 0x54434f4e /* TCON */: {
                BlockInt block;
                valid = ReadBlock(block);
                break;
            }
            case 0x5457414e /* TWAN */: {
                BlockInt block;
                valid = ReadBlock(block);
                break;
            }
            case 0x4d444f4e /* MDON */: {
                BlockInt block;
                valid = ReadBlock(block);
                break;
            }
            case 0x534d444e /* SMDN */: {
                BlockInt block;
                valid = ReadBlock(block);
                break;
            }
            case 0x52444f4e /* RDON */: {
                BlockInt block;
                valid = ReadBlock(block);
                break;
            }
            case 0x53544154 /* STAT */: {
                BlockIntPair block;
                valid = ReadBlock(block);
                break;
            }
            case 0x5045474f /* PEGO */: {
                BlockString block;
                valid = ReadBlock(block);
                break;
            }
            case 0x43444945 /* CDIE */: {
                BlockInt block;
                valid = ReadBlock(block);
                break;
            }
            case 0x43425553 /* CBUS */: {
                BlockInt block;
                valid = ReadBlock(block);
                break;
            }
            case 0x4346414c /* CFAL */: {
                BlockInt block;
                valid = ReadBlock(block);
                break;
            }
            case 0x50434f4e /* PCON */: {
                BlockInt block;
                valid = ReadBlock(block);
                break;
            }
            case 0x574c494d /* WLIM */: {
                BlockInt block;
                valid = ReadBlock(block);
                break;
            }
            case 0x54574550 /* TWEP */: {
                BlockInt block;
                valid = ReadBlock(block);
                break;
            }
            case 0x54534156 /* TSAV */: {
                BlockInt block;
                valid = ReadBlock(block);
                break;
            }
            case 0x43434f4c /* CCOL */: {
                BlockInt block;
                valid = ReadBlock(block);
                break;
            }
            case 0x42434f4c /* BCOL */: {
                BlockInt block;
                valid = ReadBlock(block);
                break;
            }
            case 0x4341434f /* CACO */: {
                BlockInt block;
                valid = ReadBlock(block);
                break;
            }
            case 0x50434f4c /* PCOL */: {
                BlockInt block;
                valid = ReadBlock(block);
                break;
            }
            case 0x41524d52 /* ARMR */: {
                BlockIntPair block;
                valid = ReadBlock(block);
                break;
            }
            case 0x5443414d /* TCAM */: {
                BlockInt block;
                valid = ReadBlock(block);
                break;
            }
            case 0x54534e49 /* TSNI */: {
                BlockInt block;
                valid = ReadBlock(block);
                break;
            }
            case 0x544d4f54 /* TMOT */: {
                BlockInt block;
                valid = ReadBlock(block);
                break;
            }
            case 0x5448454c /* THEL */: {
                BlockInt block;
                valid = ReadBlock(block);
                break;
            }
            case 0x54434f56 /* TCOV */: {
                BlockInt block;
                valid = ReadBlock(block);
                break;
            }
            case 0x52455645 /* REVE */: {
                BlockBool block;
                valid = ReadBlock(block);
                break;
            }
            case 0x534b4950 /* SKIP */: {
                BlockInt block;
                valid = ReadBlock(block);
                break;
            }
            case 0x504e4944 /* PNID */: {
                BlockInt block;
                valid = ReadBlock(block);
                break;
            }
            case EndTag:
                finished = true;
                break;
            default:
                valid = false;
                break;
            }
        }
    }
    SetDataStream(0);
    file.Close();
    return valid;
}
