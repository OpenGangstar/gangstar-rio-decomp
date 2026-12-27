// FLAGS: -O3 -fno-strict-aliasing -fstack-protector --param large-unit-insns=100 --param inline-unit-growth=0
// Adapted from the matched Miami Vindication Achievements.cpp. Rio keeps each
// statistic encoded in memory, stores rule lists in vectors and numbers the
// statistics differently.
extern "C" char *strcpy(char *destination, const char *source);
extern "C" int sprintf(char *buffer, const char *format, ...);
extern "C" long lrand48();

void *CustomAlloc(unsigned int size);
void *CustomAlloc(unsigned int size, const char *file, int line, int tag);
void CustomFree(void *memory, int tag);

inline void *operator new(unsigned int, void *place) throw()
{
    return place;
}

inline void *operator new[](unsigned int size, const char *file, int line, int tag)
{
    return CustomAlloc(size, file, line, tag);
}

void uploadTrophy(int trophy);

typedef __SIZE_TYPE__ size_t;

template <class T> class GameAllocator {
public:
    size_t max_size() const { return size_t(-1) / sizeof(T); }
    T *allocate(size_t count) { return static_cast<T *>(CustomAlloc(count * sizeof(T))); }
    void deallocate(T *memory, size_t) { CustomFree(memory, 0); }
    void construct(T *place, const T &value) { ::new (static_cast<void *>(place)) T(value); }
    void destroy(T *object) { object->~T(); }
};

namespace __gnu_cxx {
template <class Pointer, class Container> class __normal_iterator {
public:
    explicit __normal_iterator(const Pointer &pointer) : current(pointer) {}
    const Pointer &base() const { return current; }
    __typeof__(*Pointer()) &operator*() const { return *current; }

private:
    Pointer current;
};
}

namespace std {
template <class T, class Allocator> struct _Vector_base {
    struct _Vector_impl : public Allocator {
        _Vector_impl() : start(0), finish(0), limit(0) {}

        T *start;
        T *finish;
        T *limit;
    };

    ~_Vector_base() { _M_deallocate(impl.start, impl.limit - impl.start); }
    T *_M_allocate(size_t count) { return count != 0 ? impl.allocate(count) : 0; }
    void _M_deallocate(T *memory, size_t count)
    {
        if (memory)
            impl.deallocate(memory, count);
    }

    _Vector_impl impl;
};

// The part of libstdc++'s vector that this file uses.
template <class T, class Allocator = GameAllocator<T> > class vector : protected _Vector_base<T, Allocator> {
    typedef _Vector_base<T, Allocator> Base;
    using Base::impl;

public:
    typedef __gnu_cxx::__normal_iterator<T *, vector> iterator;

    vector() {}
    ~vector() { destroy(impl.start, impl.finish); }
    iterator end() { return iterator(impl.finish); }
    iterator begin() { return iterator(impl.start); }
    size_t size() const { return impl.finish - impl.start; }
    bool empty() const { return impl.start == impl.finish; }
    T &operator[](size_t index) { return *(impl.start + index); }
    const T &operator[](size_t index) const { return *(impl.start + index); }
    T &back() { return *(impl.finish - 1); }
    void clear() { eraseAtEnd(impl.start); }
    void push_back(const T &value)
    {
        if (impl.limit != impl.finish) {
            impl.construct(impl.finish, value);
            ++impl.finish;
        } else {
            _M_insert_aux(end(), value);
        }
    }

private:
    static void destroy(T *first, T *last)
    {
        for (; first != last; ++first)
            first->~T();
    }
    void eraseAtEnd(T *position)
    {
        destroy(position, impl.finish);
        impl.finish = position;
    }
    static T *copy(T *from, T *to, T *result, Allocator &allocator)
    {
        for (; from != to; ++from, ++result)
            allocator.construct(&*result, *from);
        return result;
    }
    size_t _M_check_len(size_t count, const char *message) const;
    void _M_insert_aux(iterator position, const T &value);
};

template <class T, class Allocator>
void vector<T, Allocator>::_M_insert_aux(iterator position, const T &value)
{
    if (impl.limit != impl.finish) {
        impl.construct(impl.finish, *(impl.finish - 1));
        ++impl.finish;
        T copied = value;
        for (T *last = impl.finish - 2; last != position.base(); --last)
            *last = *(last - 1);
        *position = copied;
    } else {
        const size_t length = _M_check_len(size_t(1), "vector::_M_insert_aux");
        const size_t before = position.base() - impl.start;
        T *newStart(this->_M_allocate(length));
        T *newFinish(newStart);
        impl.construct(newStart + before, value);
        newFinish = 0;
        newFinish = copy(impl.start, position.base(), newStart, impl);
        ++newFinish;
        newFinish = copy(position.base(), impl.finish, newFinish, impl);
        destroy(impl.start, impl.finish);
        this->_M_deallocate(impl.start, impl.limit - impl.start);
        impl.start = newStart;
        impl.finish = newFinish;
        impl.limit = newStart + length;
    }
}

struct _List_node_base {
    void hook(_List_node_base *position); // unnamed in retail
    void unhook();                        // unnamed in retail

    _List_node_base *next;
    _List_node_base *previous;
};

template <class T> struct _List_node : _List_node_base {
    T data;
};

// The part of libstdc++'s list that this file uses.
template <class T, class Allocator> class list {
public:
    typedef _List_node<T> Node;

    list();
    ~list();
    unsigned int size() const
    {
        unsigned int count = 0;
        for (const _List_node_base *node = head.next; node != &head; node = node->next)
            ++count;
        return count;
    }
    bool empty() const { return head.next == &head; }
    T &front() { return static_cast<Node *>(head.next)->data; }
    void push_back(const T &value) { insert(&head, value); }
    void push_front(const T &value) { insert(head.next, value); }
    void pop_front()
    {
        _List_node_base *node = head.next;
        node->unhook();
        CustomFree(static_cast<Node *>(node), 0);
    }
    void clear()
    {
        Node *node = static_cast<Node *>(head.next);
        while (node != &head) {
            Node *current = node;
            node = static_cast<Node *>(node->next);
            CustomFree(current, 0);
        }
        head.next = &head;
        head.previous = &head;
    }

private:
    void insert(_List_node_base *position, const T &value)
    {
        Node *node = static_cast<Node *>(CustomAlloc(sizeof(Node)));
        new (static_cast<void *>(&node->data)) T(value);
        node->hook(position);
    }

    _List_node_base head;
};
}

class Stream {
public:
    virtual void streamKeyFunction();
    virtual ~Stream() {}
};

class ResStream : public Stream {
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
    int unknown_04[3];
};

namespace glf {
class Console {
public:
    static void Println(const char *format, ...);
};
}

class StringManager {
public:
    const char *formatAmount(int amount, bool separators, bool currency) const;
};

class Player {
public:
    static Player *s_player;

    unsigned char unknown_000[1660];
    int unknown_67c; // sent to the tracking service plus one
};

class ShopItemManager {
public:
    void UnlockByName(int name, bool notify, Player *player);
};

class Script {
public:
    enum eType { TYPE_0 };
    void run();
    void update(int elapsed);
};

class ScriptManager {
public:
    static ScriptManager *getInstance();
    Script *getScriptFromName(const char *name, Script::eType type) const;
};

namespace glot {
class TrackingManager {
public:
    static TrackingManager *GetInstance();
    void trackUnlock(int value, int item, int category); // unnamed in retail; the name is inferred
};
}

class Application {
public:
    static bool isGameLoaded();

    static Application *s_application;
    static bool s_isInLoadingAll;

    unsigned char unknown_00000[0x17ae8];
    StringManager *stringManager;
    ShopItemManager *shopItemManager;
};

class SaveGame {
public:
    static bool s_isLoadingSaveGame;
};

class Preferences {
public:
    Preferences();
    ~Preferences();
    static const char *GetDefaultFilename();
    void SampleAndSave(const char *filename);

private:
    int unknown_00[2];
};

struct Rtti {
    const char *name;
    const Rtti *parent;
};

class State {
public:
    virtual ~State();
    virtual const Rtti *getRtti() const;

    bool isKindOf(const Rtti &type) const
    {
        for (const Rtti *current = getRtti(); current; current = current->parent) {
            if (current == &type)
                return true;
        }
        return false;
    }
};

class GSSpaceCheckAtStartup : public State {
public:
    static const Rtti sRtti;
};

class StateMachine {
public:
    static StateMachine *getInstance();
    State *getCurrentState() { return states.size() ? states.back() : 0; }

    static bool s_isBeforSplashScreen;

private:
    int unknown_00[4];
    std::vector<State *, GameAllocator<State *> > states;
};

class Mission {
public:
    void decode();
    int getFirstCount()
    {
        decode();
        return firstCount;
    }
    int getSecondCount()
    {
        decode();
        return secondCount;
    }

    unsigned char unknown_00[44];
    int firstCount;  // the meaning of these counters is uncertain
    int unknown_30;
    int secondCount;
    unsigned char unknown_38[68];
    int firstTotal;
    int secondTotal;
};

struct SideStories { // the name is inferred
    int getCompleted()
    {
        int value = encoded / key;
        if (value != completed)
            completed = value;
        return completed;
    }

    unsigned char unknown_00[36];
    int total;
    int completed;
    int key;
    int encoded;
};

class StoryManager {
public:
    static StoryManager *getInstance();

    int unknown_00;
    Mission *mission;
    SideStories *side;
};

class Item {
public:
    int getId() const;
};

struct ObjectType { // the name is inferred
    unsigned char unknown_00[24];
    unsigned long long flags;
};

// Only the position of the function at +292 in the virtual table is known.
class LevelObject {
public:
    virtual void unknownSlot000();
    virtual void unknownSlot004();
    virtual void unknownSlot008();
    virtual void unknownSlot00c();
    virtual void unknownSlot010();
    virtual void unknownSlot014();
    virtual void unknownSlot018();
    virtual void unknownSlot01c();
    virtual void unknownSlot020();
    virtual void unknownSlot024();
    virtual void unknownSlot028();
    virtual void unknownSlot02c();
    virtual void unknownSlot030();
    virtual void unknownSlot034();
    virtual void unknownSlot038();
    virtual void unknownSlot03c();
    virtual void unknownSlot040();
    virtual void unknownSlot044();
    virtual void unknownSlot048();
    virtual void unknownSlot04c();
    virtual void unknownSlot050();
    virtual void unknownSlot054();
    virtual void unknownSlot058();
    virtual void unknownSlot05c();
    virtual void unknownSlot060();
    virtual void unknownSlot064();
    virtual void unknownSlot068();
    virtual void unknownSlot06c();
    virtual void unknownSlot070();
    virtual void unknownSlot074();
    virtual void unknownSlot078();
    virtual void unknownSlot07c();
    virtual void unknownSlot080();
    virtual void unknownSlot084();
    virtual void unknownSlot088();
    virtual void unknownSlot08c();
    virtual void unknownSlot090();
    virtual void unknownSlot094();
    virtual void unknownSlot098();
    virtual void unknownSlot09c();
    virtual void unknownSlot0a0();
    virtual void unknownSlot0a4();
    virtual void unknownSlot0a8();
    virtual void unknownSlot0ac();
    virtual void unknownSlot0b0();
    virtual void unknownSlot0b4();
    virtual void unknownSlot0b8();
    virtual void unknownSlot0bc();
    virtual void unknownSlot0c0();
    virtual void unknownSlot0c4();
    virtual void unknownSlot0c8();
    virtual void unknownSlot0cc();
    virtual void unknownSlot0d0();
    virtual void unknownSlot0d4();
    virtual void unknownSlot0d8();
    virtual void unknownSlot0dc();
    virtual void unknownSlot0e0();
    virtual void unknownSlot0e4();
    virtual void unknownSlot0e8();
    virtual void unknownSlot0ec();
    virtual void unknownSlot0f0();
    virtual void unknownSlot0f4();
    virtual void unknownSlot0f8();
    virtual void unknownSlot0fc();
    virtual void unknownSlot100();
    virtual void unknownSlot104();
    virtual void unknownSlot108();
    virtual void unknownSlot10c();
    virtual void unknownSlot110();
    virtual void unknownSlot114();
    virtual void unknownSlot118();
    virtual void unknownSlot11c();
    virtual void unknownSlot120();
    virtual LevelObject *unknownSlot124();

    unsigned char unknown_04[72];
    ObjectType *type;
    int metatype;
};

class GameObject : public LevelObject {
public:
    unsigned char unknown_54[164];
    int unknown_f8;
};

class Vehicle;
class DestructibleInfo;

class Character : public LevelObject {
public:
    bool isCurrentPlayer() const;

    unsigned char unknown_54[2172];
    int category;
};

extern int g_JumpCompleted;
extern int g_JumpCount;
extern bool g_devCheat;

class AchievementManager {
public:
    class Stat {
    public:
        Stat();
        ~Stat() { rules.clear(); }
        void decode();
        void encode();
        int getValue();
        void setValue(int newValue);
        char *formatString(char *buffer);

        void addRule(int rule) { rules.push_back(rule); }

        int unknown_00;
        int format;
        int unknown_08;
        int key;
        int encoded;
        int value;
        std::vector<int, GameAllocator<int> > rules;
    };

    struct AchievementRule {
        AchievementRule() : flags(0) {}
        ~AchievementRule() { achievements.clear(); }

        unsigned int operation;
        int statId;
        int threshold;
        unsigned int flags; // 2 when the rule is fulfilled
        std::vector<int, GameAllocator<int> > achievements;
    };

    struct Achievement {
        Achievement() : unknown_00(0), unknown_04(0), unknown_14(0), unknown_18(0), unknown_1c(0), trophy(0), flags(0) {}
        ~Achievement() { rules.clear(); }

        int unknown_00;
        int unknown_04;
        std::vector<int, GameAllocator<int> > rules;
        int unknown_14;
        int unknown_18;
        int unknown_1c;
        int trophy;
        unsigned int flags; // 2 when the achievement is completed
    };

    enum { FLAG_COMPLETED = 2 };

    void load(const char *name);
    void init();
    bool evaluate(Achievement &achievement);
    void checkAchievement(int id);
    void clear();
    Achievement *getAchievementFromID(int id) const;
    AchievementRule *getAchievementRuleFromID(int id) const;
    Stat *getConstStatFromID(int id);
    bool evaluateRule(AchievementRule &rule);
    bool IsAchievementCompleted(int id);
    int GetNumAchievementCompleted();
    void recordDeath(Character &character);
    void recordKillStreak(int value);
    void recordBulletHit();
    void recordDrink();
    void recordRadioListening(int station, unsigned int time);
    void recordNumPplBurntStat();
    void recordDistanceOnFoot();
    void recordDistanceByCarBike();
    void recordDistanceByChopper();
    void recordDistanceByBoat();
    void recordFallToDeath();
    void recordTimeInCover(int amount);
    void recordTimeSprinting(int amount);
    void recordWheelie(int value);
    void recordStoppie(int value);
    void incrementStat(int id, int amount);
    void clearStat(int id);
    void updateStat(int id);
    void updateRule(int id);
    void addCompletedAchievement(Achievement *achievement, bool save);
    void completeAchievement(int id, bool save);
    void setNextAchievementAsCompleted();
    void reset();
    void Delete();
    bool hasNewCompletedAchievements();
    Achievement *popCompletedAchievement();
    void pushCompletedAchievement(const Achievement *achievement);
    void recordDroppedCash(int amount);
    void recordMissionCash(int amount);
    void recordHealthPack(const Item &item);
    void recordNitroPack(const Item &item);
    void recordBloodlustPack(const Item &item);
    void recordDefensePack(const Item &item);
    void recordVoodooScrollPack(const Item &item);
    void recordCarCollectible(const Item &item);
    void recordBallCollectible(const Item &item);
    void recordCashCollectible(const Item &item);
    void recordArmor(const Item &item);
    void recordCashSpent(int amount);
    void recordCrushedVehicle(const Vehicle &);
    void recordDestroyedVehicle(const Vehicle &);
    void recordDestroyedGameObject(const GameObject &object);
    void recordDestroyedDestructible(const DestructibleInfo &);
    int getDestroyedDestructiblesCount();
    void recordAssaultOnParrot(const GameObject &object);
    void recordRepair(int value);
    void recordVehicleSpeed(int value);
    void recordDamage(int damage);
    void recordCarStolen(int);
    void recordAllCar(int car);
    void recordNbArrests();
    void recordBadgesEscaped(int count);
    void recordRanOverPed();
    void recordDrift(int value);
    void recordJump(int value);
    void recordStunt();
    void recordEndChapter(int chapter);
    void recordTaxiSideMission(int value);
    void recordAmbulanceSideMission(int value);
    void recordDeliverySideMission(int value);
    void recordWantedLevel(int level);
    void recordReputationLevel(int level);
    void recordMaxOutOneSkill();
    void recordMaxOutAllSkills();
    void recordWeapon(int weapon, bool lost);
    void recordClothes(int clothes, bool lost, int kind);
    void recordShopWeapon(int bit);
    void recordShopCarRental(int bit);
    void recordMissionEnded();
    void resetNumMissionStat();
    void updateProgressStat();
    void updateMaskStat(int id, int bit);
    void setMaxStat(int id, int value);
    void increaseStat(int id, int amount);
    void recordKilledWithWeapon(int weapon);

    static int s_statCount;
    static int s_ruleCount;
    static int s_achievementCount;
    static Stat *s_stats;
    static AchievementRule *s_rules;
    static Achievement *s_achievements;
    static std::list<const Achievement *, GameAllocator<const Achievement *> > s_completedAchievements;
};

template <class T> inline void SafeDeleteArray(T *&pointer)
{
    delete[] pointer;
    pointer = 0;
}

// NONMATCHING: 780 bytes, retail 748, with these flags. Retail keeps the end of the list in one register while it
// grows the second vector; this version mixes it with the end of the storage, which has the same value there.
// Tried: both orders of that comparison, three forms of the growth, and the growth by reference as in CCustomPakReader.
void AchievementManager::init()
{
    for (int i = 0; i < s_ruleCount; ++i) {
        int statId = s_rules[i].statId;
        if (statId >= 0 && statId < s_statCount)
            s_stats[statId].addRule(i);
    }
    for (int i = 0; i < s_achievementCount; ++i) {
        Achievement &achievement = s_achievements[i];
        for (int j = 0; j < achievement.rules.size(); ++j)
            s_rules[achievement.rules[j]].achievements.push_back(i);
    }
}
