#ifndef RIO_WORLD_GAME_OBJECT_MANAGER_H
#define RIO_WORLD_GAME_OBJECT_MANAGER_H

// Partial layouts adapted from gangstar-mv-decomp and gangstar-wch-decomp. Rio keeps five
// object lists, typed metatype records, listeners, aliases and a grid. unknown_ members have no
// proven meaning.

#include "../core/StructsRecords.h"

namespace std {

template <class T>
class allocator {
public:
    template <class U>
    struct rebind {
        typedef allocator<U> other;
    };

    allocator() throw() {}
    allocator(const allocator &) throw() {}
    ~allocator() throw() {}
};

#ifdef GAME_LIBRARY_CONTAINERS
// These come from the prebuilt C++ library.
template <>
basic_string<char, char_traits<char>, allocator<char> >::basic_string(const basic_string &other);
template <>
basic_string<char, char_traits<char>, allocator<char> >::basic_string(const char *text, const allocator<char> &allocator);
template <>
basic_string<char, char_traits<char>, allocator<char> > &
basic_string<char, char_traits<char>, allocator<char> >::assign(const basic_string &other);
template <>
int basic_string<char, char_traits<char>, allocator<char> >::compare(const char *text) const;
#ifdef GAME_INLINE_STRING_RELEASE
template <>
void basic_string<char, char_traits<char>, allocator<char> >::_Rep::_M_destroy(const allocator<char> &allocator) throw();
#endif
#endif

}

namespace glf {
struct Rtti;
class Console {
public:
    static void Println(const char *format, ...);
};
}

namespace glitch {
namespace core {

template <class T>
struct vector3d {
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    vector3d(const vector3d &other) : X(other.X), Y(other.Y), Z(other.Z) {}

    T X;
    T Y;
    T Z;
};

template <class T>
struct aabbox3d {
    vector3d<T> MinEdge;
    vector3d<T> MaxEdge;
};

template <class T>
struct rect {
    rect() : left(0), top(0), right(0), bottom(0) {}
    rect &operator=(const rect &other)
    {
        left = other.left;
        top = other.top;
        right = other.right;
        bottom = other.bottom;
        return *this;
    }

    T left;
    T top;
    T right;
    T bottom;
};

class quaternion;

}

namespace scene {
class ISceneNode;
}

namespace collada {
class CColladaFactory;
}

namespace video {
class IVideoDriver;
}
}

namespace boost {
template <class T>
class intrusive_ptr;
}

typedef glitch::core::vector3d<float> vector3df;
typedef glitch::core::aabbox3d<float> aabbox3df;
typedef glitch::core::quaternion quaternion;
typedef glitch::scene::ISceneNode ISceneNode;
typedef glitch::video::IVideoDriver IVideoDriver;

class Behavior;
class Cell;
class Character;
class GameObjectList;
class LevelObjectOwner;
class NPC;
class Vehicle;

struct TriangleUID {
    unsigned short mesh;
    unsigned short material;
    unsigned short triangle;
};

// Name inferred.
struct PhysicBody {
    unsigned char unknown_00[88];
    unsigned short unknown_58;
    unsigned short unknown_5a;
};

class PhysicAttributes {
public:
    void Init(const vector3df &position, float height);

    unsigned char unknown_00[148];
    PhysicBody *body;
};

// Description of a kind of object, 56 bytes.
struct MetatypeInfo {
    MetatypeInfo();
    MetatypeInfo(const MetatypeInfo &other);
    ~MetatypeInfo();

    enum {
        FLAG_CHARACTER = 0x2 // Meaning inferred.
    };

    bool hasFlag(unsigned long long flag) const { return (flags & flag) != 0; }

    const char *name;
    int nameLength;
    void *data;
    int size;
    int type;
    unsigned long long flags;
    bool isVehicle; // Meaning inferred.
    std::vector<int> unknown_24;
    signed char poolId;
    unsigned char poolMinimumSize;
    unsigned char unknown_32;
};

typedef void (*SceneNodeCleanup)(int, ISceneNode *, int, void **);

class LevelObject;

class ILevelObject {
public:
    virtual const glf::Rtti *GetRtti() const;
};

class IEventTarget {
public:
    virtual void notify(int event, LevelObject *source);
};

class LevelObject : public ILevelObject, public IEventTarget {
public:
    virtual const glf::Rtti *GetRtti() const;
    virtual ISceneNode *grabSceneNode(int, void***, bool);
    virtual void dropSceneNode();
    virtual SceneNodeCleanup setupSceneNode(int, ISceneNode*, int, void**);
    virtual void enable();
    virtual void disable();
    virtual ~LevelObject();
    virtual void Release();
    virtual int getProperty(int) const;
    virtual void setProperty(int, int);
    virtual bool isTaggedForKill() const;
    virtual void notify(int event, LevelObject *source);
    virtual float getTargetingOffset() const;
    virtual void loadSceneNode(bool);
    virtual void WarmUp();
    virtual void OnSpawn();
    virtual void OnDespawn();
    virtual void setSpawnType(int);
    virtual int getSpawnType();
    virtual int getReputationReward() const;
    virtual float getHighlightOffset() const;
    virtual unsigned short GetMeshID() const;
    virtual unsigned short GetMatID() const;
    virtual unsigned short GetTriID() const;
    virtual int GetTriUID() const;
    virtual bool IsVisible() const;
    virtual vector3df GetPosition() const;
    virtual const quaternion &GetRotation() const;
    virtual vector3df GetRight() const;
    virtual vector3df GetFront() const;
    virtual void SetPosition(vector3df const&);
    virtual void SetRotation(vector3df const&);
    virtual void SetRotation(quaternion const&);
    virtual void moveTo(LevelObject*);
    virtual const void *getBody() const;
    virtual int getMaxHealth() const;
    virtual int getHealth() const;
    virtual bool isDead() const;
    virtual bool isAlive() const;
    virtual float getSpeed() const;
    virtual vector3df getLinearVelocity() const;
    virtual float getHeight() const;
    virtual float getLockScale() const;
    virtual float getLockOffset() const;
    virtual void notifyTargeted(bool, Character*);
    virtual ISceneNode *getSkinMesh();
    virtual const aabbox3df &getBoundingBox();
    virtual void Update(int);
    virtual void Stop();
    virtual void init();
    virtual void clean();
    virtual int applyDamage(int, int, LevelObject*, int);
    virtual void debug(IVideoDriver*);
    virtual int playSFX(int);
    virtual void hide(bool);
    virtual void show(bool);
    virtual void notifyDespawned(LevelObject*);
    virtual void *getSunOcclusion();
    virtual float updateSunOcclusion();
    virtual unsigned char onSetLod(unsigned char);
    virtual bool hasLod() const;
    virtual bool canDelete() const;
    virtual void addToDebugger();
    virtual void removeFromDebugger();

    void SetName(const char *name);
    int getFrameActions() const;
    bool isActor() const;
    void notifyLevelObjectOfDespawn();
    void showHighlight(int mode);

    enum {
        FLAG_ON_MAP = 0x20,
        FLAG_SPAWNED = 0x80,
        FLAG_SPAWN_POINT = 0x100, // Meaning inferred.
        FLAG_UNKNOWN_800 = 0x800
    };

    unsigned int flags;
    unsigned char unknown_0c[8];
    LevelObject *next;
    unsigned char unknown_18[12];
    ISceneNode *sceneNode;
    ISceneNode *highlightNode;
    PhysicAttributes *physics;
    String name;
    GameObjectList *objectList;
    signed char frameActions;
    signed char mapIcon;
    signed char unknown_3a;
    signed char highlight; // Name inferred.
    int unknown_3c[2];
    LevelObjectOwner *owner;
    Cell *cell;
    MetatypeInfo *metatypeInfo;
    int metatype;
};

class LevelObjectListener {
public:
    virtual void onEvent(int event, LevelObject *object); // Name inferred.
};

// One square of the grid, 12 bytes.
class Cell {
public:
    void remove(LevelObject *object);

    std::vector<LevelObject *> objects;
};

class GameObjectList {
public:
    GameObjectList();
    virtual ~GameObjectList();
    virtual void Add(LevelObject *object, bool flag);
    virtual LevelObject *Remove(LevelObject *object);
    virtual LevelObject *RemoveAndDestroy(LevelObject *object);
    LevelObject *GetFirst() const { return first; }
    int Size() const;
    LevelObject *GetGameObjectByName(const char *name, bool flag, bool replace) const;
    void Clear();
    void SetObjectFrameAction(int action);
    int GetObjectFrameAction();
    void Print() const;

private:
    int objectFrameAction;
    LevelObject *first;
    LevelObject *last;
};

class Interaction {
public:
    Interaction();
    Interaction(LevelObject *object, int a, int b, int c, int d, float value);

    LevelObject *object;
    int unknown_04;
    int unknown_08;
    int unknown_0c;
    int unknown_10;
    float unknown_14;
};

namespace GameObjectType {
enum Enum {
    PROJECTILE = 20,
    AIRPLANE = 8,
    JETPACK = 41,
    FORCE_INT = 0x7fffffff
};
}

typedef LevelObject *(*NewFunction)(bool);
typedef LevelObject *(*NewAndLoadFunction)(DataStream &, bool);

namespace Structs {
struct ALodOverride;
}

class GameObjectManager {
public:
    struct LevelObjectListenerInfo {
        LevelObjectListenerInfo() : listener(0), object(0), events(0) {}
        LevelObjectListenerInfo(LevelObjectListener *listener, LevelObject *object, int events)
            : listener(listener), object(object), events(events) {}

        LevelObjectListener *listener;
        LevelObject *object;
        int events;
    };

    struct Alias {
        Alias() : object(0) {}
        Alias(const std::basic_string<char, std::char_traits<char>, std::allocator<char> > &name, LevelObject *object)
            : name(name), object(object) {}

        std::basic_string<char, std::char_traits<char>, std::allocator<char> > name;
        LevelObject *object;
    };

    GameObjectManager();
    virtual ~GameObjectManager();
    virtual LevelObject *Remove(LevelObject *object);
    virtual LevelObject *RemoveAndDestroy(LevelObject *object);

    static void Register(GameObjectType::Enum type, const char *name, NewFunction create, NewAndLoadFunction load);
    template <class T>
    static LevelObject *NewAndLoad(DataStream &stream, bool unknown);
    static bool isCritter(LevelObject *object);
    static bool isCritter(int metatype);
    static bool isAirplane(int metatype);
    static bool isJetpack(int metatype);
    static bool isProjectile(const LevelObject *object);
    void testGameObjects(int list, bool (*condition)(LevelObject *), void (*action)(LevelObject *));
    void ConnectTeleportNodes();

    void Update();
    void Load();
    void Load(const String &filename);
    void LoadMetatypes();
    void LoadLodDesc();
    void OverrideLodDesc(const std::vector<Structs::ALodOverride> &overrides);
    void initGrid(const glitch::core::rect<float> &area, int rows, int columns);
    void LoadSpawnPoints(const char *filename);
    void loadHighlights(const char *filename);
    void freeHighlights();
    boost::intrusive_ptr<ISceneNode> setupAndConstruct(int metatype, const Structs::GameObjectBasic &data,
                                                       glitch::collada::CColladaFactory *factory);
    void addToGrid(LevelObject *object);
    void removeFromGrid(LevelObject *object);
    int GetMetatypeFromName(const char *name);
    unsigned char GetLodProfileFromName(const String &name) const;
    LevelObject *LoadGameObject(DataStream &stream);
    LevelObject *CreateGameObjectFromMetatype(int metatype);
    LevelObject *SpawnGameObject(int metatype);
    NPC *spawnNPC(int metatype, int unknown, int chance);
    NPC *spawnNPC(int metatype, int unknown, vector3df position, TriangleUID triangle);
    Character *spawnNPCInVehicle(Vehicle *vehicle, int metatype, NPC *npc);
    GameObjectList *getObjectList(int list);
    LevelObject *GetFirst(int list) const;
    LevelObject *GetGameObjectByName(const char *name, bool replace) const;
    void GetGameObjectsWithThatFlag(std::vector<LevelObject *> &objects, int flags) const;
    void MakeAlias(const char *name, LevelObject *object);
    void Add(LevelObject *object);
    void Add(LevelObject *object, int list);
    void Clear();
    void purge();
    void Print();
    LevelObject *removeFromGame(LevelObject *object);
    LevelObject *despawn(LevelObject *object);
    void delayedDelete(LevelObject *object);
    LevelObject *disable(LevelObject *object, bool purging);
    void enable(LevelObject *object);
    bool isBeingPurged(const LevelObject *object) const;

    void RequestOwnership(LevelObject *object, LevelObjectOwner *owner);
    void ReleaseOwnedObjects(LevelObjectOwner *owner);
    bool HasOwner(LevelObject *object);

    bool HasAlias(const LevelObject *object) const;
    const char *GetAlias(const LevelObject *object) const;
    void RemoveAlias(const LevelObject *object);
    void printAlias() const;

    void SetInteraction(LevelObject *object, int a, int b, int c, int d, float value);
    const std::vector<Interaction> &GetInteractions() const;
    void RemoveAllInteractions();

    LevelObjectListenerInfo *findListener(const LevelObjectListener *listener, const LevelObject *object);
    void addListener(LevelObjectListener *listener, LevelObject *object, int events);
    void removeListenerIdx(int index);

    static GameObjectManager sGom;

    enum {
        LISTEN_DISABLE = 1 // Meaning inferred.
    };

    enum {
        LIST_PURGED = 4,
        LIST_COUNT = 5
    };

    std::vector<Structs::GameObjectBasic> unknown_04;
    std::vector<MetatypeInfo> metatypes;
    std::vector<int> unknown_1c;
    std::vector<int> highlightPools; // Meaning inferred.
    std::vector<int> unknown_34;
    std::vector<LevelObjectListenerInfo> listeners;
    GameObjectList lists[LIST_COUNT];
    std::vector<Alias> aliases;
    std::vector<Interaction> interactions;
    std::vector<Structs::LodDesc> lodProfiles;
    std::vector<Structs::LodDesc> unknown_c0; // Element type proven by the destructor.
    int unknown_cc;
    std::vector<std::vector<Cell> > grid;
    glitch::core::rect<float> gridArea;
    int unknown_ec;
    bool clearing; // Meaning inferred.
};

#endif
