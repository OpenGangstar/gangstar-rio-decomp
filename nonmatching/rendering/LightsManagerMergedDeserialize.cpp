// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fstack-protector -finline-limit=300 --param inline-unit-growth=0 --param large-unit-insns=5750 -Ibuild/ndk-headers/libstdcxx -Ibuild/ndk-headers/libstdcxx-arm -Ibuild/ndk-headers/bionic
//
// LightsManager::deserialize with its neighbours of retail's file (0x50df40 to 0x5126dc), built with the library's own <string>
// and <vector> from build/ndk-headers, which are not in the repository.
//
// Does not match yet: 2,196 bytes, retail 2,192. The expanded calls, the blocks and their order agree with retail. What is left
// are the stack slots of the allocator temporaries (retail has separate slots for the leaked copy in push_back() and shares
// the first one with the leaked copy of lines[i]; here it is the other way round) and the operand order of two comparisons.
//
// The two parameters are fitted. They stand for the size of retail's file: classes that do not belong together (SpawnZoneTweaker,
// DelayedSpawnTask, the animator trees) have their shared copies in the same region, so the file probably included many
// sources, and GCC's limit for the growth of a file was used up. Only the product of the two matters. Below 3,500 and above 6,500
// most functions differ; from 5,600 to 6,100 deserialize keeps the same bytes. At 5,750, 12 functions match, among them
// LightZoneInfo::addLight (772 bytes), which has no matching source in src/game.
//
// Round 17, two attempts. The first changed only the flags (40 values). The second changed the source: named strings, a
// nested condition, copies of the line, other loop conditions. Only an unsigned index in the last loop changes the slots (2,188
// bytes). The signed index is kept until a form matches.
//
// Round 18, six attempts, none adopted. The additional instruction computes the address of the allocator of the leaked copy of
// lines[i] again, so it follows from the stack slots and is not a separate cause. The slots go down in the order of the
// declaration numbers, and these follow the order in which GCC expands the calls that hold the temporaries:
//     retail: prefix copy, reserve(), push_back(), the two of _M_grab() in _M_insert_aux(), lines[i]
//     here:   prefix copy, lines[i], reserve(), the two of _M_grab() in _M_insert_aux(), push_back()
// Here the early pass expands the copy constructor of the string in this function, so lines[i] comes before the late expansions.
// Retail's order fits a late expansion of that copy, probably because its file has more callers of the constructor.
// - Without -fno-unit-at-a-time push_back() comes before _M_grab() as in retail (2,200 bytes, fewer different lines), but the two
//   of _M_grab() are exchanged and lines[i] stays second.
// - An explicit instance of the copy constructor leaves it as a call (2,004 to 2,836 bytes, limits from 4,750 to 8,200). An "extern
//   template" of it hides its body. Instances of push_back(), _M_grab() and _M_allocate() change nothing; those of _M_insert_aux(),
//   append(), reserve(), operator+ and construct() are worse.
// - -fno-early-inlining gives 812 to 2,364 bytes. TimedValues::serialize as one more user of string vectors changes nothing.
// - at(), begin() + i, a named reference, append() or += in place of operator+ and insert() do not move lines[i].
//
// Round 25, six attempts (32, 22, 20, 3, 35 and 32 variants): deserialize() has retail's 2,192 bytes in this file now. It is still a draft,
// because nine neighbours in this file do not match and because the file needs the library headers, which are not in the repository.
// What gave the match:
// - the string of lines[i] is copied in a helper that GCC expands late, which puts its allocator behind the others as in retail;
// - the sum of prefix and line is added in such a helper too, which turns the two comparisons;
// - -fno-unit-at-a-time is gone, which exchanges the two allocators of _M_grab();
// - "if (text) delete text;" in place of operator delete(text). GCC removes the test, but it moves the stack slot of text.
// getLine() and addLine() are inferred, and "used" on them is a stand-in for the late expansion. Each of the two is needed.
// Without getLine() the function has 2,204 bytes.
// Not enough: the same source with src/game/rendering/LightZoneInfoLibrary.h (2,144 bytes, other limits are worse; with getLine() only
// one limit was tried, 2,148 bytes). This file cut down to deserialize() alone gives 1,844 bytes or less with limits from 600 to
// 6,500, but by mistake that search ran without getLine(), so it has to be repeated with it.
//
// Round 26: deserialize() matches now in src/game/rendering/LightsManagerDeserialize.cpp with declarations of its own, without the library
// headers. This file stays as the reference and for its other functions.

#include <string>
#include <vector>
#include <stdio.h>
#include <string.h>

void *CustomAlloc(size_t size, const char *file, int line, int hint);

void *CustomAlloc(unsigned int size);
void CustomFree(void *pointer, int pool);

template <class T> class GameAllocator : public std::allocator<T> {
public:
    template <class U> struct rebind {
        typedef GameAllocator<U> other;
    };

    GameAllocator() throw() {}
    GameAllocator(const GameAllocator &other) throw() : std::allocator<T>(other) {}
    template <class U> GameAllocator(const GameAllocator<U> &) throw() {}

    T *allocate(size_t count, const void * = 0) { return static_cast<T *>(CustomAlloc(count * sizeof(T))); }
    void deallocate(T *memory, size_t) { CustomFree(memory, 0); }
};

typedef std::basic_string<char, std::char_traits<char>, GameAllocator<char> > GameString;

namespace glf {

class Console {
public:
    static void Println(const char *format, ...);
};

}

namespace glitch {

namespace core {

template<class T> class vector3d {
public:
    vector3d() : X(0), Y(0), Z(0) {}
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    vector3d(const vector3d &other) : X(other.X), Y(other.Y), Z(other.Z) {}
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

template<class T> class vector4d;

template<class T> void heapsort(T *elements, int count);

}

namespace video {

class SColor;

}

}

class DataStream;
class ZonePostEffectsParam;
class SpecValues;

struct LightValues {
    LightValues();

    bool enabled; // name inferred
    int first;
    int second;
    int third;
    glitch::core::vector3d<float> position;
};

struct CubeMapValues {
    int unknown_00[5];
};

struct SkyBoxColors {
    int unknown_00[14];
};

struct ZoneColor {
    int unknown_00[4];
};

struct ZoneEffects {
    int unknown_00[7];
};

// Settings of the zone for one time of the day.
struct TimedValues {
    TimedValues();
    void serialize(DataStream &stream, std::vector<GameString> names);
    void deserialize(DataStream &stream, int version);
    void copyParams(TimedValues &other);
#if 0
    TimedValues &operator=(const TimedValues &other); // generated by the compiler in retail
#endif
#if 0
    TimedValues(const TimedValues &other);
#endif

    int hour; // both names inferred
    long long time;
    std::vector<LightValues> lights;
    bool unknown_1c;
    int unknown_20;
    ZoneColor unknown_24;
    float unknown_34;
    float unknown_38;
    float unknown_3c;
    float unknown_40;
    float unknown_44;
    float unknown_48;
    float unknown_4c;
    float unknown_50;
    float unknown_54;
    float unknown_58;
    float unknown_5c;
    float unknown_60;
    float unknown_64;
    float unknown_68;
    SkyBoxColors skyBox;
    CubeMapValues cubeMap;
    ZoneEffects unknown_b8;
};

class LightZoneInfo {
public:
    LightZoneInfo();
    LightZoneInfo(const LightZoneInfo &other);

    bool serialize(GameString &file);
    void deserialize(GameString file);
    void addLight(std::string name);
    void renameLight(int index, std::string name);
    void deleteLight(int index);
    int addTime(int hour);
    int getIdFromName(GameString name);
    int removeTime(int index);

    ~LightZoneInfo();

    int unknown_00;
    GameString name;
    bool unknown_08;
    std::vector<GameString> lightNames;
    std::vector<TimedValues> times;
    bool unknown_24;
};


class Stream {
public:
    Stream();
    virtual ~Stream() {}
    virtual void Close();
    virtual int Read(void *destination, int size) = 0;
    virtual int Write(const void *source, int size) = 0;
    virtual void Seek(int offset, int origin) = 0;
    virtual int Tell() const = 0;
    virtual void Write(Stream &source, int size);
    virtual int Peek(void *destination, int size);

    bool isOpened() const { return isOpen; }

protected:
    bool isOpen;
};

class FileStream : public Stream {
public:
    FileStream(const char *name, int flags);
    virtual ~FileStream();
    virtual void Close();
    virtual int Read(void *destination, int size);
    virtual int Write(const void *source, int size);
    virtual void Seek(int offset, int origin);
    virtual int Tell() const;
    int Size();

private:
    unsigned char unknown_08[1396];
};

class DataStream : public Stream {
public:
    enum endian { LittleEndian = 0, BigEndian = 1 };

    DataStream(Stream &stream, endian order);
    virtual ~DataStream() {}
    virtual int Read(void *destination, int size);
    virtual int Write(const void *source, int size);
    virtual void Seek(int offset, int origin);
    virtual int Tell() const;

    bool ReadBoolean();
    signed char ReadByte();
    short ReadShort();
    void ReadStringShortSize(GameString &text);
    void WriteBoolean(bool value);
    void WriteByte(int value);
    void WriteShort(int value);
    void WriteUTF(const char *text);

private:
    int unknown_08[2];
};



LightZoneInfo::LightZoneInfo() : unknown_08(false)
{
}

bool LightZoneInfo::serialize(GameString &file)
{
    if (unknown_24)
        return false;
    file += name;
    file += ".lzb";
    FileStream output(file.c_str(), 50);
    DataStream stream(output, DataStream::LittleEndian);
    stream.WriteShort(10);
    stream.WriteBoolean(unknown_08);
    stream.WriteByte(times.size());
    for (int i = 0; i < times.size(); ++i)
        times[i].serialize(stream, lightNames);
    stream.WriteUTF(name.c_str());
    stream.WriteByte(0);
    int count = 0;
    for (int i = 0; i < lightNames.size(); ++i) {
        if (lightNames[i] != "DELETED")
            ++count;
    }
    stream.WriteByte(count);
    for (int i = 0; i < lightNames.size(); ++i) {
        if (lightNames[i] != "DELETED") {
            stream.WriteUTF(lightNames[i].c_str());
            stream.WriteByte(0);
        }
    }
    stream.Close();
    output.Close();
    return true;
}

void LightZoneInfo::deserialize(GameString file)
{
    FileStream input(file.c_str(), 1);
    if (!input.isOpened())
        return;
    DataStream stream(input, DataStream::LittleEndian);
    const int version = stream.ReadShort();
    unknown_08 = stream.ReadBoolean();
    times.resize(stream.ReadByte());
    for (int i = 0; i < times.size(); ++i)
        times[i].deserialize(stream, version);
    stream.ReadStringShortSize(name);
    lightNames.resize(stream.ReadByte());
    for (int i = 0; i < lightNames.size(); ++i)
        stream.ReadStringShortSize(lightNames[i]);
}

void LightZoneInfo::addLight(std::string name)
{
    GameString newName(name.c_str());
    if (newName.empty()) {
        glf::Console::Println("Light Name is empty, make sure to press \"enter\" on the name field before pressing the "
                              "create button\n");
        return;
    }
    for (int i = 0; static_cast<unsigned int>(i) < lightNames.size(); ++i) {
        if (lightNames[i] == newName) {
            glf::Console::Println("Light Name is a duplicate, Light not Created!\n");
            return;
        }
    }
    lightNames.push_back(newName);
    for (int i = 0; static_cast<unsigned int>(i) < times.size(); ++i)
        times[i].lights.push_back(LightValues());
}


void LightZoneInfo::renameLight(int index, std::string name)
{
    GameString newName(name.c_str());
    if (newName.empty()) {
        glf::Console::Println("Light Name is empty, make sure to press \"enter\" on the name field before pressing the "
                              "rename button\n");
        return;
    }
    for (int i = 0; static_cast<unsigned int>(i) < lightNames.size(); ++i) {
        if (lightNames[i] == newName) {
            glf::Console::Println("Light Name is a duplicate, Light not renamed!\n");
            return;
        }
    }
    lightNames[index] = newName;
}


void LightZoneInfo::deleteLight(int index)
{
    lightNames[index] = "DELETED";
}

class DayTime {
public:
    static const int OneDay;
};

int LightZoneInfo::addTime(int hour)
{
    const unsigned int count = times.size();
    for (int i = 0; i < count; ++i) {
        if (times[i].hour == hour) {
            glf::Console::Println("Light timing already for hour %d!\n", hour);
            return i;
        }
    }
    times.push_back(TimedValues());
    times[count].hour = hour;
    times[count].time = hour * DayTime::OneDay;
    times[count].lights.resize(lightNames.size());
    if (times.size() > 1)
        glitch::core::heapsort(&times[0], times.size());
    int index = count;
    for (int i = 0; i < times.size(); ++i) {
        if (times[i].hour == hour) {
            index = i;
            break;
        }
    }
    if (times.size() > 1) {
        if (index == 0)
            times[index].copyParams(times[index + 1]);
        else
            times[index].copyParams(times[index - 1]);
    }
    return index;
}


int LightZoneInfo::removeTime(int index)
{
    times[index].hour = 24;
    if (times.size() > 1)
        glitch::core::heapsort(&times[0], times.size());
    times.resize(times.size() - 1);
    if (static_cast<unsigned int>(index) >= times.size())
        index = times.size() - 1;
    return index;
}


int LightZoneInfo::getIdFromName(GameString name)
{
    for (int i = 0; static_cast<unsigned int>(i) < lightNames.size(); ++i) {
        if (lightNames[i] == name)
            return i;
    }
    return -1;
}


inline void *operator new[](size_t size, const char *file, int line) { return CustomAlloc(size, file, line, 2); }
inline void *operator new(size_t size, const char *file, int line) { return CustomAlloc(size, file, line, 2); }

class LightsManager {
public:
    static LightsManager *GetInstance();
    LightsManager();
    ~LightsManager();
    void serialize();
    void deserialize();
    void createNewLightZone(std::string name);
    void renameLightZone(int index, std::string name);
    LightZoneInfo *getLightZone(GameString name);

    static LightsManager *s_manager;

private:
    std::vector<LightZoneInfo> zones;
    bool unknown_0c;
    float unknown_10;
};

LightsManager *LightsManager::GetInstance()
{
    if (!s_manager)
        s_manager = new ("e:\\HRP\\GangstarRio\\project_vs2008/../sources_spec/Game/Lights/LightsManager.cpp", 1209) LightsManager();
    return s_manager;
}

LightsManager::LightsManager() : unknown_0c(false), unknown_10(0.0f) { deserialize(); }

LightsManager::~LightsManager()
{
    if (s_manager) {
        delete s_manager;
        s_manager = 0;
    }
}


void LightsManager::serialize()
{
    FileStream file("LightZones.lzl", 50);
    GameString text;
    for (int i = 0; static_cast<unsigned int>(i) < zones.size(); ++i) {
        text = "";
        if (zones[i].serialize(text)) {
            file.Write(text.data(), text.size());
            file.Write("\n", 1);
        }
    }
}

__attribute__((used)) static inline GameString getLine(const std::vector<GameString> &lines, int index) { return lines[index]; }
__attribute__((used)) static inline void addLine(std::vector<GameString> &lines, const GameString &prefix, const char *line) { lines.push_back(prefix + GameString(line)); }
void LightsManager::deserialize()
{
    std::vector<GameString> files;
    files.push_back("./LightZones.lzl");
    std::vector<GameString> lines;
    char *text = 0;
    for (int i = 0; static_cast<unsigned int>(i) < files.size(); ++i) {
        FileStream file(files[i].c_str(), 1);
        if (file.isOpened()) {
            const int size = file.Size();
            text = new ("e:\\HRP\\GangstarRio\\project_vs2008/../sources_spec/Game/Lights/LightsManager.cpp", 1266) char[size + 1];
            text[size] = '\0';
            file.Read(text, size);
            file.Close();
            break;
        }
    }
    if (!text)
        return;

    char *line = strtok(text, "\n");
    GameString prefix("./");
    while (line) {
        const size_t length = __builtin_strlen(line);
        if (line[length - 1] == '\r')
            line[length - 1] = '\0';
addLine(lines, prefix, line);
        line = strtok(0, "\n");
    }
    if (text)
        delete text;
    zones.resize(lines.size());
for (int i = 0; static_cast<unsigned int>(i) < lines.size(); ++i) {
zones[i].deserialize(getLine(lines, i));
zones[i].unknown_24 = false;
}
}

void LightsManager::createNewLightZone(std::string name)
{
    GameString newName(name.data());
    if (newName.size() == 0) {
        glf::Console::Println("Zone Name is empty, make sure to press \"enter\" on the name field before pressing the create button\n");
        return;
    }
    for (int i = 0; zones.size() > static_cast<unsigned int>(i); ++i) {
        if (zones[i].name == newName) {
            glf::Console::Println("Zone Name is a duplicate, Light Zone not Created!\n");
            return;
        }
    }
    const unsigned int count = zones.size();
    zones.push_back(LightZoneInfo());
    zones[count].name = newName;
    zones[count].unknown_24 = false;
}

void LightsManager::renameLightZone(int index, std::string name)
{
    GameString newName(name.data());
    if (newName.size() == 0) {
        glf::Console::Println("Zone Name is empty, make sure to press \"enter\" on the name field before pressing the rename button\n");
        return;
    }
    for (int i = 0; zones.size() > static_cast<unsigned int>(i); ++i) {
        if (zones[i].name == newName) {
            glf::Console::Println("Zone Name is a duplicate, Light Zone not Renamed!\n");
            return;
        }
    }
    zones[index].name = newName;
}

LightZoneInfo *LightsManager::getLightZone(GameString name)
{
    for (int i = 0; static_cast<unsigned int>(i) < zones.size(); ++i)
        if (zones[i].name == name)
            return &zones[i];
    return 0;
}
