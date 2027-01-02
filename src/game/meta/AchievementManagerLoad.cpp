// FLAGS: -O2 -fno-strict-aliasing -fsigned-char -fstack-protector
// AchievementManager::load has its own file because only -O2 gives its loop comparison.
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

template <class T> class GameAllocator {
};

namespace std {
// The part of libstdc++'s vector that this file uses.
template <class T, class Allocator> class vector {
public:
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
    T &back() { return *(finish - 1); }
    void clear() { eraseAtEnd(start); }
    void eraseAtEnd(T *position)
    {
        destroy(position, finish);
        finish = position;
    }
    static void destroy(T *first, T *last)
    {
        for (; first != last; ++first)
            first->~T();
    }
    void push_back(const T &value);
    void resize(unsigned int count); // unnamed in retail

private:
    T *start;
    T *finish;
    T *limit;
};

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

void AchievementManager::load(const char *name)
{
    ResStream resource(name, 1);
    DataStream stream(resource, static_cast<DataStream::endian>(0));

    s_ruleCount = stream.ReadInt();
    s_rules = new ("e:\\HRP\\GangstarRio\\project_vs2008/../sources_spec/Game/Achievements/Achievements.cpp", 175, 2) AchievementRule[s_ruleCount];
    for (int i = 0; i < s_ruleCount; ++i) {
        AchievementRule &rule = s_rules[i];
        rule.operation = stream.ReadInt();
        rule.statId = stream.ReadInt();
        rule.threshold = stream.ReadInt();
    }

    s_achievementCount = stream.ReadInt();
    s_achievements = new ("e:\\HRP\\GangstarRio\\project_vs2008/../sources_spec/Game/Achievements/Achievements.cpp", 183, 2) Achievement[s_achievementCount];
    for (int i = 0; i < s_achievementCount; ++i) {
        Achievement &achievement = s_achievements[i];
        achievement.unknown_00 = stream.ReadInt();
        achievement.unknown_04 = stream.ReadInt();
        achievement.rules.resize(stream.ReadInt());
        for (int j = 0; j < achievement.rules.size(); ++j)
            achievement.rules[j] = stream.ReadInt();
        achievement.unknown_14 = stream.ReadInt();
        achievement.unknown_18 = stream.ReadInt();
        achievement.unknown_1c = stream.ReadInt();
        achievement.trophy = stream.ReadInt();
    }

    s_statCount = stream.ReadInt();
    s_stats = new ("e:\\HRP\\GangstarRio\\project_vs2008/../sources_spec/Game/Achievements/Achievements.cpp", 191, 2) Stat[s_statCount];
    for (int i = 0; i < s_statCount; ++i) {
        Stat &stat = s_stats[i];
        stat.unknown_00 = stream.ReadInt();
        stat.format = stream.ReadInt();
        stat.unknown_08 = stream.ReadInt();
    }
}
