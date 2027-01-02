// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fstack-protector
// NONMATCHING: GS3DStuff::update(StateMachine *), 0x3ab070, 8732 bytes (ours 8732). 2 of 2183 words differ.
// Round 13 also tried 48 sets of instances, 48 forms of the pointer members, 43 repeated or named expressions and 36
// other forms (loops, lists, matrices). None gives the missing instructions in the right place. Fetching the body list
// of the world again gives retail's hash table size and 18 words, all in the block of that expression. With only the
// instances that retail proves (operator+, - and * of the vector) and the parameter of type ReferenceCounter, 324 words
// differ; with the three instances below and that parameter, 25.
// Round 14 (2 attempts): the flags -finline-limit=300 -fno-unit-at-a-time change nothing, here or with the parameter of type
// ReferenceCounter (25 words). In one file with the other functions of the class the size is right, but about 300 words
// differ: the order of cold blocks and the operands of compares. There the parameter of type ReferenceCounter gives 8736.
// What is left is the order of two additions at +0xf40, the address of the reference counter of the camera. Retail adds
// 4 to the offset of the virtual base and then the node; ours adds the node first.
// Cause: retail's order needs intrusive_ptr_add_ref(const ReferenceCounter *), where the conversion folds both offsets.
// That form matches here, but it has two instructions less before the first gcse pass (2143 against 2145). The size of
// the hash table of that pass is count / 4 | 1, so it falls from 537 to 535, the pseudo registers get another order and
// four stack slots (80, 84, 88, 92) and r5/r6 of the matrix test change places (25 words). Some other expression of
// retail must have one to eight instructions more there; about 150 equivalent forms were counted without finding it.
// Round 10 (3 attempts, 69 variants) measured the count with -fdump-rtl-fwprop1. Explicit instances of the members that
// retail shares (operator+, - and * of the vector, operator-> of the camera pointer, _M_dispose) and a delayed expansion
// of each of 40 inline members never change it: it stays at 2143. The two instructions that only the draft has are the
// copy prephitmp = (const IReferenceCounted *)camera and its constant 0 on the path of the assertion. PRE makes them when
// both intrusive_ptr_add_ref and intrusive_ptr_release cast to the same type; a parameter of type ReferenceCounter ends
// that. A cast inside the function (static_cast<const ReferenceCounter *>(object)) gives 2148 but leaves a null test.
// Round 12 (6 attempts, 257 scripted forms) did not find it, but proved the cause. With the parameter of type
// ReferenceCounter, two forms that add one or two instructions elsewhere remove all 25 differences outside their own
// block: Player::s_player->subCash() in the branch after an arrest (2144) and gTimeAccumulator = gTimeAccumulator < 0.0f
// ? 0.0f : gTimeAccumulator (2145). Retail has neither: it keeps the player in r7 and stores the time conditionally. The
// missing instructions are therefore in some other expression. The position in the unit has no influence: 1 to 200
// literals in front of the function leave the result unchanged. No effect on the count: minimum and maximum forms of the
// elapsed time, return types of callees, forms of the flag tests and the camera, functions for the timers and sections.
// Round 16 (3 attempts, 65 scripted forms) did not improve it. With the parameter of type ReferenceCounter, 22 forms of
// the last blocks (calls as inline members or functions, base class casts, separate locals) and 20 forms of the
// pointer's members leave the count at 2143 or lower. With the parameter of type IReferenceCounted, 23 forms of the call
// of grab() (references, templates, own members) either leave the 2 words or have retail's fold in none of them: a cast
// inside the function keeps a null test (2148, 4 words), and a parameter of the camera's own type gives 2143 again.
// Round 18 (2 attempts, 38 forms, all with the parameter of type ReferenceCounter) did not improve it. The count stays at
// 2143 with explicit instances of operator+, - and * (again), both orders of the corners of the camera box, constructors
// that assign in their body, accessors declared in Character and Vehicle instead of LevelObject, unsigned copies of an
// index, other forms of the despawn turn, the flags, the elapsed time, the reputation and the queue. One form gives 2144
// and retail's table size, the wanted time compared through a difference, but it has 12 bytes too many.
// Solved in round 8: isInAVehicle() with && and the pair of flags as one bool member (isChangingVehicle, as other
// matched files have it) set the branch frequencies of the three scene node tests; the explicit instances below set
// the cold blocks; setRotationDegrees() returns the matrix.
// Solved before: the attribute "used" on the release of a string delays its expansion until the branches have their
// probabilities. The releases of the two messages of the queue loop then share one place, as in retail.
// Sections (words of code):
//   3ab070-3ab238 flush of the caches, frame time, day time and HUD zones: exact (114 words)
//   3ab238-3ab2a8 cinematic tests, scene nodes, rebalance of the physics tree: exact (28 words)
//   3ab2a8-3ab358 environment zone, round robin, clearing the object lists: exact (44 words)
//   3ab358-3ab4bc sorting of the active objects into the three lists: exact (50 words)
//   3ab4bc-3ab5ec purge, time accumulator and step count: exact (76 words)
//   3ab5ec-3ab6a0 physics box around the camera, static collisions: exact (45 words)
//   3ab6a0-3ab8c0 queues of the intersections: exact (136 words)
//   3ab8c0-3aba48 camera without physics, scene nodes of the characters: exact (98 words)
//   3aba48-3abbb8 scene nodes of the players: exact (79 words)
//   3abbb8-3abca0 scene node of the main player, plane grounds of the vehicles: exact (58 words)
//   3abca0-3abd90 proximity checks, scripts, camera, wanted level: exact (60 words)
//   3abd90-3abe90 reputation gained by an escape: exact (64 words)
//   3abe90-3abfa0 trails, spawning, locks, destructibles, event receiver: exact (68 words)
//   3abfa0-3ac068 scene update, end of the frame: different (50 words, 48 equal)
//   3ac068-3ac140 cold: cache flush, message and box of a crossing vehicle: exact (54 words)
//   3ac140-3ac304 cold: kinds of object, second message, flag reads: exact (113 words)
//   3ac304-3ac428 cold: matrix benchmark: exact (73 words)
//   3ac428-3ac5e4 cold: encounters, streaming, trains, side missions: exact (80 words)
//   3ac5e4-3ac7ec cold: physics report, cash messages, busted timer: exact (130 words)
//   3ac7ec-3aca18 cold: physics steps, objects updated every fourth frame: exact (139 words)
//   3aca18-3accd4 cold: updates by list, assertions, wanted level allocation: exact (175 words)
//   3accd4-3ace28 cold: cash after death, busted menu, controls and player: exact (85 words)
//   3ace28-3acf80 cold: growth of the vehicle list: exact (86 words)
//   3acf80-3ad0d0 cold: cash after arrest, growth of the player list: exact (84 words)
//   3ad0d0-3ad28c cold: growth of the character list, length errors, string release: exact (111 words)
// 25 sections, 24 exact.
// GS3DStuff::update, which advances the 3D world by one frame: managers, objects by kind, physics in fixed steps,
// then streaming. The outline follows gangstar-mv-decomp, src/game/rendering/GS3DStuff.cpp. The class views declare
// only what the function uses, and members and slots named unknown_ have no confirmed use.
#define GAME_VECTOR_GROWTH

#include <stddef.h>
template <class T> class GameAllocator;
namespace std {
// LibraryContainers.h leaves out the loop for pointers. This function has it: the loop does nothing, but it changes the
// order of the operands of the compare at +0x844.
template <class T> inline void _Destroy(T **first, T **last, GameAllocator<T *> &allocator)
{
    for (; first != last; ++first)
        allocator.destroy(first);
}
}
#include "../../src/game/core/LibraryContainers.h"
namespace std {
template <class Char, class Traits, class Alloc>
// The attribute delays the expansion, see above.
__attribute__((used)) inline void basic_string<Char, Traits, Alloc>::_Rep::_M_dispose(const Alloc &allocator)
{
    if (__builtin_expect(this != &_S_empty_rep(), false))
        if (__gnu_cxx::__exchange_and_add_dispatch(&this->_M_refcount, -1) <= 0)
            typename Alloc::template rebind<char>::other(allocator).deallocate(reinterpret_cast<char *>(this), 0);
}
}

extern "C" {
int sprintf(char *text, const char *format, ...);
void __assert2(const char *file, int line, const char *function, const char *expression);
}

inline void *operator new(size_t size, const char *file, int line, int type) { return CustomAlloc(size, file, line, type); }
void GlitchFree(void *memory);

// Slots of a virtual table whose functions are not needed here.
#define UNKNOWN_SLOTS_4(n) \
    virtual void unknown_##n##_0(); \
    virtual void unknown_##n##_4(); \
    virtual void unknown_##n##_8(); \
    virtual void unknown_##n##_c();
#define UNKNOWN_SLOTS_16(n) UNKNOWN_SLOTS_4(n##0) UNKNOWN_SLOTS_4(n##1) UNKNOWN_SLOTS_4(n##2) UNKNOWN_SLOTS_4(n##3)

namespace std {
struct _List_node_base {
    void unhook();

    _List_node_base *next;
    _List_node_base *previous;
};

template <class T> struct _List_node : _List_node_base {
    T data;
};

template <class T> struct _List_iterator {
    explicit _List_iterator(_List_node_base *position) : node(position) {}
    T &operator*() const { return static_cast<_List_node<T> *>(node)->data; }
    _List_iterator &operator++()
    {
        node = node->next;
        return *this;
    }
    bool operator==(const _List_iterator &other) const { return node == other.node; }
    bool operator!=(const _List_iterator &other) const { return node != other.node; }

    _List_node_base *node;
};

template <class T> class list {
public:
    typedef _List_iterator<T> iterator;

    ~list();
    iterator begin() { return iterator(head.next); }
    iterator end() { return iterator(&head); }
    iterator erase(iterator position)
    {
        iterator following(position.node->next);
        position.node->unhook();
        ::operator delete(static_cast<_List_node<T> *>(position.node));
        return following;
    }

private:
    _List_node_base head;
};
}

namespace boost {
template <class T> class intrusive_ptr {
public:
    intrusive_ptr(const intrusive_ptr &other) : px(other.px)
    {
        if (px != 0)
            intrusive_ptr_add_ref(px);
    }
    ~intrusive_ptr()
    {
        if (px != 0)
            intrusive_ptr_release(px);
    }
    T *get() const { return px; }
    T *operator->() const
    {
        if (px == 0)
            __assert2("../../lib/glitch/include/boost/smart_ptr/intrusive_ptr.hpp", 166, __PRETTY_FUNCTION__, "px != 0");
        return px;
    }

private:
    T *px;
};
}

namespace glitch {
int atomicAdd(int *value, int amount);

class ReferenceCounter {
public:
    void grab() const { atomicAdd(&referenceCount, 1); }

private:
    mutable int referenceCount;
};

class IReferenceCounted : public ReferenceCounter {
public:
    virtual ~IReferenceCounted();
};

inline void intrusive_ptr_add_ref(const IReferenceCounted *object) { object->grab(); }
void intrusive_ptr_release(const IReferenceCounted *object);

namespace memory {
enum E_MEMORY_HINT { EMH_DEFAULT = 0 };
}

namespace core {
template <class T> class vector3d {
public:
    vector3d() {}
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    vector3d(const vector3d &other) : X(other.X), Y(other.Y), Z(other.Z) {}
    vector3d operator+(const vector3d &other) const
    {
        vector3d sum(*this);
        sum += other;
        return sum;
    }
    vector3d &operator+=(const vector3d &other)
    {
        X += other.X;
        Y += other.Y;
        Z += other.Z;
        return *this;
    }
    vector3d operator-(const vector3d &other) const { return vector3d(X - other.X, Y - other.Y, Z - other.Z); }
    vector3d operator*(T scale) const { return vector3d(X * scale, Y * scale, Z * scale); }
    T getLengthSQ() const { return X * X + Y * Y + Z * Z; }

    T X, Y, Z;
};

template <class T> class aabbox3d {
public:
    aabbox3d(const vector3d<T> &min, const vector3d<T> &max) : MinEdge(min), MaxEdge(max) {}
    aabbox3d(const aabbox3d &other) : MinEdge(other.MinEdge), MaxEdge(other.MaxEdge) {}

    vector3d<T> MinEdge, MaxEdge;
};

template <class T> class CMatrix4 {
public:
    CMatrix4() : isIdentity(false) { makeIdentity(); }
    void makeIdentity();
    CMatrix4 &setRotationDegrees(const vector3d<T> &rotation);
    void setTranslation(const vector3d<T> &translation)
    {
        isIdentity = false;
        M[12] = translation.X;
        M[13] = translation.Y;
        M[14] = translation.Z;
    }

private:
    T M[16];
    bool isIdentity;
};

template <class T, memory::E_MEMORY_HINT Hint = memory::EMH_DEFAULT> class SAllocator {
public:
    template <class U> struct rebind {
        typedef SAllocator<U, Hint> other;
    };

    SAllocator() {}
    template <class U> SAllocator(const SAllocator<U, Hint> &) {}
    void deallocate(T *memory, size_t) { GlitchFree(memory); }
};
typedef std::basic_string<char, std::char_traits<char>, SAllocator<char> > stringc;
}

namespace video {
class IRenderTarget {
public:
    int getWidth() const { return width; }

private:
    int unknown_00[4];
    int width;
};

struct SColor {
    SColor(unsigned int a, unsigned int r, unsigned int g, unsigned int b) : A(a), R(r), G(g), B(b) {}

    unsigned char R, G, B, A;
};

class IVideoDriver {
public:
    const boost::intrusive_ptr<IRenderTarget> &getCurrentRenderTarget() const { return m_renderTargetsEnd[-1]; }

private:
    unsigned char unknown_00[180];
    boost::intrusive_ptr<IRenderTarget> *m_renderTargetsEnd;
};
}

namespace scene {
class SViewFrustum;

class ISceneNode : virtual public IReferenceCounted {
public:
    UNKNOWN_SLOTS_16(0) UNKNOWN_SLOTS_16(1) UNKNOWN_SLOTS_16(2) UNKNOWN_SLOTS_16(3)
    UNKNOWN_SLOTS_4(40) UNKNOWN_SLOTS_4(41) UNKNOWN_SLOTS_4(42)
    virtual void unknown_130();
    core::vector3d<float> getAbsolutePosition() const;
};

class ICameraSceneNode : public ISceneNode {
public:
    virtual const SViewFrustum *getViewFrustum() const;
};

class CSceneManager {
public:
    const boost::intrusive_ptr<ICameraSceneNode> &getActiveCamera() const { return m_activeCamera; }

private:
    unsigned char unknown_00[216];
    boost::intrusive_ptr<ICameraSceneNode> m_activeCamera;
};
}
}

namespace glf {
class Console {
public:
    static void Println(const char *format, ...);
};
}

typedef glitch::core::vector3d<float> vector3df;
typedef glitch::core::CMatrix4<float> matrix4;

class ITimer {
public:
    virtual ~ITimer();
    virtual void unknown_08();
    virtual unsigned int getTime() const;
};

class GlitchDevice {
public:
    glitch::scene::CSceneManager *getSceneManager() const { return m_sceneManager; }
    ITimer *getTimer() const { return m_timer; }

private:
    unsigned char unknown_00[24];
    glitch::scene::CSceneManager *m_sceneManager;
    ITimer *m_timer;
};

class StringManager {
public:
    const char *getString(int id) const;
};

class CControlManager {
public:
    void update();
};

class Application {
public:
    static Application *GetInstance() { return s_application; }
    GlitchDevice *GetDevice() const { return m_device; }
    StringManager *GetStringManager() const { return m_stringManager; }
    CControlManager *GetControlManager() const { return m_controlManager; }

private:
    static Application *s_application;

    unsigned char unknown_00000[0x17abc];
    GlitchDevice *m_device;
    unsigned char unknown_17ac0[0x17ae8 - 0x17ac0];
    StringManager *m_stringManager;
    unsigned char unknown_17aec[0x17af4 - 0x17aec];
    CControlManager *m_controlManager;
};

class MemoryMappedFile {
public:
    void flushAll();
};

class b2Fixture {
public:
    b2Fixture *GetNext() { return m_next; }

private:
    unsigned char unknown_00[28];
    b2Fixture *m_next;
};

class b2Body {
public:
    b2Body *GetNext() { return m_next; }
    b2Fixture *GetFixtureList() { return m_fixtureList; }

private:
    unsigned char unknown_00[116];
    b2Body *m_next;
    b2Fixture *m_fixtureList;
};

class b2DynamicTree {
public:
    void Rebalance(int iterations);

private:
    unsigned char unknown_00[0x19228 - 0x191d8];
};

class b2World {
public:
    void Step(float step, int velocityIterations, int positionIterations);
    b2Body *GetBodyList() { return m_bodyList; }
    int GetBodyCount() const { return m_bodyCount; }
    b2DynamicTree &GetTree() { return m_tree; }

private:
    unsigned char unknown_00000[0x191d8];
    b2DynamicTree m_tree;
    b2Body *m_bodyList;
    void *unknown_1922c;
    int m_bodyCount;
};

class PhysicAttributes {
public:
    void Update(int elapsed, glitch::core::aabbox3d<float> bounds);
    void ResetPlaneGrounds();
    static void UpdateStaticCollisions();

    static b2World *s_world;
    static float s_waterDt;
};

class StateBase;

class StateMachine {
public:
    static StateMachine *getInstance();
    double getTimeStamp() const;
    void _pushState(StateBase *state);
    template <class T> void pushState()
    {
        _pushState(new ("../../sources_spec/StateMachine/StateMachine.h", 95, 1) T);
    }

    static bool s_isInMainMenu;
};

class StateBase {
public:
    virtual ~StateBase();
};

class GSBustedMenu : public StateBase {
public:
    GSBustedMenu();
};

class GSFailure {
public:
    static int s_bustedFineTimer;
    static int s_deadFineTimer;
    static int s_fine;
};

class DayTime {
public:
    static DayTime *Get();
    virtual void unknown_00();
    virtual void unknown_04();
    virtual void update(double elapsed);
};

class SunOcclusionManager {
public:
    static SunOcclusionManager *GetInstance();
    void updateInterpolationFactor(int elapsed);
};

class HudScreen {
public:
    void setupScreenZones();
};

class CHudManager {
public:
    static CHudManager *getInstance();
    void setMessage(int message, int duration);

    unsigned char unknown_00[188];
    HudScreen *screen;
};

class InGameTextLayout {
public:
    void setReputationGainTextLong(const char *text);
};

class MenuMgr {
public:
    static MenuMgr *getInstance();
    InGameTextLayout *getInGameTextLayout() const { return m_inGameTextLayout; }

private:
    void *unknown_00;
    InGameTextLayout *m_inGameTextLayout;
};

class ScriptManager {
public:
    static ScriptManager *getInstance();
    bool isInCinematic() const;
    bool isInBdaeCinematic() const;
    void update(int elapsed);
    void reinitScripts();

    static int s_fadeTime;

    unsigned char unknown_000[1340];
    bool paused; // name inferred
    unsigned char unknown_53d[2088 - 1341];
    bool scriptsToReinit; // name inferred
};

struct StoryState {
    unsigned char unknown_00[64];
    bool unknown_40;
};

class StoryManager {
public:
    static StoryManager *getInstance();

    static int s_bribeTimer;

    void *unknown_00;
    StoryState *state;
};

class Player;

class WeaponManager {
public:
    static WeaponManager *getInstance();
    int getKeepWeaponsWhenBustedCost(Player *player);
};

class SceneNodeManager {
public:
    static SceneNodeManager *getInstance();
    void update(int time);
};

class Camera {
public:
    virtual void unknown_00();
    virtual void unknown_04();
    virtual const vector3df &getPosition() const;
    PhysicAttributes *getPhysicAttr() const;
};

class CameraManager {
public:
    static CameraManager *getInstance();
    void *getCamera() const;
    const vector3df &getPosition() const;
    void update(float elapsed);
    Camera *getCurrentCamera() const { return m_camera; } // name inferred

private:
    unsigned char unknown_00[28];
    Camera *m_camera;
};

class EnvZoneMgr {
public:
    static EnvZoneMgr *Get();
    void Update(int elapsed, const vector3df &position);
};

class NPCRoundRobinManager {
public:
    static NPCRoundRobinManager *getInstance();
    void Update();
};

class SideMissionManager {
public:
    static void update(unsigned int elapsed);
};

class TrainManager {
public:
    static TrainManager *getInstance();
    void updatePrePhysics(float elapsed);
    void updatePostPhysics();
};

class RandomEncounterManager {
public:
    static RandomEncounterManager *getInstance();
    void update(int elapsed);
};

class WantedLevelManager {
public:
    WantedLevelManager();
    virtual void unknown_00();
    virtual void unknown_04();
    virtual void update(double elapsed);
    static WantedLevelManager *getInstance()
    {
        if (!sWlm)
            sWlm = new ("../../sources/Game/AI/WantedLevelManager.h", 133, 1) WantedLevelManager();
        return sWlm;
    }
    int getWantedTime() const { return m_wantedTime; } // name inferred

private:
    static WantedLevelManager *sWlm;

    int unknown_04_[7];
    int m_wantedTime;
    unsigned char unknown_24[128 - 36];
};

class TrailMgr {
public:
    void Update();
};

class SpawnMgr {
public:
    void Update(int elapsed);
};

class Lock {
public:
    static Lock *getInstance();
    void update(unsigned int elapsed);
};

class IEventReceiver {
public:
    virtual ~IEventReceiver();
};

class EventManager {
public:
    static EventManager *getInstance();
    void attach(int event, IEventReceiver *receiver);
};

class World {
public:
    void setUseAlternateLodRanges(bool alternate);
    void UpdateStreaming(vector3df &position, float loadRadius, float unloadRadius);
    bool isLocationSwitchNeeded() const { return m_locationSwitchNeeded; } // name inferred

    static World sWorld;

private:
    unsigned char unknown_00[192];
    bool m_locationSwitchNeeded;
};

class ObjectDefinition {
public:
    bool hasFlag(unsigned long long flag) const { return (flags & flag) != 0; }

    unsigned char unknown_00[24];
    unsigned long long flags;
    bool isVehicle;
};

struct AIPath {
    unsigned char unknown_00[92];
    bool isWaiting;
};

struct AIState {
    unsigned char unknown_00[144];
    bool isWaitingForIntersection;
    AIPath *path;
};

class LevelObject {
public:
    UNKNOWN_SLOTS_16(0)
    UNKNOWN_SLOTS_4(10) UNKNOWN_SLOTS_4(11)
    virtual void unknown_60();
    virtual void unknown_64();
    virtual bool IsVisible() const;
    virtual vector3df GetPosition() const;
    virtual void unknown_70();
    virtual void unknown_74();
    virtual vector3df GetFront() const;
    virtual void unknown_7c();
    UNKNOWN_SLOTS_4(20)
    virtual void unknown_90();
    virtual void unknown_94();
    virtual bool isDead() const;
    virtual void unknown_9c();
    UNKNOWN_SLOTS_4(28) UNKNOWN_SLOTS_4(29)
    virtual void update(int elapsed);
    virtual void unknown_c4();
    virtual void unknown_c8();
    virtual void unknown_cc();
    UNKNOWN_SLOTS_4(34) UNKNOWN_SLOTS_4(35) UNKNOWN_SLOTS_4(36)
    UNKNOWN_SLOTS_4(40) UNKNOWN_SLOTS_4(41) UNKNOWN_SLOTS_4(42)

    bool isEnabled() const;
    glitch::core::stringc getIdString() const;
    int getMetatype() const { return m_metatype; }
    ObjectDefinition *getDefinition() const { return m_definition; }
    LevelObject *getNext() const { return m_next; }
    void *getSceneNode() const { return m_sceneNode; }
    PhysicAttributes *getPhysics() const { return m_physics; }

protected:
    int unknown_04_[4];
    LevelObject *m_next;
    int unknown_18_[3];
    void *m_sceneNode;
    int unknown_28_;
    PhysicAttributes *m_physics;
    int unknown_30_[7];
    ObjectDefinition *m_definition;
    int m_metatype;
};

class Vehicle : public LevelObject {
public:
    virtual void step();
    virtual void stepPhysic();
    virtual void unknown_138();
    virtual void unknown_13c();
    UNKNOWN_SLOTS_4(14) UNKNOWN_SLOTS_4(15) UNKNOWN_SLOTS_4(16) UNKNOWN_SLOTS_4(17)
    UNKNOWN_SLOTS_4(18)
    virtual void unknown_190();
    virtual void unknown_194();
    virtual void updatePrePhysics(float step);

    float getLength() const { return m_length; }

private:
    unsigned char unknown_54_[808 - 84];
    float m_length;
};

class Character : public LevelObject {
public:
    UNKNOWN_SLOTS_4(43)
    virtual Vehicle *getVehicle();
    bool isPlayer() const;
    void updateSceneNode();
    bool hasFlag(unsigned long long flag) const { return (m_flags & flag) == flag; }
    bool isInAVehicle() const { return m_vehicle && hasFlag(0x100); }
    bool isChangingVehicle() const { return hasFlag(0x80000000ull) || hasFlag(0x100000000ull); }
    AIState *getAI() const { return reinterpret_cast<AIState *>(m_physics); }

protected:
    unsigned char unknown_54_[2180 - 84];
    Vehicle *m_vehicle;
    unsigned char unknown_888[2232 - 2184];
    unsigned long long m_flags;
};

class NPC : public Character {
};

class Player : public Character {
public:
    void subCash(int amount);
    int getReputation();
    void setReputation(int reputation);
    bool isRichAsCroesus() const { return m_richAsCroesus; }

    static Player *s_player;

private:
    unsigned char unknown_8c0[3084 - 2240];
    bool m_richAsCroesus;
};

class GameObjectManager {
public:
    LevelObject *GetFirst(int list) const;
    void purge();

    static GameObjectManager sGom;
};

// The characters that wait at an intersection.
struct IntersectionQueue {
    std::list<Character *> characters;
    vector3df position;
    float radius;
};

struct PhysicMgr {
    std::vector<IntersectionQueue> intersections;
};

struct PhonePerf {
    unsigned char unknown_00[212];
    int loadRadius;
    int unknown_d8[3];
    int unloadRadius;
};

glitch::video::IVideoDriver *GetVideoDriver();
void trimAllInOnes();
void UpdateDestructibles(int elapsed);
void multMatrixOriginal(const matrix4 &left, const matrix4 &right, matrix4 &result);
void multMatrixNoIndex(const matrix4 &left, const matrix4 &right, matrix4 &result);
void multMatrixNoIndexScoped(const matrix4 &left, const matrix4 &right, matrix4 &result);

extern int gFlushMemoryMapFrameInterval;
extern int gFlushMemoryMapFrameCounter;
extern bool gFlushMemoryMap;
extern MemoryMappedFile *gPhysicMappedFile;
extern float g_dtDivider;
extern int g_fixedTimeStep;
extern bool gPrintShapeCount;
extern bool gPayFine;
extern bool g_Loading;
extern int gNumPhysicIteration;
extern float gTimeAccumulator;
extern bool g_useTrain;
extern PhysicMgr gPhysicMgr;
extern bool gDebugIntersectionQueue;
extern bool gTogglePhysic;
extern bool gRandomEncounterEnabled;
extern int gLastWantedLevelTime;
extern SpawnMgr gSpawnMgr;
extern bool gIsStreamingEnabled;
extern PhonePerf *gPhonePerf;
extern bool g_MatrixPerfTest;
extern int g_MatrixPerfTestCount;

// The explicit instances delay the expansion, which gives retail's branch frequencies. They are fitted and stand for
// something that the real neighbours do. The destructor of the camera pointer is proved to be absent in retail's file:
// retail keeps a copy only in a later file (0x6e2c44), and the linker keeps the first copy. For the copy constructor
// and for operator-> of the render target retail has no kept copy at all, which proves nothing.
template boost::intrusive_ptr<glitch::scene::ICameraSceneNode>::intrusive_ptr(const boost::intrusive_ptr<glitch::scene::ICameraSceneNode> &);
template boost::intrusive_ptr<glitch::scene::ICameraSceneNode>::~intrusive_ptr();
template glitch::video::IRenderTarget *boost::intrusive_ptr<glitch::video::IRenderTarget>::operator->() const;
class GS3DStuff : public StateBase, public IEventReceiver {
public:
    void update(StateMachine *machine);

private:
    LevelObject *checkForDespawn(LevelObject *object);
    void checkPickableProximity();
    void checkInteractionProximity();
    static bool checkVehicleProximity(Character *character, int range);
    static void streamingUpdate(int elapsed);
    static bool IsAllStreamingDone();
    static int GetCurrentLocation();
    static void SwitchLocation(int location);
    static bool isInGame();
    static void drawBox(vector3df position, const glitch::video::SColor &color);
    static unsigned int s_lastTime;
    static float s_dt;
    static int s_streamingState;
    static GameObjectManager *gom;
    static std::vector<Vehicle *> s_vehicles;
    static std::vector<NPC *> s_npcs;
    static std::vector<Player *> s_players;
    static unsigned long long s_worldEventFlags;
    static TrailMgr *s_TrailMgr;

    int unknown_08[5];
    bool unknown_1c;
    bool m_drawable;
    int m_value20;
};

static bool isFirstFrame = true;

void GS3DStuff::update(StateMachine *machine)
{
    GetVideoDriver()->getCurrentRenderTarget()->getWidth();
    Application *const application = Application::GetInstance();
    b2World *const world = PhysicAttributes::s_world;

    if (gFlushMemoryMapFrameInterval > 0)
        ++gFlushMemoryMapFrameCounter;
    if (gFlushMemoryMap
        || (gFlushMemoryMapFrameInterval > 0 && gFlushMemoryMapFrameCounter >= gFlushMemoryMapFrameInterval)) {
        gPhysicMappedFile->flushAll();
        gFlushMemoryMap = false;
        gFlushMemoryMapFrameCounter = 0;
    }
    trimAllInOnes();

    const unsigned int time = application->GetDevice()->getTimer()->getTime();
    s_dt = (time - s_lastTime) / g_dtDivider;
    if (g_fixedTimeStep > 0)
        s_dt = 1000 / g_fixedTimeStep;
    StateMachine::getInstance()->getTimeStamp();
    if (s_streamingState)
        streamingUpdate(s_dt);
    DayTime *const dayTime = DayTime::Get();
    SunOcclusionManager::GetInstance()->updateInterpolationFactor(s_dt);
    dayTime->update(s_dt);
    CHudManager::getInstance()->screen->setupScreenZones();

    if (!ScriptManager::getInstance()->isInCinematic()) {
        if (StoryManager::getInstance()->s_bribeTimer != -9999) {
            if (StoryManager::getInstance()->s_bribeTimer > 0) {
                StoryManager::getInstance()->s_bribeTimer -= s_dt;
            } else {
                StateMachine::getInstance()->pushState<GSBustedMenu>();
                StoryManager::getInstance()->s_bribeTimer = -9999;
            }
        }
    }
    if (!ScriptManager::getInstance()->isInCinematic() && !StoryManager::getInstance()->state->unknown_40
        && IsAllStreamingDone()) {
        Player *const player = Player::s_player;
        if (player && !player->isRichAsCroesus()) {
            if (GSFailure::s_bustedFineTimer != -9999) {
                if (GSFailure::s_bustedFineTimer < 1700) {
                    if (!gPayFine) {
                        WeaponManager *const weaponManager = WeaponManager::getInstance();
                        player->subCash(
                            weaponManager->getKeepWeaponsWhenBustedCost(Player::s_player) + GSFailure::s_fine);
                        gPayFine = true;
                    }
                    CHudManager::getInstance()->setMessage(0x30ef, 4000);
                }
                GSFailure::s_bustedFineTimer -= s_dt;
                if (GSFailure::s_bustedFineTimer < 0) {
                    GSFailure::s_bustedFineTimer = -9999;
                    gPayFine = false;
                }
            } else if (GSFailure::s_deadFineTimer != -9999) {
                if (GSFailure::s_deadFineTimer < 1700) {
                    if (!gPayFine) {
                        player->subCash(GSFailure::s_fine);
                        gPayFine = true;
                    }
                    if (MenuMgr::getInstance()->getInGameTextLayout())
                        CHudManager::getInstance()->setMessage(0x30ed, 4000);
                }
                GSFailure::s_deadFineTimer -= s_dt;
                if (GSFailure::s_deadFineTimer < 0) {
                    GSFailure::s_deadFineTimer = -9999;
                    gPayFine = false;
                }
            }
        } else {
            GSFailure::s_bustedFineTimer = -9999;
            GSFailure::s_deadFineTimer = -9999;
        }
    }

    SceneNodeManager::getInstance()->update(static_cast<int>(machine->getTimeStamp()));
    PhysicAttributes::s_world->GetTree().Rebalance(10);
    if (gPrintShapeCount) {
        glf::Console::Println("GetBodyCount: %d\n", world->GetBodyCount());
        int fixtureCount = 0;
        for (b2Body *body = world->GetBodyList(); body; body = body->GetNext()) {
            for (b2Fixture *fixture = body->GetFixtureList(); fixture; fixture = fixture->GetNext())
                ++fixtureCount;
        }
        glf::Console::Println("GetFixtureCount: %d\n", fixtureCount);
    }
    CameraManager::getInstance()->getCamera();
    EnvZoneMgr::Get()->Update(s_dt, CameraManager::getInstance()->getPosition());
    NPCRoundRobinManager::getInstance()->Update();

    static int staticUpdateCounter = 0;
    if ((staticUpdateCounter++ & 3) == 3) {
        for (LevelObject *object = gom->GetFirst(1); object; object = object->getNext())
            object->update(s_dt);
    }

    s_vehicles.clear();
    s_npcs.clear();
    s_players.clear();
    if (!ScriptManager::getInstance()->isInBdaeCinematic()) {
        LevelObject *object = gom->GetFirst(0);
        static int despawnCounter = 0;
        const int despawnTurn = despawnCounter++ & 3;
        while (object) {
            if (despawnTurn == 3) {
                LevelObject *const alive = checkForDespawn(object);
                if (!alive)
                    break;
                if (alive != object) {
                    object = alive;
                    continue;
                }
            }
            LevelObject *const next = object->getNext();
            if (object->IsVisible() || object->getDefinition()->hasFlag(2)) {
                if (object->getDefinition()->isVehicle) {
                    s_vehicles.push_back(static_cast<Vehicle *>(object));
                } else if (object->getDefinition()->hasFlag(2)) {
                    if (!static_cast<Character *>(object)->isPlayer())
                        s_npcs.push_back(static_cast<NPC *>(object));
                    else
                        s_players.push_back(static_cast<Player *>(object));
                } else {
                    object->update(s_dt);
                }
            }
            object = next;
        }
    }
    GameObjectManager::sGom.purge();

    if (ScriptManager::s_fadeTime <= 0 && !ScriptManager::getInstance()->paused && !g_Loading) {
        for (int i = 0; i < s_npcs.size(); ++i)
            s_npcs[i]->update(s_dt);
        s_worldEventFlags = 0;
        for (int i = 0; i < s_players.size(); ++i)
            s_players[i]->update(s_dt);
        if (!StateMachine::s_isInMainMenu) {
            Application::GetInstance()->GetControlManager()->update();
            if (World::sWorld.isLocationSwitchNeeded() && GetCurrentLocation() != 2 && isInGame())
                SwitchLocation(2);
            Player::s_player->update(s_dt);
        }
    }
    if (Player::s_player->hasFlag(0x100) && Player::s_player->hasFlag(0x800000)) {
        const int metatype = Player::s_player->getVehicle()->getMetatype();
        if ((metatype == 11 || metatype == 404 || metatype == 496) && !ScriptManager::getInstance()->paused && !g_Loading)
            SideMissionManager::update(s_dt);
    }
    if (ScriptManager::s_fadeTime <= 0 && !ScriptManager::getInstance()->paused && !g_Loading) {
        for (int i = 0; i < s_vehicles.size(); ++i)
            s_vehicles[i]->update(s_dt);
    }

    gNumPhysicIteration = 0;
    float elapsed = s_dt;
    if (elapsed > 1000.0f / 15.0f)
        elapsed = 1000.0f / 15.0f;
    const float physicsStep = 1.0f / 60.0f / g_dtDivider;
    gTimeAccumulator += elapsed / 1000.0f;
    PhysicAttributes::s_waterDt += physicsStep;
    const int stepCount = static_cast<int>(gTimeAccumulator / physicsStep);
    const float stepTime = stepCount * physicsStep;
    gTimeAccumulator -= stepTime;
    if (gTimeAccumulator < 0.0f)
        gTimeAccumulator = 0.0f;
    if (g_useTrain)
        TrainManager::getInstance()->updatePrePhysics(stepTime);

    {
        const vector3df margin(100.0f, 100.0f, 100.0f);
        const vector3df min = CameraManager::getInstance()->getCurrentCamera()->getPosition() - margin;
        const vector3df max = CameraManager::getInstance()->getCurrentCamera()->getPosition() + margin;
        CameraManager::getInstance()->getCurrentCamera()->getPhysicAttr()->Update(
            s_dt, glitch::core::aabbox3d<float>(min, max));
    }
    PhysicAttributes::UpdateStaticCollisions();

    for (int i = 0; i < gPhysicMgr.intersections.size(); ++i) {
        IntersectionQueue &intersection = gPhysicMgr.intersections[i];
        std::list<Character *>::iterator it = intersection.characters.begin();
        while (it != intersection.characters.end()) {
            Vehicle *const vehicle = (*it)->getVehicle();
            bool isCrossing = false;
            if (vehicle) {
                const vector3df front =
                    vehicle->GetPosition() + vehicle->GetFront() * vehicle->getLength() * 0.5f;
                isCrossing = intersection.radius > (intersection.position - front).getLengthSQ();
            }
            if (!vehicle || ((*it)->getAI()->isWaitingForIntersection && !isCrossing)) {
                if (gDebugIntersectionQueue) {
                    if (!vehicle)
                        glf::Console::Println("%s is cleared (no vehicle) of the wait queue for intersection %i\n",
                                              (*it)->getIdString().data(), i);
                    else
                        glf::Console::Println("%s is cleared of the wait queue for intersection %i\n",
                                              (*it)->getIdString().data(), i);
                }
                (*it)->getAI()->isWaitingForIntersection = false;
                (*it)->getAI()->path->isWaiting = false;
                it = intersection.characters.erase(it);
            } else {
                if (gDebugIntersectionQueue && isCrossing) {
                    glf::Console::Println("%s is crossing/at intersection %i\n", (*it)->getIdString().data(), i);
                    drawBox(vehicle->GetPosition() + vector3df(0.0f, 0.0f, 500.0f),
                            glitch::video::SColor(255, 255, 255, 0));
                }
                ++it;
            }
        }
    }

    if (gTogglePhysic && ScriptManager::s_fadeTime <= 0 && !ScriptManager::getInstance()->paused && !g_Loading) {
        for (int step = 0; step < stepCount; ++step) {
            for (int i = 0; i < s_vehicles.size(); ++i)
                s_vehicles[i]->updatePrePhysics(physicsStep);
            world->Step(physicsStep, 10, 10);
            for (int i = 0; i < s_vehicles.size(); ++i)
                s_vehicles[i]->stepPhysic();
            if (Player::s_player->isInAVehicle())
                CameraManager::getInstance()->update(physicsStep);
            ++gNumPhysicIteration;
        }
    } else {
        CameraManager::getInstance()->update(s_dt * 0.001f);
    }

    for (int i = 0; i < s_npcs.size(); ++i) {
        if (s_npcs[i] && s_npcs[i]->isEnabled() && !s_npcs[i]->isInAVehicle() && !s_npcs[i]->isChangingVehicle()
            && s_npcs[i]->getSceneNode()) {
            s_npcs[i]->updateSceneNode();
            s_npcs[i]->getPhysics()->ResetPlaneGrounds();
        }
    }
    for (int i = 0; i < s_players.size(); ++i) {
        if (s_players[i] && s_players[i]->isEnabled() && !s_players[i]->isInAVehicle()
            && !s_players[i]->isChangingVehicle() && s_players[i]->getSceneNode()) {
            s_players[i]->updateSceneNode();
            s_players[i]->getPhysics()->ResetPlaneGrounds();
        }
    }
    if (!Player::s_player->isInAVehicle() && !Player::s_player->isChangingVehicle()) {
        Player::s_player->updateSceneNode();
        Player::s_player->getPhysics()->ResetPlaneGrounds();
    }
    for (int i = 0; i < s_vehicles.size(); ++i) {
        s_vehicles[i]->step();
        s_vehicles[i]->getPhysics()->ResetPlaneGrounds();
    }
    if (g_useTrain)
        TrainManager::getInstance()->updatePostPhysics();

    if (!Player::s_player->isDead()) {
        checkVehicleProximity(Player::s_player, -1);
        checkPickableProximity();
        checkInteractionProximity();
    }
    if (gRandomEncounterEnabled)
        RandomEncounterManager::getInstance()->update(s_dt);
    ScriptManager::getInstance()->update(s_dt);
    if (!Player::s_player->isInAVehicle())
        CameraManager::getInstance()->update(s_dt * 0.001f);
    WantedLevelManager::getInstance()->update(s_dt);
    if (WantedLevelManager::getInstance()->getWantedTime() < gLastWantedLevelTime && gLastWantedLevelTime > 15000) {
        const int seconds = gLastWantedLevelTime / 1000;
        const int reputation = static_cast<int>(seconds / 60.0f * 50.0f);
        char text[256];
        Player::s_player->setReputation(Player::s_player->getReputation() + reputation);
        sprintf(text, Application::GetInstance()->GetStringManager()->getString(0x3217), seconds, reputation);
        if (MenuMgr::getInstance()->getInGameTextLayout())
            MenuMgr::getInstance()->getInGameTextLayout()->setReputationGainTextLong(text);
    }
    gLastWantedLevelTime = WantedLevelManager::getInstance()->getWantedTime();
    if (s_TrailMgr)
        s_TrailMgr->Update();
    gSpawnMgr.Update(s_dt);
    Lock::getInstance()->update(s_dt);
    UpdateDestructibles(s_dt);

    if (!m_drawable) {
        if (m_value20 > 0) {
            m_drawable = true;
            EventManager::getInstance()->attach(4, this);
        }
        ++m_value20;
    }

    World::sWorld.setUseAlternateLodRanges(Player::s_player && Player::s_player->isInAVehicle());
    boost::intrusive_ptr<glitch::scene::ICameraSceneNode> camera =
        application->GetDevice()->getSceneManager()->getActiveCamera();
    camera->getViewFrustum();
    if (gIsStreamingEnabled) {
        vector3df position = camera.get()->getAbsolutePosition();
        World::sWorld.UpdateStreaming(position, gPhonePerf->loadRadius, gPhonePerf->unloadRadius);
    }
    if (ScriptManager::getInstance()->scriptsToReinit)
        ScriptManager::getInstance()->reinitScripts();

    if (g_MatrixPerfTest) {
        matrix4 left;
        matrix4 right;
        matrix4 result;
        left.setRotationDegrees(vector3df(45.0f, 45.0f, 45.0f));
        right.setRotationDegrees(vector3df(45.0f, 45.0f, 45.0f));
        left.setTranslation(vector3df(45.0f, 45.0f, 45.0f));
        right.setTranslation(vector3df(45.0f, 45.0f, 45.0f));
        for (int i = 0; i < g_MatrixPerfTestCount; ++i)
            multMatrixOriginal(left, right, result);
        for (int i = 0; i < g_MatrixPerfTestCount; ++i)
            multMatrixNoIndex(left, right, result);
        for (int i = 0; i < g_MatrixPerfTestCount; ++i)
            multMatrixNoIndexScoped(left, right, result);
    }
    s_lastTime = time;
    isFirstFrame = false;
}
