// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fstack-protector
// Not matching: SaveGame::LoadValueFromFile, 2,076 bytes like retail, 103 of 519 words differ, first at +0x1f0. All
//   shared tails are as in retail: each case jumps through the same copies of the call. Two small groups of blocks
//   still stand in another place: the one with the body of PNID (+0x574 in retail, +0x52c here), and the tests of PSKI
//   (+0x6b0 in retail, +0x7a0 here). Both are ties of equal frequency in GCC's block reordering.
// What was wrong before: BufferStream lacked its last member (ownBuffer, +0x41c). That moved the block by 8
//   bytes in the frame. At -2576 its address takes one instruction, at -2584 two, and GCC moves the more
//   expensive address out of the loop first, as retail does.
// The order of the cases follows from three facts of retail:
//   Reload gives r1 and r2 by turns in source order, and r1 directly after -3. Retail has DFV r1, LVL r2, PSKI r1,
//   WEPN r2, AMMO r1, STAT r2, ARMR r1, REVE r2, CASH r1 and r2 at the return. So CASH stands behind REVE.
//   -1, TMOT, THEL, SKIP and TCOV share one body in retail, so they are labels of one case (round 14).
//   PSKI joins the large group at retail's instruction when FAOG stands behind PPOS or USHP.
// Round 8 three forms, round 9 six searches, round 10 three, round 11 four (33, 30, 48 and 48 orders). Round 13 seven: the
//   entry and the return (45 forms, no change), then the order of the cases (49, 50, 50, 50, 44 and 48 orders). Eleven
//   other orders give the same code as this one. PNID in front of REVE and the group of -1 is further away.
// Round 14, three attempts (42, 48 and 48 variants): one body for the five tags at all likely places; then the orders of REVE, CASH,
//   PNID, PEGO and this body; then PNID at twelve places further up. None moves REVE to the second copy.
// Round 15, four attempts (48, 36, 48 and 48 variants), no gain: the order of SaveGame::LoadAndApply, which matches and has TMOT,
//   THEL, TCOV, REVE and SKIP side by side, the tags of the second shared copy. The registers also allow LVL and CASH in
//   front of WEPN with PSKI behind REVE, so CASH need not stand behind REVE. With that order and PEGO last all
//   instructions agree, but more blocks are out of place than with the order below.
// Round 17, six attempts (36, 48, 48, 50, 50 and 50 variants). Other guards of the loop, const bool results and other forms
//   of the bodies of REVE and the group change nothing or the size. EndTag and default belong at the end.
//   Cause of the two copies, from the merge log of the csa pass (-da): GCC joins three equal instructions only when they are
//   a whole block. The ends of -2, LVL and CASH are such blocks, and the first of them cuts the group of -1 at its tail.
//   With REVE in front of LVL (order of the r2 cases: REVE, LVL, WEPN, STAT or REVE, WEPN, STAT, LVL), REVE joins the
//   second copy at +0x434 as in retail. Then PNID joined the group as a whole (2,056 bytes).
// Round 18, six attempts (48, 48, 48, 48, 50 and 49 orders), scored by the shared tails first. The order below gives all
//   tails of retail. REVE stands directly behind DFV, and -2 behind REVE, so that REVE takes the whole group of -1 before
//   the tail of -2 cuts it. PNID stands in front of the group, CASH and PEGO behind it. OCLT, RCAR and ECAR must not
//   stand between PSKI and LVL (239 words). Most orders of the plain integer cases give the
//   same code; the others change two tests (189 words). Of 49 single moves from this order, ten keep the
//   tails and none moves the last two groups of blocks.
// Round 19, four attempts (18, 8, 24 and 36 forms), none better. All instructions and registers agree here, so the
//   frequencies must be those of retail already:
//   - separate exits of the loop, or a guard after IsValid() that is forced to be rare, change 30 to 550 instructions;
//   - the 21 plain integer cases cannot share labels in large groups: the registers hold with 37 to 41 cases of the switch,
//     not with fewer. Small groups (TCON, TWAN, OCLT, RCAR, ECAR, or TCAM, TSNI) give the same code as below;
//   - other forms and places of the default and EndTag cases give the same code or lose the shared tails.
//   Wanted order of the start blocks, in the numbers of the bbro dump of this file: 12 (body of -2) in front of 29 (body of
//   PNID), and 84 (tests of PSKI) in front of 65, all others as they are. A replay of the heap does not reach it with up to four
//   changed frequencies, nor with two insertions moved, added or left out. So the graph of blocks differs somewhere.
// Round 20, two attempts (11 and 16 forms) and one replay, no gain. One common factor on all frequencies, from 0.02 to 4, leaves
//   at least the same 7 wrong pairs, so a hidden loop that only scales the function is not the cause. Loops that GCC unrolls
//   completely in LVL, CASH, EndTag and default, and memcpy for the key, give the same code; in the main loop or for the key
//   they change the size or the registers. The loop test in a helper ("return a || b") gives 2,080 to 2,096 bytes, the test
//   of DFV in such a helper the same code.
// Round 31 (w04, three attempts of 46, 48 and 49 variants, read in Ghidra), no gain. 1: values that are read from a block and
//   never used ("if (valid) x = block.value"), in the cases with a value, alone or together with PNID: the same code. 2: the
//   bodies of -3, -2 and DFV as in LoadAndApply (size, copy of the key, a flag for the encryption, four forms of DFV's test):
//   the same code, or 105 words with the size in one variable. 3: AMMO with its own copy of the read of PPOS, with PPOS at 16
//   places: 2,116 to 2,232 bytes, so AMMO does fall through into PPOS. AMMO without the assignment gives the same code.
// Round 36 (w04, two attempts of 5 forms each, read in Ghidra), no gain. Of the 519 instructions 500 agree in order. The other 19
//   are the same 19 in another place (4 of PNID, 15 of the tests of PPOS and PSKI); the remaining words are branches and literal
//   addresses. So no register, string or SSA name is open, only the order of blocks. 1: the cases that drop their value read through
//   an inline member template, for the integers, the strings, all types, or all but the integers: the same code. 2: LVL and CASH
//   through an inline member with the value as an output: the same code, or 2,084 bytes with separate returns.
// Round 37 (w04, two attempts, read in Ghidra), no gain. 1: members that are expanded late for -2 and -3, with an early return, and
//   for DFV. DFV gives the same code, -2 gives 2,080 bytes, -3 gives 133 words. 2: the whole switch in one member, with "valid" or with
//   returns: GCC does not expand it, and with raised limits (a diagnosis) it gives 2,096 and 2,100 bytes. A replay over all blocks, hot
//   and cold, leaves one wrong pair for -2 in front of PNID with one or two changed frequencies; three, and PSKI, were not finished.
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
            case 0x52455645 /* REVE */: {
                BlockBool block;
                valid = ReadBlock(block);
                break;
            }
            case -2: {
                BlockHeader block;
                valid = ReadBlock(block);
                if (valid)
                    Decrypt(buffer.getCurrent(), buffer.getRemaining(), block.unknown_10, 0);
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
            case 0x4c564c20 /* LVL  */: {
                BlockInt block;
                valid = ReadBlock(block);
                if (valid)
                    level = block.value;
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
            case 0x46414f47 /* FAOG */: {
                BlockString block;
                valid = ReadBlock(block);
                glot::GetDeviceUDID();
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
            case 0x42434f4c /* BCOL */: {
                BlockInt block;
                valid = ReadBlock(block);
                break;
            }
            case 0x43434f4c /* CCOL */: {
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
            case 0x53544154 /* STAT */: {
                BlockIntPair block;
                valid = ReadBlock(block);
                break;
            }
            case 0x504e4944 /* PNID */: {
                BlockInt block;
                valid = ReadBlock(block);
                break;
            }
            case -1:
            case 0x544d4f54 /* TMOT */:
            case 0x5448454c /* THEL */:
            case 0x534b4950 /* SKIP */:
            case 0x54434f56 /* TCOV */: {
                BlockInt block;
                valid = ReadBlock(block);
                break;
            }
            case 0x43415348 /* CASH */: {
                BlockInt block;
                valid = ReadBlock(block);
                if (valid)
                    cash = block.value;
                break;
            }
            case 0x5045474f /* PEGO */: {
                BlockString block;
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
