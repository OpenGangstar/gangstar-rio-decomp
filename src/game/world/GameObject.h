#ifndef RIO_WORLD_GAMEOBJECT_H
#define RIO_WORLD_GAMEOBJECT_H

// Partial layouts, adapted from the declarations in LevelObject.h; scene nodes need more functions here. The order of the
// virtual functions follows the retail vtables; most return types and all unknown_ members are uncertain.

#include <stddef.h>

#include "GameObjectType.h"

void *CustomAlloc(size_t size, const char *file, int line, int category);
void *CustomAlloc(size_t size);
void CustomFree(void *memory, int unknown);
void operator delete(void *memory) throw();

namespace __gnu_cxx {
int __exchange_and_add(volatile int *value, int change);
}

inline void *operator new(size_t size, const char *file, int line, int category)
{
    return CustomAlloc(size, file, line, category);
}

namespace std {

template <typename T>
class allocator {
public:
    allocator() {}
    ~allocator() {}
};

template <typename T>
struct char_traits;

// Partial copy-on-write string: only the parts that are used here.
template <typename Char, typename Traits, typename Alloc>
class basic_string {
    struct _Rep {
        size_t length;
        size_t capacity;
        int references;

        static size_t _S_empty_rep_storage[];
        static _Rep &empty() { return *reinterpret_cast<_Rep *>(&_S_empty_rep_storage); }
        Char *text() { return reinterpret_cast<Char *>(this + 1); }
        __attribute__((always_inline)) void _M_dispose(const Alloc &allocator)
        {
            if (__builtin_expect(this != &empty(), false))
                if (__gnu_cxx::__exchange_and_add(&references, -1) <= 0)
                    CustomFree(this, 0);
        }
    };

public:
    basic_string() : data(_Rep::empty().text()) {}
    __attribute__((always_inline)) ~basic_string() { (reinterpret_cast<_Rep *>(data) - 1)->_M_dispose(Alloc()); }
    basic_string &operator=(const Char *text);
    size_t size() const { return (reinterpret_cast<_Rep *>(data) - 1)->length; }
    bool empty() const { return size() == 0; }
    const Char *c_str() const { return data; }

private:
    Char *data;
};

template <typename T, typename Alloc>
class vector : private Alloc {
public:
    vector() : start(0), finish(0), endOfStorage(0) {}
    ~vector()
    {
        if (start)
            CustomFree(start, 0);
    }
    size_t size() const { return finish - start; }
    bool empty() const { return start == finish; }
    T &operator[](size_t index) { return start[index]; }
    const T &operator[](size_t index) const { return start[index]; }
    void clear() { finish = start; }
    void push_back(const T &value);

private:
    T *start;
    T *finish;
    T *endOfStorage;
};

}

template <typename T>
class GameAllocator : public std::allocator<T> {
};

typedef std::basic_string<char, std::char_traits<char>, GameAllocator<char> > GameString;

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

    T *operator->() const
    {
        if (!px)
            __assert2("../../lib/glitch/include/boost/smart_ptr/intrusive_ptr.hpp", 166, __PRETTY_FUNCTION__, "px != 0");
        return px;
    }
    T *get() const { return px; }
    operator bool() const { return px != 0; }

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
    vector3d<T> operator-() const { return vector3d<T>(-X, -Y, -Z); }
    vector3d<T> operator/(T divisor) const
    {
        vector3d<T> result(*this);
        result /= divisor;
        return result;
    }
    vector3d<T> &operator/=(T divisor);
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
    quaternion &set(float x, float y, float z);
    void toEulerDegree(vector3d<float> &angles) const;
    vector3d<float> operator*(const vector3d<float> &vector) const;

    float X;
    float Y;
    float Z;
    float W;
};

template <typename T>
class CMatrix4 {
public:
    T operator[](int index) const { return M[index]; }

private:
    T M[16];
};

template <typename T>
class aabbox3d {
public:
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
enum E_SCENE_NODE_TYPE { ESNT_UNKNOWN_DAES = 0x73656164 }; // Four characters: 'daes'.

class IMesh : public IReferenceCounted {
};

// Drives the clips of an animated object; the names of the class and its functions are inferred.
class ITimelineController {
public:
    virtual void slot_00();
    virtual void slot_04();
    virtual void slot_08();
    virtual void slot_0c();
    virtual void slot_10();
    virtual void slot_14();
    virtual void setClip(const char *name);
    virtual void slot_1c();
    virtual void slot_20();
    virtual void slot_24();
    virtual void slot_28();
    virtual void slot_2c();
    virtual void slot_30();
    virtual void slot_34();
    virtual void slot_38();
    virtual void slot_3c();
    virtual void slot_40();
    virtual void setLoop(bool loop);
    virtual void slot_48();
    virtual void setSpeed(float speed);
};

class ISceneNodeAnimator {
public:
    virtual void slot_00();
    virtual void slot_04();
    virtual void slot_08();
    virtual void slot_0c();
    virtual void slot_10();
    virtual void slot_14();
    virtual void slot_18();
    virtual void slot_1c();
    virtual void slot_20();
    virtual void slot_24();
    virtual void slot_28();
    virtual void slot_2c();
    virtual void slot_30();
    virtual void slot_34();
    virtual void slot_38();
    virtual void slot_3c();
    virtual void slot_40();
    virtual ITimelineController *const &getTimelineController();
};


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
        bool operator==(const const_iterator &other) const { return link == other.link; }

    private:
        const AnimatorLink *link;
    };

    const_iterator begin() const { return const_iterator(header.next); }
    const_iterator end() const { return const_iterator(&header); }

private:
    AnimatorLink header;
};

class ISceneNode : public virtual IReferenceCounted {
public:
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

    boost::intrusive_ptr<ISceneNode> getSceneNodeFromType(E_SCENE_NODE_TYPE type);
    boost::intrusive_ptr<ISceneNode> getSceneNodeFromUID(const char *uid);
    const AnimatorList &getAnimators() const;
    core::vector3d<float> getAbsolutePosition() const;
    void updateAbsolutePosition(bool recursive);
    // Meaning inferred: both bits are set while the node and its parents are visible.
    bool isTrulyVisible() const { return (visibility & 24) == 24; }

private:
    unsigned char unknown_04[0xf8 - 0x04];
    unsigned int visibility;
};

class IMeshSceneNode : public ISceneNode {
public:
    virtual void unknown_slot_f4();
    virtual boost::intrusive_ptr<IMesh> getMesh() const;
};

}
}

class BodyGroup;
class Character;
class DataStream;

namespace Structs {

// Common part of every placed object; only the constructed members are known.
struct GameObjectBasic {
    GameObjectBasic() : unknown_0c(0), unknown_10(0), unknown_14(0) {}
    ~GameObjectBasic();
    void Read(DataStream &stream);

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

struct GameObject : GameObjectBasic {
    void Read(DataStream &stream);

    int unknown_64;
    float unknown_68; // Volume of a ghetto blaster.
    int unknown_6c[4];
    bool hasCollision;
    int health;
    int highlightOffset;
    bool persistent;
    float lockOffset;
    float lockScale;
    int unknown_94[10];
    int unknown_bc; // Station of a ghetto blaster.
    int threatFactor;
};
struct GhettoBlaster : GameObject {
};

}

class LevelObject;
class GameObjectList {
public:
    virtual ~GameObjectList();
    virtual void Add(LevelObject *object, bool flag);
    virtual LevelObject *Remove(LevelObject *object);
};

// Properties shared by all objects of one metatype.
struct MetatypeInfo {
    unsigned char unknown_00[16];
    int type; // Meaning inferred.
    unsigned char unknown_14[36];
};

class GameObjectManager {
public:
    void addToGrid(LevelObject *object);
    void removeFromGrid(LevelObject *object);
    void Add(LevelObject *object, int list);
    const MetatypeInfo &getMetatype(int index) const { return metatypes[index]; }

    static GameObjectManager sGom;

private:
    unsigned char unknown_00[16];
    MetatypeInfo *metatypes;
};

class PhysicAttributes;
class SunOcclusionVolume;

struct b2Vec2 {
    b2Vec2() {}
    b2Vec2(float x, float y) : x(x), y(y) {}
    void Set(float newX, float newY)
    {
        x = newX;
        y = newY;
    }

    float x;
    float y;
};

struct b2BodyDef;
class b2Fixture;
struct b2FixtureDef;

class b2Body {
public:
    b2Fixture *CreateFixture(const b2FixtureDef *definition);
    void SetActive(bool active);
    void SetTransform(const b2Vec2 &position, float angle);
    void SetTransformZ(float z, const float *axis); // Added to Box2D by the game.
    const b2Vec2 &GetPosition() const { return position; }
    float GetAngle() const { return angle; }
    bool IsActive() const { return (flags & e_activeFlag) == e_activeFlag; }

private:
    enum { e_activeFlag = 0x4000 };

    int unknown_00;
    unsigned short flags;
    int unknown_08;
    b2Vec2 position;
    unsigned char unknown_14[60];
    float angle;
};

typedef void (*SceneNodeCleanup)(int, glitch::scene::ISceneNode *, int, void **);

class ILevelObject {
public:
    virtual const glf::Rtti *GetRtti() const;
};

// Second base of every level object; its only virtual function receives events.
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

        boost::intrusive_ptr<glitch::video::CMaterial> *materials;
        int unknown_04[2];
        struct Parameter {
            unsigned short id;
            unsigned short unknown_02;
        } *parameters;
        int unknown_10[2];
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
    virtual int getTargetingOffset() const;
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
    virtual b2Body *getBody() const;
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
    bool isSpawned() const;
    bool isEnabled() const;
    bool hasHighlight() const;
    void showHighlight(int unknown);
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
    int unknown_14;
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
    signed char unknown_3a;
    signed char unknown_3b;
    int unknown_3c[2];
    int unknown_44; // Prevents deletion while it is not zero.
    int unknown_48;
    MetatypeInfo *metatypeInfo;
    int metatype;
    unsigned char lod;
    std::vector<glitch::scene::ISceneNode *, GameAllocator<glitch::scene::ISceneNode *> > *lodNodes; // Six levels.
    std::vector<AttachedParticleSystem *, GameAllocator<AttachedParticleSystem *> > particleSystems; // Contents inferred.
    bool unknown_68;
};

// The triangles that an object uses for collisions.
class CollisionMesh {
public:
    CollisionMesh();
    ~CollisionMesh();
    const glitch::core::aabbox3d<float> &getAABB() const;
    void setMesh(boost::intrusive_ptr<glitch::scene::IMesh> mesh);
    void transform(const glitch::core::CMatrix4<float> &transformation);

private:
    int unknown_00[15];
};

// An object of the world that has health and can be destroyed.
class GameObject : public LevelObject {
public:
    enum Event { EVENT_UNKNOWN_2 = 2, EVENT_USED, EVENT_DESTROYED }; // Names inferred.

    GameObject(bool unknown);
    virtual const glf::Rtti *GetRtti() const { return &sRtti; }
    virtual glitch::scene::ISceneNode *grabSceneNode(int, void***, bool);
    virtual void dropSceneNode();
    virtual SceneNodeCleanup setupSceneNode(int, glitch::scene::ISceneNode*, int, void**);
    virtual void enable();
    virtual void disable();
    virtual ~GameObject() {}
    virtual void Release();
    virtual void OnSpawn();
    virtual void OnDespawn();
    virtual int getHighlightOffset() const;
    virtual void SetPosition(const glitch::core::vector3d<float> &position);
    virtual void SetRotation(const glitch::core::quaternion &rotation);
    virtual b2Body *getBody() const { return body; }
    virtual int getMaxHealth() const { return maximumHealth; }
    virtual int getHealth() const { return health; }
    virtual bool isDead() const;
    virtual float getLockScale() const { return lockScale; }
    virtual float getLockOffset() const { return lockOffset; }
    virtual glitch::scene::ISceneNode *getSkinMesh();
    virtual const glitch::core::aabbox3d<float> &getBoundingBox();
    virtual void Update(int elapsed);
    virtual void init();
    virtual void clean();
    virtual int applyDamage(int damage, int type, LevelObject *source, int);
    virtual void notifyDespawned(LevelObject *object);
    virtual void CreateBody();
    virtual void Load(const Structs::GameObject &data, glitch::collada::CColladaFactory *factory);
    virtual void setMaxHealth(int value) { maximumHealth = value; }
    virtual void setHealth(int value) { health = value; }
    virtual void addHealth(int amount, bool raiseMaximum);
    virtual float isDestroyed() const { return destroyed; }
    virtual float isPersistent() const { return persistent; }
    virtual int getThreatFactor() const { return threatFactor; }
    virtual LevelObject *getAttacker() const { return attacker; }
    virtual void OnEvent(Event event, void *source);
    virtual bool use(Character *user);
    virtual void clearGOFlags() { objectFlags = 0; }
    virtual void show();
    virtual void hide();
    virtual void repair(bool force);
    virtual void setDestroyedState(bool value);
    virtual void tagForKill(bool tag, bool unknown);
    virtual bool isTaggedForKill() { return (objectFlags & OBJECT_TAGGED_FOR_KILL) != 0; }
    virtual bool isTargetable() { return (flags & 4) != 0; }

    static GameObject *New(bool unknown);
    static GameObject *NewAndLoad(DataStream &stream, bool unknown);
    static GameObject *NewAndLoad(const Structs::GameObject &data, bool unknown);

    static const glf::Rtti sRtti;

    enum { OBJECT_TAGGED_FOR_KILL = 0x10000 };

protected:
    glitch::scene::ISceneNode *skinMesh;
    glitch::scene::ISceneNode *collisionNode;
    CollisionMesh collisionMesh;
    b2Body *body;
    unsigned int objectFlags;
    int health;
    int storedDamage; // Applied by damage type 14; meaning inferred.
    int maximumHealth;
    int initialHealth;
    int unknown_c8[6];
    int highlightOffset;
    float lockOffset;
    float lockScale;
    bool destroyed;
    bool persistent;
    bool hasCollision; // Meaning inferred: the body stays inactive without it.
    int showCount;
    int threatFactor;
    int unknown_f8;
    bool unknown_fc;
    glitch::scene::ITimelineController *animation;
    LevelObject *attacker;
    static GameObjectType::Enum sType;
};

#endif
