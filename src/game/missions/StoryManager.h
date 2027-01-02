// Declarations shared by the StoryManager sources.
#ifndef GANGSTAR_RIO_STORY_MANAGER_H
#define GANGSTAR_RIO_STORY_MANAGER_H

extern "C" {
int sprintf(char *buffer, const char *format, ...);
void *memmove(void *destination, const void *source, unsigned int size);
void *memset(void *destination, int value, unsigned int size);
unsigned int strlen(const char *text);
}

void *CustomAlloc(unsigned int size);
void *CustomAlloc(unsigned int size, const char *file, int line, int pool);
void CustomFree(void *memory, int pool);
void operator delete(void *) throw();

inline void *operator new(unsigned int, void *place) throw()
{
    return place;
}

inline void *operator new(unsigned int size, const char *file, int line, int pool)
{
    return CustomAlloc(size, file, line, pool);
}

template <class T> class GameAllocator {
public:
    T *allocate(unsigned int count) { return static_cast<T *>(CustomAlloc(count * sizeof(T))); }
    void deallocate(T *memory, unsigned int) { CustomFree(memory, 0); }
    void construct(T *place, const T &value) { ::new (place) T(value); }
};

namespace __gnu_cxx {
template <class Pointer, class Container>
class __normal_iterator {
public:
    typedef int difference_type;

    explicit __normal_iterator(const Pointer &position) : position(position) {}

    __typeof__(*Pointer()) &operator*() const { return *position; }
    Pointer operator->() const { return position; }
    __normal_iterator &operator++()
    {
        ++position;
        return *this;
    }
    __normal_iterator operator+(int count) const { return __normal_iterator(position + count); }
    const Pointer &base() const { return position; }

private:
    Pointer position;
};

template <class Pointer, class Container>
inline bool operator!=(const __normal_iterator<Pointer, Container> &left,
                       const __normal_iterator<Pointer, Container> &right)
{
    return left.base() != right.base();
}

template <class Pointer, class Container>
inline typename __normal_iterator<Pointer, Container>::difference_type
operator-(const __normal_iterator<Pointer, Container> &left, const __normal_iterator<Pointer, Container> &right)
{
    return left.base() - right.base();
}
}

// The parts of the C++ library that are used here. Names of types are fixed by
// retail symbols.
namespace std {
template <class C> struct char_traits;

template <class C, class Traits, class Allocator>
class basic_string {
public:
    basic_string() : data(_Rep::_S_empty_rep().characters()) {}
    basic_string(const C *text, const Allocator &allocator = Allocator())
        : data(_S_construct(text, text ? text + strlen(text) : text - 1, allocator)) {}
    ~basic_string() { rep()->_M_dispose(Allocator()); }

    const C *c_str() const { return data; }

private:
    struct _Rep {
        unsigned int length;
        unsigned int capacity;
        int references;

        static unsigned int _S_empty_rep_storage[4];
        static _Rep &_S_empty_rep() { return *reinterpret_cast<_Rep *>(&_S_empty_rep_storage); }
        C *characters() { return reinterpret_cast<C *>(this + 1); }
        void _M_dispose(const Allocator &allocator);
    };

    template <class Iterator>
    static C *_S_construct(Iterator first, Iterator last, const Allocator &allocator);
    _Rep *rep() const { return &reinterpret_cast<_Rep *>(data)[-1]; }

    C *data;
};

template <class First, class Second>
struct pair {
    pair(const First &first, const Second &second) : first(first), second(second) {}

    First first;
    Second second;
};

// The storage of a vector, released after the elements are destroyed.
template <class T, class Allocator>
struct _Vector_base {
    _Vector_base() : first(0), last(0), capacityEnd(0) {}
    ~_Vector_base()
    {
        if (first)
            Allocator().deallocate(first, 0);
    }

    T *first;
    T *last;
    T *capacityEnd;
};

template <class T, class Allocator>
class vector : private _Vector_base<T, Allocator> {
    using _Vector_base<T, Allocator>::first;
    using _Vector_base<T, Allocator>::last;
    using _Vector_base<T, Allocator>::capacityEnd;

public:
    typedef __gnu_cxx::__normal_iterator<T *, vector> iterator;
    typedef __gnu_cxx::__normal_iterator<const T *, vector> const_iterator;

    vector() {}
    vector(const vector &other);
    ~vector()
    {
        destroy(first, last);
    }

    iterator begin() { return iterator(first); }
    iterator end() { return iterator(last); }
    const_iterator begin() const { return const_iterator(first); }
    const_iterator end() const { return const_iterator(last); }
    unsigned int size() const { return last - first; }
    // Whether an index is below the number of elements.
    bool contains(unsigned int index) const { return index < static_cast<unsigned int>(last - first); }
    T &operator[](unsigned int index) { return first[index]; }
    const T &operator[](unsigned int index) const { return first[index]; }

    void clear() { last = first; }
    void push_back(const T &value);
    void resize(unsigned int count); // unnamed in retail
    iterator erase(iterator position);

private:
    unsigned int _M_check_len(unsigned int count, const char *message) const;
    void _M_insert_aux(iterator position, const T &value);

    T *allocate(unsigned int count) { return count != 0 ? Allocator().allocate(count) : 0; }

    static T *copy(T *item, T *end, T *result)
    {
        for (; item != end; ++item, ++result)
            Allocator().construct(result, *item);
        return result;
    }

    static void destroy(T *item, T *end)
    {
        if (!__has_trivial_destructor(T)) {
            for (; item != end; ++item)
                item->~T();
        }
    }
};
}

class LevelObject;

namespace std {
// The list of objects takes elements out in line, unlike the target lists.
template <>
inline vector<LevelObject *, GameAllocator<LevelObject *> >::iterator
vector<LevelObject *, GameAllocator<LevelObject *> >::erase(iterator position)
{
    if (position + 1 != end())
        memmove(position.base(), position.base() + 1, (last - (position.base() + 1)) * sizeof(LevelObject *));
    --last;
    return position;
}
}

typedef std::basic_string<char, std::char_traits<char>, GameAllocator<char> > GameString;

// Unnamed in the retail symbol table: adds to a value and returns the old one.
extern int exchangeAndAdd(volatile int *value, int amount);
void GlitchFree(void *memory);

namespace glitch {
namespace memory {
enum E_MEMORY_HINT { EMH_DEFAULT };
}
namespace core {
template <class T, memory::E_MEMORY_HINT Hint> class SAllocator {};
}
}

namespace std {
// The strings of the engine, whose release retail keeps in line.
template <>
class basic_string<char, char_traits<char>, glitch::core::SAllocator<char, glitch::memory::EMH_DEFAULT> > {
public:
    ~basic_string() { rep()->_M_dispose(); }

    const char *c_str() const { return data; }

private:
    struct _Rep {
        unsigned int length;
        unsigned int capacity;
        int references;

        static unsigned int _S_empty_rep_storage[4];
        static _Rep &_S_empty_rep() { return *reinterpret_cast<_Rep *>(&_S_empty_rep_storage); }

        void _M_dispose()
        {
            if (__builtin_expect(this != &_S_empty_rep(), false)) {
                if (exchangeAndAdd(&references, -1) <= 0)
                    GlitchFree(this);
            }
        }
    };

    _Rep *rep() const { return &reinterpret_cast<_Rep *>(data)[-1]; }

    char *data;
};
}

typedef std::basic_string<char, std::char_traits<char>,
                          glitch::core::SAllocator<char, glitch::memory::EMH_DEFAULT> > GlitchString;

struct ListNode {
    ListNode *next;
    ListNode *previous;
};

// Unnamed in the retail symbol table: takes a node out of its list.
extern void unhookListNode(ListNode *node);

class Player;

namespace Structs {
struct Mission;
}

struct ObjectKind {
    char unknown_00[0x10];
    int type;                 // +0x10
    int unknown_14;
    unsigned long long kinds; // +0x18
    bool isVehicle;           // +0x20
};

namespace glf {
class Console {
public:
    static void Println(const char *format, ...);
};
}

// The scene node of an object.
class ObjectNode {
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
    virtual void setVisible(bool visible);
};

class LevelObject {
public:
    enum { KIND_CHARACTER = 2, KIND_8 = 8 };

    virtual void unknown_00();
    virtual void unknown_04();
    virtual void unknown_08();
    virtual void unknown_0c();
    virtual void unknown_10();
    virtual void unknown_14();
    virtual void unknown_18();
    virtual void unknown_1c();
    virtual void unknown_20();
    virtual bool isInState(int state) const; // Name inferred.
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
    virtual void unknown_6c();
    virtual void unknown_70();
    virtual void unknown_74();
    virtual void unknown_78();
    virtual void unknown_7c();
    virtual void unknown_80();
    virtual void unknown_84();
    virtual void unknown_88();
    virtual void unknown_8c();
    virtual int getMaxHealth() const;
    virtual void unknown_94();
    virtual bool isDead() const;
    virtual bool unknown_9c() const;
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
    virtual LevelObject *getVehicle() const;

    bool isEnabled() const;
    GlitchString getIdString() const;
    void showHighlight(int mode);
    void hideHighlight();

    char unknown_004[0x10];
    LevelObject *next;     // +0x14
    char unknown_018[0xc];
    ObjectNode *node;      // +0x24
    char unknown_028[0x13];
    signed char highlight; // +0x3b
    char unknown_03c[0x10];
    ObjectKind *kind;      // +0x4c
    int managerIndex;      // +0x50
};

class Character : public LevelObject {
public:
    void setHealth(int health);
    bool isKnockedOut() const;
};

class Vehicle : public LevelObject {
public:
    bool isWrecked() const; // Name inferred.

    char unknown_054[0x4f4 - 0x54];
    bool unknown_4f4; // +0x4f4
    char unknown_4f5[0x791 - 0x4f5];
    bool unknown_791; // +0x791
};

class WeaponInfos;

class Skill {
public:
    virtual void encode();
    virtual void apply();

    void levelUp()
    {
        if (level < 15) {
            ++level;
            encode();
            apply();
        }
    }

private:
    int level; // +0x04
};

class Skills {
public:
    void ResetSkills();
    Skill *GetSkill(const GameString &name) const;
};

class Player : public Character {
public:
    enum eContext { CONTEXT_NONE = -1 };

    int getReputation();
    void setReputation(int reputation);
    void setCash(int cash);
    void setArmor(int armor);
    void setLevel(int level, bool silent);
    void resetRentedVehicle();
    static void switchPlayer(Player *player);

    static Player *s_player;
    static Player *s_defaultPlayer;

    char unknown_054[0x60c - 0x54];
    int unknown_60c;
    char unknown_610[0x621 - 0x610];
    bool unknown_621;    // +0x621
    bool unknown_622;    // +0x622
    char unknown_623[0x67c - 0x623];
    int startLevel;      // +0x67c
    int unknown_680;
    int level;           // +0x684
    char unknown_688[0x700 - 0x688];
    WeaponInfos *weapons; // +0x700
    char unknown_704[0x8fa - 0x704];
    bool unknown_8fa;    // +0x8fa
    char unknown_8fb[0x9b1 - 0x8fb];
    bool isInvulnerable; // +0x9b1
    char unknown_9b2[0xaf1 - 0x9b2];
    bool isArrestable;   // +0xaf1
    char unknown_af2[0xb10 - 0xaf2];
    Skills skills;       // +0xb10
};

class GameObjectManager {
public:
    void GetGameObjectsWithThatFlag(std::vector<LevelObject *, GameAllocator<LevelObject *> > &objects,
                                    int flag) const;
    LevelObject *GetGameObjectByName(const char *name, bool unknown) const;
    LevelObject *GetFirst(int unknown) const;
    void enable(LevelObject *object);
    LevelObject *disable(LevelObject *object, bool unknown);
    int getState(const LevelObject *object) const { return entries[object->managerIndex].state; }

    static GameObjectManager sGom;

private:
    struct Entry {
        char unknown_00[0x10];
        int state; // +0x10
        char unknown_14[0x24];
    };

    char unknown_00[0x10];
    Entry *entries; // +0x10
};

inline bool Vehicle::isWrecked() const
{
    return unknown_791 || (GameObjectManager::sGom.getState(this) == 6 && isInState(168)) || unknown_4f4;
}

class MiniMap {
public:
    void registerForMapTracking(LevelObject *object, bool unknown);
    void deregisterForMapTracking(LevelObject *object);
};

class CHudManager {
public:
    CHudManager();
    ~CHudManager();
    static CHudManager *getInstance();
    static void displayOnMinimap(LevelObject *object, bool show, bool force);
    void show();
    void activateScreen();
    void hideMinisave();

    void deregisterForMapTracking(LevelObject *object)
    {
        if (miniMap)
            miniMap->deregisterForMapTracking(object);
    }

    char unknown_00[0xc8];
    MiniMap *miniMap; // +0xc8
};

class InGameTextLayout {
public:
    void setReputationGainTextLong(const char *text);
};

class MenuMgr {
public:
    MenuMgr();
    ~MenuMgr();
    static MenuMgr *getInstance();
    void AddTrackingSpot(LevelObject *object);

    void removeTrackingSpot(LevelObject *object)
    {
        Iterator position(trackingSpots.next);
        const Iterator end(&trackingSpots);
        while (position != end) {
            Iterator next = position;
            ++next;
            if (*position == object)
                erase(position);
            position = next;
        }
    }

    int unknown_00;
    InGameTextLayout *inGameText; // +0x04

private:
    struct TrackingSpot : public ListNode {
        LevelObject *object;
    };

    class Iterator {
    public:
        explicit Iterator(ListNode *node) : node(node) {}
        LevelObject *&operator*() const { return static_cast<TrackingSpot *>(node)->object; }
        Iterator &operator++()
        {
            node = node->next;
            return *this;
        }
        bool operator!=(const Iterator &other) const { return node != other.node; }

        ListNode *node;
    };

    void erase(Iterator position)
    {
        unhookListNode(position.node);
        CustomFree(position.node, 0);
    }

    char unknown_08[0xf4];
    ListNode trackingSpots; // +0xfc
};

class GPS {
public:
    void clean();
};

class GPSManager {
public:
    static GPSManager *getInstance();

    GPS *gps; // +0x00
    char unknown_04[0x40];
    int unknown_44;
    int unknown_48;
};

class RandomEncounterManager {
public:
    static RandomEncounterManager *getInstance();
    void Start();
    void Stop(bool unknown);
};

class Script {
public:
    enum eState { STATE_2 = 2 };
    void setState(eState state, Player::eContext context);
    void skipInGame(int unknown);
};

class ScriptManager {
public:
    static ScriptManager *getInstance();
    void rewindRunningScripts(int target);
    void unlockAlwaysUnlockedScripts();
    void resetStoryScripts(bool keepProgress, int chapter);

    static bool s_bTutoCallContact;

    char unknown_00[0x14];
    Script *missionScript; // +0x14
    char unknown_18[0x5ac - 0x18];
    int unknown_5ac[92];   // +0x5ac
};

class AchievementManager {
public:
    static AchievementManager *getInstance()
    {
        static AchievementManager s_achievementManager;
        return &s_achievementManager;
    }
    void recordKillStreak(int kills);
    void resetNumMissionStat();
    void reset();

private:
    int unknown_00;
};

namespace glot {
class TrackingManager {
public:
    static TrackingManager *GetInstance();
    // Unnamed in retail; the name is inferred.
    void trackItemUnlock(int level, int item, int event);
};
}

struct ShopItem {
    char unknown_00[0x14];
    int nameId;     // +0x14
    int trackingId; // +0x18
};

struct WeaponItem {
    char unknown_00[0x38];
    int unknown_38; // +0x38, -1 for none
};

class ShopItemManager {
public:
    ShopItem *getShopItemByName(int name);
    WeaponItem *getWeaponItemByName(int name);
    void LockAllShopItems();
    void UnequipAllShopItems();
    void ThrowOutAllShopItems();
    void UnlockByName(int name, bool unknown, Player *player);
    void Lock(int name, Player *player);
};

class StringManager {
public:
    const char *getString(int id) const;
};

class Timer {
public:
    virtual void unknown_00();
    virtual void unknown_04();
    virtual void unknown_08();
    virtual unsigned int getTime();
};

struct Device {
    char unknown_00[0x1c];
    Timer *timer; // +0x1c
};

class Application {
public:
    static Application *GetInstance() { return s_application; }
    void cleanAllReleasedGamePadBtns();

    Device *getDevice() const { return device; }
    StringManager *getStringManager() const { return stringManager; }
    ShopItemManager *getShopItemManager() const { return shopItemManager; }

private:
    static Application *s_application;

    char unknown_00000[0x17abc];
    Device *device;                   // +0x17abc
    char unknown_17ac0[0x28];
    StringManager *stringManager;     // +0x17ae8
    ShopItemManager *shopItemManager; // +0x17aec
};

class Mission {
public:
    Mission();
    virtual ~Mission();
    void draw();
    int getState() const;
    void resumeFadeOut();
    void skipFadeOut();
    bool objective(int id, bool silent);
    void fail();
    bool start(int id, int duration, bool unknown);
    bool end(bool unknown);
    void resume(int unknown);
    void clearConditions();
    void SendTrackingInfoOfSkippedMission();
    void idle();
    int *getMissionMasks();
    // The counters are kept encoded.
    void decode();
    void encode();
    void setUnknown_2c(int value)
    {
        decode();
        unknown_2c = value;
        encode();
    }
    void setUnknown_34(int value)
    {
        decode();
        unknown_34 = value;
        encode();
    }

    char unknown_04[0x10];
    int unknown_14;
    char unknown_18[0x14];
    int unknown_2c;
    int unknown_30;
    int unknown_34;
    char unknown_38[0xb0];
};

class Race {
public:
    Race();
    virtual ~Race();
    void encode();
    void decode()
    {
        const int value = encoded / key;
        if (value != unknown_28)
            unknown_28 = value;
    }
    void setUnknown_28(int value)
    {
        decode();
        unknown_28 = value;
        encode();
    }

private:
    char unknown_04[0x24];
    int unknown_28; // +0x28
    int key;        // +0x2c
    int encoded;    // +0x30
};

class SaveGame {
public:
    SaveGame();
    ~SaveGame();
    static char *GetDefaultFilename();
    static char *GetDefaultScriptsFilename();
    bool SampleAndSave(const char *filename);
    int LoadAndApply(const char *filename);
    bool LoadAndApplyScripts(const char *filename);
    void MiniSaveErase();

private:
    int unknown_00;
    int unknown_04;
};

extern bool s_SaveLoadDoneIAP;

#define STORY_MANAGER_SOURCE "e:\\HRP\\GangstarRio\\project_vs2008/../sources_spec/Game/Story/StoryManager.cpp"

class StoryManager {
public:
    typedef std::vector<LevelObject *, GameAllocator<LevelObject *> > ObjectList;
    typedef std::pair<LevelObject *, int> Target;
    typedef std::vector<Target, GameAllocator<Target> > TargetList;
    typedef std::vector<int, GameAllocator<int> > IntList;
    typedef std::vector<IntList, GameAllocator<IntList> > IntListByLevel;
    typedef std::vector<GameString, GameAllocator<GameString> > StringList;
    typedef std::vector<StringList, GameAllocator<StringList> > StringListByLevel;

    StoryManager();
    ~StoryManager();
    static StoryManager *getInstance();
    static void setup();
    static void tearDown();

    void gameReset(bool keepProgress, int chapter);
    void UnlockSpecialLevelFeatures();
    void gameSave();
    bool gameLoad(bool reset);
    bool isInMission() const;
    void missionStart(int id, int duration, bool unknown);
    void missionStop(bool unknown);
    void missionFail();
    void missionAbort();
    void missionSkip();
    void startMissionSkipping();
    void endMissionSkipping();
    bool isMissionSkipping();
    void setInvulnerable();
    void restoreInvulnerable();
    void setArrestable();
    void restoreArrestable();
    void missionObjective(int id, bool silent);
    void missionSkipFadeOut();
    void missionResumeFadeOut();
    void clearFailConditions();
    void addEscapeTarget(LevelObject *object, int failureString);
    void removeEscapeTarget(const LevelObject *object);
    const TargetList &getEscapeList() const;
    void clearEscapeList();
    void addHitTarget(ObjectList &targets, LevelObject *object);
    void removeHitTarget(ObjectList &targets, LevelObject *object);
    void updateHitList(ObjectList &targets, bool keepKnockedOut, bool updateHud);
    void printHitList(const ObjectList &targets, bool keepKnockedOut, int depth) const;
    int getNumHitTargets(ObjectList &targets) const;
    void addProtectTarget(LevelObject *object, int failureString);
    void removeProtectTarget(LevelObject *object);
    bool isProtected(LevelObject *object);
    bool protectFailed();
    void clearProtectList();
    void draw();
    void setDetected(bool value);
    bool isDetected() const;
    void setFailureStringID(int id);
    int getFailureStringID() const;
    void setFailurable(bool value);
    bool isFailurable();
    void setXtraMissionCurrent(Structs::Mission *value);
    Structs::Mission *getXtraMissionCurrent();
    void setMaxWavesSucceeded(int value);
    int getMaxWavesSucceeded() const;
    void setBestWavesSurvived(int value);
    int getBestWavesSurvived() const;
    int getLevel(int reputation) const;
    int getReputation(int level) const;
    int getMaximumLevel() const;
    IntList getFollowers(int level) const;
    void recordKill();
    IntList GetShopItemUnlockedWithLevel(int level, bool unknown);
    void UnlockAllShopItemWithLevel(int level, bool unknown);
    void LockAllShopItemWithLevel(int level);
    void LockAllShopItem();
    void TrackItemUnlockForLevel(int level);
    void UnequipAllShopItem();
    void ThrowOutAllShopItem();
    void UnlockAllSafeHousesWithLevel(int level) const;
    void LockAllSafeHousesWithLevel(int level) const;
    int GetLevelThatUnlockWeaponItem(int name) const;
    int GetLevelThatUnlockCustomItem(int name) const;
    int GetLevelThatUnlockCarRentalItem(int name) const;
    void UnlockSafeHouse(const char *name) const;
    void LockSafeHouse(const char *name) const;
    void LockAllSafeHouses() const;

private:
    static StoryManager *s_instance;
    static int s_bribeTimer;

    int unknown_00;
    Mission *mission;                       // +0x04
    Race *race;                             // +0x08
    TargetList escapeTargets;               // +0x0c
    TargetList protectTargets;              // +0x18
    IntList reputationLevels;               // +0x24
    IntListByLevel followers;               // +0x30
    IntListByLevel customItems;             // +0x3c
    IntListByLevel weaponItems;             // +0x48
    IntListByLevel carRentalItems;          // +0x54
    StringListByLevel safeHouses;           // +0x60
    int failureStringID;                    // +0x6c
    bool failurable;                        // +0x70
    Structs::Mission *xtraMissionCurrent;   // +0x74
    int unknown_78;
    int maxWavesSucceeded;                  // +0x7c
    int bestWavesSurvived;                  // +0x80
    unsigned int lastKillTime;              // +0x84
    int killStreak;                         // +0x88
    bool detected;                          // +0x8c
    bool savedInvulnerable;                 // +0x8d
    bool savedArrestable;                   // +0x8e
    bool missionSkipping;                   // +0x8f
};

#endif
