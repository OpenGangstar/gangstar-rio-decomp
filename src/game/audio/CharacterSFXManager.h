#ifndef GAME_AUDIO_CHARACTERSFXMANAGER_H
#define GAME_AUDIO_CHARACTERSFXMANAGER_H

// Members without a retail symbol are named after their use.
#include <stddef.h>

extern "C" size_t strlen(const char *text);
extern "C" int memcmp(const void *left, const void *right, size_t size);
extern "C" long lrand48();

void *CustomAlloc(unsigned int size, const char *file, int line, int category);
inline void *operator new(size_t size, const char *file, int line, int category)
{
    return CustomAlloc(size, file, line, category);
}
inline void *operator new[](size_t size, const char *file, int line, int category)
{
    return CustomAlloc(size, file, line, category);
}

#define SFX_MANAGER_FILE "e:\\HRP\\GangstarRio\\project_vs2008/../sources/IO/Audio/CharacterSFXManager.cpp"

namespace std {
template <class Char> struct char_traits;

// The parts of the copy-on-write string that are used here.
template <class Char, class Traits, class Allocator> class basic_string {
public:
    basic_string() : data(_Rep::empty()->text()) {}
    basic_string(const basic_string &other) : data(other.copy()) {}
    basic_string(const Char *text, const Allocator &allocator);
    basic_string &operator=(const Char *text);
    basic_string &operator=(const basic_string &other)
    {
        if (rep() != other.rep()) {
            const Allocator allocator = Allocator();
            Char *const text = other.rep()->_M_grab(allocator, Allocator());
            rep()->_M_dispose(allocator);
            data = text;
        }
        return *this;
    }
    bool empty() const { return size() == 0; }
    const Char *c_str() const { return data; }
    ~basic_string() { rep()->_M_dispose(Allocator()); }
    size_t size() const { return rep()->length; }
    int compare(const Char *other) const
    {
        const size_t length = size();
        const size_t otherLength = strlen(other);
        const size_t common = min(length, otherLength);
        int result = memcmp(data, other, common);
        if (!result)
            result = length - otherLength;
        return result;
    }

private:
    struct _Rep {
        static size_t _S_empty_rep_storage[];
        static _Rep *empty() { return reinterpret_cast<_Rep *>(&_S_empty_rep_storage); }
        Char *text() { return reinterpret_cast<Char *>(this + 1); }
        void _M_dispose(const Allocator &allocator);
        Char *_M_grab(const Allocator &left, const Allocator &right);

        size_t length;
        size_t capacity;
        int references;
    };

    Char *copy() const { return rep()->_M_grab(Allocator(), Allocator()); }
    static const size_t &min(const size_t &left, const size_t &right) { return right < left ? right : left; }
    _Rep *rep() const { return reinterpret_cast<_Rep *>(data) - 1; }

    Char *data;
};

template <class Char, class Traits, class Allocator>
inline bool operator==(const basic_string<Char, Traits, Allocator> &left, const Char *right)
{
    return left.compare(right) == 0;
}

template <class T, class Allocator> class vector {
public:
    vector() : first(0), last(0), storageEnd(0) {}
    size_t size() const;
    size_t inlineSize() const { return last - first; }
    void resize(size_t count); // Unnamed in retail.
    T &operator[](size_t index) { return first[index]; }

private:
    T *first;
    T *last;
    T *storageEnd;
};
} // namespace std

template <class T> class GameAllocator {
public:
    GameAllocator() {}
    GameAllocator(const GameAllocator &) {}
    ~GameAllocator() {}
};

typedef std::basic_string<char, std::char_traits<char>, GameAllocator<char> > GameString;
typedef std::vector<int, GameAllocator<int> > IntVector;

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
    int unknown_408[5];
    bool ownsBuffer;
};

class ResStream : public BufferStream {
public:
    ResStream(const char *name, int mode);
    virtual ~ResStream();

private:
    bool unknown_41d;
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
    int ReadInt();
    void ReadString(GameString &text);

private:
    Stream *stream;
    bool swapBytes;
};

namespace Structs {
class CharacterSoundFX {
public:
    CharacterSoundFX();
    ~CharacterSoundFX();
    void Read(DataStream &stream);

    // Sound labels, except for the name of the set.
    GameString unknown_00;
    GameString unknown_04;
    GameString unknown_08;
    GameString unknown_0c;
    GameString unknown_10;
    GameString unknown_14;
    GameString unknown_18;
    GameString unknown_1c;
    GameString unknown_20;
    GameString unknown_24;
    GameString unknown_28;
    GameString unknown_2c;
    GameString unknown_30;
    GameString unknown_34;
    GameString unknown_38;
    GameString unknown_3c;
    GameString unknown_40;
    GameString unknown_44;
    GameString unknown_48;
    GameString unknown_4c;
    GameString unknown_50;
    GameString unknown_54;
    GameString unknown_58;
    GameString unknown_5c;
    GameString unknown_60;
    GameString unknown_64;
    GameString unknown_68;
    GameString unknown_6c;
    GameString unknown_70;
    GameString unknown_74;
    GameString unknown_78;
    GameString unknown_7c;
    GameString unknown_80;
    GameString unknown_84;
    GameString unknown_88;
    GameString unknown_8c;
    GameString unknown_90;
    GameString unknown_94;
    GameString unknown_98;
    GameString unknown_9c;
    GameString unknown_a0;
    GameString unknown_a4;
    GameString unknown_a8;
    GameString unknown_ac;
    GameString unknown_b0;
    GameString unknown_b4;
    GameString unknown_b8;
    GameString unknown_bc;
    GameString unknown_c0;
    GameString unknown_c4;
    GameString unknown_c8;
    GameString unknown_cc;
    GameString unknown_d0;
    GameString unknown_d4;
    GameString unknown_d8;
    GameString unknown_dc;
    GameString unknown_e0;
    GameString unknown_e4;
    GameString unknown_e8;
    GameString unknown_ec;
    GameString unknown_f0;
    GameString unknown_f4;
    GameString unknown_f8;
    GameString unknown_fc;
    GameString unknown_100;
    GameString unknown_104;
    GameString name; // 0x108
    GameString unknown_10c;
    GameString unknown_110;
    GameString unknown_114;
    GameString unknown_118;
    GameString unknown_11c;
    GameString unknown_120;
    GameString unknown_124;
    GameString unknown_128;
    GameString unknown_12c;
    GameString unknown_130;
    GameString unknown_134;
    GameString unknown_138;
    GameString unknown_13c;
    GameString unknown_140;
    GameString unknown_144;
    GameString unknown_148;
    GameString unknown_14c;
    GameString unknown_150;
    GameString unknown_154;
    GameString unknown_158;
    GameString unknown_15c;
    GameString unknown_160;
    GameString unknown_164;
    GameString unknown_168;
    GameString unknown_16c;
    GameString unknown_170;
    GameString unknown_174;
};
} // namespace Structs

// Two texts that follow the sound sets in the file; their meaning is not established.
struct CommonSoundNames {
    GameString first;
    GameString second;
};

// Scripts that an animation starts at given times.
struct Timeline {
    IntVector times;
    IntVector scripts;
};

// The timelines count frames at 30 per second.
static const float MILLISECONDS_PER_FRAME = 1000.0f / 30.0f;

namespace glitch {
namespace core {
template <class T> class vector3d {
public:
    T X, Y, Z;
};
} // namespace core
} // namespace glitch

typedef glitch::core::vector3d<float> Vector3;

namespace vox {
enum EmitterExternState { EMITTER_STATE_0 };

class EmitterHandle {
public:
    EmitterHandle();
    ~EmitterHandle();

private:
    long long unknown_00[5];
};

typedef void (*EmitterCallback)(EmitterHandle &emitter, void *user, EmitterExternState state);
} // namespace vox

class SoundManager {
public:
    static SoundManager *getInstance();
    static bool isSuspended();
    vox::EmitterHandle playEx(const char *label, const Vector3 *position, bool loop, float gain, float fadeIn,
                              bool unknown, float pitch, vox::EmitterCallback callback);
    vox::EmitterHandle play(const char *label, const Vector3 &position)
    {
        if (isSuspended())
            return vox::EmitterHandle();
        StartingSound starting(this);
        return playEx(label, &position, false, 1.0f, 0.0f, true, 1.0f, 0);
    }

private:
    // Sets a flag of the manager while a sound starts.
    class StartingSound {
    public:
        explicit StartingSound(SoundManager *manager) : manager(manager) { manager->unknown_13c = true; }
        ~StartingSound() { manager->unknown_13c = false; }

    private:
        SoundManager *manager;
    };
    friend class StartingSound;

    unsigned char unknown_00[316];
    bool unknown_13c;
};

class Clock {
public:
    virtual void unknown_00();
    virtual void unknown_04();
    virtual void unknown_08();
    virtual void unknown_0c();
    virtual unsigned int getTime();
};

struct Device {
    int unknown_00[7];
    Clock *clock;
};

class Application {
public:
    static Application *s_application;

    unsigned char unknown_00[96956];
    unsigned int getTime() const { return device->clock->getTime(); }
    Device *device;
};

struct GameObjectType {
    int unknown_00[4];
    int category; // Meaning inferred.
    int unknown_14[9];
};

class GameObjectManager {
public:
    static GameObjectManager sGom;

    int unknown_00[4];
    GameObjectType *types;
};

class Vehicle {
public:
    int unknown_00[20];
    int typeIndex; // 0x50

    bool isBike() const { return GameObjectManager::sGom.types[typeIndex].category == 5 || typeIndex == 5; }
    bool isCar() const { return GameObjectManager::sGom.types[typeIndex].category == 4; }
};

class Flags {
public:
    bool has(unsigned long long mask) const { return (value & mask) == mask; }

private:
    unsigned long long value;
};

struct ObjectType {
    enum { FLAG_CHARACTER = 2 };

    int unknown_00[6];
    unsigned long long flags;
};

class Character {
public:
    virtual void unknown_v00();
    virtual void unknown_v04();
    virtual void unknown_v08();
    virtual void unknown_v0c();
    virtual void unknown_v10();
    virtual void unknown_v14();
    virtual void unknown_v18();
    virtual void unknown_v1c();
    virtual void unknown_v20();
    virtual void unknown_v24();
    virtual void unknown_v28();
    virtual void unknown_v2c();
    virtual void unknown_v30();
    virtual void unknown_v34();
    virtual void unknown_v38();
    virtual void unknown_v3c();
    virtual void unknown_v40();
    virtual void unknown_v44();
    virtual void unknown_v48();
    virtual void unknown_v4c();
    virtual void unknown_v50();
    virtual void unknown_v54();
    virtual void unknown_v58();
    virtual void unknown_v5c();
    virtual void unknown_v60();
    virtual void unknown_v64();
    virtual void unknown_v68();
    virtual Vector3 getPosition() const;
    virtual void unknown_v70();
    virtual void unknown_v74();
    virtual void unknown_v78();
    virtual void unknown_v7c();
    virtual void unknown_v80();
    virtual void unknown_v84();
    virtual void unknown_v88();
    virtual void unknown_v8c();
    virtual void unknown_v90();
    virtual void unknown_v94();
    virtual void unknown_v98();
    virtual void unknown_v9c();
    virtual void unknown_va0();
    virtual void unknown_va4();
    virtual void unknown_va8();
    virtual void unknown_vac();
    virtual void unknown_vb0();
    virtual void unknown_vb4();
    virtual void unknown_vb8();
    virtual void unknown_vbc();
    virtual void unknown_vc0();
    virtual void unknown_vc4();
    virtual void unknown_vc8();
    virtual void unknown_vcc();
    virtual void unknown_vd0();
    virtual void unknown_vd4();
    virtual void unknown_vd8();
    virtual void unknown_vdc();
    virtual void unknown_ve0();
    virtual void unknown_ve4();
    virtual void unknown_ve8();
    virtual void unknown_vec();
    virtual void unknown_vf0();
    virtual void unknown_vf4();
    virtual void unknown_vf8();
    virtual void unknown_vfc();
    virtual void unknown_v100();
    virtual void unknown_v104();
    virtual void unknown_v108();
    virtual void unknown_v10c();
    virtual void unknown_v110();
    virtual void unknown_v114();
    virtual void unknown_v118();
    virtual void unknown_v11c();
    virtual void unknown_v120();
    virtual void unknown_v124();
    virtual void unknown_v128();
    virtual void unknown_v12c();
    virtual void unknown_v130();
    virtual void unknown_v134();
    virtual void unknown_v138();
    virtual void unknown_v13c();
    virtual Vehicle *getVehicle();
    static const unsigned long long STATE_IN_VEHICLE = 0x100;

    bool isCurrentPlayer() const;
    bool isCharacter() const { return objectType()->flags & ObjectType::FLAG_CHARACTER; }
    bool isInAVehicle() const { return vehicle && unknown_8b8.has(STATE_IN_VEHICLE); }

    unsigned char unknown_04[1854];
    bool unknown_742;
    unsigned char unknown_743[249];
    Vehicle *stolenVehicle; // 0x83c
    unsigned char unknown_840[68];
    Vehicle *vehicle; // 0x884
    unsigned char unknown_888[48];
    Flags unknown_8b8;
    unsigned char unknown_8c0[60];
    int getSoundSet() const { return soundSet; }
    int soundSet; // 0x8fc
    unsigned char unknown_900[96];
    Character *speaker; // 0x960

    ObjectType *objectType() const { return *reinterpret_cast<ObjectType *const *>(&unknown_04[72]); }
};

class Player {
public:
    static Player *s_player;

    unsigned char unknown_00[1660];
    int level; // Meaning inferred.
};

extern unsigned int gLastSoundActionsIdleTime;
extern bool gDebugAllNPCsSound;

class Script {
public:
    enum eType { TYPE_2 = 2 };

    void updateAI();

    int unknown_00[6];
    Character *character;
};

class ScriptManager {
public:
    static ScriptManager *getInstance();
    Script *getScript(int index, Script::eType type) const;
};

class CharacterSFXManager {
public:
    CharacterSFXManager();
    ~CharacterSFXManager();
    static CharacterSFXManager *getInstance();
    static void deleteInstance();

    GameString getRandomSFX(int soundSet, int type) const;
    bool playSFX(Character *character, int type) const;
    int getSoundSet(const char *name) const;
    int randomExclude(int &index, int count) const;
    void triggerAnimationMapScript(Character *character, int animation, int previousTime, int time,
                                   bool isReversed) const;

private:
    static CharacterSFXManager *s_instance;

    int soundSetCount;
    Structs::CharacterSoundFX **soundSets;
    CommonSoundNames *commonNames;
    int timelineCount;
    Timeline **timelines;
};

#endif
