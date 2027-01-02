// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fno-toplevel-reorder -fno-access-control --param large-unit-insns=0 --param inline-unit-growth=30  -Ibuild/ndk-headers/libstdcxx -Ibuild/ndk-headers/libstdcxx-arm -Ibuild/ndk-headers/bionic
// NONMATCHING: a slice of unit 5: SpawnMgr and SpawnMetatype in the order of retail's addresses, over the local copy of
// the library headers in build/ndk-headers. SpawnMgr::CheckDelayed (2,420 bytes) MATCHES here. 42 of 52 match.
// DIAGNOSTIC ONLY, not for src/game:
// - The two --param flags are FITTED. They stand for the size of the retail unit, which is above large-unit-insns;
//   this slice is smaller. Growth 30 is tested with the final text. Without the flags CheckDelayed gets 3,420 bytes.
// - diagnosticOtherList is a stand-in for another list of the unit. Without it: 2,400 bytes.
// - The declared constructor and destructor of intrusive_ptr<ISceneNode>. Without them: 2,468 bytes.
// Remaining functions that differ: see the separate files in src/game/world and nonmatching/world.

// Partial layouts of the spawn system. Members without a name in the binary
// are named after their use.


// Partial layouts, adapted from the declarations of Transformation. The order of the virtual functions follows the retail
// vtables; most return types and all unknown_ members are uncertain.

#include <stddef.h>
#include <new>
#include <vector>
#include <deque>
#include <algorithm>
#include <string>
#include <memory>
#include <stdlib.h>
#include <math.h>
#include <string.h>

void *CustomAlloc(size_t size, const char *file, int line, int category);
void *CustomAlloc(size_t size);
void CustomFree(void *memory, int unknown);
void operator delete(void *memory) throw();

inline void *operator new(size_t size, const char *file, int line, int category)
{
    return CustomAlloc(size, file, line, category);
}

template <typename T> class GameAllocator : public std::allocator<T> {
public:
    template <typename U> struct rebind { typedef GameAllocator<U> other; };
    GameAllocator() {}
    template <typename U> GameAllocator(const GameAllocator<U> &) {}
    T *allocate(size_t n, const void * = 0) { return static_cast<T *>(CustomAlloc(n * sizeof(T))); }
    void deallocate(T *p, size_t) { CustomFree(p, 0); }
};
typedef std::basic_string<char, std::char_traits<char>, GameAllocator<char> > GameString;

namespace glitch {
namespace memory {
enum E_MEMORY_HINT { EMH_DEFAULT };
}
namespace core {
template <typename T, memory::E_MEMORY_HINT Hint>
class SAllocator : public std::allocator<T> {
};
}
}

typedef std::basic_string<char, std::char_traits<char>, glitch::core::SAllocator<char, glitch::memory::EMH_DEFAULT> >
    GlitchString;

namespace glf {
struct Rtti {
    const char *name; // Meaning inferred.
    const Rtti *parent;
};
}

namespace glitch {

// Retail reaches the counter in one step from a virtual base, as for a second base class.
class ReferenceCounter {
public:
    void grab() const { __sync_add_and_fetch(&references, 1); }

private:
    mutable int references;
};

class IReferenceCounted : public ReferenceCounter {
public:
    virtual ~IReferenceCounted();
    virtual void onDelete();
};

void intrusive_ptr_release(const IReferenceCounted *object);

}

extern "C" void __assert2(const char *file, int line, const char *function, const char *condition);

namespace boost {

template <typename T>
class intrusive_ptr {
public:
    intrusive_ptr() : px(0) {}
    intrusive_ptr(T *pointer) : px(pointer)
    {
        if (px)
            px->grab();
    }
    ~intrusive_ptr()
    {
        if (px)
            intrusive_ptr_release(px);
    }

    intrusive_ptr(const intrusive_ptr &other) : px(other.px)
    {
        if (px)
            px->grab();
    }
    intrusive_ptr &operator=(const intrusive_ptr &other)
    {
        intrusive_ptr copy(other);
        T *const previous = px;
        px = copy.px;
        copy.px = previous;
        return *this;
    }
    intrusive_ptr &operator=(T *pointer)
    {
        intrusive_ptr copy(pointer);
        T *const previous = px;
        px = copy.px;
        copy.px = previous;
        return *this;
    }

    T *operator->() const
    {
        if (!px)
            __assert2("../../lib/glitch/include/boost/smart_ptr/intrusive_ptr.hpp", 166, __PRETTY_FUNCTION__, "px != 0");
        return px;
    }
    T *get() const { return px; }
    // As in Boost: the conversion and the negation affect the branch order.
    typedef T *intrusive_ptr::*unspecified_bool_type;
    operator unspecified_bool_type() const { return px == 0 ? 0 : &intrusive_ptr::px; }
    bool operator!() const { return px == 0; }

private:
    T *px;
};

}

namespace glitch {

namespace core {

template <typename T>
class vector3d {
public:
    vector3d() : X(0), Y(0), Z(0) {}
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    vector3d(T x, T y, T z, bool)
    {
        Z = z;
        X = x;
        Y = y;
    }
    vector3d(const vector3d<T> &other) : X(other.X), Y(other.Y), Z(other.Z) {}
    vector3d<T> &operator=(const vector3d<T> &other)
    {
        X = other.X;
        Y = other.Y;
        Z = other.Z;
        return *this;
    }
    vector3d<T> operator*(T scale) const { return vector3d<T>(X * scale, Y * scale, Z * scale); }
    vector3d<T> operator-(const vector3d<T> &other) const { return vector3d<T>(X - other.X, Y - other.Y, Z - other.Z); }
    // Same result; stores Z first. The retail schedule of some functions needs this order.
    vector3d<T> subtract(const vector3d<T> &other) const { return vector3d<T>(X - other.X, Y - other.Y, Z - other.Z, true); }
    vector3d<T> operator-() const { return vector3d<T>(-X, -Y, -Z); }
    T getLength() const;
    T getLengthSQ() const { return X * X + Y * Y + Z * Z; }
    T getDistanceFromSQ(const vector3d<T> &other) const;

    T X;
    T Y;
    T Z;
};

class quaternion {
public:
    quaternion(float x, float y, float z, float w) : X(x), Y(y), Z(z), W(w) {}
    quaternion(const vector3d<float> &angles);
    quaternion &operator=(const quaternion &other)
    {
        X = other.X;
        Y = other.Y;
        Z = other.Z;
        W = other.W;
        return *this;
    }
    void set(float x, float y, float z);
    vector3d<float> operator*(const vector3d<float> &vector) const;

    float X;
    float Y;
    float Z;
    float W;
};

template <typename T>
class CMatrix4 {
public:
    CMatrix4() : isIdentity(false) { makeIdentity(); }
    void makeIdentity();
    T operator[](int index) const { return M[index]; }

private:
    T M[16];
    bool isIdentity; // Name inferred.
};

template <typename T>
class aabbox3d {
public:
    bool isPointInside(const vector3d<T> &point) const;

    vector3d<T> MinEdge;
    vector3d<T> MaxEdge;
};

}

namespace collada {
class CColladaFactory {
};
class CRootSceneNode;
}

namespace io {
class IAttributes;
struct SAttributeReadWriteOptions;
}

namespace video {
class CMaterial;
class IVideoDriver;
}

namespace scene {

class CSceneManager;
class ICullingDataConsumer;
class ISceneNode;
class ISceneNodeAnimator;
class ITriangleSelector;
class SRenderTree;
enum E_CULLING_TYPE { EAC_OFF };

// Circular intrusive list; the header is its own end.
struct AnimatorLink {
    AnimatorLink *next;
    AnimatorLink *previous;
    ISceneNodeAnimator *animator;
};

class AnimatorList {
public:
    class const_iterator {
    public:
        const_iterator(const AnimatorLink *link) : link(link) {}
        ISceneNodeAnimator *operator*() const { return link->animator; }
        bool operator!=(const const_iterator &other) const { return link != other.link; }

    private:
        const AnimatorLink *link;
    };

    const_iterator begin() const { return const_iterator(header.next); }
    const_iterator end() const { return const_iterator(&header); }

private:
    AnimatorLink header;
};

// Link of a node in the list of its siblings.
struct SceneNodeLink {
    SceneNodeLink *next;
    SceneNodeLink *previous;
};

class ISceneNode : public virtual IReferenceCounted, public SceneNodeLink {
public:
    class ChildIterator {
    public:
        ChildIterator(SceneNodeLink *link) : link(link) {}
        ISceneNode &operator*() const { return *static_cast<ISceneNode *>(link); }
        ChildIterator &operator++()
        {
            link = link->next;
            return *this;
        }
        bool operator!=(const ChildIterator &other) const { return link != other.link; }

    private:
        SceneNodeLink *link;
    };

    // Circular list; the header is its own end and the size is counted.
    struct ChildList : SceneNodeLink {
        ChildIterator begin() { return ChildIterator(next); }
        ChildIterator end() { return ChildIterator(this); }
        ISceneNode &front() { return *begin(); }
        size_t size() const
        {
            size_t count = 0;
            const SceneNodeLink *link = this;
            do {
                link = link->next;
                ++count;
            } while (link != this);
            return count - 1;
        }
    };

    virtual void serializeAttributes(io::IAttributes*, io::SAttributeReadWriteOptions*) const;
    virtual void deserializeAttributes(io::IAttributes*, io::SAttributeReadWriteOptions*);
    virtual ~ISceneNode();
    virtual void onRegisterSceneNode(void const*);
    virtual void onRegisterSceneNodeCompile(void const*);
    virtual void onAnimate(float);
    virtual void onAnimate(unsigned int);
    virtual void onUpdateTime(float);
    virtual void onUpdateTime(unsigned int);
    virtual void unknown_slot_28();
    virtual void renderCompile(void*);
    virtual void getRenderTree(SRenderTree*);
    virtual void getRenderVertexCount(void*) const;
    virtual const char *getName() const;
    virtual void setName(char const*);
    virtual void setNameString(const void *name); // overload of setName taking a string
    virtual const core::aabbox3d<float> &getBoundingBox() const; // Name inferred: the box before the transformation.
    virtual const core::aabbox3d<float> &getTransformedBoundingBox() const;
    virtual void getTransformedBoundingBox(void const*, core::aabbox3d<float>&) const;
    virtual const core::CMatrix4<float> &getAbsoluteTransformation() const;
    virtual void setVisible(bool);
    virtual bool isVisible(void const*) const;
    virtual void getCullingData(ICullingDataConsumer&);
    virtual int getID() const;
    virtual void setID(int);
    virtual void getUID() const;
    virtual void getScopeID() const;
    virtual void addChild(boost::intrusive_ptr<ISceneNode> const&);
    virtual void removeChild(boost::intrusive_ptr<ISceneNode> const&);
    virtual void removeAll();
    virtual void remove();
    virtual void addAnimator(boost::intrusive_ptr<ISceneNodeAnimator> const&);
    virtual void removeAnimator(boost::intrusive_ptr<ISceneNodeAnimator> const&);
    virtual void removeAnimators();
    virtual boost::intrusive_ptr<video::CMaterial> getMaterial(unsigned int) const;
    virtual void getMaterialCount() const;
    virtual const core::vector3d<float> &getScale() const;
    virtual void setScale(core::vector3d<float> const&);
    virtual const core::quaternion &getRotation() const;
    virtual void setRotation(core::quaternion const&);
    virtual const core::vector3d<float> &getPosition() const;
    virtual void setPosition(core::vector3d<float> const&);
    virtual void setAutomaticCulling(void const*, E_CULLING_TYPE);
    virtual void getAutomaticCulling(void const*) const;
    virtual void getUserProperty() const;
    virtual void getUserPropertyStr() const;
    virtual void setTriangleSelector(boost::intrusive_ptr<ITriangleSelector> const&);
    virtual void updateAbsolutePositionInternal();
    virtual void getType() const;
    virtual void unknown_slot_c8();
    virtual void setCameraOffset(float);
    virtual void getCameraOffset() const;
    virtual void setRenderingLayer(int);
    virtual void getRenderingLayer() const;
    virtual void resetTransform(bool);
    virtual void setAsShadowCaster(bool);
    virtual void onDelete();
    virtual void setSceneManager(CSceneManager*);
    virtual void onVisibilityChange(bool);
    virtual void onChangedSceneManager();

    const AnimatorList &getAnimators() const;
    ChildList &getChildren() const;
    core::vector3d<float> getAbsolutePosition() const;
    void updateAbsolutePosition(bool recursive);
    void setPosition(float x, float y, float z);
    void setRelativeTransformation(const core::CMatrix4<float> &matrix);
    // Meaning inferred: both bits are set while the node and its parents are visible.
    bool isTrulyVisible() const { return (visibility & 24) == 24; }

private:
    unsigned char unknown_0c[0xd8 - 0x0c];

public:
    ISceneNode *parent;
    ChildList children;

private:
    unsigned char unknown_e4[0xf8 - 0xe4];
    unsigned int visibility;
};

}
}

class BodyGroup;
class Character;
class DataStream;

namespace Structs {

// Common part of every placed object; only the constructed members are known.
struct GameObjectBasic {
    GameObjectBasic() {}
    ~GameObjectBasic();
    void Read(DataStream &stream);

    int unknown_00;
    GameString unknown_04;
    int unknown_08;
    std::vector<int, GameAllocator<int> > unknown_0c;
    int unknown_18;
    int unknown_1c;
    int unknown_20;
    bool unknown_24;
    GameString unknown_28;
    int unknown_2c;
    GameString unknown_30;
    GameString unknown_34;
    int unknown_38[11];
};

struct Marker : GameObjectBasic {
};
struct CoverObject : GameObjectBasic {
};
struct Path;
struct EnvZone;

}

class LevelObject;
class GameObjectList;
class GameObjectManager;
class PhysicAttributes;
class SunOcclusionVolume;
class b2Body;

typedef void (*SceneNodeCleanup)(int, glitch::scene::ISceneNode *, int, void **);

class ILevelObject {
public:
    virtual const glf::Rtti *GetRtti() const;
};

// Second base of every level object; its only virtual function receives events.
struct MetatypeInfo; // Properties shared by all objects of one metatype.

class IEventTarget {
public:
    virtual void notify(int event, LevelObject *source);
};

class LevelObject : public ILevelObject, public IEventTarget {
public:
    // A particle effect that follows an object.
    struct AttachedParticleSystem {
        void grab(int id);
        void drop();
        void fade(float alpha);

        glitch::scene::ISceneNode *node;
        glitch::scene::ISceneNode *previousNode;
        int id;
    };

    // Dims the materials of an object that stands in the shade.
    struct SunOcclusion {
        void init(glitch::collada::CRootSceneNode *root);
        float update(glitch::core::vector3d<float> position, bool isPlayer, const SunOcclusionVolume *&volume,
                     float &unknown, bool refresh);

        std::vector<boost::intrusive_ptr<glitch::video::CMaterial>,
                    GameAllocator<boost::intrusive_ptr<glitch::video::CMaterial> > > materials;
        std::vector<int, GameAllocator<int> > parameters; // Of the occlusion factor in each material.
        signed char count;
    };

    LevelObject(bool unknown);
    virtual const glf::Rtti *GetRtti() const;
    virtual glitch::scene::ISceneNode *grabSceneNode(int, void***, bool);
    virtual void dropSceneNode();
    virtual SceneNodeCleanup setupSceneNode(int, glitch::scene::ISceneNode*, int, void**);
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
    virtual void SetPosition(glitch::core::vector3d<float> const&);
    virtual void SetRotation(glitch::core::vector3d<float> const&);
    virtual void SetRotation(glitch::core::quaternion const&);
    virtual void moveTo(LevelObject*);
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
    virtual void notifyTargeted(bool, Character*);
    virtual glitch::scene::ISceneNode *getSkinMesh();
    virtual const glitch::core::aabbox3d<float> &getBoundingBox();
    virtual void Update(int);
    virtual void Stop();
    virtual void init();
    virtual void clean();
    virtual int applyDamage(int, int, LevelObject*, int);
    virtual void debug(glitch::video::IVideoDriver*);
    virtual int playSFX(int);
    virtual void hide(bool);
    virtual void show(bool);
    virtual void notifyDespawned(LevelObject*);
    virtual SunOcclusion *getSunOcclusion();
    virtual float updateSunOcclusion();
    virtual unsigned char onSetLod(unsigned char);
    virtual bool hasLod() const;
    virtual bool canDelete() const;
    virtual void addToDebugger();
    virtual void removeFromDebugger();

    static LevelObject *New(bool unknown);
    static LevelObject *NewAndLoad(DataStream &stream, bool unknown);
    static LevelObject *NewAndLoad(const Structs::GameObjectBasic &data, bool unknown);
    void Load(const Structs::GameObjectBasic &data, glitch::collada::CColladaFactory *factory);

    void SetName(const char *text);
    void setLod(unsigned char value);
    void updateLod();
    void setMapIcon(int icon);
    int getMapIcon() const;
    void setFrameActions(int actions);
    int getFrameActions() const;
    void switchFrameActions(int actions);
    void setMetatype(int value);
    void setTypeFlag(int flag);
    bool hasNodePool() const;
    unsigned char getNodePoolID() const;
    unsigned char getNodePoolMinimumSize() const;
    bool isActor() const;
    GlitchString getIdString() const;
    void Print();
    void showHighlight(int type);
    void updateParticles();
    void setLodNodes();
    bool isSpawned() const;
    bool isEnabled() const;
    bool hasHighlight() const;
    void hideHighlight();
    void setHighlightVisible(bool visible);
    void initSunOcclusion();
    void notifyLevelObjectOfDespawn();
    void updateShaderTechnique(bool inside);
    static void updateShaderTechnique(glitch::collada::CRootSceneNode *root, bool inside);
    bool canSeeLevelObject(LevelObject *other, glitch::core::vector3d<float> &point);
    bool isVisibleOnScreen();
    bool isWithinRange(float range);
    glitch::core::vector3d<float> GetUp() const;
    void GetStringType(int type, char *text);
    static void startParticlesFX(AttachedParticleSystem &system, bool loop, bool special);
    static void stopParticlesFX(AttachedParticleSystem &system);

    static const glf::Rtti sRtti;

    enum {
        FLAG_ENABLED = 0x1,
        FLAG_VISIBLE = 0x2,
        FLAG_ON_MAP = 0x20,
        FLAG_SPAWNED = 0x80,
        FLAG_UNKNOWN_800 = 0x800,
        FLAG_UNKNOWN_1000 = 0x1000
    };

protected:
    unsigned int flags;
    GameObjectManager *manager;
    int unknown_10;
    int unknown_14; // Holds the next object of the list; an integer because other files use this name.
    const SunOcclusionVolume *sunOcclusionVolume;
    float unknown_1c;
    unsigned char sunOcclusionCountdown; // Updates until the next full occlusion test.
    boost::intrusive_ptr<glitch::scene::ISceneNode> sceneNode;
    boost::intrusive_ptr<glitch::scene::ISceneNode> highlightNode;
    PhysicAttributes *physics;
    GameString name;
    GameObjectList *objectList;
    signed char frameActions;
    signed char mapIcon;
    unsigned char highlightPoolID; // 255 without a pool.
    signed char unknown_3b;
    unsigned char lodGroup; // Index of the distances in the object manager.
    float cameraDistance;
    int unknown_44; // Prevents deletion while it is not zero.
    int unknown_48;
    MetatypeInfo *metatypeInfo;
    int metatype;
    unsigned char lod;
    std::vector<glitch::scene::ISceneNode *, GameAllocator<glitch::scene::ISceneNode *> > *lodNodes; // Six levels.
    std::vector<AttachedParticleSystem *, GameAllocator<AttachedParticleSystem *> > particleSystems; // Contents inferred.
    bool unknown_68;
};

// A level object that only has a position and a rotation.
class Transformation : public LevelObject {
public:
    Transformation(bool unknown);
    virtual const glf::Rtti *GetRtti() const { return &sRtti; }
    virtual glitch::scene::ISceneNode *grabSceneNode(int id, void ***parameters, bool unknown);
    virtual void dropSceneNode();
    virtual ~Transformation() {}
    virtual glitch::core::vector3d<float> GetPosition() const;
    virtual const glitch::core::quaternion &GetRotation() const;
    virtual glitch::core::vector3d<float> GetRight() const;
    virtual glitch::core::vector3d<float> GetFront() const;
    virtual void SetPosition(const glitch::core::vector3d<float> &value);
    virtual void SetRotation(const glitch::core::vector3d<float> &value);
    virtual void SetRotation(const glitch::core::quaternion &value);

    static Transformation *New(bool unknown);
    static LevelObject *NewAndLoad(DataStream &stream, bool unknown);
    static LevelObject *NewAndLoad(const Structs::Marker &data, bool unknown);
    void Load(const Structs::Marker &data, glitch::collada::CColladaFactory *factory);
    glitch::core::vector3d<float> &getPosition();

    static const glf::Rtti sRtti;

protected:
    glitch::core::vector3d<float> position;
    glitch::core::quaternion rotation;
};

// Meaning inferred from its use at creation time.
class CLightFactory : public glitch::collada::CColladaFactory {
public:
    CLightFactory(bool unknown);
    ~CLightFactory();
    static CLightFactory *getInstance();

    int unknown_00;
    bool unknown_04;
    bool unknown_05; // Set while a named model is loaded.
};


class SpawnPoint;
class SpawnZone;
class Vehicle;

namespace Metatype {
enum Enum { UNKNOWN_0 };
}

namespace SpawnType {
enum Enum { CIVILIAN = 0, CAR = 1, UNKNOWN_2 = 2, UNKNOWN_5 = 5 };
}

typedef glitch::core::vector3d<float> Vector3;

inline Vector3 operator+(const Vector3 &left, const Vector3 &right)
{
    return Vector3(left.X + right.X, left.Y + right.Y, left.Z + right.Z);
}

struct MetatypeInfo {
    unsigned char unknown_00[16];
    int type;
    int unknown_14;
    unsigned long long typeFlags;
    bool isVehicle;
    std::vector<Metatype::Enum, GameAllocator<Metatype::Enum> > variants;
    signed char unknown_30[2];
    unsigned char unknown_32;
    unsigned char unknown_33[5];
};

class GameObjectManager {
public:
    static GameObjectManager sGom;

    LevelObject *GetFirst(int list) const;
    LevelObject *SpawnGameObject(int metatype);
    LevelObject *CreateGameObjectFromMetatype(int metatype);
    void Add(LevelObject *object, int actions);
    void Remove(LevelObject *object);
    void disable(LevelObject *object, bool unknown);
    void despawn(LevelObject *object);
    void printAlias() const;
    int getMetatypeCount() const { return metatypesEnd - metatypes; }
    const MetatypeInfo &getMetatype(int metatype) const { return metatypes[metatype]; }
    int GetMetatypeFromName(const char *name);
    // Whether the metatype belongs to a wanted level; inferred from the search in UpdateSpawnZones.
    bool hasLevel(int metatype, const int &level)
    {
        std::vector<Metatype::Enum, GameAllocator<Metatype::Enum> > &levels = metatypes[metatype].variants;
        return std::find(levels.begin(), levels.end(), level) != levels.end();
    }
    static bool isAirplane(int metatype);
    int getType(int metatype) const { return metatypes[metatype].type; }
    bool isVehicle(Metatype::Enum metatype) const { return metatypes[metatype].isVehicle; }
    bool isVehicle(int metatype) const { return metatypes[metatype].isVehicle; }

private:
    unsigned char unknown_00[16];
    MetatypeInfo *metatypes;
    MetatypeInfo *metatypesEnd;
};

class Player : public LevelObject {
public:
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

    static Player *s_player;
};

// The seats of a vehicle; the offsets are those of class Vehicle.
class VehicleSeats {
public:
    LevelObject *getDriver() const { return count > 0 ? const_cast<LevelObject *>(seats[0]) : 0; }

    unsigned char unknown_00[2000];
    int count;
    unsigned char unknown_7d4[8];
    const LevelObject **seats;
};

struct SpawnConstants {
    unsigned int color; // An SColor.
    bool followsSpeed; // Moves the circles ahead of a fast vehicle; name inferred.
    int unknown_08;
    int innerOffset; // Distance of the centres from the camera; names inferred.
    int unknown_10;
    int outerOffset;
    float innerRadiusSQ; // The radii before SpawnMgr::PostLoadAll takes their roots.
    float outerRadiusSQ;
};

// One circle around the player in which objects of one kind appear.
struct SpawnInfo {
    int unknown_00;
    int unknown_04;
    const SpawnConstants *constants;
    float innerRadius;
    float outerRadius;
    float innerRadiusSQ;
    float outerRadiusSQ;
    Vector3 innerCenter;
    Vector3 outerCenter;
};

extern SpawnInfo gSpawnInfos[];
extern SpawnConstants gSpawnCst[];

inline const SpawnInfo *getSpawnInfo(unsigned int type)
{
    switch (type) {
    default:
        return &gSpawnInfos[0];
    case 1:
        return &gSpawnInfos[1];
    case 2:
        return &gSpawnInfos[2];
    case 3:
        return &gSpawnInfos[3];
    case 4:
        return &gSpawnInfos[4];
    case 5:
        return &gSpawnInfos[5];
    }
}

// Retired objects of one metatype that can be used again.
struct MetatypeSpawns {
    int metatype;
    int unknown_04;
    std::vector<LevelObject *, GameAllocator<LevelObject *> > pool;
    std::vector<Metatype::Enum, GameAllocator<Metatype::Enum> > metatypes;
    const SpawnConstants *constants;
    int type;
    bool isParked; // Name inferred from the text that is searched for.
    int unknown_2c;
    bool hasVariants;
    int vehicleCount;
};

struct SpawnStats;

class SpawnMgr {
public:
    SpawnMgr();
    ~SpawnMgr();

    static SpawnMgr *Get();

    void Add(SpawnPoint *point);
    void Add(SpawnZone *zone);
    void Remove(LevelObject *object);
    void GetVisibleSpawnZones(std::vector<SpawnZone *, GameAllocator<SpawnZone *> > &result);
    void GetAllSpawnZones(std::vector<SpawnZone *, GameAllocator<SpawnZone *> > &result);
    bool IsForceRespawn();
    void SetChasedVehicle(Vehicle *vehicle);
    Vehicle *GetChasedVehicle();
    const Vector3 &GetInnerSpawnCenterCiv();
    const Vector3 &GetOuterSpawnCenterCiv();
    const Vector3 &GetInnerSpawnCenterCar();
    const Vector3 &GetOuterSpawnCenterCar();
    void IgnoreIgnoreSpawnRadius(float seconds);
    void EnableSpawns(bool enable);
    void Pause(bool pause);
    void Reserve(int cars, int people, int others);
    bool CanSpawnRandomEncounters() const;
    void UpdateGarbageCollector(int elapsed);
    void UpdateSpawnCenters(int elapsed);
    void CreateAllSpawnInstances();
    void ClearAllSpawnInstances();
    LevelObject *GetClosestSafehouseSpawnCar(const Vector3 &position);
    LevelObject *GetClosestSafehouseSpawnBoat(const Vector3 &position);
    LevelObject *GetClosestSafehouseSpawnAir(const Vector3 &position);
    LevelObject *GetClosestFreeSpawnPoint(const Vector3 &position, int type, int variant, bool removesActors) const;
    LevelObject *GetClosestSpawnPoint(const Vector3 &position, int type, int variant);
    void debugSpawnPoint(int type, int variant) const;
    void spawnAlliedZombiesFor(Character *owner);
    void spawnSingleAlliedZombieFor(Character *owner, const Vector3 &position, int unknown);
    void DbgDrawCircles();
    bool GetValidPosition(Vector3 &position, glitch::core::quaternion &rotation, const Vector3 &center,
                          SpawnType::Enum type, const LevelObject *object, bool unknown, bool canBeAnywhere);
    void Count(SpawnStats &stats);
    void PostLoadAll();
    void UpdateSpawnZones(int elapsed);
    void Update(int elapsed);
    void CheckDelayed();

    const std::vector<Metatype::Enum, GameAllocator<Metatype::Enum> > &GetCopMetatypeArray(SpawnType::Enum type,
                                                                                            int level) const;

    LevelObject *takeFromPool(int metatype)
    {
        if (spawns[metatype].pool.empty())
            return 0;
        LevelObject *object = spawns[metatype].pool.back();
        spawns[metatype].pool.pop_back();
        return object;
    }
    bool canCreate(int metatype) const
    {
        return !GameObjectManager::sGom.isVehicle(metatype) || spawns[metatype].vehicleCount == 0;
    }
    void countVehicle(int metatype) { ++spawns[metatype].vehicleCount; }

    std::vector<Metatype::Enum, GameAllocator<Metatype::Enum> > copCars[6];
    std::vector<Metatype::Enum, GameAllocator<Metatype::Enum> > cops[6];
    Vehicle *chasedVehicle;
    int unknown_94;
    int forceRespawnTimer; // Milliseconds.
    bool isSpawning;
    bool isPaused;
    MetatypeSpawns spawns[1024];
    std::vector<SpawnZone *, GameAllocator<SpawnZone *> > zones;
    std::vector<SpawnPoint *, GameAllocator<SpawnPoint *> > points;
    std::vector<LevelObject *, GameAllocator<LevelObject *> > unknown_e0b8;
    std::vector<SpawnZone *, GameAllocator<SpawnZone *> > zonesInRange; // As of the last update.
    std::vector<SpawnZone *, GameAllocator<SpawnZone *> > visibleZones;
    std::vector<SpawnPoint *, GameAllocator<SpawnPoint *> > safehouseCars;
    std::vector<SpawnPoint *, GameAllocator<SpawnPoint *> > safehouseBoats;
    std::vector<SpawnPoint *, GameAllocator<SpawnPoint *> > safehouseAircraft;
    bool drawsCircles;
    int wantedLevel; // The level whose metatypes are loaded.
    int unknown_e108;
    int unknown_e10c;
    int reservedCars;
    int reservedPeople;
    int reservedOthers;
    int unknown_e11c;
    bool canSpawnRandomEncounters;
    bool unknown_e121;
};

extern SpawnMgr gSpawnMgr;
extern std::vector<LevelObject *, GameAllocator<LevelObject *> > gToDelete;

namespace Structs {
struct SpawnPoint;
}
struct SpawnPointInfo;

class SpawnPoint : public LevelObject {
public:
    SpawnPoint(bool unknown);
    SpawnPoint(bool unknown1, bool unknown2);
    virtual __attribute__((used)) const glf::Rtti *GetRtti() const { return &sRtti; }
    virtual __attribute__((used)) ~SpawnPoint() {}
    virtual void Release();
    virtual __attribute__((used)) Vector3 GetPosition() const { return position; }
    virtual __attribute__((used)) const glitch::core::quaternion &GetRotation() const { return rotation; }
    virtual __attribute__((used)) Vector3 GetFront() const { return rotation * Vector3(0.0f, -1.0f, 0.0f); }
    virtual __attribute__((used)) void SetPosition(const Vector3 &value) { position = value; }
    virtual void SetRotation(const Vector3 &degrees);
    virtual __attribute__((used)) void SetRotation(const glitch::core::quaternion &value) { rotation = value; }
    virtual void notifyInRange();
    virtual void notifyOutOfRange();

    static SpawnPoint *New(bool unknown);
    static SpawnPoint *NewAndLoad(const Structs::SpawnPoint &data, bool unknown);
    static SpawnPoint *NewAndLoad(DataStream &stream, bool unknown);
    static LevelObject *spawn(int metatype);
    static void markSpawned(LevelObject *object) { view(object)->flags |= FLAG_SPAWNED; }
    LevelObject *spawnAtPlace(int metatype);
    int GetCopMetatype(const SpawnPointInfo &info, int level);
    LevelObject *SpawnCop(const SpawnPointInfo &info, int level);
    static LevelObject *getSpawnObject(Metatype::Enum metatype);
    static void releaseSpawnObject(LevelObject *object);
    void Load(const Structs::SpawnPoint &data);
    void setSpawnType(int type, int unknown);
    const SpawnConstants *getCst() const;
    int getGameObjectType() const;
    bool hasCloseNeighbors(const LevelObject *object) const;
    bool hasCloseNeighbors(const Vector3 &position, SpawnType::Enum type, const LevelObject *object) const;
    LevelObject *getCloseNeighbors(const Vector3 &position, SpawnType::Enum type, const LevelObject *object) const;
    const Vector3 &GetOuterSpawnCenter() const;
    float GetOuterRadiusSQSpawn() const;

    static const glf::Rtti sRtti;

private:
    friend class SpawnMgr;

    // Gives access to the protected members of any object.
    static SpawnPoint *view(LevelObject *object) { return static_cast<SpawnPoint *>(object); }
    static const SpawnPoint *view(const LevelObject *object) { return static_cast<const SpawnPoint *>(object); }
    static LevelObject *getNext(const LevelObject *object)
    {
        return reinterpret_cast<LevelObject *>(view(object)->unknown_14);
    }
    static const LevelObject *getDriver(const LevelObject *object);

    Vector3 position;
    glitch::core::quaternion rotation;
    int spawnType;
    int unknown_8c;
    const SpawnInfo *info;
    const SpawnConstants *constants;
};

// Partial layout.
class SpawnZone : public SpawnPoint {
public:
    unsigned char unknown_98[40];
    // The vector of the points of the zone.
    SpawnPointInfo *firstInfo;
    SpawnPointInfo *lastInfo;
    SpawnPointInfo *infoCapacity;
    unsigned int dayLimit; // The zone rests while more objects than this exist; names inferred.
    unsigned int nightLimit;
    unsigned char unknown_d4[16];
    bool unknown_e4;

    void PostLoad();
    void UpdateVisiblePoints();
    bool Spawn(SpawnType::Enum type, bool isCop);
    void debug();
};

class TriangleUID;

class PhysicAttributes {
public:
    void Init(const Vector3 &position, float height);
    static TriangleUID GetTriangleFromPos(const Vector3 &position, float &height);
    static Vector3 GetRandomDestination(unsigned short flags, TriangleUID &triangle, const Vector3 &position,
                                        float minimum, float maximum, bool unknown);
};

// The empty string that all strings share, under its mangled name because the
// member is private in LevelObject.h.
extern "C" size_t _ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep20_S_empty_rep_storageE[];

// The string header with the operations that LevelObject.h leaves out.
struct StringRep {
    size_t length;
    size_t capacity;
    int references;

    static StringRep &empty()
    {
        return *reinterpret_cast<StringRep *>(_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep20_S_empty_rep_storageE);
    }
    static StringRep *of(char *text) { return reinterpret_cast<StringRep *>(text) - 1; }
    char *text() { return reinterpret_cast<char *>(this + 1); }
    void unleak()
    {
        if (references < 0)
            references = 0;
    }
};

// Exchanges the name with an empty string and releases the old text.
inline void clearName(GameString &name)
{
    char *&text = reinterpret_cast<char *&>(name);
    char *other = StringRep::empty().text();
    StringRep::of(other)->unleak();
    StringRep::of(text)->unleak();
    char *const old = text;
    text = other;
    StringRep *const rep = StringRep::of(old);
    if (__builtin_expect(rep != &StringRep::empty(), false) && __gnu_cxx::__exchange_and_add(&rep->references, -1) <= 0)
        CustomFree(rep, 0);
}

namespace glitch {
namespace video {
class SColor {
public:
    SColor(unsigned int alpha, unsigned int red, unsigned int green, unsigned int blue)
    {
        r = red;
        g = green;
        b = blue;
        a = alpha;
    }

    void set(unsigned int alpha, unsigned int red, unsigned int green, unsigned int blue)
    {
        a = alpha;
        r = red;
        g = green;
        b = blue;
    }

    unsigned char r, g, b, a;
};
}
}

class GS3DStuff {
public:
    static bool IsAllStreamingDone();
    static void drawLine(Vector3 from, Vector3 to, float height, glitch::video::SColor color);
    static void drawCircle(const Vector3 &center, float radius, unsigned int segments, const glitch::video::SColor &color);
};
class SpawnZoneTweaker {
public:
    SpawnZoneTweaker(SpawnMgr *manager);
    virtual ~SpawnZoneTweaker();
    unsigned char unknown_04[92];
};
static SpawnZoneTweaker *sTweaker;
// Both stay out of line in retail; DIAGNOSTIC: in the real unit the growth limit does this, not a declaration.
namespace boost {
template <> intrusive_ptr<glitch::scene::ISceneNode>::intrusive_ptr(glitch::scene::ISceneNode *pointer);
template <> intrusive_ptr<glitch::scene::ISceneNode>::~intrusive_ptr();
}
struct DelayedSpawn {
    SpawnZone *zone;
    int type;
    bool isPreloading;
};
namespace glf {
class Mutex {
public:
    void Lock();
    void Unlock();
};

class Console {
public:
    static void Println(const char *format, ...);
};
}

// The thread that creates the object of gCurrentDelayedSpawn.
class DelayedSpawnTask {
public:
    DelayedSpawnTask();
    virtual ~DelayedSpawnTask();
    virtual void start();

    unsigned char unknown_04[49];
    bool isFinished;
};

typedef std::deque<DelayedSpawn, GameAllocator<DelayedSpawn> > DelayedSpawnList;
extern DelayedSpawnList gDelayedSpawns;
extern glf::Mutex gDelayedSpawnMutex;
extern std::auto_ptr<DelayedSpawnTask> gDelayedSpawnTask;
extern DelayedSpawn gCurrentDelayedSpawn;
extern LevelObject *gDelayedSpawnResult;
class World {
public:
    glitch::scene::ISceneNode *GetObjectRoot();

    static World sWorld;
};

struct PhonePerf {
    unsigned char unknown_00[140];
    int maxObjects;
    int maxPeople;
    int maxOthers;
    int maxCars;
    int maxStreamedTypes;
};
extern PhonePerf *gPhonePerf;
class GameState {
public:
    virtual ~GameState();
    virtual const glf::Rtti *GetRtti() const;
};

class GSInGameMenu : public GameState {
public:
    static const glf::Rtti sRtti;

    unsigned char unknown_04[124];
    bool areSpawnsReady;
};

class StateMachine {
public:
    static StateMachine *getInstance();
    static bool s_isInInGameMenu;
    GameState *getCurrentState() const { return states.size() ? states.back() : 0; }

    struct States {
        size_t size() const { return finish - start; }
        GameState *back() const { return finish[-1]; }

        GameState **start;
        GameState **finish;
    };

    unsigned char unknown_00[16];
    States states;
};

template <class T, class U> inline T *stateCast(U *object)
{
    if (object) {
        const glf::Rtti *type = object->GetRtti();
        while (type) {
            if (type == &T::sRtti)
                return static_cast<T *>(object);
            type = type->parent;
        }
    }
    return 0;
}

inline bool isLoaded(const MetatypeInfo &info)
{
    return !info.variants.empty() && info.variants[0] >= 0;
}

class StreamedVehicle : public Player {
public:
    virtual void unknown_144();
    virtual void unknown_148();
    virtual void unknown_14c();
    virtual void unknown_150();
    virtual void unknown_154();
    virtual void unknown_158();
    virtual void unknown_15c();
    virtual void unknown_160();
    virtual void unknown_164();
    virtual void unknown_168();
    virtual void unknown_16c();
    virtual void unknown_170();
    virtual void unknown_174();
    virtual void unknown_178();
    virtual void unknown_17c();
    virtual void unknown_180();
    virtual void unknown_184();
    virtual void unknown_188();
    virtual void unknown_18c();
    virtual void unknown_190();
    virtual void unknown_194();
    virtual void unknown_198();
    virtual void unknown_19c();
    virtual void PostLoad(bool isStreamed); // Slot 0x1a0.
};


// What Count finds; the first two numbers are the police officers and the police cars.
struct SpawnStats {
    int getTotal() const { return people + cars + others; }
    int getCount(int type) const
    {
        if (type == SpawnType::CIVILIAN)
            return people;
        if (type == SpawnType::UNKNOWN_2)
            return others;
        if (type == SpawnType::CAR)
            return cars;
        if (type == SpawnType::UNKNOWN_5)
            return cops;
        return 0;
    }

    int cops;
    int copCars;
    int people;
    int cars;
    int others;
    int ignored;
};

class WantedLevelManager {
public:
    WantedLevelManager();

    static WantedLevelManager *getInstance()
    {
        if (!s_instance)
            s_instance = new ("../../sources/Game/AI/WantedLevelManager.h", 133, 1) WantedLevelManager();
        return s_instance;
    }
    int getLevel() const { return level; }

private:
    static WantedLevelManager *s_instance;

    unsigned char unknown_00[4];
    int level;
    unsigned char unknown_08[120];
};

class DayTime {
public:
    DayTime();
    ~DayTime();
    bool isDay() const;

    static DayTime *Get()
    {
        static DayTime s_dayTime;
        return &s_dayTime;
    }

private:
    int unknown_00;
};

extern bool g_debugSpawnPointParkedCars;
extern bool g_debugSpawnPointParkedBoats;
extern bool g_debugSpawnPointParkedPlanes;
extern bool gUseSpawn;
extern bool gDebugSelectedSpawnZoneIndex;
extern int gSelectedSpawnZoneIndex;

inline int atLeastZero(int value) { return value > 0 ? value : 0; }

class SpawnMetatype : public MetatypeSpawns {
public:
    void Grab(SpawnZone *zone);
    void Drop();
};
// The part of the physics that tells how an object is simulated.
struct PhysicState {
    unsigned char unknown_00[248];
    int flags;
};

// The health of a character. Partial layout, named after its use.
struct CharacterHealth {
    // Sets the health to a fraction of the maximum.
    void fill()
    {
        if (maximum > 0)
            current = static_cast<float>(maximum) * 2.0f - static_cast<float>(maximum);
    }

    unsigned char unknown_00[228];
    int maximum;
    int current;
};

// Partial layout.
class Character : public Player {
public:
    static const glf::Rtti sRtti;
    int getPhysicFlags() const { return (*reinterpret_cast<PhysicState *const *>(reinterpret_cast<const char *>(this) + 36))->flags; }
    virtual void unknown_144();
    virtual void unknown_148();
    virtual void unknown_14c();
    virtual void unknown_150();
    virtual void unknown_154();
    virtual void unknown_158();
    virtual void unknown_15c();
    virtual void unknown_160();
    virtual CharacterHealth *getHealthInfo(); // Name inferred.

    void setFollowTarget(LevelObject *target);
    void triggerVoodooParticles();
    void setAllied(LevelObject *owner)
    {
        setFollowTarget(owner);
        followMode = 3;
        lifeTime = 40000;
        triggerVoodooParticles();
    }

private:
    unsigned char unknown_6c[2256 - 108];
    int followMode;
    unsigned char unknown_8d4[2824 - 2260];
    int lifeTime; // Milliseconds; name inferred.
};

class Vehicle : public LevelObject {
public:
    static const glf::Rtti sRtti;

    LevelObject *getDriver() const { return seatCount > 0 ? *seats : 0; }

private:
    // Partial layout. Names are inferred; the first seat is the driver's.
    unsigned char unknown_members[2000 - sizeof(LevelObject)];
    int seatCount;
    unsigned char unknown_7d4[8];
    LevelObject **seats;
};

// The object as a T, or null when its run-time type is not derived from T.
template <class T> inline T *castTo(LevelObject *object)
{
    T *const result = static_cast<T *>(object);
    bool isKind = false;
    for (const glf::Rtti *type = object->GetRtti(); type; type = type->parent) {
        if (type == &T::sRtti) {
            isKind = true;
            break;
        }
    }
    return isKind ? result : 0;
}

inline bool hasVariant(const MetatypeInfo &info)
{
    if (info.variants.empty())
        return false;
    return static_cast<int>(info.variants[0]) >= 0;
}

class TriangleUID {
public:
    TriangleUID() : value(-1) {}
    TriangleUID(const TriangleUID &other) : value(other.value) {}
    bool isValid() const { return value != -1; }

    int value;
};

// Gives access to the metatype of any object.
class SpawnedObject : public LevelObject {
public:
    static int getMetatype(const LevelObject *object) { return static_cast<const SpawnedObject *>(object)->metatype; }
};

// One place where a zone can spawn an object.
struct SpawnPointInfo {
    bool unknown_00;
    Vector3 position;
    glitch::core::quaternion rotation;
    LevelObject *object;
    TriangleUID triangle;
    int unknown_28;

    bool isFree() const
    {
        return !object || (SpawnedObject::getMetatype(object) != 437 && SpawnedObject::getMetatype(object) != 423 && SpawnedObject::getMetatype(object) != 425);
    }
};

class Boat {
public:
    static const glf::Rtti sRtti;
};

class Airplane {
public:
    static const glf::Rtti sRtti;
};

class Helicopter {
public:
    static const glf::Rtti sRtti;
};

template <class T> inline bool isKindOf(const LevelObject *object)
{
    if (!object)
        return false;
    for (const glf::Rtti *type = object->GetRtti(); type; type = type->parent)
        if (type == &T::sRtti)
            return true;
    return false;
}

namespace glitch {
namespace scene {
class ICameraSceneNode : public ISceneNode {
public:
    virtual void unknown_slot_f4();
    virtual void unknown_slot_f8();
    virtual void unknown_slot_fc();
    virtual void setTarget(const core::vector3d<float> &target);
    virtual const core::vector3d<float> &getTarget() const;
};

}
}

namespace glitch {
inline void intrusive_ptr_add_ref(const ReferenceCounter *object)
{
    object->grab();
}
}
// The copy of the camera pointer, written as in Boost.
namespace boost {
template <>
inline intrusive_ptr<glitch::scene::ICameraSceneNode>::intrusive_ptr(glitch::scene::ICameraSceneNode *pointer) : px(pointer)
{
    if (px)
        glitch::intrusive_ptr_add_ref(px);
}
}
namespace glitch {
namespace scene {
// Partial layout.
class CSceneManager {
public:
    ICameraSceneNode *getActiveCamera() const { return activeCamera.get(); }

private:
    unsigned char unknown_00[216];
    boost::intrusive_ptr<ICameraSceneNode> activeCamera;
};
}

// Partial layout.
class IDevice {
public:
    scene::CSceneManager *getSceneManager() const { return sceneManager; }

private:
    unsigned char unknown_00[24];
    scene::CSceneManager *sceneManager;
};
}

glitch::IDevice *GetDevice();

// A direction whose members are set in the order Z, Y, X.
struct Direction {
    Direction(const Vector3 &to, const Vector3 &from)
    {
        Z = to.Z - from.Z;
        Y = to.Y - from.Y;
        X = to.X - from.X;
    }
    Vector3 operator*(float scale) const { return Vector3(X * scale, Y * scale, Z * scale); }

    float X;
    float Y;
    float Z;
};

inline void normalize(Direction &vector)
{
    const float lengthSQ = vector.X * vector.X + vector.Y * vector.Y + vector.Z * vector.Z;
    if (lengthSQ != 0.0f) {
        const float scale = 1.0f / sqrtf(lengthSQ);
        vector.X *= scale;
        vector.Y *= scale;
        vector.Z *= scale;
    }
}

inline float clamp(float value, float low, float high)
{
    if (value > high)
        return high;
    if (value < low)
        return low;
    return value;
}

inline float getHeight(const Player *player)
{
    const LevelObject *const vehicle = player->getVehicle();
    if (!vehicle)
        return player->GetPosition().Z;
    const Vector3 position = vehicle->GetPosition();
    return position.Z;
}

inline void moveAhead(SpawnInfo &info, Vector3 ahead)
{
    info.innerCenter.X += ahead.X;
    info.innerCenter.Y += ahead.Y;
    info.outerCenter.X += ahead.X;
    info.outerCenter.Y += ahead.Y;
}

// How far ahead of the camera objects appear for a vehicle at this speed.
inline float getSpeedOffset(const LevelObject *vehicle)
{
    return clamp((vehicle->getSpeed() - 75.0f) / 50.0f, 0.0f, 1.0f) * 1500.0f;
}

// Metatypes of the spawn points at the safehouses; names inferred from the lists that receive them.
enum { SAFEHOUSE_AIRCRAFT = 423, SAFEHOUSE_BOAT = 425, SAFEHOUSE_CAR = 437 };

typedef std::vector<SpawnZone *, GameAllocator<SpawnZone *> > SpawnZones;
typedef std::vector<SpawnPoint *, GameAllocator<SpawnPoint *> > SpawnPoints;

static inline Vector3 scaled(const Vector3 &vector, float factor)
{
    return Vector3(vector.X * factor, vector.Y * factor, vector.Z * factor);
}

static inline Vector3 moved(const Vector3 &position, const Vector3 &offset)
{
    Vector3 result(position);
    result.X += offset.X;
    result.Y += offset.Y;
    result.Z += offset.Z;
    return result;
}

inline float squared(const Vector3 &vector)
{
    return vector.X * vector.X + vector.Y * vector.Y + vector.Z * vector.Z;
}

static const int sZombies[] = {526, 527, 528, 529, 530};

void SpawnMetatype::Grab(SpawnZone *zone)
{
    if (GameObjectManager::sGom.getMetatype(metatype).isVehicle) {
        if (unknown_2c++ == 0) {
            const int count = std::max(1, unknown_04);
            for (int i = 0; i < count; ++i) {
                gDelayedSpawns.resize(gDelayedSpawns.size() + 1);
                DelayedSpawn &spawn = gDelayedSpawns.back();
                spawn.zone = zone;
                spawn.type = metatype;
                spawn.isPreloading = true;
            }
        }
    }
}

void SpawnMetatype::Drop()
{
    if (!GameObjectManager::sGom.getMetatype(metatype).isVehicle)
        return;
    if (unknown_2c > 0 && --unknown_2c == 0) {
        while (pool.size() > static_cast<unsigned int>(unknown_04)) {
            LevelObject *object = pool.back();
            pool.pop_back();
            GameObjectManager::sGom.disable(object, false);
            SpawnPoint::view(object)->flags |= 0x800;
        }
        vehicleCount = 0;
    }
}
SpawnMgr::SpawnMgr()
    : chasedVehicle(0), forceRespawnTimer(0), isSpawning(true), isPaused(false), drawsCircles(false),
      wantedLevel(-1), unknown_e108(0), unknown_e10c(-1), unknown_e11c(0), canSpawnRandomEncounters(false),
      unknown_e121(false)
{
}

SpawnMgr::~SpawnMgr()
{
}

bool SpawnMgr::IsForceRespawn()
{
    return forceRespawnTimer > 0;
}

void SpawnMgr::Add(SpawnPoint *point)
{
    points.push_back(point);
}

void SpawnMgr::Add(SpawnZone *zone)
{
    zones.push_back(zone);
}

template <class T>
static inline bool removeFrom(std::vector<T *, GameAllocator<T *> > &objects, LevelObject *const &object)
{
    typename std::vector<T *, GameAllocator<T *> >::iterator found = std::find(objects.begin(), objects.end(), object);
    const bool isFound = found != objects.end();
    if (isFound)
        objects.erase(found);
    return isFound;
}

void SpawnMgr::Remove(LevelObject *object)
{
    if (removeFrom(zones, object))
        return;
    removeFrom(points, object);
}

void SpawnMgr::CreateAllSpawnInstances()
{
    for (int i = 0; i < GameObjectManager::sGom.getMetatypeCount(); ++i) {
        const MetatypeInfo &info = GameObjectManager::sGom.getMetatype(i);
        spawns[i].unknown_04 = info.unknown_32;
        spawns[i].type = info.type;
        spawns[i].metatype = i;
        spawns[i].hasVariants = false;
        if (info.variants.size() == 0)
            continue;
        spawns[i].hasVariants = true;
        if (GameObjectManager::sGom.getMetatype(i).isVehicle) {
            for (int j = 0; j < info.variants.size(); ++j)
                copCars[info.variants[j]].push_back(static_cast<Metatype::Enum>(i));
        } else if (GameObjectManager::sGom.getMetatype(i).typeFlags & 2) {
            for (int j = 0; j < info.variants.size(); ++j)
                cops[info.variants[j]].push_back(static_cast<Metatype::Enum>(i));
        }
    }
    if (!sTweaker)
        sTweaker = new ("e:\\HRP\\GangstarRio\\project_vs2008/../sources_spec/Game/Gangstar/SpawnPoint.cpp", 352, 1)
            SpawnZoneTweaker(this);
}

const std::vector<Metatype::Enum, GameAllocator<Metatype::Enum> > &SpawnMgr::GetCopMetatypeArray(SpawnType::Enum type,
                                                                                               int level) const
{
    if (type == SpawnType::CIVILIAN)
        return cops[level];
    if (type == SpawnType::CAR)
        return copCars[level];
    if (type == SpawnType::UNKNOWN_5)
        return cops[level];
    static std::vector<Metatype::Enum, GameAllocator<Metatype::Enum> > none;
    return none;
}

void SpawnMgr::ClearAllSpawnInstances()
{
    for (int i = 0; i < 1024; ++i) {
        spawns[i].constants = 0;
        if (spawns[i].metatypes.size())
            spawns[i].metatypes.clear();
        while (!spawns[i].pool.empty()) {
            spawns[i].pool.back()->Release();
            spawns[i].pool.pop_back();
        }
    }
    for (size_t i = 0; i < zones.size(); ++i)
        delete zones[i];
    for (size_t i = 0; i < points.size(); ++i)
        points[i]->Release();
    zones.clear();
    points.clear();
    chasedVehicle = 0;
    delete sTweaker;
    sTweaker = 0;
}

void SpawnMgr::PostLoadAll()
{
    gSpawnInfos[0].innerRadius = gSpawnInfos[0].constants->unknown_08;
    gSpawnInfos[0].outerRadius = gSpawnInfos[0].constants->unknown_10;
    gSpawnInfos[1].innerRadius = gSpawnInfos[1].constants->unknown_08;
    gSpawnInfos[1].outerRadius = gSpawnInfos[1].constants->unknown_10;
    gSpawnInfos[2].innerRadius = gSpawnInfos[2].constants->unknown_08;
    gSpawnInfos[2].outerRadius = gSpawnInfos[2].constants->unknown_10;
    // The last circle takes the constants of the first one, as in retail.
    gSpawnInfos[5].innerRadius = gSpawnInfos[0].constants->unknown_08;
    gSpawnInfos[5].outerRadius = gSpawnInfos[0].constants->unknown_10;

    for (int i = 0; i < 6; ++i) {
        gSpawnInfos[i].innerRadiusSQ = gSpawnInfos[i].innerRadius;
        gSpawnInfos[i].outerRadiusSQ = gSpawnInfos[i].outerRadius;
        gSpawnInfos[i].innerRadius = sqrt(gSpawnInfos[i].innerRadius);
        gSpawnInfos[i].outerRadius = sqrt(gSpawnInfos[i].outerRadius);
    }
    for (int i = 0; i < 6; ++i) {
        gSpawnCst[i].innerRadiusSQ = gSpawnCst[i].unknown_08;
        gSpawnCst[i].outerRadiusSQ = gSpawnCst[i].unknown_10;
        gSpawnCst[i].unknown_08 = sqrtf(gSpawnCst[i].unknown_08);
        gSpawnCst[i].unknown_10 = sqrtf(gSpawnCst[i].unknown_10);
    }

    for (SpawnZones::iterator zone = zones.begin(); zone != zones.end(); ++zone)
        (*zone)->PostLoad();
    for (SpawnPoints::iterator point = points.begin(); point != points.end(); ++point)
        if ((*point)->metatype == SAFEHOUSE_CAR)
            safehouseCars.push_back(*point);
    for (SpawnPoints::iterator point = points.begin(); point != points.end(); ++point)
        if ((*point)->metatype == SAFEHOUSE_BOAT)
            safehouseBoats.push_back(*point);
    for (SpawnPoints::iterator point = points.begin(); point != points.end(); ++point)
        if ((*point)->metatype == SAFEHOUSE_AIRCRAFT)
            safehouseAircraft.push_back(*point);
}

void SpawnMgr::GetVisibleSpawnZones(std::vector<SpawnZone *, GameAllocator<SpawnZone *> > &result)
{
    for (std::vector<SpawnZone *, GameAllocator<SpawnZone *> >::iterator zone = zones.begin(); zone != zones.end();
         ++zone) {
        if ((*zone)->unknown_e4 && (*zone)->IsVisible())
            result.push_back(*zone);
    }
}

void SpawnMgr::GetAllSpawnZones(std::vector<SpawnZone *, GameAllocator<SpawnZone *> > &result)
{
    for (std::vector<SpawnZone *, GameAllocator<SpawnZone *> >::iterator zone = zones.begin();; ++zone) {
        if (zone == zones.end())
            return;
        result.push_back(*zone);
    }
}

void SpawnMgr::UpdateGarbageCollector(int)
{
    while (!gToDelete.empty()) {
        LevelObject *object = gToDelete.back();
        gToDelete.pop_back();
        if (object)
            object->Release();
    }
}

void SpawnMgr::Count(SpawnStats &stats)
{
    for (LevelObject *object = GameObjectManager::sGom.GetFirst(0); object; object = SpawnPoint::getNext(object)) {
        if (SpawnPoint::view(object)->flags & 0x100000) {
            ++stats.ignored;
            continue;
        }
        {
            const bool isPreloaded = hasVariant(GameObjectManager::sGom.getMetatype(SpawnPoint::view(object)->metatype));
            Vector3 position = object->GetPosition();
            Vector3 playerPosition = Player::s_player->GetPosition();
            if (castTo<Character>(object)) {
                Character *character = castTo<Character>(object);
                const LevelObject *const vehicle = character->getVehicle();
                if (!vehicle || (character->getPhysicFlags() & 0x18) != 0x18) {
                    ++stats.people;
                    if (isPreloaded && !vehicle)
                        ++stats.cops;
                }
                continue;
            }
            if (castTo<Vehicle>(object)) {
                Vehicle *vehicle = castTo<Vehicle>(object);
                if (vehicle->getDriver()) {
                    ++stats.cars;
                    if (isPreloaded)
                        ++stats.copCars;
                } else {
                    ++stats.others;
                }
            }
        }
    }
    stats.people += reservedCars;
    stats.cars += reservedPeople;
    stats.others += reservedOthers;

    gDelayedSpawnMutex.Lock();
    for (int i = 0; i < gDelayedSpawns.size(); ++i) {
        const DelayedSpawn &spawn = gDelayedSpawns[i];
        if (spawn.zone) {
            const int type = spawn.zone->spawnType;
            if (type == 0) {
                ++stats.people;
                if (spawn.isPreloading)
                    ++stats.cops;
            } else if (type == 1) {
                ++stats.cars;
                ++stats.people;
                if (spawn.isPreloading)
                    ++stats.copCars;
            } else if (type == 5) {
                ++stats.people;
                if (spawn.isPreloading)
                    ++stats.cops;
            } else if (type == 2) {
                ++stats.others;
            }
        }
    }
    gDelayedSpawnMutex.Unlock();
}

void SpawnMgr::Reserve(int cars, int people, int others)
{
    if (reservedCars < cars || cars == 0)
        reservedCars = cars;
    if (reservedPeople < people || people == 0)
        reservedPeople = people;
    if (reservedOthers < others || others == 0)
        reservedOthers = others;
    canSpawnRandomEncounters = false;
}

bool SpawnMgr::CanSpawnRandomEncounters() const
{
    return canSpawnRandomEncounters;
}

// The iterator is assigned in the loop's head, not initialized, and the finished task is tested by two nested "if".
void SpawnMgr::CheckDelayed()
{
    gDelayedSpawnMutex.Lock();
    if (gDelayedSpawnTask.get()) {
        if (gDelayedSpawnTask.get()->isFinished) {
            if (gDelayedSpawns.size()) {
                LevelObject *object = gDelayedSpawnResult;
                World::sWorld.GetObjectRoot()->addChild(SpawnPoint::view(object)->sceneNode.get());
                if (SpawnPoint::view(object)->metatypeInfo->isVehicle)
                    static_cast<StreamedVehicle *>(object)->PostLoad(true);
                const int type = gCurrentDelayedSpawn.type;
                if (gSpawnMgr.spawns[type].type == 10)
                    glf::Console::Println("");
                gDelayedSpawnResult = 0;
                if (!gSpawnMgr.spawns[type].unknown_2c) {
                    gToDelete.push_back(object);
                } else {
                    gSpawnMgr.spawns[type].pool.push_back(object);
                    ++gSpawnMgr.spawns[type].vehicleCount;
                }
                gDelayedSpawns.pop_front();
                gDelayedSpawnTask.reset(0);
            }
        }
    }

    if (!gDelayedSpawns.empty()) {
        if (!gDelayedSpawnTask.get() && (unknown_e121 || GS3DStuff::IsAllStreamingDone())) {
            std::deque<DelayedSpawn, GameAllocator<DelayedSpawn> >::iterator spawn;
            for (spawn = gDelayedSpawns.begin(); spawn != gDelayedSpawns.end(); ++spawn) {
                if (isLoaded(GameObjectManager::sGom.getMetatype((*spawn).type))) {
                    const DelayedSpawn moved = *spawn;
                    gDelayedSpawns.erase(spawn);
                    gDelayedSpawns.push_front(moved);
                    break;
                }
            }
            DelayedSpawn &next = gDelayedSpawns.front();
            const MetatypeInfo &info = GameObjectManager::sGom.getMetatype(next.type);
            if (!info.isVehicle || isLoaded(info)) {
                gCurrentDelayedSpawn = next;
                gDelayedSpawnTask.reset(new ("e:\\HRP\\GangstarRio\\project_vs2008/../sources_spec/Game/Gangstar/SpawnPoint.cpp", 742, 1) DelayedSpawnTask);
                gDelayedSpawnTask.get()->start();
            } else {
                int streamedTypes = 0;
                for (int i = 0; i < GameObjectManager::sGom.getMetatypeCount(); ++i) {
                    if (GameObjectManager::sGom.getMetatype(spawns[i].metatype).isVehicle && spawns[i].vehicleCount > 0)
                        ++streamedTypes;
                }
                if (streamedTypes > gPhonePerf->maxStreamedTypes) {
                    gDelayedSpawns.pop_front();
                } else {
                    gCurrentDelayedSpawn = next;
                    gDelayedSpawnTask.reset(new ("e:\\HRP\\GangstarRio\\project_vs2008/../sources_spec/Game/Gangstar/SpawnPoint.cpp", 735, 1) DelayedSpawnTask);
                    gDelayedSpawnTask.get()->start();
                }
            }
        }
    }

    if (unknown_e121 && !gDelayedSpawns.size() && !gDelayedSpawnTask.get()) {
        unknown_e121 = false;
        LevelObject *object = GameObjectManager::sGom.GetFirst(0);
        while (object) {
            LevelObject *const next = SpawnPoint::getNext(object);
            const MetatypeInfo *const info = SpawnPoint::view(object)->metatypeInfo;
            if ((info->isVehicle || (info->typeFlags & 2)
                 || (!(info->typeFlags & 0x200000) && SpawnPoint::view(object)->metatype != 247))) {
                const std::vector<LevelObject *, GameAllocator<LevelObject *> >::iterator position =
                    std::find(gToDelete.begin(), gToDelete.end(), object);
                if (position == gToDelete.end())
                    GameObjectManager::sGom.despawn(object);
            }
            object = next;
        }
        stateCast<GSInGameMenu>(StateMachine::getInstance()->getCurrentState())->areSpawnsReady = true;
    }
    gDelayedSpawnMutex.Unlock();
}

void SpawnMgr::Update(int elapsed)
{
    if (g_debugSpawnPointParkedCars)
        debugSpawnPoint(2, 1);
    if (g_debugSpawnPointParkedBoats)
        debugSpawnPoint(2, 2);
    if (g_debugSpawnPointParkedPlanes)
        debugSpawnPoint(2, 4);

    if (!unknown_e121 && (StateMachine::s_isInInGameMenu || isPaused))
        return;
    UpdateSpawnCenters(elapsed);
    if (!gUseSpawn || !isSpawning)
        return;
    if (gDebugSelectedSpawnZoneIndex)
        zones[gSelectedSpawnZoneIndex]->debug();
    UpdateSpawnZones(elapsed);
    UpdateGarbageCollector(elapsed);
    if (unknown_e10c != -1) {
        SpawnPoint::markSpawned(SpawnPoint::spawn(unknown_e10c));
        unknown_e10c = -1;
    }

    SpawnStats stats = {0};
    Count(stats);
    CheckDelayed();
    if (!GS3DStuff::IsAllStreamingDone())
        return;

    int spawned = stats.people + stats.cars + stats.others;
    const int maximum = gPhonePerf->maxObjects;
    unknown_e11c += elapsed;
    if (maximum <= spawned)
        return;
    canSpawnRandomEncounters = true;

    const int level = WantedLevelManager::getInstance()->getLevel();
    const int copCounts[6] = {0, 2, 3, 4, 4, 5};
    float copShare = 0.75f, copCarShare = 0.25f;
    if (Player::s_player->getVehicle()) {
        copShare = 0.25f;
        copCarShare = 0.75f;
    }
    const int copCount = copCounts[level];
    int missingCops = atLeastZero(static_cast<int>(copShare * copCount + 0.5f) - stats.cops);
    int missingCopCars = atLeastZero(static_cast<int>(copCarShare * copCount + 0.5f) - stats.copCars);
    int missingPeople = atLeastZero(gPhonePerf->maxPeople - stats.people);
    int missingCars = atLeastZero(gPhonePerf->maxCars - stats.cars);
    int missingOthers = atLeastZero(gPhonePerf->maxOthers - stats.others);

    std::random_shuffle(visibleZones.begin(), visibleZones.end());

    const bool isDay = DayTime::Get()->isDay();
    for (size_t i = 0; i < visibleZones.size(); ++i) {
        SpawnZone *const zone = visibleZones[i];
        const unsigned int count = stats.getCount(zone->spawnType);
        if ((isDay && count <= zone->dayLimit) || (!isDay && count <= zone->nightLimit)) {
            if (maximum <= spawned)
                return;
            zone->UpdateVisiblePoints();
            if (zone->spawnType == SpawnType::CIVILIAN) {
                if (missingCops > 0 && zone->Spawn(SpawnType::CIVILIAN, true)) {
                    ++spawned;
                    --missingCops;
                }
                if (missingPeople > 0 && zone->Spawn(SpawnType::CIVILIAN, false)) {
                    ++spawned;
                    --missingPeople;
                }
            } else if (zone->spawnType == SpawnType::UNKNOWN_5) {
                if (missingCops > 0 && zone->Spawn(SpawnType::UNKNOWN_5, true)) {
                    ++spawned;
                    --missingCops;
                }
            } else if (zone->spawnType == SpawnType::CAR) {
                if (unknown_e11c >= 250) {
                    if (missingCopCars > 0 && zone->Spawn(SpawnType::CAR, true)) {
                        spawned += 2;
                        --missingPeople;
                        --missingCopCars;
                        unknown_e11c = 0;
                    }
                    if (missingCars > 0 && zone->Spawn(SpawnType::CAR, false)) {
                        spawned += 2;
                        --missingPeople;
                        --missingCars;
                        unknown_e11c = 0;
                    }
                }
            } else if (zone->spawnType == SpawnType::UNKNOWN_2) {
                if (missingOthers > 0 && zone->Spawn(SpawnType::UNKNOWN_2, false)) {
                    ++spawned;
                    --missingOthers;
                }
            }
        }
    }
}

void SpawnMgr::DbgDrawCircles()
{
    if (!drawsCircles)
        return;
    for (unsigned int type = 0; __builtin_expect(type < 6, true); ++type) {
        const SpawnInfo *info = getSpawnInfo(type);
        GS3DStuff::drawCircle(info->innerCenter, info->innerRadius, 32,
                              *reinterpret_cast<const glitch::video::SColor *>(info->constants));
        GS3DStuff::drawCircle(info->outerCenter, info->outerRadius, 32,
                              *reinterpret_cast<const glitch::video::SColor *>(info->constants));
    }
}

void SpawnMgr::UpdateSpawnCenters(int elapsed)
{
    const boost::intrusive_ptr<glitch::scene::ICameraSceneNode> camera = GetDevice()->getSceneManager()->getActiveCamera();
    const Vector3 position = camera->getAbsolutePosition();
    Direction direction(camera->getTarget(), position);
    normalize(direction);
    if (forceRespawnTimer > 0)
        forceRespawnTimer -= elapsed;

    Vector3 ahead;
    const LevelObject *const vehicle = Player::s_player->getVehicle();
    if (vehicle && vehicle->getSpeed() >= 75.0f) {
        const float distance = getSpeedOffset(vehicle);
        ahead = direction * distance;
    }
    const Player *const player = Player::s_player;
    const float height = getHeight(player);
    for (int i = 0; i < 6; ++i) {
        const SpawnConstants *const constants = gSpawnInfos[i].constants;
        gSpawnInfos[i].innerCenter = position + direction * constants->innerOffset;
        gSpawnInfos[i].outerCenter = position + direction * constants->outerOffset;
        if (constants->followsSpeed)
            moveAhead(gSpawnInfos[i], ahead);
        gSpawnInfos[i].innerCenter.Z = height;
        gSpawnInfos[i].outerCenter.Z = height;
    }
}

static inline const Metatype::Enum *findLevel(const Metatype::Enum *first, const Metatype::Enum *last, const Metatype::Enum &value)
{
    for (int trips = (last - first) >> 2; trips > 0; --trips) {
        if (*first == value)
            return first;
        ++first;
        if (*first == value)
            return first;
        ++first;
        if (*first == value)
            return first;
        ++first;
        if (*first == value)
            return first;
        ++first;
    }
    switch (last - first) {
    case 3:
        if (*first == value)
            return first;
        ++first;
    case 2:
        if (*first == value)
            return first;
        ++first;
    case 1:
        if (*first == value)
            return first;
        ++first;
    case 0:
    default:
        return last;
    }
}

static inline bool hasLevel(int metatype, const int &level)
{
    std::vector<Metatype::Enum, GameAllocator<Metatype::Enum> > &levels = const_cast<MetatypeInfo &>(GameObjectManager::sGom.getMetatype(metatype)).variants;
    if (levels.end().base() != findLevel(levels.begin().base(), levels.end().base(), reinterpret_cast<const Metatype::Enum &>(level)))
        return true;
    return false;
}

template <class T>
static inline bool contains(std::vector<T *, GameAllocator<T *> > &objects, T *const &object)
{
    typename std::vector<T *, GameAllocator<T *> >::iterator found = std::find(objects.begin(), objects.end(), object);
    const bool isFound = found != objects.end();
    return isFound;
}

void SpawnMgr::UpdateSpawnZones(int)
{
    if (visibleZones.size())
        visibleZones.clear();
    GetVisibleSpawnZones(visibleZones);
    for (size_t i = 0; i < visibleZones.size(); ++i)
    {
        SpawnZone *const zone = visibleZones[i];
        if (!contains(zonesInRange, zone))
            zone->notifyInRange();
    }
    for (size_t i = 0; i < zonesInRange.size(); ++i)
    {
        SpawnZone *const zone = zonesInRange[i];
        if (!contains(visibleZones, zone))
            zone->notifyOutOfRange();
    }
    zonesInRange = visibleZones;

    const int level = WantedLevelManager::getInstance()->getLevel();
    if (wantedLevel != level) {
        for (int i = 0; i < static_cast<size_t>(GameObjectManager::sGom.getMetatypeCount()); ++i)
            if (hasLevel(i, level))
                reinterpret_cast<SpawnMetatype *>(&spawns[i])->Grab(0);
        for (int i = 0; i < static_cast<size_t>(GameObjectManager::sGom.getMetatypeCount()); ++i)
            if (hasLevel(i, wantedLevel))
                reinterpret_cast<SpawnMetatype *>(&spawns[i])->Drop();
        wantedLevel = level;
    }
}

void SpawnMgr::SetChasedVehicle(Vehicle *vehicle)
{
    chasedVehicle = vehicle;
}

Vehicle *SpawnMgr::GetChasedVehicle()
{
    return chasedVehicle;
}

const Vector3 &SpawnMgr::GetInnerSpawnCenterCiv()
{
    return gSpawnInfos[0].innerCenter;
}

const Vector3 &SpawnMgr::GetOuterSpawnCenterCiv()
{
    return gSpawnInfos[0].outerCenter;
}

const Vector3 &SpawnMgr::GetInnerSpawnCenterCar()
{
    return gSpawnInfos[1].innerCenter;
}

SpawnMgr *SpawnMgr::Get()
{
    return &gSpawnMgr;
}

const Vector3 &SpawnMgr::GetOuterSpawnCenterCar()
{
    return gSpawnInfos[1].outerCenter;
}

void SpawnMgr::IgnoreIgnoreSpawnRadius(float seconds)
{
    forceRespawnTimer = static_cast<int>(seconds * 1000.0f);
}

void SpawnMgr::EnableSpawns(bool enable)
{
    isSpawning = enable;
}

void SpawnMgr::Pause(bool pause)
{
    isPaused = pause;
}

bool SpawnMgr::GetValidPosition(Vector3 &position, glitch::core::quaternion &rotation, const Vector3 &center,
                                SpawnType::Enum type, const LevelObject *object, bool, bool canBeAnywhere)
{
    std::vector<SpawnZone *, GameAllocator<SpawnZone *> > visible;
    GetVisibleSpawnZones(visible);

    int kind = 1;
    if (object && isKindOf<Vehicle>(object)) {
        if (isKindOf<Boat>(object))
            kind = 2;
        else if (isKindOf<Airplane>(object))
            kind = 3;
        else if (isKindOf<Helicopter>(object))
            kind = 4;
    } else if (object && isKindOf<Character>(object)) {
        kind = 0;
    }

    const float x = center.X, y = center.Y, z = center.Z;
    position.X = x;
    position.Y = y;
    position.Z = z;
    rotation.set(0.0f, 0.0f, 0.0f);

    const SpawnPointInfo *best = 0;
    float bestDistance = 40000000.0f;
    for (size_t i = 0, count = visible.size(); i < count; ++i) {
        SpawnZone *const zone = visible[i];
        if (zone->spawnType != type || zone->unknown_8c != kind)
            continue;
        const size_t infoCount = zone->lastInfo - zone->firstInfo;
        for (size_t j = 0; j < infoCount; ++j) {
            const SpawnPointInfo &info = zone->firstInfo[j];
            if (info.isFree()) {
                const float distance = (info.position - center).getLengthSQ();
                if (distance < bestDistance) {
                    bestDistance = distance;
                    best = &info;
                }
                if (distance < 5.0f)
                    goto found;
            }
        }
    }
found:
    if (best) {
        position = best->position;
        rotation = best->rotation;
        return true;
    }
    if (!canBeAnywhere)
        return false;

    float height;
    const TriangleUID triangle = PhysicAttributes::GetTriangleFromPos(center, height);
    if (!triangle.isValid())
        return false;
    TriangleUID destination;
    unsigned short flags = 1;
    if (isKindOf<Boat>(object))
        flags = 6;
    else if (isKindOf<Vehicle>(object))
        flags = 0;
    position = PhysicAttributes::GetRandomDestination(flags, destination, center, 500.0f, 1500.0f, true);
    return true;
}

void SpawnMgr::debugSpawnPoint(int type, int variant) const
{
    for (int i = 0; i < points.size(); ++i) {
        if (points[i]->spawnType == type && (variant == -1 || points[i]->unknown_8c == variant)) {
            glitch::video::SColor color(255, 255, 255, 255);
            if (points[i]->hasCloseNeighbors(points[i]->GetPosition(),
                                             static_cast<SpawnType::Enum>(points[i]->spawnType), 0))
                color.set(255, 255, 0, 0);
            Vector3 position = points[i]->GetPosition();
            position.Z = Player::s_player->GetPosition().Z + 100.0f;
            GS3DStuff::drawCircle(position, 50.0f, 360, color);
            GS3DStuff::drawLine(position, Player::s_player->GetPosition(), 0.0f, color);
        }
    }
}

LevelObject *SpawnMgr::GetClosestFreeSpawnPoint(const Vector3 &position, int type, int variant,
    bool removesActors) const
{
    const int count = points.size();
    if (!count)
        return 0;
    LevelObject *closest = 0;
    Vector3 best;
    for (int i = 0; i != count; ++i) {
        if (points[i]->spawnType == type && (variant == -1 || points[i]->unknown_8c == variant)) {
            LevelObject *neighbor = points[i]->getCloseNeighbors(
                points[i]->GetPosition(), static_cast<SpawnType::Enum>(points[i]->spawnType), 0);
            if (neighbor) {
                if (removesActors && !neighbor->isActor())
                    GameObjectManager::sGom.despawn(neighbor);
                else
                    continue;
            }
            const Vector3 offset = points[i]->GetPosition() - position;
            if (!closest || best.getLengthSQ() > offset.getLengthSQ()) {
                closest = points[i];
                best = offset;
            }
        }
    }
    return closest;
}

LevelObject *SpawnMgr::GetClosestSpawnPoint(const Vector3 &position, int type, int variant)
{
    const unsigned int count = points.size();
    if (!count)
        return 0;
    LevelObject *closest = 0;
    Vector3 best;
    for (unsigned int i = 0; i < count; ++i) {
        if (points[i]->spawnType == type && (variant == -1 || points[i]->unknown_8c == variant)) {
            const Vector3 place = points[i]->GetPosition();
            Vector3 offset;
            offset.X = place.X - position.X;
            offset.Y = place.Y - position.Y;
            offset.Z = place.Z - position.Z;
            if (!closest || squared(best) > squared(offset)) {
                closest = points[i];
                best.X = offset.X;
                best.Y = offset.Y;
                best.Z = offset.Z;
            }
        }
    }
    return closest;
}

LevelObject *SpawnMgr::GetClosestSafehouseSpawnCar(const Vector3 &position)
{
    const int count = safehouseCars.size();
    if (!count)
        return 0;
    LevelObject *closest = safehouseCars[0];
    Vector3 best = closest->GetPosition() - position;
    int i = 0;
    do {
        Vector3 offset = safehouseCars[i]->GetPosition() - position;
        if (best.getLengthSQ() > offset.getLengthSQ()) {
            closest = safehouseCars[i];
            best = offset;
        }
        ++i;
    } while (i != count);
    return closest;
}

LevelObject *SpawnMgr::GetClosestSafehouseSpawnBoat(const Vector3 &position)
{
    const int count = safehouseBoats.size();
    if (!count)
        return 0;
    LevelObject *closest = safehouseBoats[0];
    Vector3 best = closest->GetPosition() - position;
    int i = 0;
    do {
        Vector3 offset = safehouseBoats[i]->GetPosition() - position;
        if (best.getLengthSQ() > offset.getLengthSQ()) {
            closest = safehouseBoats[i];
            best = offset;
        }
        ++i;
    } while (i != count);
    return closest;
}

LevelObject *SpawnMgr::GetClosestSafehouseSpawnAir(const Vector3 &position)
{
    const int count = safehouseAircraft.size();
    if (!count)
        return 0;
    LevelObject *closest = safehouseAircraft[0];
    Vector3 best = closest->GetPosition() - position;
    int i = 0;
    do {
        Vector3 offset = safehouseAircraft[i]->GetPosition() - position;
        if (best.getLengthSQ() > offset.getLengthSQ()) {
            closest = safehouseAircraft[i];
            best = offset;
        }
        ++i;
    } while (i != count);
    return closest;
}

void SpawnMgr::spawnSingleAlliedZombieFor(Character *owner, const Vector3 &position, int kind)
{
    static const int *sFast = sZombies;
    static int sFastCount = 2; // Not constant: retail sets the next pointer at run time.
    static const int *sSlow = sZombies + sFastCount;
    int metatype;
    if (kind == 0)
        metatype = sSlow[static_cast<unsigned int>(lrand48()) % 3];
    else if (kind == 1)
        metatype = sFast[static_cast<unsigned int>(lrand48()) % 2];
    else
        metatype = sZombies[static_cast<unsigned int>(lrand48()) % 5];
    LevelObject *const object = GameObjectManager::sGom.SpawnGameObject(metatype);
    if (object) {
        SpawnPoint::view(object)->flags |= 0x100;
        object->setSpawnType(SpawnPoint::view(object)->metatypeInfo->type);
        object->OnSpawn();
        const glitch::core::quaternion rotation = owner->GetRotation();
        object->SetRotation(rotation);
        object->SetPosition(position);
        PhysicAttributes *const physics = SpawnPoint::view(object)->physics;
        if (physics) {
            const Vector3 center = object->GetPosition();
            const glitch::core::aabbox3d<float> &box = object->getBoundingBox();
            physics->Init(center, box.MaxEdge.Z - box.MinEdge.Z);
        }
        clearName(SpawnPoint::view(object)->name);
        Character *const zombie = static_cast<Character *>(object);
        zombie->setAllied(owner);
        zombie->playSFX(85);
        zombie->getHealthInfo()->fill();
    }
}

void SpawnMgr::spawnAlliedZombiesFor(Character *character)
{
    LevelObject *owner = reinterpret_cast<LevelObject *>(character);
    Vector3 position = moved(owner->GetPosition(), scaled(owner->GetFront(), 120.0f));
    spawnSingleAlliedZombieFor(character, position, -1);
    position = moved(owner->GetPosition(), scaled(owner->GetRight(), 120.0f));
    spawnSingleAlliedZombieFor(character, position, -1);
    position = moved(owner->GetPosition(), scaled(owner->GetRight(), -120.0f));
    spawnSingleAlliedZombieFor(character, position, -1);
}

// DIAGNOSTIC ONLY, not a function of the game: a list with elements of another size. Without a second size GCC makes a
// copy of __deque_buf_size for 12 and expands it everywhere; retail calls the function.
size_t diagnosticOtherList(std::deque<void *> &list) { return list.size(); }
