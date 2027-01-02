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
    virtual void streamKeyFunction();
    virtual ~Stream() {}
    void Close();
};

class BufferStream : public Stream {
public:
    virtual void bufferStreamKeyFunction();
    void Close();
};

class ResStream : public BufferStream {
public:
    ResStream(const char *file, int mode);
    virtual void resStreamKeyFunction();
    virtual ~ResStream();

private:
    unsigned char unknown_004[0x41c];
};

class DataStream : public Stream {
public:
    enum endian {};
    DataStream(Stream &stream, endian order);
    virtual void dataStreamKeyFunction();
    virtual ~DataStream() {}
    int ReadInt();

private:
    Stream *stream;
    int order;
    int unknown_0c;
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
    int unknown_70;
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

class Character : public LevelObject {
public:
    bool canSeeTarget(LevelObject *target);

    bool hasState(unsigned long long mask) const { return (unknown_8b8 & mask) == mask; }

    static bool s_hasCopsTargetLastKnowPosition;
    static glitch::core::vector3d<float> s_copsTargetLastKnowPosition;

    unsigned char unknown_004[16];
    Character *next;
    unsigned char unknown_018[52];
    ObjectType *type;
    int typeIndex;
    unsigned char unknown_054[2096];
    int unknown_884;
    unsigned char unknown_888[48];
    unsigned long long unknown_8b8;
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

    int unknown_00;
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
    int getPowerAConnected();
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

    __attribute__((used)) static WantedLevelManager *getInstance()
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

    bool hasMinimum() const { return minimumLevel != 0; }
    template <class Info> bool canEscape() const 
    {
        if (wantedLevel > 0 && !escaping && !hasMinimum())
            return true;
        return false;
    }

    // Starts or continues the escape. Returns false when the wanted level only decays.
    template <class Info> bool updateEscape(const double &elapsed)
    {
        if (canEscape<int>()) {
            escaping = true;
            escapeTimer = 0.0;
            return true;
        }
        if (escaping) {
            if (!(getEffectiveWantedLevel() > lowestLevel))
                return true;
            if (!(escapeTimer >= levelDurations[wantedLevel])) {
                CHudManager::getInstance()->wantedMeter->intensity = 1.0 - escapeTimer / levelDurations[wantedLevel];
                escapeTimer += timerModifier * elapsed;
                return true;
            }
            wantedPoints = 0;
            wantedLevel = 0;
            Character::s_hasCopsTargetLastKnowPosition = false;
            AchievementManager::getInstance()->recordBadgesEscaped(1);
            escaping = false;
            return true;
        }
        return false;
    }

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
    bool unknown_6c; // set when even actors are affected
    int pointsBonus; // in percent
    int lowestLevel;
    int highestLevel;
};

// The offline copies that these instances keep make GCC expand the calls late, which gives the block order of retail.
template bool WantedLevelManager::canEscape<int>() const;
template bool WantedLevelManager::updateEscape<int>(const double &);

// NONMATCHING: 572 bytes as in retail; 1 of 143 words differs. At +0x134 retail branches to the load of the wanted level at
// +0x180 and this code to the same load at +0xd4. GCC has one copy of that load per path and joins equal ones, beginning
// with the path that stands directly in front of the common end. That is the change of the level here and has to be
// the end of the escape. With the change of the level inside updateEscape() the branch goes to the right copy,
// but then GCC exchanges the two blocks behind the comparison at +0x150 (53 words).
// The block order depends on the two nested helpers: with both of them GCC estimates that the second test of `escaping`
// leads to the escape often enough to put the escape behind it.
// Earlier rounds: 17 forms of the start condition, both orders of every branch, comparisons through references, the
// nesting of Miami Vindication. The function uses no library containers.
// Round 13, six attempts (the limit): the start condition as a plain test, a named bool, an inline member and a used member;
// forms of canEscape(); __builtin_expect at each test; late helpers for the decay, the timers and the start; helpers
// that return whether the escape goes on; and 50 forms of updateEscape(), of which this is the best.
// Round 14, six attempts (the limit): !(a >= b) in place of a < b corrects the branch at +0x150 and the parameter
// by reference the operands at +0x214. For the last word: early returns, a helper for the escape, the two branches of
// levelChanged exchanged, a helper for the change of the level, and everything in updateEscape() with 50 and 48 forms.
void WantedLevelManager::update(double elapsed)
{
    if (!levelChanged) {
        if (!updateEscape<int>(elapsed)) {
            if (decayTimer >= levelDurations[0]) {
                wantedLevel = 0;
                wantedPoints = 0;
                Character::s_hasCopsTargetLastKnowPosition = false;
                decayTimer = 0.0;
            } else {
                decayTimer += timerModifier * elapsed;
            }
        }
    } else {
        CHudManager::getInstance()->wantedMeter->intensity = 1.0f;
        escaping = false;
        levelChanged = false;
        decayTimer = 0.0;
        glitch::core::vector3d<float> position = Player::s_player->GetPosition();
        Character::s_hasCopsTargetLastKnowPosition = true;
        Character::s_copsTargetLastKnowPosition = position;
    }
    if (wantedLevel > 0)
        wantedTime += timerModifier * elapsed;
    else
        wantedTime = 0;
}
