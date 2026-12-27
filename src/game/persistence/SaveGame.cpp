// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fstack-protector
// Adapted from gangstar-mv-decomp, src/game/persistence/SaveGame.cpp. Rio adds
// the weapon slot, jump, custom and skill blocks, the time logs and the check of
// the device identifier.
extern "C" {
int memcmp(const void *left, const void *right, unsigned int size);
unsigned int strlen(const char *text);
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

struct _Bit_reference {
    _Bit_reference(unsigned long *word, unsigned long mask) : word(word), mask(mask) {}
    _Bit_reference &operator=(bool value)
    {
        if (value)
            *word |= mask;
        else
            *word &= ~mask;
        return *this;
    }

    unsigned long *word;
    unsigned long mask;
};

struct _Bit_iterator_base {
    void _M_bump_up()
    {
        if (offset++ == 31) {
            offset = 0;
            ++word;
        }
    }
    bool operator==(const _Bit_iterator_base &other) const { return word == other.word && offset == other.offset; }
    bool operator!=(const _Bit_iterator_base &other) const { return !(*this == other); }

    unsigned long *word;
    unsigned int offset;
};

struct _Bit_iterator : _Bit_iterator_base {
    _Bit_reference operator*() const { return _Bit_reference(word, 1UL << offset); }
    _Bit_iterator &operator++()
    {
        _M_bump_up();
        return *this;
    }
    _Bit_iterator operator++(int)
    {
        _Bit_iterator old = *this;
        _M_bump_up();
        return old;
    }
};

template <class T, class Allocator> class vector;

template <class Allocator> class vector<bool, Allocator> {
public:
    typedef _Bit_iterator iterator;

    _Bit_iterator begin() const { return first; }
    _Bit_iterator end() const { return last; }

private:
    _Bit_iterator first;
    _Bit_iterator last;
    unsigned long *capacityEnd;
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
    static void Delete(const char *name, int flags);

private:
    unsigned int unknown_08[8];
    char path[1024]; // position taken from Miami
    unsigned int unknown_428[85];
};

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

SaveGame::SaveGame()
{
    InitEncryptionKey();
}

SaveGame::~SaveGame()
{
}

void SaveGame::SampleObject(LevelObject *)
{
}

// Writes the value to TimeLog.sav, or reads it back.
bool SaveGame::TimeLauchGame(bool save, unsigned int &value)
{
    if (save) {
        FileStream file("TimeLog.sav", 176);
        if (!file.IsValid())
            return false;
        DataStream stream(file, DataStream::LittleEndian);
        SetDataStream(&stream);
        BlockInt block;
        block.id = 1;
        block.value = value;
        WriteBlock(block);
        SetDataStream(0);
        file.Close();
    } else {
        FileStream file("TimeLog.sav", 129);
        if (!file.IsValid())
            return false;
        DataStream stream(file, DataStream::LittleEndian);
        SetDataStream(&stream);
        value = 0;
        if (file.Size() > 0) {
            BlockInt block;
            ReadBlock(block);
            value = block.value;
        }
        SetDataStream(0);
        file.Close();
    }
    return true;
}

// Writes the value to DateLog.sav, or reads it back.
bool SaveGame::DateLaunchGame(bool save, long &value)
{
    if (save) {
        FileStream file("DateLog.sav", 176);
        if (!file.IsValid())
            return false;
        DataStream stream(file, DataStream::LittleEndian);
        SetDataStream(&stream);
        BlockTime block;
        block.id = 1;
        block.value = value;
        WriteBlock(block);
        SetDataStream(0);
        file.Close();
    } else {
        FileStream file("DateLog.sav", 129);
        if (!file.IsValid())
            return false;
        DataStream stream(file, DataStream::LittleEndian);
        SetDataStream(&stream);
        value = 0;
        if (file.Size() > 0) {
            BlockTime block;
            ReadBlock(block);
            value = block.value;
        }
        SetDataStream(0);
        file.Close();
    }
    return true;
}

// Writes the value to DateResumeLog.sav, or reads it back.
bool SaveGame::DateResumeGame(bool save, long &value)
{
    if (save) {
        FileStream file("DateResumeLog.sav", 176);
        if (!file.IsValid())
            return false;
        DataStream stream(file, DataStream::LittleEndian);
        SetDataStream(&stream);
        BlockTime block;
        block.id = 1;
        block.value = value;
        WriteBlock(block);
        SetDataStream(0);
        file.Close();
    } else {
        FileStream file("DateResumeLog.sav", 129);
        if (!file.IsValid())
            return false;
        DataStream stream(file, DataStream::LittleEndian);
        SetDataStream(&stream);
        value = 0;
        if (file.Size() > 0) {
            BlockTime block;
            ReadBlock(block);
            value = block.value;
        }
        SetDataStream(0);
        file.Close();
    }
    return true;
}

char *SaveGame::GetDefaultFilename()
{
    static char name[] = "Gangstar3.sav";
    return name;
}

char *SaveGame::GetDefaultScriptsFilename()
{
    static char name[] = "Missions.sav";
    return name;
}

bool SaveGame::Exists()
{
    FileStream game(GetDefaultFilename(), 129);
    bool open = game.IsOpen();
    FileStream scripts(GetDefaultScriptsFilename(), 129);
    open &= scripts.IsOpen();
    return open;
}

MiniSave *SaveGame::GetMiniSave()
{
    return &minisave;
}

bool SaveGame::MiniSaveExists() const
{
    return minisave.valid;
}

int SaveGame::MiniSaveCurrentMissionID() const
{
    return minisave.missionState;
}

void SaveGame::MiniSaveSave(Script *script, Mission *mission)
{
    minisave.position = Player::s_player->getPosition();
    minisave.rotation = Player::s_player->getRotation();
    minisave.script = script;
    minisave.scriptState = script->state;
    minisave.mission = mission;
    minisave.missionState = mission->state;
    minisave.valid = true;
}

// Returns the player to the checkpoint and restarts its mission and script.
bool SaveGame::MiniSaveLoad()
{
    if (!minisave.valid)
        return false;
    ScriptManager::getInstance()->freezeRunningScripts(0, Player::ContextAny, -1);
    Player::s_player->reparentToWorld(true);
    Player::s_player->setPosition(minisave.position);
    Player::s_player->setRotation(minisave.rotation);
    minisave.mission->state = minisave.missionState;
    minisave.mission->unknown_28 = minisave.mission->unknown_a8 = -1;
    minisave.mission->startSilent(minisave.missionState);
    minisave.script->state = minisave.scriptState;
    Script *script = minisave.script;
    script->run();
    script->update(0);
    return minisave.valid;
}

void SaveGame::MiniSaveErase()
{
    minisave.valid = false;
}

void SaveGame::BlockWeapon::Read(DataStream *stream)
{
    Block::Read(stream);
    weaponId = stream->ReadInt();
    clipSize = stream->ReadInt();
    clip = stream->ReadInt();
    context = stream->ReadInt();
    locked = stream->ReadByte();
}

void SaveGame::BlockWeapon::Write(DataStream *stream) const
{
    Block::Write(stream);
    stream->WriteInt(weaponId);
    stream->WriteInt(clipSize);
    stream->WriteInt(clip);
    stream->WriteInt(context);
    stream->WriteByte(locked);
}

int SaveGame::BlockWeapon::Size() const
{
    return Block::Size() + 17;
}

void SaveGame::BlockWeaponEquip::Read(DataStream *stream)
{
    Block::Read(stream);
    unknown_0c = stream->ReadInt();
    unknown_10 = stream->ReadByte();
    unknown_11 = stream->ReadByte();
}

void SaveGame::BlockWeaponEquip::Write(DataStream *stream) const
{
    Block::Write(stream);
    stream->WriteInt(unknown_0c);
    stream->WriteByte(unknown_10);
    stream->WriteByte(unknown_11);
}

int SaveGame::BlockWeaponEquip::Size() const
{
    return Block::Size() + 6;
}

void SaveGame::BlockAmmo::Read(DataStream *stream)
{
    Block::Read(stream);
    type = stream->ReadInt();
    context = stream->ReadInt();
    count = stream->ReadInt();
}

void SaveGame::BlockAmmo::Write(DataStream *stream) const
{
    Block::Write(stream);
    stream->WriteInt(type);
    stream->WriteInt(context);
    stream->WriteInt(count);
}

int SaveGame::BlockAmmo::Size() const
{
    return Block::Size() + 12;
}

void SaveGame::BlockJump::Read(DataStream *stream)
{
    Block::Read(stream);
    unknown_0c = stream->ReadInt();
    unknown_10 = stream->ReadByte();
}

void SaveGame::BlockJump::Write(DataStream *stream) const
{
    Block::Write(stream);
    stream->WriteInt(unknown_0c);
    stream->WriteByte(unknown_10);
}

int SaveGame::BlockJump::Size() const
{
    return Block::Size() + 5;
}

void SaveGame::BlockV3D::Read(DataStream *stream)
{
    Block::Read(stream);
    x = stream->ReadFloat();
    y = stream->ReadFloat();
    z = stream->ReadFloat();
}

void SaveGame::BlockV3D::Write(DataStream *stream) const
{
    Block::Write(stream);
    stream->WriteFloat(x);
    stream->WriteFloat(y);
    stream->WriteFloat(z);
}

int SaveGame::BlockV3D::Size() const
{
    return Block::Size() + 12;
}

void SaveGame::BlockCustoms::Read(DataStream *stream)
{
    Block::Read(stream);
    unknown_0c = stream->ReadInt();
    unknown_10 = stream->ReadInt();
    unknown_14 = stream->ReadInt();
}

void SaveGame::BlockCustoms::Write(DataStream *stream) const
{
    Block::Write(stream);
    stream->WriteInt(unknown_0c);
    stream->WriteInt(unknown_10);
    stream->WriteInt(unknown_14);
}

int SaveGame::BlockCustoms::Size() const
{
    return Block::Size() + 12;
}

void SaveGame::BlockSkills::Read(DataStream *stream)
{
    Block::Read(stream);
    unknown_20 = stream->ReadInt();
    unknown_1c = stream->ReadInt();
    unknown_0c = stream->ReadInt();
    unknown_10 = stream->ReadInt();
    unknown_14 = stream->ReadInt();
    unknown_18 = stream->ReadInt();
}

void SaveGame::BlockSkills::Write(DataStream *stream) const
{
    Block::Write(stream);
    stream->WriteInt(unknown_20);
    stream->WriteInt(unknown_1c);
    stream->WriteInt(unknown_0c);
    stream->WriteInt(unknown_10);
    stream->WriteInt(unknown_14);
    stream->WriteInt(unknown_18);
}

int SaveGame::BlockSkills::Size() const
{
    return Block::Size() + 24;
}

// The digest is computed but not compared with the saved identifier.
void SaveGame::CheckDeviceId(GameString deviceId)
{
    std::string identifier = getDeviceIdentifier();
    GameString digest = md5(identifier.c_str());
}

// Marks every collectible as not taken.
void SaveGame::ResetCollectibles()
{
    for (BitVector::iterator it = s_ballCollectibleSwitch.begin(); it != s_ballCollectibleSwitch.end(); it++)
        *it = true;
    for (BitVector::iterator it = s_carCollectibleSwitch.begin(); it != s_carCollectibleSwitch.end(); it++)
        *it = true;
    for (BitVector::iterator it = s_cashCollectibleSwitch.begin(); it != s_cashCollectibleSwitch.end(); it++)
        *it = true;
    for (BitVector::iterator it = s_parrotCollectibleSwitch.begin(); it != s_parrotCollectibleSwitch.end(); it++)
        *it = true;
}

// Reads the device identifier from the default save file. Returns whether the
// file holds one. The names of the two unknown tags are open.
bool SaveGame::GetDeviceId(BlockString &deviceId)
{
    FileStream file(GetDefaultFilename(), 129);
    if (!file.IsValid())
        return false;
    DataStream stream(file, DataStream::LittleEndian);
    SetDataStream(&stream);
    Block header;
    bool found = false;
    bool valid = true;
    bool finished = false;
    while (!finished && valid && PeekBlock(header) && !found) {
        switch (header.id) {
        case EndTag:
            finished = true;
            break;
        case DeviceIdTag:
            valid = ReadBlock(deviceId);
            if (valid)
                found = true;
            else
                deviceId.value = "";
            break;
        case UnknownTag_46414f47:
            valid = ReadBlock(deviceId);
            if (valid)
                found = true;
            else
                deviceId.value = "";
            break;
        case UnknownTag_5045474f: {
            BlockString block;
            valid = ReadBlock(block);
            break;
        }
        default: {
            BlockInt block;
            valid = ReadBlock(block);
            break;
        }
        }
    }
    SetDataStream(0);
    file.Close();
    return found;
}
