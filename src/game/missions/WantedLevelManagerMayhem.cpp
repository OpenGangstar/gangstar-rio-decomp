// FLAGS: -O3 -fno-strict-aliasing -fstack-protector
// Adapted from the matched Miami Vindication WantedLevelManager.cpp. Rio adds
// the mayhem bonus, the timer modifier, the wanted level range and the check
// for witnesses.
void *CustomAlloc(unsigned int size, const char *file, int line, int tag);
void CustomFree(void *memory, int tag);

inline void *operator new(unsigned int size, const char *file, int line, int tag)
{
    return CustomAlloc(size, file, line, tag);
}

inline void *operator new[](unsigned int size, const char *file, int line, int tag)
{
    return CustomAlloc(size, file, line, tag);
}

template <class T> class GameAllocator {
};

namespace __gnu_cxx {
template <class Iterator, class Container> class __normal_iterator {
public:
    explicit __normal_iterator(const Iterator &position) : current(position) {}

private:
    Iterator current;
};
}

namespace std {
// The part of libstdc++'s vector that this file uses.
template <class T, class Allocator> class vector {
public:
    typedef __gnu_cxx::__normal_iterator<T *, vector> iterator;

    vector() : start(0), finish(0), limit(0) {}
    ~vector()
    {
        if (start)
            CustomFree(start, 0);
    }
    unsigned int size() const { return finish - start; }
    bool empty() const { return start == finish; }
    T &operator[](unsigned int index) { return start[index]; }
    const T &operator[](unsigned int index) const { return start[index]; }
    void clear() { finish = start; }
    void resize(unsigned int count, T value = T())
    {
        if (count < size())
            finish = start + count;
        else
            _M_fill_insert(iterator(finish), count - size(), value);
    }

private:
    void _M_fill_insert(iterator position, unsigned int count, const T &value);

    T *start;
    T *finish;
    T *limit;
};
}

namespace glitch {
namespace core {
template <class T> struct vector3d {
    vector3d(const vector3d &other) : X(other.X), Y(other.Y), Z(other.Z) {}
    vector3d &operator=(const vector3d &other)
    {
        X = other.X;
        Y = other.Y;
        Z = other.Z;
        return *this;
    }
    vector3d() {}
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    vector3d operator-(const vector3d &other) const
    {
        return vector3d(X - other.X, Y - other.Y, Z - other.Z);
    }
    T getDistanceSQ(const vector3d &other) const
    {
        return vector3d(X - other.X, Y - other.Y, Z - other.Z).getLengthSQ();
    }
    T getLengthSQ() const { return X * X + Y * Y + Z * Z; }

    T X, Y, Z;
};
}
}

namespace vox {
class EmitterHandle {
public:
    ~EmitterHandle();

private:
    int unknown_00[10];
};
}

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
    int ReadInt();

private:
    Stream *stream;
    bool swapBytes;
};

namespace Structs {
// Points per wanted level, followed by the points for a crime seen by a witness.
struct MayhemAction {
    void Read(DataStream &data)
    {
        points.resize(data.ReadInt());
        for (int i = 0; i < points.size(); ++i)
            points[i] = data.ReadInt();
    }

    std::vector<int, GameAllocator<int> > points;
};
}

class WantedMeter {
public:
    void setLevel(int value)
    {
        if (static_cast<unsigned int>(value) <= 5)
            level = value;
    }

    unsigned char unknown_00[108];
    int level;
    int starWidth; // Name inferred.
    float intensity; // falls from one to zero while the player escapes
};

class CHudManager {
public:
    CHudManager();
    ~CHudManager();

    static CHudManager *getInstance(); // retail calls it from update()

    unsigned char unknown_00[240];
    WantedMeter *wantedMeter;
};

class AchievementManager {
public:
    static AchievementManager *getInstance()
    {
        static AchievementManager s_achievementManager;
        return &s_achievementManager;
    }
    void recordBadgesEscaped(int count);

private:
    int unknown_00;
};

class LevelObject {
public:
    // Only the position of GetPosition() in the virtual table is known.
    virtual void unknownSlot00();
    virtual void unknownSlot04();
    virtual void unknownSlot08();
    virtual void unknownSlot0c();
    virtual void unknownSlot10();
    virtual void unknownSlot14();
    virtual void unknownSlot18();
    virtual void unknownSlot1c();
    virtual void unknownSlot20();
    virtual void unknownSlot24();
    virtual void unknownSlot28();
    virtual void unknownSlot2c();
    virtual void unknownSlot30();
    virtual void unknownSlot34();
    virtual void unknownSlot38();
    virtual void unknownSlot3c();
    virtual void unknownSlot40();
    virtual void unknownSlot44();
    virtual void unknownSlot48();
    virtual void unknownSlot4c();
    virtual void unknownSlot50();
    virtual void unknownSlot54();
    virtual void unknownSlot58();
    virtual void unknownSlot5c();
    virtual void unknownSlot60();
    virtual void unknownSlot64();
    virtual void unknownSlot68();
    virtual glitch::core::vector3d<float> GetPosition() const;
    bool isActor() const;
};

struct ObjectType { // the name is inferred
    unsigned char unknown_00[24];
    unsigned long long flags;
};

class Vehicle;

class Character : public LevelObject {
public:
    bool canSeeTarget(LevelObject *target);

    bool hasState(unsigned long long mask) const { return (stateFlags & mask) == mask; }

    static bool s_hasCopsTargetLastKnowPosition;
    static glitch::core::vector3d<float> s_copsTargetLastKnowPosition;

    unsigned char unknown_004[16];
    Character *next;
    unsigned char unknown_018[52];
    ObjectType *type;
    int metatype;
    unsigned char unknown_054[2096];
    Vehicle *vehicle;
    unsigned char unknown_888[48];
    unsigned long long stateFlags; // Name inferred.
    unsigned char unknown_8c0[120];
    float sightRange;
};

class Player : public Character {
public:
    static Player *s_player;
};

struct ObjectTypeInfo { // the name is inferred
    unsigned char unknown_00[36];
    std::vector<int, GameAllocator<int> > unknown_24;
    unsigned char unknown_30[8];
};

class GameObjectManager {
public:
    LevelObject *GetFirst(int list) const;

    static GameObjectManager sGom;

    unsigned char unknown_00[16];
    ObjectTypeInfo *types;
};

struct EnvZone {
    unsigned char unknown_00[236];
    float mayhemFactor;
};

class EnvZoneMgr {
public:
    static EnvZoneMgr *Get();

    EnvZone *previousZone; // Name inferred.
    EnvZone *currentZone;
};

class SoundManager {
public:
    static SoundManager *getInstance();
};

// Unnamed in retail (0x00454724); the name is inferred.
vox::EmitterHandle playInterfaceSound(SoundManager *sounds, const char *name);

class StoryManager {
public:
    static StoryManager *getInstance();

    unsigned int flags; // bit 0: tutorials are shown
};

class InGameTextLayout {
public:
    void showTutorial(int title, int text, int unknown);
};

class MenuMgr {
public:
    static MenuMgr *getInstance();

    int unknown_00;
    InGameTextLayout *textLayout;
};

class Application {
public:
    static Application *s_application;
    bool getPowerAConnected();
};

namespace glf {
class App {
public:
    static App *GetInstance();
    bool isXperia() const;
};
}

extern bool isFlagPowerAOnWantedLevel;

class IUpdatable {
public:
    virtual ~IUpdatable() {}
    virtual void update(double elapsed);
    virtual bool canUpdate() const;
};

class WantedLevelManager : public IUpdatable {
public:
    WantedLevelManager();
    virtual ~WantedLevelManager();
    virtual void update(double elapsed);

    static WantedLevelManager *getInstance()
    {
        if (!sWlm)
            sWlm = new ("../../sources/Game/AI/WantedLevelManager.h", 133, 1) WantedLevelManager();
        return sWlm;
    }
    static void CleanInstance();
    void clean();
    void setWantedLevel(int level);
    void setWantedBonus(int bonus);
    void storeWantedLevel();
    void forceWantedLevel(int level);
    void reduceWantedLevel(int levels);
    void resetWantedLevel();
    void restoreWantedLevel();
    void lock(int level);
    void unlock();
    void incrementMayhemPoints(int action);
    bool isSpottedWhileCommitingCrime(int action) const;
    void setWantedLevelMin(int level);
    void setWantedLevelTimerMod(float modifier);
    bool isAffected(const LevelObject &object) const;
    void setWantedLevelRange(int lowest, int highest);
    void resetWantedLevelRange();
    float getEffectiveWantedLevel() const;

    static bool s_bTutoWantedLevel;
    static WantedLevelManager *sWlm;

private:
    int wantedLevel;
    int lockedLevel;
    int wantedPoints;
    int actionCount;
    Structs::MayhemAction **actions;
    int storedPoints;
    int minimumLevel;
    int wantedTime;
    float timerModifier;
    double levelDurations[6];
    double decayTimer;
    double escapeTimer;
    bool unknown_68;
    bool escaping;
    bool locked;
    bool levelChanged;
    bool enabledForActors; // set when even actors are affected; name inferred
    int pointsBonus; // in percent
    int lowestLevel;
    int highestLevel;
};

template <class T> inline T clamp(const T &value, const T &low, const T &high)
{
    return value > high ? high : value < low ? low : value;
}

// Inferred from the block order: retail takes the connected power supply for the unlikely case, as GCC does when it still
// compares two values through references while it estimates the branches.
template <class T> inline bool equals(const T &left, const T &right)
{
    return left == right;
}

void WantedLevelManager::incrementMayhemPoints(int action)
{
    if (wantedLevel < 5 && !locked && getEffectiveWantedLevel() < highestLevel) {

        float factor = 1.0f;
        if (EnvZoneMgr::Get()->currentZone)
            factor = EnvZoneMgr::Get()->currentZone->mayhemFactor;
        int points;
        if (wantedLevel == 0 && isSpottedWhileCommitingCrime(action)) {
            points = actions[action]->points[5];
        } else {
            points = actions[action]->points[wantedLevel];
            points -= points * pointsBonus / 100;
        }
        wantedPoints = wantedPoints + factor * points;

        wantedPoints = clamp(wantedPoints, 0, 500);
        const int oldLevel = wantedLevel;
        if (wantedPoints >= 100)
            wantedLevel = wantedPoints / 100;
        if (wantedLevel != oldLevel) {
            if (!s_bTutoWantedLevel && (StoryManager::getInstance()->flags & 1)) {
                if (MenuMgr::getInstance()->textLayout) {
                    if (equals(Application::s_application->getPowerAConnected(), true)) {
                        MenuMgr::getInstance()->textLayout->showTutorial(12578, 12928, 1);
                    } else if (!isFlagPowerAOnWantedLevel) {
                        if (glf::App::GetInstance()->isXperia())
                            MenuMgr::getInstance()->textLayout->showTutorial(12578, 12900, 1);
                        else
                            MenuMgr::getInstance()->textLayout->showTutorial(12578, 12579, 1);
                    }
                    isFlagPowerAOnWantedLevel = false;
                }
                s_bTutoWantedLevel = true;
            }
            if (oldLevel == 0 && wantedLevel > 0)
                playInterfaceSound(SoundManager::getInstance(), "sfx_wanted");
            levelChanged = true;
            escaping = false;
            wantedPoints = wantedLevel * 100;
        }
        decayTimer = 0.0;
    }
}
