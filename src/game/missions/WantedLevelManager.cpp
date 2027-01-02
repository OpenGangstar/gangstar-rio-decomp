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

    static CHudManager *getInstance()
    {
        static CHudManager s_hudManager;
        return &s_hudManager;
    }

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
    bool isCharacter() const; // the name is inferred
    int getFirstTypeValue() const; // the name is inferred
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

// Only characters have the flag 2 in their type.
inline bool LevelObject::isCharacter() const
{
    return (static_cast<const Character *>(this)->type->flags & 2) != 0;
}

inline int LevelObject::getFirstTypeValue() const
{
    const ObjectTypeInfo &info = GameObjectManager::sGom.types[static_cast<const Character *>(this)->metatype];
    return !info.unknown_24.empty() ? info.unknown_24[0] : -1;
}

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
    vox::EmitterHandle play(const char *name); // unnamed in retail; the name is inferred
};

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

    // Stand-in for users elsewhere in the retail file: without used GCC does not emit this function.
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

WantedLevelManager::WantedLevelManager()
    : wantedLevel(0), lockedLevel(0), wantedPoints(0), storedPoints(0), minimumLevel(0), wantedTime(0),
      timerModifier(1.0f), decayTimer(0.0), escapeTimer(0.0), unknown_68(false), escaping(false),
      locked(false), enabledForActors(false)
{
    levelDurations[0] = 30000.0;
    lowestLevel = 0;
    highestLevel = 5;
    for (int i = 0; i < 5; ++i)
        levelDurations[i + 1] = (i * 8 + 13) * 1000.0;

    ResStream stream("./Mayhem.gmap", 1);
    DataStream data(stream, DataStream::LittleEndian);
    actionCount = data.ReadInt();
    actions = new ("e:\\HRP\\GangstarRio\\project_vs2008/../sources_spec/Game/AI/WantedLevelManager.cpp", 79, 2)
        Structs::MayhemAction *[actionCount];
    for (int i = 0; i < actionCount; ++i) {
        Structs::MayhemAction *action = new (
            "e:\\HRP\\GangstarRio\\project_vs2008/../sources_spec/Game/AI/WantedLevelManager.cpp", 84, 1) Structs::MayhemAction;
        action->Read(data);
        actions[i] = action;
    }
    data.Close();
    stream.Close();
}

void WantedLevelManager::CleanInstance()
{
    if (sWlm) {
        delete sWlm;
        sWlm = 0;
    }
}

WantedLevelManager::~WantedLevelManager()
{
    for (int i = 0; i < actionCount; ++i) {
        actions[i]->points.clear();
        delete actions[i];
    }
    delete[] actions;
    actions = 0;
}

void WantedLevelManager::clean()
{
}

void WantedLevelManager::setWantedLevel(int level)
{
    if (wantedLevel < level)
        forceWantedLevel(level);
}

void WantedLevelManager::setWantedBonus(int bonus)
{
    pointsBonus = bonus;
}

void WantedLevelManager::storeWantedLevel()
{
    storedPoints = wantedPoints;
}

void WantedLevelManager::forceWantedLevel(int level)
{
    wantedLevel = level;
    wantedPoints = level * 100;
    escaping = false;
    levelChanged = true;
}

void WantedLevelManager::reduceWantedLevel(int levels)
{
    double oldDuration = levelDurations[wantedLevel];
    wantedLevel -= levels;
    wantedPoints -= levels * 100;
    escapeTimer -= oldDuration - levelDurations[wantedLevel];
    if (escapeTimer < 0.0)
        escapeTimer = 0.0;
}

void WantedLevelManager::resetWantedLevel()
{
    wantedLevel = 0;
    Character::s_hasCopsTargetLastKnowPosition = false;
    wantedPoints = 0;
    CHudManager::getInstance()->wantedMeter->setLevel(wantedLevel);
    lockedLevel = 0;
    minimumLevel = 0;
    wantedTime = 0;
}

void WantedLevelManager::restoreWantedLevel()
{
    wantedPoints = storedPoints;
    wantedLevel = wantedPoints / 100;
    CHudManager::getInstance()->wantedMeter->setLevel(wantedLevel);
}

void WantedLevelManager::lock(int level)
{
    if (level != -1)
        lockedLevel = level;
    locked = true;
}

void WantedLevelManager::unlock()
{
    locked = false;
}

void WantedLevelManager::setWantedLevelMin(int level)
{
    minimumLevel = level;
}

void WantedLevelManager::setWantedLevelTimerMod(float modifier)
{
    timerModifier = modifier + 1.0f;
}

bool WantedLevelManager::isAffected(const LevelObject &object) const
{
    return enabledForActors || !object.isActor();
}

void WantedLevelManager::setWantedLevelRange(int lowest, int highest)
{
    if (lowest == -1)
        lowest = 0;
    if (highest == -1)
        highest = 5;
    lowestLevel = lowest;
    highestLevel = highest;
}

void WantedLevelManager::resetWantedLevelRange()
{
    lowestLevel = 0;
    highestLevel = 5;
}

float WantedLevelManager::getEffectiveWantedLevel() const
{
    return wantedLevel * CHudManager::getInstance()->wantedMeter->intensity;
}

bool WantedLevelManager::isSpottedWhileCommitingCrime(int) const
{
    // The members of this list are treated as characters, as in retail.
    for (Character *object = static_cast<Character *>(GameObjectManager::sGom.GetFirst(0)); object;
         object = object->next) {
        if (!object->isCharacter())
            continue;
        if (object->getFirstTypeValue() < 0)
            continue;
        float distance = object->GetPosition().getDistanceSQ(Player::s_player->GetPosition());
        if (object->sightRange * object->sightRange >= distance) {
            if ((object->vehicle && object->hasState(256)) || object->canSeeTarget(Player::s_player))
                return true;
        }
    }
    return false;
}
