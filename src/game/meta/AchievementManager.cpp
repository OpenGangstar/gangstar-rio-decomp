// FLAGS: -O3 -fno-strict-aliasing -fstack-protector
// Adapted from the matched Miami Vindication Achievements.cpp. Rio keeps each
// statistic encoded in memory, stores rule lists in vectors and numbers the
// statistics differently.
// Virtual functions carry the names and parameters of retail's vtables. Return types are not part of those names: they
// are inferred, and void may also stand for an unknown one.
// An empty enum stands for one whose values this file does not need.
// LevelObject also holds slots that retail adds in the derived classes.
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
        if (impl.finish != impl.limit) {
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
    if (impl.finish != impl.limit) {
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

class Character;
class LevelObject;
namespace glf {
class Rtti;
}
namespace glitch {
namespace core {
class quaternion;
template <class T> class aabbox3d;
template <class T> class vector3d;
}
namespace scene {
class ISceneNode;
}
namespace video {
class IVideoDriver;
}
}

// Only the position of the function at +292 in the virtual table is known.
class LevelObject {
public:
    virtual const glf::Rtti *GetRtti() const;
    virtual glitch::scene::ISceneNode *grabSceneNode(int id, void ***parameters, bool unknown);
    virtual void dropSceneNode();
    virtual void setupSceneNode(int id, glitch::scene::ISceneNode *node, int unknown, void **parameters);
    virtual void enable();
    virtual void disable();
    virtual ~LevelObject();
    virtual void Release();
    virtual int getProperty(int property) const;
    virtual void setProperty(int property, int value);
    virtual bool isTaggedForKill() const;
    virtual void notify(int event, LevelObject *source);
    virtual float getTargetingOffset() const;
    virtual void loadSceneNode(bool forced);
    virtual void WarmUp();
    virtual void OnSpawn();
    virtual void OnDespawn();
    virtual void setSpawnType(int type);
    virtual int getSpawnType();
    virtual int getReputationReward() const;
    virtual int getHighlightOffset() const;
    virtual unsigned short GetMeshID() const;
    virtual unsigned short GetMatID() const;
    virtual unsigned short GetTriID() const;
    virtual int GetTriUID() const;
    virtual bool IsVisible() const;
    virtual glitch::core::vector3d<float> GetPosition() const;
    virtual const glitch::core::quaternion &GetRotation() const;
    virtual glitch::core::vector3d<float> GetRight() const;
    virtual glitch::core::vector3d<float> GetFront() const;
    virtual void SetPosition(const glitch::core::vector3d<float> &value);
    virtual void SetRotation(const glitch::core::vector3d<float> &direction);
    virtual void SetRotation(const glitch::core::quaternion &rotation);
    virtual void moveTo(LevelObject *target);
    virtual const void *getBody() const;
    virtual int getMaxHealth() const;
    virtual int getHealth() const;
    virtual bool isDead() const;
    virtual bool isAlive() const;
    virtual float getSpeed() const;
    virtual glitch::core::vector3d<float> getLinearVelocity() const;
    virtual float getHeight() const;
    virtual float getLockScale() const;
    virtual float getLockOffset() const;
    virtual void notifyTargeted(bool targeted, Character *character);
    virtual glitch::scene::ISceneNode *getSkinMesh();
    virtual const glitch::core::aabbox3d<float> &getBoundingBox();
    virtual void Update(int elapsed);
    virtual void Stop();
    virtual void init();
    virtual void clean();
    virtual int applyDamage(int damage, int kind, LevelObject *source, int unknown);
    virtual void debug(glitch::video::IVideoDriver *driver);
    virtual int playSFX(int sound);
    virtual void hide(bool update);
    virtual void show(bool update);
    virtual void notifyDespawned(LevelObject *object);
    virtual void *getSunOcclusion();
    virtual float updateSunOcclusion();
    virtual void onSetLod(unsigned char);
    virtual bool hasLod() const;
    virtual bool canDelete() const;
    virtual void addToDebugger();
    virtual void removeFromDebugger();
    virtual void unknownSlot104();
    virtual void unknownSlot108();
    virtual void unknownSlot10c();
    virtual void unknownSlot110();
    virtual void unknownSlot114();
    virtual void unknownSlot118();
    virtual void unknownSlot11c();
    virtual void unknownSlot120();
    virtual LevelObject *getAttacker() const;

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

AchievementManager::Stat::Stat() : value(0)
{
    encode();
}

void AchievementManager::Stat::decode()
{
    int decoded = encoded / key;
    if (value != decoded)
        value = decoded;
}

void AchievementManager::Stat::encode()
{
    int keys[] = {13, 17, 19, 29, 31, 57, 97};
    key = keys[lrand48() % 7];
    encoded = value * key;
}

int AchievementManager::Stat::getValue()
{
    decode();
    return value;
}

void AchievementManager::Stat::setValue(int newValue)
{
    decode();
    value = newValue;
    encode();
}

char *AchievementManager::Stat::formatString(char *buffer)
{
    switch (format) {
    case 0:
    case 1: {
        StringManager *strings = Application::s_application->stringManager;
        strcpy(buffer, strings->formatAmount(getValue(), true, format == 1));
        break;
    }
    case 2:
        sprintf(buffer, "%i%", getValue() <= 0);
        break;
    case 3: {
        int total = getValue();
        int minutes = total / 60;
        int hours = minutes / 60;
        sprintf(buffer, "%02i:%02i:%02i", hours, minutes % 60, total % 60);
        break;
    }
    case 4: {
        int bits = getValue();
        int count = 0;
        for (int i = 0; i < 32; ++i) {
            count += bits & 1;
            bits >>= 1;
        }
        sprintf(buffer, "%d", count);
        break;
    }
    }
    return buffer;
}

AchievementManager::Achievement *AchievementManager::getAchievementFromID(int id) const
{
    return &s_achievements[id];
}

AchievementManager::AchievementRule *AchievementManager::getAchievementRuleFromID(int id) const
{
    return &s_rules[id];
}

AchievementManager::Stat *AchievementManager::getConstStatFromID(int id)
{
    return &s_stats[id];
}

bool AchievementManager::evaluateRule(AchievementRule &rule)
{
    if ((rule.flags & 2) && !(rule.operation & 4))
        return true;
    Stat *stat = getConstStatFromID(rule.statId);
    bool result;
    switch (rule.operation) {
    case 1:
        result = stat->getValue() == rule.threshold;
        break;
    case 2:
        result = stat->getValue() > rule.threshold;
        break;
    case 3:
        result = stat->getValue() >= rule.threshold;
        break;
    case 4:
        result = stat->getValue() < rule.threshold;
        break;
    case 5:
        result = stat->getValue() <= rule.threshold;
        break;
    case 8:
        result = (stat->getValue() & rule.threshold) == rule.threshold;
        break;
    default:
        glf::Console::Println("!!! WRONG OPERATION TYPE %i !!!\n", rule.operation);
        return false;
    }
    if (result)
        rule.flags |= 2;
    return result;
}

bool AchievementManager::IsAchievementCompleted(int id)
{
    return (s_achievements[id].flags >> 1) & 1;
}

int AchievementManager::GetNumAchievementCompleted()
{
    int completed = 0;
    for (int i = 0; i < s_achievementCount; ++i) {
        if (s_achievements[i].flags & FLAG_COMPLETED)
            ++completed;
    }
    return completed;
}

void AchievementManager::recordDeath(Character &character)
{
    if (character.isCurrentPlayer()) {
        incrementStat(23, 1);
        return;
    }
    incrementStat(6, 1);
    switch (character.category) {
    case 1:
        incrementStat(8, 1);
        break;
    case 2:
        incrementStat(10, 1);
        break;
    case 3:
        incrementStat(9, 1);
        break;
    case 4:
        incrementStat(9, 1);
        break;
    case 5:
        incrementStat(9, 1);
        break;
    }
    switch (character.metatype) {
    case 241:
        incrementStat(12, 1);
        break;
    case 393:
        incrementStat(11, 1);
        break;
    }
    if (character.getAttacker()->type->flags & 8)
        incrementStat(19, 1);
}

void AchievementManager::recordKillStreak(int value)
{
    setMaxStat(7, value);
}

void AchievementManager::recordBulletHit()
{
    incrementStat(5, 1);
}

void AchievementManager::recordDrink()
{
    incrementStat(26, 1);
}

void AchievementManager::recordRadioListening(int station, unsigned int time)
{
    switch (station) {
    case 4:
        increaseStat(81, time);
        break;
    case 1:
        increaseStat(78, time);
        break;
    case 2:
        increaseStat(79, time);
        break;
    case 3:
        increaseStat(80, time);
        break;
    case 0:
        increaseStat(77, time);
        break;
    }
    int total = s_stats[77].getValue() + s_stats[78].getValue() + s_stats[79].getValue()
        + s_stats[80].getValue() + s_stats[81].getValue();
    s_stats[27].setValue(total / 60);
}

void AchievementManager::recordNumPplBurntStat()
{
    incrementStat(15, 1);
}

void AchievementManager::recordDistanceOnFoot()
{
    incrementStat(33, 1);
}

void AchievementManager::recordDistanceByCarBike()
{
    incrementStat(36, 1);
}

void AchievementManager::recordDistanceByChopper()
{
    incrementStat(32, 1);
}

void AchievementManager::recordDistanceByBoat()
{
    incrementStat(37, 1);
}

void AchievementManager::recordFallToDeath()
{
    incrementStat(60, 1);
}

void AchievementManager::recordTimeInCover(int amount)
{
    incrementStat(34, amount);
}

void AchievementManager::recordTimeSprinting(int amount)
{
    incrementStat(35, amount);
}

void AchievementManager::recordWheelie(int value)
{
    setMaxStat(42, value);
}

void AchievementManager::recordStoppie(int value)
{
    setMaxStat(43, value);
}

void AchievementManager::incrementStat(int id, int amount)
{
    int value = s_stats[id].getValue();
    s_stats[id].setValue(value + amount);
    updateStat(id);
}

void AchievementManager::clearStat(int id)
{
    s_stats[id].setValue(0);
    updateStat(id);
}

void AchievementManager::updateStat(int id)
{
    const int count = static_cast<int>(s_stats[id].rules.size());
    for (int i = 0; i < count; ++i)
        updateRule(s_stats[id].rules[i]);
}

void AchievementManager::addCompletedAchievement(Achievement *achievement, bool save)
{
    if (!Application::s_isInLoadingAll && !SaveGame::s_isLoadingSaveGame)
        s_completedAchievements.push_back(achievement);
    if (Application::isGameLoaded())
        updateProgressStat();
    if (save) {
        State *state = StateMachine::getInstance()->getCurrentState();
        if (state && state->isKindOf(GSSpaceCheckAtStartup::sRtti))
            return;
        if (!StateMachine::s_isBeforSplashScreen) {
            Preferences preferences;
            preferences.SampleAndSave(Preferences::GetDefaultFilename());
        }
    }
}

void AchievementManager::completeAchievement(int id, bool save)
{
    if (!s_achievements)
        return;
    Achievement *achievement = &s_achievements[id];
    achievement->flags |= FLAG_COMPLETED;
    addCompletedAchievement(achievement, save);
    uploadTrophy(achievement->trophy);
}

void AchievementManager::setNextAchievementAsCompleted()
{
    for (int i = 0; i < s_achievementCount; i++) {
        if (!(s_achievements[i].flags & FLAG_COMPLETED)) {
            completeAchievement(i, true);
            return;
        }
    }
}

void AchievementManager::reset()
{
    for (int i = 0; i < s_statCount; i++)
        s_stats[i].setValue(0);
    for (int i = 0; i < s_ruleCount; i++)
        s_rules[i].flags &= ~2;
}

void AchievementManager::Delete()
{
    if (!g_devCheat)
        return;
    for (int i = 0; i < s_statCount; i++)
        s_stats[i].setValue(0);
    for (int i = 0; i < s_ruleCount; i++)
        s_rules[i].flags &= ~2;
    for (int i = 0; i < s_achievementCount; i++)
        s_achievements[i].flags &= ~FLAG_COMPLETED;
    s_completedAchievements.clear();
}

bool AchievementManager::hasNewCompletedAchievements()
{
    return s_completedAchievements.size() != 0;
}

AchievementManager::Achievement *AchievementManager::popCompletedAchievement()
{
    Achievement *achievement = 0;
    if (!s_completedAchievements.empty()) {
        achievement = const_cast<Achievement *>(s_completedAchievements.front());
        s_completedAchievements.pop_front();
    }
    return achievement;
}

void AchievementManager::pushCompletedAchievement(const Achievement *achievement)
{
    s_completedAchievements.push_front(achievement);
}

void AchievementManager::recordDroppedCash(int amount)
{
    incrementStat(1, amount);
    incrementStat(3, amount);
}

void AchievementManager::recordMissionCash(int amount)
{
    incrementStat(1, amount);
    incrementStat(2, amount);
}

void AchievementManager::recordHealthPack(const Item &item)
{
    incrementStat(24, 1);
    updateMaskStat(53, item.getId());
}

void AchievementManager::recordNitroPack(const Item &item)
{
    incrementStat(44, 1);
    updateMaskStat(73, item.getId());
}

void AchievementManager::recordBloodlustPack(const Item &item)
{
    incrementStat(45, 1);
    updateMaskStat(74, item.getId());
}

void AchievementManager::recordDefensePack(const Item &item)
{
    incrementStat(46, 1);
    updateMaskStat(75, item.getId());
}

void AchievementManager::recordVoodooScrollPack(const Item &item)
{
    incrementStat(47, 1);
    updateMaskStat(76, item.getId());
}

void AchievementManager::recordCarCollectible(const Item &item)
{
    updateMaskStat(69, item.getId());
}

void AchievementManager::recordBallCollectible(const Item &item)
{
    updateMaskStat(70, item.getId());
}

void AchievementManager::recordCashCollectible(const Item &item)
{
    updateMaskStat(71, item.getId());
}

void AchievementManager::recordArmor(const Item &item)
{
    incrementStat(25, 1);
    updateMaskStat(54, item.getId());
}

void AchievementManager::recordCashSpent(int amount)
{
    incrementStat(4, amount);
}

void AchievementManager::recordCrushedVehicle(const Vehicle &)
{
    incrementStat(17, 1);
}

void AchievementManager::recordDestroyedVehicle(const Vehicle &)
{
    incrementStat(30, 1);
    glf::Console::Println("CAR DESTROYED: %i\n", s_stats[30].getValue());
}

void AchievementManager::recordDestroyedGameObject(const GameObject &object)
{
    if (object.metatype != 343)
        incrementStat(18, 1);
    glf::Console::Println("CAR DESTROYED: %i\n", s_stats[18].getValue());
}

void AchievementManager::recordDestroyedDestructible(const DestructibleInfo &)
{
    incrementStat(18, 1);
    glf::Console::Println("CAR DESTROYED: %i\n", s_stats[18].getValue());
}

int AchievementManager::getDestroyedDestructiblesCount()
{
    return s_stats[18].getValue();
}

void AchievementManager::recordAssaultOnParrot(const GameObject &object)
{
    updateMaskStat(20, object.unknown_f8);
}

void AchievementManager::recordRepair(int value)
{
    incrementStat(29, 1);
    setMaxStat(28, value);
}

void AchievementManager::recordVehicleSpeed(int value)
{
    setMaxStat(38, value);
}

void AchievementManager::recordDamage(int damage)
{
    s_stats[41].getValue();
    setMaxStat(41, damage);
    s_stats[41].getValue();
}

void AchievementManager::recordCarStolen(int)
{
    incrementStat(31, 1);
}

void AchievementManager::recordAllCar(int car)
{
    if (car == -1)
        return;
    int cars = s_stats[50].getValue();
    s_stats[50].setValue(cars | 1 << car);
    updateStat(50);
}

void AchievementManager::recordNbArrests()
{
    incrementStat(22, 1);
}

void AchievementManager::recordBadgesEscaped(int count)
{
    incrementStat(21, count);
}

void AchievementManager::recordRanOverPed()
{
    incrementStat(16, 1);
}

void AchievementManager::recordDrift(int value)
{
    setMaxStat(39, value);
}

void AchievementManager::recordJump(int value)
{
    setMaxStat(40, value);
}

void AchievementManager::recordStunt()
{
    ++g_JumpCompleted;
    s_stats[82].setValue(g_JumpCompleted * 100.0f / g_JumpCount);
}

void AchievementManager::recordEndChapter(int chapter)
{
    if (chapter == 0)
        incrementStat(64, 1);
    else if (chapter == 1)
        incrementStat(65, 1);
    else if (chapter == 2)
        incrementStat(66, 1);
    else if (chapter == 3)
        incrementStat(67, 1);
    else if (chapter == 4)
        incrementStat(68, 1);
}

void AchievementManager::recordTaxiSideMission(int value)
{
    setMaxStat(56, value);
}

void AchievementManager::recordAmbulanceSideMission(int value)
{
    setMaxStat(57, value);
}

void AchievementManager::recordDeliverySideMission(int value)
{
    setMaxStat(58, value);
}

void AchievementManager::recordWantedLevel(int level)
{
    s_stats[48].setValue(level);
    updateStat(48);
}

void AchievementManager::recordReputationLevel(int level)
{
    s_stats[63].setValue(level + 1);
    updateStat(63);
}

void AchievementManager::recordMaxOutOneSkill()
{
    s_stats[61].setValue(1);
    updateStat(61);
}

void AchievementManager::recordMaxOutAllSkills()
{
    s_stats[62].setValue(1);
    updateStat(62);
}

void AchievementManager::recordWeapon(int weapon, bool lost)
{
    if (!lost) {
        int weapons = s_stats[49].getValue();
        s_stats[49].setValue(weapons | 1 << weapon);
    } else {
        s_stats[49].setValue(s_stats[49].value & ~(1 << weapon));
    }
    updateStat(49);
}

void AchievementManager::recordClothes(int clothes, bool lost, int kind)
{
    const int stat = kind != 1 ? 72 : 83;
    if (!lost) {
        int owned = s_stats[stat].getValue();
        s_stats[stat].setValue(owned | 1 << clothes);
    } else {
        int owned = s_stats[stat].getValue();
        s_stats[stat].setValue(owned & ~(1 << clothes));
    }
    updateStat(stat);
}

void AchievementManager::recordShopWeapon(int bit)
{
    updateMaskStat(51, bit);
}

void AchievementManager::recordShopCarRental(int bit)
{
    updateMaskStat(52, bit);
}

void AchievementManager::recordMissionEnded()
{
    incrementStat(59, 1);
    updateProgressStat();
}

void AchievementManager::resetNumMissionStat()
{
    s_stats[59].setValue(0);
    updateProgressStat();
}

void AchievementManager::updateProgressStat()
{
    Mission *mission = StoryManager::getInstance()->mission;
    int missions = mission->firstTotal + mission->secondTotal;
    float percentPerMission = 100.0f / (missions + StoryManager::getInstance()->side->total);
    int completed = mission->getFirstCount();
    completed += mission->getSecondCount();
    completed += StoryManager::getInstance()->side->getCompleted();
    float progress = percentPerMission;
    progress *= completed;
    s_stats[0].setValue(progress);
}

void AchievementManager::updateMaskStat(int id, int bit)
{
    int value = s_stats[id].getValue();
    s_stats[id].setValue(value | 1 << bit);
    updateStat(id);
}

void AchievementManager::setMaxStat(int id, int value)
{
    if (s_stats[id].getValue() < value) {
        s_stats[id].setValue(value);
        updateStat(id);
    }
}

void AchievementManager::increaseStat(int id, int amount)
{
    int value = s_stats[id].getValue();
    s_stats[id].setValue(value + amount);
    updateStat(id);
}

void AchievementManager::recordKilledWithWeapon(int weapon)
{
    switch (weapon) {
    case 37:
    case 248:
        incrementStat(14, 1);
        break;
    case 309:
        incrementStat(13, 1);
        break;
    }
}

bool AchievementManager::evaluate(Achievement &achievement)
{
    bool completed = true;
    for (int i = 0; i < achievement.rules.size(); ++i) {
        if (!evaluateRule(s_rules[achievement.rules[i]]))
            completed = false;
    }
    if (!completed)
        return completed;

    ShopItemManager *shop = Application::s_application->shopItemManager;
    ScriptManager *scripts = ScriptManager::getInstance();
    bool first = !(achievement.flags & FLAG_COMPLETED);
    switch (achievement.rules[0]) {
    case 9:
        shop->UnlockByName(12345, true, 0);
        glot::TrackingManager::GetInstance()->trackUnlock(Player::s_player->unknown_67c + 1, 9081, 9014);
        break;
    case 10:
        shop->UnlockByName(12342, true, 0);
        glot::TrackingManager::GetInstance()->trackUnlock(Player::s_player->unknown_67c + 1, 9080, 9014);
        break;
    case 11:
        shop->UnlockByName(12356, true, 0);
        glot::TrackingManager::GetInstance()->trackUnlock(Player::s_player->unknown_67c + 1, 9083, 9014);
        break;
    case 28: {
        shop->UnlockByName(12370, true, 0);
        glot::TrackingManager::GetInstance()->trackUnlock(Player::s_player->unknown_67c + 1, 9098, 9014);
        if (first) {
            Script *script = scripts->getScriptFromName("CarCollectible_Script", Script::TYPE_0);
            if (script) {
                script->run();
                script->update(0);
            }
        }
        break;
    }
    case 29: {
        shop->UnlockByName(12428, true, 0);
        glot::TrackingManager::GetInstance()->trackUnlock(Player::s_player->unknown_67c + 1, 9035, 9010);
        if (first) {
            Script *script = scripts->getScriptFromName("BallCollectible_Script", Script::TYPE_0);
            if (script) {
                script->run();
                script->update(0);
            }
        }
        break;
    }
    case 30:
        if (first) {
            Script *script = scripts->getScriptFromName("CashCollectible_Script", Script::TYPE_0);
            if (script) {
                script->run();
                script->update(0);
            }
        }
        break;
    }
    return completed;
}

void AchievementManager::clear()
{
    SafeDeleteArray(s_stats);
    SafeDeleteArray(s_rules);
    SafeDeleteArray(s_achievements);
}
