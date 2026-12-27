// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// Reused from gangstar-mv-decomp (src/game/characters/NPC.cpp) and adapted to Rio.
extern "C" void __assert2(const char *file, int line, const char *function, const char *expression);
void *CustomAlloc(unsigned int size);
inline void *operator new(__SIZE_TYPE__, void *pointer) throw() { return pointer; }
void *CustomAlloc(unsigned int size, const char *file, int line, int hint);

inline void *operator new(__SIZE_TYPE__ size, const char *file, int line, int hint)
{
    return CustomAlloc(size, file, line, hint);
}

namespace __gnu_cxx {
int __exchange_and_add(volatile int *value, int amount);
}
void CustomFree(void *pointer, int hint);

template <typename T>
class GameAllocator {
};

// The parts of the reference-counted libstdc++ string that this file uses.
namespace std {

template <typename T>
struct char_traits;

template <typename Char, typename Traits, typename Alloc>
class basic_string {
    struct _Rep {
        static __SIZE_TYPE__ _S_empty_rep_storage[];

        void dispose()
        {
            if (__builtin_expect(this != reinterpret_cast<_Rep *>(&_S_empty_rep_storage), false)) {
                if (__gnu_cxx::__exchange_and_add(&references, -1) <= 0)
                    CustomFree(this, 0);
            }
        }

        __SIZE_TYPE__ length;
        __SIZE_TYPE__ capacity;
        int references;
    };

public:
    basic_string() : data(reinterpret_cast<Char *>(reinterpret_cast<_Rep *>(&_Rep::_S_empty_rep_storage) + 1)) {}
    basic_string(const Char *text, const Alloc &allocator = Alloc());
    ~basic_string() { (reinterpret_cast<_Rep *>(data) - 1)->dispose(); }
    const Char *c_str() const { return data; }

private:
    Char *data;
};

}

typedef std::basic_string<char, std::char_traits<char>, GameAllocator<char> > GameString;

namespace glf {
struct Rtti;
}

namespace glitch {

class IReferenceCountedBase {
public:
    void grab() const { __sync_add_and_fetch(&references, 1); }

private:
    mutable int references;
};

class IReferenceCounted : public IReferenceCountedBase {
public:
    virtual ~IReferenceCounted();
    virtual void onDelete();
};

inline void intrusive_ptr_add_ref(const IReferenceCountedBase *object)
{
    object->grab();
}

void intrusive_ptr_release(const IReferenceCounted *object);

}

namespace boost {

template <typename T>
class intrusive_ptr {
public:
    intrusive_ptr() : px(0) {}
    intrusive_ptr(T *pointer) : px(pointer)
    {
        if (px)
            intrusive_ptr_add_ref(px);
    }
    intrusive_ptr(const intrusive_ptr &other) : px(other.px)
    {
        if (px)
            intrusive_ptr_add_ref(px);
    }
    ~intrusive_ptr()
    {
        if (px)
            intrusive_ptr_release(px);
    }
    intrusive_ptr &operator=(const intrusive_ptr &other)
    {
        intrusive_ptr(other).swap(*this);
        return *this;
    }
    intrusive_ptr &operator=(T *pointer)
    {
        intrusive_ptr(pointer).swap(*this);
        return *this;
    }
    T *operator->() const
    {
        if (!(px != 0))
            __assert2("../../lib/glitch/include/boost/smart_ptr/intrusive_ptr.hpp", 166, __PRETTY_FUNCTION__, "px != 0");
        return px;
    }
    T *get() const { return px; }
    operator bool() const { return px != 0; }
    void swap(intrusive_ptr &other)
    {
        T *previous = px;
        px = other.px;
        other.px = previous;
    }

private:
    T *px;
};

}

namespace glitch {
namespace core {

template <typename T>
struct vector3d {
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    vector3d(const vector3d &other) : X(other.X), Y(other.Y), Z(other.Z) {}

    T X, Y, Z;
};

template <typename T>
struct aabbox3d {
    aabbox3d(const aabbox3d &other) : MinEdge(other.MinEdge), MaxEdge(other.MaxEdge) {}

    vector3d<T> MinEdge;
    vector3d<T> MaxEdge;
};

class quaternion;

}

namespace video {
class IVideoDriver;

struct SColor {
    SColor(unsigned char red, unsigned char green, unsigned char blue, unsigned char alpha)
        : R(red), G(green), B(blue), A(alpha)
    {
    }

    unsigned int R : 8;
    unsigned int G : 8;
    unsigned int B : 8;
    unsigned int A : 8;
};
}

namespace collada {
class CColladaFactory;
}

namespace scene {

class ISceneNode : public virtual IReferenceCounted {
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
    virtual const core::aabbox3d<float> &getBoundingBox() const;
    virtual void unknown_4c();
    virtual void unknown_50();
    virtual void unknown_54();
    virtual void unknown_58();
    virtual void unknown_5c();
    virtual void unknown_60();
    virtual void unknown_64();
    virtual void unknown_68();
    virtual void unknown_6c();
    virtual void addChild(boost::intrusive_ptr<ISceneNode> child);

    boost::intrusive_ptr<ISceneNode> getSceneNodeFromUID(const char *uid);
    ISceneNode *getParent() const { return parent; }

private:
    unsigned char unknown_n04[212];
    ISceneNode *parent; // +0xd8
};

}
}

class b2Body;
class DataStream;
class Vehicle;
class Weapon;
class WeaponInfos;

namespace GS3DStuff {
enum eColorType { COLOR_3 = 3 };
void SetColor(glitch::scene::ISceneNode *node, glitch::video::SColor color, eColorType type);
}

namespace std {

// The parts of the libstdc++ list and vector that this file uses.
struct _List_node_base {
    _List_node_base *next;
    _List_node_base *previous;

    void hook(_List_node_base *position); // Unnamed in retail.
    void unhook();                        // Unnamed in retail.
};

template <typename T>
struct _List_node : _List_node_base {
    T value;
};

template <typename T, typename Alloc>
class list {
public:
    list() { reset(); }
    ~list() { freeNodes(); }
    void clear()
    {
        freeNodes();
        reset();
    }

    class iterator {
    public:
        explicit iterator(_List_node_base *node_) : node(node_) {}
        T &operator*() const { return static_cast<_List_node<T> *>(node)->value; }
        T *operator->() const { return &static_cast<_List_node<T> *>(node)->value; }
        iterator &operator++()
        {
            node = node->next;
            return *this;
        }
        bool operator!=(const iterator &other) const { return node != other.node; }

        _List_node_base *node;
    };

    iterator begin() { return iterator(root.next); }
    iterator end() { return iterator(&root); }
    void push_back(const T &value)
    {
        _List_node<T> *node = static_cast<_List_node<T> *>(CustomAlloc(sizeof(_List_node<T>)));
        new (&node->value) T(value);
        node->hook(&root);
    }
    iterator erase(iterator position)
    {
        iterator following(position.node->next);
        position.node->unhook();
        CustomFree(static_cast<_List_node<T> *>(position.node), 0);
        return following;
    }

private:
    void reset()
    {
        root.next = &root;
        root.previous = &root;
    }
    void freeNodes()
    {
        _List_node<T> *node = static_cast<_List_node<T> *>(root.next);
        while (node != &root) {
            _List_node<T> *released = node;
            node = static_cast<_List_node<T> *>(node->next);
            CustomFree(released, 0);
        }
    }

    _List_node_base root;
};

// Storage only; the elements that this file uses need no destruction.
template <typename T, typename Alloc>
class vector {
public:
    vector() : start(0), finish(0), end_of_storage(0) {}
    ~vector()
    {
        if (start)
            CustomFree(start, 0);
    }
    bool empty() const { return start == finish; }
    T &front() { return *start; }
    const T &operator[](int index) const { return start[index]; }

private:
    T *start;
    T *finish;
    T *end_of_storage;
};

}

namespace Structs {

struct GameObjectBasic {
    GameObjectBasic() : unknown_0c(0), unknown_10(0), unknown_14(0) {}
    ~GameObjectBasic();

    int unknown_00;
    GameString unknown_04;
    int unknown_08;
    int unknown_0c;
    int unknown_10;
    int unknown_14;
    int unknown_18[4];
    GameString unknown_28;
    int unknown_2c;
    GameString unknown_30;
    GameString unknown_34;
    int unknown_38[11];
};

struct NPC : GameObjectBasic {
    void Read(DataStream &stream);

    bool unknown_64;
    int animation_set;
    bool unknown_6c;
    int unknown_70;
    std::vector<int, GameAllocator<int> > unknown_74;
    std::vector<int, GameAllocator<int> > unknown_80;
    bool unknown_8c;
    int cash;
    GameString unknown_94;
    int unknown_98;
    int unknown_9c;
    float unknown_a0;
    int faction;
    float unknown_a8;
    int unknown_ac;
    float unknown_b0;
    float unknown_b4;
    float unknown_b8;
    float unknown_bc;
    bool unknown_c0;
    float unknown_c4;
    int level;
    int unknown_cc;
    int health;
    int unknown_d4;
    float unknown_d8;
    int unknown_dc;
    float unknown_e0;
    int unknown_e4;
    int unknown_e8;
    float unknown_ec;
    int unknown_f0;
    int unknown_f4;
    int weapon;
};

}

class LevelObject;

typedef void (*UnsetupCallback)(int, glitch::scene::ISceneNode *, int, void **);
void NpcUnsetupSceneNode(int, glitch::scene::ISceneNode *, int, void **);

class LevelObject;
class Character;

// The two bases own the virtual tables at +0 and +4; their retail names are not known.
class LevelObjectInterface {
public:
    virtual const glf::Rtti * GetRtti() const;
};

class LevelObjectListener {
public:
    virtual void notify(int, LevelObject *);
};

// Virtual functions follow the retail table. Return types that this file does not use are void.
class LevelObject : public LevelObjectInterface, public LevelObjectListener {
public:
    virtual glitch::scene::ISceneNode * grabSceneNode(int, void***, bool);
    virtual void dropSceneNode();
    virtual UnsetupCallback setupSceneNode(int, glitch::scene::ISceneNode*, int, void**);
    virtual void enable();
    virtual void disable();
    virtual ~LevelObject();
    virtual void Release();
    virtual void getProperty(int) const;
    virtual void setProperty(int, int);
    virtual bool isTaggedForKill() const;
    virtual void notify(int, LevelObject*);
    virtual void getTargetingOffset() const;
    virtual void loadSceneNode(bool);
    virtual void WarmUp();
    virtual void OnSpawn();
    virtual void OnDespawn();
    virtual void setSpawnType(int);
    virtual void getSpawnType();
    virtual void getReputationReward() const;
    virtual void getHighlightOffset() const;
    virtual void GetMeshID() const;
    virtual void GetMatID() const;
    virtual void GetTriID() const;
    virtual void GetTriUID() const;
    virtual void IsVisible() const;
    virtual glitch::core::vector3d<float> GetPosition() const;
    virtual void GetRotation() const;
    virtual void GetRight() const;
    virtual void GetFront() const;
    virtual void SetPosition(glitch::core::vector3d<float> const&);
    virtual void SetRotation(glitch::core::vector3d<float> const&);
    virtual void SetRotation(glitch::core::quaternion const&);
    virtual void moveTo(LevelObject*);
    virtual b2Body * getBody() const;
    virtual void getMaxHealth() const;
    virtual void getHealth() const;
    virtual bool isDead() const;
    virtual void isAlive() const;
    virtual void getSpeed() const;
    virtual void getLinearVelocity() const;
    virtual void getHeight() const;
    virtual void getLockScale() const;
    virtual void getLockOffset() const;
    virtual void notifyTargeted(bool, Character*);
    virtual glitch::scene::ISceneNode * getSkinMesh();
    virtual void getBoundingBox();
    virtual void Update(int);
    virtual void Stop();
    virtual void init();
    virtual void clean();
    virtual int applyDamage(int, int, LevelObject*, int);
    virtual void debug(glitch::video::IVideoDriver*);
    virtual void playSFX(int);
    virtual void hide(bool);
    virtual void show(bool);
    virtual void notifyDespawned(LevelObject*);
    virtual void getSunOcclusion();
    virtual void updateSunOcclusion();
    virtual void onSetLod(unsigned char);
    virtual void hasLod() const;
    virtual void canDelete() const;
    virtual void addToDebugger();
    virtual void removeFromDebugger();
    enum { TARGETED = 0x20, TARGETABLE = 4 }; // Names are inferred.

    void setMapIcon(int icon);
    void showHighlight(int highlight);
    bool hasNodePool() const;
    int getNodePoolID() const;
    bool isActor() const;
    bool isEnabled() const;

    struct Info {
        unsigned char unknown_00[16];
        int type;
        int unknown_14;
        unsigned long long flags;
        bool is_vehicle;
    };

    unsigned int flags;                    // +0x08
    class GameObjectManager *manager;      // +0x0c
    int unknown_10;
    LevelObject *next;                     // +0x14
    unsigned char unknown_18[12];
    glitch::scene::ISceneNode *scene_node; // +0x24
    unsigned char unknown_28[19];
    signed char highlight;                 // +0x3b
    unsigned char unknown_3c[16];
    Info *info;                            // +0x4c
    int metatype;                          // +0x50
    int unknown_54;
};

namespace Data {
class AnimationSet {
public:
    AnimationSet &operator=(const AnimationSet &other);

private:
    unsigned char unknown_000[948];
};
}

class Behavior;

class AIController {
public:
    void setBehavior(const Behavior *behavior);
};

class BehaviorManager {
public:
    static Behavior *CHARACTER;
};

class CharacterAnimator {
public:
    class AnimationInfo {
    public:
        AnimationInfo() : unknown_04(0), node(0), unknown_1c(0), unknown_20(0), unknown_24(-1) {}
        virtual ~AnimationInfo() {}

        int unknown_04;
        glitch::scene::ISceneNode *unknown_08;
        glitch::scene::ISceneNode *node; // The node that returns to the character's root.
        glitch::scene::ISceneNode *unknown_10;
        glitch::scene::ISceneNode *unknown_14;
        glitch::scene::ISceneNode *unknown_18;
        int unknown_1c;
        int unknown_20;
        int unknown_24;
    };

    bool isCurrentMainAnimation(int animation) const;

    int unknown_000;
    Data::AnimationSet animations;
    int animation_set;
    int unknown_3bc;
    AnimationInfo info; // +0x42c in the character
};

class AnimationManager {
public:
    AnimationManager();
    void init();
    const Data::AnimationSet &getAnimationSet(int id) const;
    static AnimationManager *getInstance()
    {
        if (!s_animMgr) {
            s_animMgr = new ("../../sources/Game\\Gangstar\\AnimationManager.h", 192, 1) AnimationManager();
            s_animMgr->init();
        }
        return s_animMgr;
    }

    static AnimationManager *s_animMgr;

    enum Clip { CLIP_0 }; // The values are not known.

private:
    int unknown_00[19];
};

namespace vox {
class EmitterHandle {
public:
    EmitterHandle() : id(-1), unknown_10(0), unknown_14(0), unknown_18(0), unknown_1c(0), unknown_20(0) {}
    virtual ~EmitterHandle();

private:
    long long id;
    int unknown_10;
    int unknown_14;
    int unknown_18;
    int unknown_1c;
    int unknown_20;
};
}

class Character : public LevelObject {
public:
    Character(bool unknown);
    virtual const glf::Rtti * GetRtti() const;
    virtual glitch::scene::ISceneNode * grabSceneNode(int, void***, bool);
    virtual void dropSceneNode();
    virtual UnsetupCallback setupSceneNode(int, glitch::scene::ISceneNode*, int, void **);
    virtual void enable();
    virtual void disable();
    virtual ~Character();
    virtual void Release();
    virtual void getProperty(int) const;
    virtual void setProperty(int, int);
    virtual bool isTaggedForKill() const;
    virtual void notify(int, LevelObject*);
    virtual void getTargetingOffset() const;
    virtual void loadSceneNode(bool);
    virtual void WarmUp();
    virtual void OnSpawn();
    virtual void OnDespawn();
    virtual void setSpawnType(int);
    virtual void getSpawnType();
    virtual void getReputationReward() const;
    virtual void getHighlightOffset() const;
    virtual void GetMeshID() const;
    virtual void GetMatID() const;
    virtual void GetTriID() const;
    virtual void GetTriUID() const;
    virtual void IsVisible() const;
    virtual glitch::core::vector3d<float> GetPosition() const;
    virtual void GetRotation() const;
    virtual void GetRight() const;
    virtual void GetFront() const;
    virtual void SetPosition(glitch::core::vector3d<float> const &);
    virtual void SetRotation(glitch::core::vector3d<float> const &);
    virtual void SetRotation(glitch::core::quaternion const &);
    virtual void moveTo(LevelObject*);
    virtual b2Body * getBody() const;
    virtual void getMaxHealth() const;
    virtual void getHealth() const;
    virtual bool isDead() const;
    virtual void isAlive() const;
    virtual void getSpeed() const;
    virtual void getLinearVelocity() const;
    virtual void getHeight() const;
    virtual void getLockScale() const;
    virtual void getLockOffset() const;
    virtual void notifyTargeted(bool, Character*);
    virtual glitch::scene::ISceneNode * getSkinMesh();
    virtual void getBoundingBox();
    virtual void Update(int);
    virtual void Stop();
    virtual void init();
    virtual void clean();
    virtual int applyDamage(int, int, LevelObject*, int);
    virtual void debug(glitch::video::IVideoDriver*);
    virtual void playSFX(int);
    virtual void hide(bool);
    virtual void show(bool);
    virtual void notifyDespawned(LevelObject*);
    virtual void getSunOcclusion();
    virtual void updateSunOcclusion();
    virtual void onSetLod(unsigned char);
    virtual void hasLod() const;
    virtual void canDelete() const;
    virtual void addToDebugger();
    virtual void removeFromDebugger();
    virtual void Load(Structs::GameObjectBasic const &, glitch::collada::CColladaFactory*);
    virtual void accelerate(float);
    virtual void brake(float) const;
    virtual void turn(bool, float);
    virtual void motionPitch(float);
    virtual void hasFinishedEnteringVehicle() const;
    virtual void die(bool, bool);
    virtual void setWeapon(int);
    virtual void getAttacker() const;
    virtual void updatePhysic(int);
    virtual void updateSceneNode(int);
    virtual void updateVisibility();
    virtual void render();
    virtual void updateState();
    virtual void setVehicle(Vehicle*);
    virtual Vehicle * getVehicle() const;
    virtual void isCovered() const;
    virtual void pollForCover();
    virtual void takeCover(bool);
    virtual void leaveCover(bool);
    virtual void debug() const;
    virtual void leaveCombat();
    virtual void fall();
    virtual void land();
    virtual Weapon * getWeapon() const;
    virtual void debug();
    virtual void damageArmor(int);
    virtual void damageAbsorbtion(int);
    virtual void notifyAttacked(LevelObject*);
    virtual void addHealth(int, bool);
    virtual void getAIController() const;
    virtual bool hasGun() const;
    virtual void isInSnipingHUD() const;
    virtual void rushTarget();
    virtual void move(float, float);
    virtual bool isTargetable();
    virtual void canDetect(LevelObject*);
    virtual void getThreatFactor(LevelObject*);
    virtual void openVehicleDoor(Vehicle*);
    virtual void closeVehicleDoor(Vehicle*);
    virtual void forceVehicleDoor(Vehicle*, int);
    virtual void startEnterVehicle(Vehicle*, int);
    virtual void endEnterVehicle(Vehicle*, int);
    virtual void startExitVehicle(Vehicle*);
    virtual void endExitVehicle();
    virtual void startEjectVehicle(Vehicle*);
    virtual void endEjectVehicle();
    virtual void startThrownOutVehicle(Vehicle*);
    virtual void endThrownOutVehicle();
    virtual void startThrowOutOfVehicle(Vehicle*, int);
    virtual void endThrowOutOfVehicle(Vehicle*, int);
    virtual void startPushOutOfVehicle(Vehicle*, int);
    virtual void endPushOutOfVehicle(Vehicle*, int);
    virtual void onVehicleDespawn();
    virtual void moveToVehicle(Vehicle*, bool);
    virtual void moveOutOfVehicle();
    virtual void triggerEnterVehicle(bool, Vehicle*, bool);
    virtual void triggerExitVehicle(bool, bool);
    virtual void initializeEnterVehicle(bool);
    virtual void finalizeEnterVehicle(bool);
    virtual void initializeExitVehicle(bool);
    virtual void finalizeExitVehicle(bool);
    virtual void restoreWeapon();
    virtual void removeWeapon();
    virtual void setBusted(bool);

    typedef bool (*AnimationCallback)(Character *character, AnimationManager::Clip clip);

    static const unsigned long long IN_VEHICLE = 256;
    bool hasState(unsigned long long mask) const { return (state & mask) == mask; }

    static bool onAnimationEnd(Character *character, AnimationManager::Clip clip);
    void setAnimation(int animation, float speed, int blend, AnimationCallback callback, bool unknown);
    void bindAnimation(CharacterAnimator::AnimationInfo &info, glitch::scene::ISceneNode *node, bool unknown);
    void setLevel(int level);
    void loadAnimationSet(int id);
    void initPhysic();
    void reparentToWorld(bool unknown);
    void equipWeapon(Weapon *weapon, bool unknown_1, bool unknown_2);
    void setAttacked(LevelObject *attacker, bool unknown);
    void stopShooting();
    bool isPlayer() const;
    bool isUnderVehicle() const;

    LevelObject *getProtector() const { return protector; }
    LevelObject *getLockedObject() const { return locked_count > 0 ? locked_objects[0] : 0; }
    void clearLockedObject()
    {
        if (locked_count > 0) {
            if (locked_objects[0]->highlight != -1 && highlight == locked_objects[0]->highlight)
                showHighlight(-1);
            locked_objects[0] = 0;
        }
    }

    unsigned char unknown_058[20];
    CharacterAnimator animator; // +0x6c
    unsigned char unknown_454[536];
    bool unknown_66c;                         // +0x66c
    bool unknown_66d;                         // +0x66d
    unsigned char unknown_66e[6];
    int unknown_674;                          // +0x674
    int reward;                               // +0x678
    unsigned char unknown_67c[104];
    int fade_time;                            // +0x6e4
    bool is_fading;                           // +0x6e8
    unsigned char unknown_6e9[7];
    Character *aimer;                         // +0x6f0
    unsigned char unknown_6f4[4];
    LevelObject *last_attacker;               // +0x6f8
    int last_weapon;                          // +0x6fc
    WeaponInfos *weapon_infos;                // +0x700
    unsigned char unknown_704[204];
    int locked_count;                         // +0x7d0
    unsigned char unknown_7d4[8];
    LevelObject **locked_objects;             // +0x7dc
    unsigned char unknown_7e0[104];
    AIController *controller;                 // +0x848
    const Behavior *behavior;                 // +0x84c
    LevelObject *protector;                   // +0x850
    unsigned char unknown_854[48];
    Vehicle *vehicle;                         // +0x884
    Vehicle *squishing_vehicle;               // +0x888
    int unknown_88c;                          // +0x88c
    unsigned char unknown_890[4];
    int maximum_health;                       // +0x894
    int unknown_898;                          // +0x898
    int health;                               // +0x89c
    unsigned char unknown_8a0[24];
    unsigned long long state;                 // +0x8b8
    int unknown_8c0;                          // +0x8c0
    unsigned char unknown_8c4[8];
    int unknown_8cc;                          // +0x8cc
    int faction;                              // +0x8d0
    unsigned char unknown_8d4[10];
    bool unknown_8de;                         // +0x8de
    unsigned char unknown_8df[3];
    bool unknown_8e2;                         // +0x8e2
    bool unknown_8e3;                         // +0x8e3
    unsigned char unknown_8e4[8];
    int unknown_8ec;                          // +0x8ec
    unsigned char unknown_8f0[12];
    int unknown_8fc;                          // +0x8fc
    unsigned char unknown_900[8];
    int unknown_908;                          // +0x908
    unsigned char unknown_90c[64];
    float unknown_94c;                        // +0x94c
    float unknown_950;                        // +0x950
    float unknown_954;                        // +0x954
    float unknown_958;                        // +0x958
    bool unknown_95c;                         // +0x95c
    unsigned char unknown_95d[3];
    LevelObject *target;                      // +0x960
    unsigned char unknown_964[168];
    int carried_weapon;                       // +0xa0c
    int unknown_a10[4];                       // +0xa10
    unsigned char unknown_a20[4];
    int unknown_a24;                          // +0xa24
    float unknown_a28;                        // +0xa28
    float unknown_a2c;                        // +0xa2c
    unsigned char unknown_a30[4];
    float unknown_a34;                        // +0xa34
    float unknown_a38;                        // +0xa38
    float unknown_a3c;                        // +0xa3c
    float unknown_a40;                        // +0xa40
    int unknown_a44;                          // +0xa44
    unsigned char unknown_a48[12];
    bool unknown_a54;                         // +0xa54
    unsigned char unknown_a55[3];
    int unknown_a58;                          // +0xa58
    glitch::scene::ISceneNode *left_hand;     // +0xa5c
    glitch::scene::ISceneNode *right_hand;    // +0xa60
    unsigned char unknown_a64[168];
};

class Vehicle {
public:
    void adjustPosForSquishedPedestrian(const glitch::core::aabbox3d<float> &box);
    void removeOccupant(Character *character);
};

struct Customs {
    struct Values {
        int unknown_00;
        int cash_bonus; // The name is inferred.
    };

    int unknown_00;
    Values *values;
};

class Player : public Character {
public:
    static Player *s_player;

    const Customs *getCustoms() const;
    void onObjectAimed(LevelObject *object);
    void onObjectAttacked(LevelObject *object);
    void onObjectKilled(LevelObject *object, int reward);
    void notifyFollowersToAttack(LevelObject *object);
    void delockTarget();
};

class Weapon {
public:
    int getWeaponType() const;
    void reload(WeaponInfos *infos);
    void stopShootSound(glitch::core::vector3d<float> position, Character *owner);

    enum { DROPS = 8 };

    int unknown_00[2];
    unsigned int flags; // +0x08
    unsigned char unknown_0c[68];
    int metatype;       // +0x50
};

class WeaponManager {
public:
    static WeaponManager *getInstance();
    static bool isMeleeWeapon(int type);
    WeaponInfos *grabWeaponInfos();
    void usingFullList(WeaponInfos &infos, bool full);
    void unlimitedAmmo(WeaponInfos &infos, bool unlimited);
    void swapWeapon(Character &character, int weapon, WeaponInfos &infos);
};

class SoundManager {
public:
    static SoundManager *getInstance();
    void stop(vox::EmitterHandle &emitter, float fade);
};

class SceneNodeManager {
public:
    static SceneNodeManager *getInstance();
    void manage(int pool, LevelObject *object, int unknown);
};

struct MetatypeData {
    unsigned char unknown_00[36];
    std::vector<int, GameAllocator<int> > icons; // +0x24
    unsigned char unknown_30[8];
};

class GameObjectManager {
public:
    LevelObject *GetFirst(int list) const;
    static bool isCritter(LevelObject *object);
    MetatypeData &getMetatypeData(int metatype) { return metatypes[metatype]; }

    static GameObjectManager sGom;

private:
    int unknown_00[4];
    MetatypeData *metatypes; // +0x10
};

class World {
public:
    glitch::scene::ISceneNode *GetObjectRoot();

    static World sWorld;

private:
    int unknown_00;
};

class CHudManager {
public:
    static void displayOnMinimap(LevelObject *object, bool shown, bool animated);
};

class InGameTextLayout;

struct TrackingSpot {
    LevelObject *object;
    int icon;
    int id;
    int unknown_0c;
};

class MenuMgr {
    typedef std::list<TrackingSpot, GameAllocator<TrackingSpot> > TrackingSpotList;

public:
    static MenuMgr *getInstance();
    void AddTrackingSpot(LevelObject *object);
    void ReleaseTrackingSpot(LevelObject *object);
    InGameTextLayout *getInGameTextLayout() const { return in_game_text; }

    void RemoveTrackingSpot(LevelObject *object)
    {
        TrackingSpotList::iterator spot = tracking_spots.begin();
        const TrackingSpotList::iterator end = tracking_spots.end();
        while (spot != end) {
            TrackingSpotList::iterator following = spot;
            ++following;
            if (object == spot->object)
                tracking_spots.erase(spot);
            spot = following;
        }
    }

private:
    int unknown_00;
    InGameTextLayout *in_game_text;
    unsigned char unknown_08[244];
    TrackingSpotList tracking_spots; // +0xfc
};

class EventManager {
public:
    static EventManager *getInstance()
    {
        static EventManager s_eventManager;
        return &s_eventManager;
    }

    EventManager();
    ~EventManager();

private:
    int unknown_00[16]; // The real size is not known.
};

class ScriptManager {
public:
    static ScriptManager *getInstance();
    static void taggedKilled();
};

class FactionsManager {
public:
    static FactionsManager *getInstance();
    bool isFriendly(int faction, int other);
};

class AchievementManager {
public:
    static AchievementManager *getInstance()
    {
        static AchievementManager s_achievementManager;
        return &s_achievementManager;
    }

    void recordKilledWithWeapon(int weapon);

private:
    int unknown_00; // The real size is not known.
};

struct Mission {
    unsigned char unknown_00[184];
    int kills;         // +0xb8
    int unknown_bc;
    float kill_reward; // +0xc0
};

class StoryManager {
public:
    static StoryManager *getInstance();
    bool isInMission() const;
    bool isProtected(LevelObject *object);

    int unknown_00;
    Mission *mission;
};

struct GameSettings {
    unsigned char unknown_00[120];
    int cash_factor; // +0x78; the name is inferred.
};

class Application {
public:
    static Application *s_application;

    unsigned char unknown_00000[0x17aec];
    GameSettings *settings;
};

class Item {
public:
    static Item *drop(int metatype, glitch::core::vector3d<float> position, int amount, bool scatter);
};

class IEvent;

class NPC : public Character {
public:
    NPC(bool unknown);
    virtual const glf::Rtti *GetRtti() const;
    virtual glitch::scene::ISceneNode *grabSceneNode(int, void ***, bool);
    virtual void dropSceneNode();
    virtual UnsetupCallback setupSceneNode(int, glitch::scene::ISceneNode *, int, void **);
    virtual void enable();
    virtual void disable();
    virtual ~NPC() {}
    virtual void Release();
    virtual void WarmUp();
    virtual void OnSpawn();
    virtual void OnDespawn();
    virtual void notifyTargeted(bool targeted, Character *character);
    virtual void init();
    virtual void clean();
    virtual int applyDamage(int damage, int type, LevelObject *source, int unknown);
    virtual void die(bool unknown, bool drops_items);
    virtual void setWeapon(int weapon);
    virtual void debug();
    virtual bool isTargetable();
    virtual bool isTaggedForKill();

    static NPC *New(bool unknown);
    static NPC *NewAndLoad(DataStream &stream, bool unknown);
    static NPC *NewAndLoad(const Structs::NPC &data, bool unknown);

    void Load(const Structs::NPC &data, glitch::collada::CColladaFactory *factory);
    void UpdateCarPosIfUnderWheel();
    void onEvent(const IEvent *event, const EventManager *manager);
    void setTransparent(bool transparent, float alpha);
    void tagForKill(bool tagged, bool shown);

    static const glf::Rtti sRtti;

private:
    int getDroppedCash() const
    {
        const Customs *customs = Player::s_player->getCustoms();
        return cash + cash * Application::s_application->settings->cash_factor * customs->values->cash_bonus / 100;
    }

    enum { TAGGED_FOR_KILL = 0x200000 };
    enum { DEAD_ANIMATION = 62, DROPPED_CASH = 78, DROPPED_CASH_UNDER_VEHICLE = 79 }; // Names are inferred.
    enum { TAGGED_ICON = 38, SOUND_AIMED_AT = 10, SOUND_HURT = 11 };

    unsigned int npc_flags;        // +0xb0c
    int cash;                      // +0xb10
    bool unknown_b14;
    int sound;                     // +0xb18
    int unknown_b1c;
    vox::EmitterHandle sound_emitter; // +0xb20
};

#define GAME_OBJECT_MANAGER_FILE "../../sources/Game/World/GameObjectManager.h"

extern bool gAddNPCsToDebuggerOnSpawn;

const glf::Rtti *NPC::GetRtti() const
{
    return &sRtti;
}

bool NPC::isTaggedForKill()
{
    return npc_flags & TAGGED_FOR_KILL;
}

NPC *NPC::New(bool unknown)
{
    return new (GAME_OBJECT_MANAGER_FILE, 227, 1) NPC(unknown);
}

NPC *NPC::NewAndLoad(DataStream &stream, bool unknown)
{
    Structs::NPC data;
    data.Read(stream);
    return NewAndLoad(data, unknown);
}

NPC *NPC::NewAndLoad(const Structs::NPC &data, bool unknown)
{
    NPC *npc = New(unknown);
    npc->Load(data, 0);
    npc->WarmUp();
    return npc;
}

NPC::NPC(bool unknown) : Character(unknown), npc_flags(0), unknown_b14(false), sound(-1)
{
}

void NPC::Load(const Structs::NPC &data, glitch::collada::CColladaFactory *)
{
    const_cast<Structs::NPC &>(data).unknown_18[0] |= 1024;
    Character::Load(data, 0);
    reward = data.unknown_38[5];
    setLevel(data.level);
    behavior = BehaviorManager::CHARACTER;
    controller->setBehavior(behavior);
    health = maximum_health = unknown_898 = data.health;
    unknown_8c0 = data.unknown_ac;
    carried_weapon = data.weapon;
    unknown_a28 = data.unknown_a8;
    unknown_a10[0] = data.unknown_74[0];
    unknown_a10[1] = data.unknown_74[1];
    unknown_a10[2] = data.unknown_80[0];
    unknown_a10[3] = data.unknown_80[1];
    unknown_a24 = data.unknown_cc;
    unknown_a2c = data.unknown_c4;
    unknown_a34 = data.unknown_a0;
    unknown_a38 = data.unknown_ec;
    unknown_a44 = data.unknown_9c;
    unknown_a3c = data.unknown_e0;
    unknown_a40 = data.unknown_d8;
    unknown_a58 = 0;
    cash = data.cash;
    faction = data.faction;
    unknown_8fc = data.unknown_f4;
    unknown_8cc = data.unknown_98;
    unknown_674 = data.unknown_e8;
    animator.animation_set = data.animation_set;
    animator.animations = AnimationManager::getInstance()->getAnimationSet(animator.animation_set);
    unknown_66d = data.unknown_64;
    unknown_8e2 = data.unknown_8c;
    unknown_8e3 = data.unknown_c0;
    unknown_95c = data.unknown_6c;
    unknown_94c = data.unknown_bc;
    unknown_950 = data.unknown_b4;
    unknown_954 = data.unknown_b8;
    unknown_958 = data.unknown_b0;
    unknown_8ec = data.unknown_e4;
    if (!hasNodePool()) {
        bindAnimation(animator.info, 0, true);
        left_hand = scene_node->getSceneNodeFromUID("l_h_weapon-node").get();
        right_hand = scene_node->getSceneNodeFromUID("r_h_weapon-node").get();
        GS3DStuff::SetColor(scene_node, glitch::video::SColor(63, 63, 63, 255), GS3DStuff::COLOR_3);
    }
    loadAnimationSet(data.animation_set);
}

void NPC::Release()
{
    clean();
    Character::Release();
}

// The parameters are the values of an AnimationInfo and the two hand nodes.
glitch::scene::ISceneNode *NPC::grabSceneNode(int, void ***, bool unknown)
{
    void **parameters;
    glitch::scene::ISceneNode *node = LevelObject::grabSceneNode(11, &parameters, unknown);
    animator.info.unknown_04 = reinterpret_cast<int>(parameters[0]);
    animator.info.unknown_08 = static_cast<glitch::scene::ISceneNode *>(parameters[1]);
    animator.info.node = static_cast<glitch::scene::ISceneNode *>(parameters[2]);
    animator.info.unknown_10 = static_cast<glitch::scene::ISceneNode *>(parameters[3]);
    animator.info.unknown_14 = static_cast<glitch::scene::ISceneNode *>(parameters[4]);
    animator.info.unknown_18 = static_cast<glitch::scene::ISceneNode *>(parameters[5]);
    animator.info.unknown_1c = reinterpret_cast<int>(parameters[6]);
    animator.info.unknown_20 = reinterpret_cast<int>(parameters[7]);
    animator.info.unknown_24 = reinterpret_cast<int>(parameters[8]);
    left_hand = static_cast<glitch::scene::ISceneNode *>(parameters[9]);
    right_hand = static_cast<glitch::scene::ISceneNode *>(parameters[10]);
    World::sWorld.GetObjectRoot()->addChild(animator.info.node);
    return node;
}

void NPC::dropSceneNode()
{
    if (scene_node)
        scene_node->addChild(animator.info.node);
    LevelObject::dropSceneNode();
    animator.info.unknown_04 = 0;
    animator.info.node = 0;
    animator.info.unknown_10 = 0;
    animator.info.unknown_14 = 0;
    animator.info.unknown_18 = 0;
    animator.info.unknown_1c = 0;
    animator.info.unknown_20 = 0;
    right_hand = 0;
    left_hand = 0;
}

UnsetupCallback NPC::setupSceneNode(int id, glitch::scene::ISceneNode *node, int count, void **parameters)
{
    LevelObject::setupSceneNode(id, node, count, parameters);
    CharacterAnimator::AnimationInfo info;
    bindAnimation(info, node, false);
    GS3DStuff::SetColor(node, glitch::video::SColor(63, 63, 63, 255), GS3DStuff::COLOR_3);
    parameters[0] = reinterpret_cast<void *>(info.unknown_04);
    parameters[1] = info.unknown_08;
    parameters[2] = info.node;
    parameters[3] = info.unknown_10;
    parameters[4] = info.unknown_14;
    parameters[5] = info.unknown_18;
    parameters[6] = reinterpret_cast<void *>(info.unknown_1c);
    parameters[7] = reinterpret_cast<void *>(info.unknown_20);
    parameters[8] = reinterpret_cast<void *>(info.unknown_24);
    parameters[9] = node->getSceneNodeFromUID("l_h_weapon-node").get();
    parameters[10] = node->getSceneNodeFromUID("r_h_weapon-node").get();
    return NpcUnsetupSceneNode;
}

void NPC::WarmUp()
{
    LevelObject::WarmUp();
    if (hasNodePool()) {
        SceneNodeManager *nodes = SceneNodeManager::getInstance();
        nodes->manage(getNodePoolID(), this, 11);
    }
}

void NPC::clean()
{
    Character::clean();
    npc_flags = 0;
}

void NPC::UpdateCarPosIfUnderWheel()
{
    if (squishing_vehicle) {
        const glitch::core::aabbox3d<float> box(getSkinMesh()->getBoundingBox());
        squishing_vehicle->adjustPosForSquishedPedestrian(box);
    }
}

void NPC::OnDespawn()
{
    if (getVehicle())
        getVehicle()->removeOccupant(this);
    Character::OnDespawn();
    if (sound >= 0) {
        SoundManager::getInstance()->stop(sound_emitter, 2.0f);
        sound = -1;
    }
    setTransparent(false, 1.0f);
}

void NPC::OnSpawn()
{
    Character::OnSpawn();
    is_fading = true;
    fade_time = 1000;
    if (!weapon_infos)
        weapon_infos = WeaponManager::getInstance()->grabWeaponInfos();
    WeaponManager::getInstance()->usingFullList(*weapon_infos, true);
    WeaponManager::getInstance()->unlimitedAmmo(*weapon_infos, true);
    setWeapon(1);
    equipWeapon(getWeapon(), false, true);
    if (!isActor())
        setTransparent(true, 0.0f);
    if (gAddNPCsToDebuggerOnSpawn)
        addToDebugger();
}

void NPC::onEvent(const IEvent *, const EventManager *)
{
}

void NPC::enable()
{
    Character::enable();
    setAttacked(0, false);
    unknown_908 = 0;
    unknown_8de = false;
    npc_flags = 0;
    health = maximum_health;
    unknown_66c = true;
    if (!weapon_infos)
        weapon_infos = WeaponManager::getInstance()->grabWeaponInfos();
    WeaponManager::getInstance()->usingFullList(*weapon_infos, true);
    WeaponManager::getInstance()->unlimitedAmmo(*weapon_infos, true);
    setWeapon(1);
    equipWeapon(getWeapon(), false, true);
}

void NPC::tagForKill(bool tagged, bool shown)
{
    MetatypeData &data = GameObjectManager::sGom.getMetatypeData(metatype);
    if (!data.icons.empty() && data.icons.front() >= 0)
        setMapIcon(TAGGED_ICON);

    if (tagged) {
        npc_flags |= TAGGED_FOR_KILL;
        flags |= TARGETABLE;
        if (shown) {
            showHighlight(0);
            CHudManager::displayOnMinimap(this, true, true);
            MenuMgr::getInstance()->AddTrackingSpot(this);
        }
    } else {
        npc_flags &= ~TAGGED_FOR_KILL;
        CHudManager::displayOnMinimap(this, false, true);
        MenuMgr::getInstance()->RemoveTrackingSpot(this);
        showHighlight(-1);
    }
}

void NPC::die(bool unknown, bool drops_items)
{
    Character::die(unknown, drops_items);
    if (npc_flags & TAGGED_FOR_KILL) {
        tagForKill(false, true);
        ScriptManager::getInstance();
        ScriptManager::taggedKilled();
    }
    if (flags & TARGETED) {
        CHudManager::displayOnMinimap(this, false, true);
        MenuMgr::getInstance()->RemoveTrackingSpot(this);
    }
    stopShooting();

    if (drops_items && !StoryManager::getInstance()->isProtected(this)) {
        setWeapon(carried_weapon);
        if (getWeapon()->flags & Weapon::DROPS) {
            Item::drop(getWeapon()->metatype, GetPosition(), -1, true);
            setWeapon(1);
            equipWeapon(getWeapon(), false, true);
        }
        if (cash > 0) {
            if (isUnderVehicle()) {
                Item::drop(DROPPED_CASH_UNDER_VEHICLE, GetPosition(), getDroppedCash(), true);
            } else {
                const int amount = getDroppedCash();
                Item::drop(DROPPED_CASH, GetPosition(), amount, true);
            }
        }
    }
}

void NPC::debug()
{
    Character::debug();
}

void NPC::setWeapon(int weapon)
{
    if (getWeapon())
        getWeapon()->stopShootSound(GetPosition(), this);
    WeaponManager::getInstance()->swapWeapon(*this, weapon, *weapon_infos);
    getWeapon()->reload(weapon_infos);
    unknown_a54 = false;
}

// The game creates the event manager here and does not use it.
void NPC::notifyTargeted(bool targeted, Character *character)
{
    EventManager::getInstance();
    if (targeted) {
        if (WeaponManager::isMeleeWeapon(character->getWeapon()->getWeaponType()))
            return;
        if (character == Player::s_player)
            Player::s_player->onObjectAimed(this);
        if (!aimer)
            playSFX(SOUND_AIMED_AT);
        aimer = character;
    } else {
        aimer = 0;
    }
}

int NPC::applyDamage(int damage, int type, LevelObject *source, int unknown)
{
    if (getProtector() && getProtector() == source)
        return 0;
    if (source && (source->info->flags & 2) && !static_cast<Character *>(source)->isPlayer()
        && FactionsManager::getInstance()->isFriendly(faction, static_cast<Character *>(source)->faction))
        return 0;

    const int applied = Character::applyDamage(damage, type, source, unknown);
    if (applied) {
        if (Player::s_player == source
            || (!source && Player::s_player == last_attacker && (type == 12 || type == 14))) {
            Player::s_player->notifyFollowersToAttack(this);
            if (health > 0) {
                Player::s_player->onObjectAttacked(this);
            } else {
                Player::s_player->onObjectKilled(this, reward);
                if (last_weapon >= 0)
                    AchievementManager::getInstance()->recordKilledWithWeapon(last_weapon);
                if (StoryManager::getInstance()->isInMission()) {
                    ++StoryManager::getInstance()->mission->kills;
                    StoryManager::getInstance()->mission->kill_reward += reward;
                }
            }
        }
    }
    notifyAttacked(source);
    if (source)
        playSFX(SOUND_HURT);
    return applied;
}
