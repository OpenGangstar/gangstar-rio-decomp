#ifndef RIO_WORLD_LEVELOBJECT_H
#define RIO_WORLD_LEVELOBJECT_H

// Partial layouts, adapted from the declarations of Transformation. The order of the virtual functions follows the retail
// vtables; most return types and all unknown_ members are uncertain.

#include <stddef.h>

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
        Char *_M_grab(const Alloc &allocator, const Alloc &other);
        void _M_dispose(const Alloc &allocator);
    };

public:
    basic_string() : data(_Rep::empty().text()) {}
    basic_string(const basic_string &other) : data(other.rep()->_M_grab(Alloc(), Alloc())) {}
    ~basic_string() { rep()->_M_dispose(Alloc()); }
    basic_string &operator=(const Char *text);
    basic_string &operator=(const basic_string &other);
    basic_string &assign(const basic_string &other)
    {
        if (rep() != other.rep()) {
            const Alloc allocator = Alloc();
            Char *copy = other.rep()->_M_grab(allocator, Alloc());
            rep()->_M_dispose(allocator);
            data = copy;
        }
        return *this;
    }
    int compare(const basic_string &other) const;
    int compare(const Char *text) const;
    size_t size() const { return rep()->length; }
    bool empty() const { return size() == 0; }
    const Char *c_str() const { return data; }

private:
    _Rep *rep() const { return reinterpret_cast<_Rep *>(data) - 1; }

    Char *data;
};

template <typename T>
inline void swap(T &a, T &b)
{
    T copy = a;
    a = b;
    b = copy;
}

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
    const T *begin() const { return start; }
    const T *end() const { return finish; }
    T &operator[](size_t index) { return start[index]; }
    const T &operator[](size_t index) const { return start[index]; }
    void clear() { finish = start; }
    void swap(vector &other)
    {
        std::swap(start, other.start);
        std::swap(finish, other.finish);
        std::swap(endOfStorage, other.endOfStorage);
    }
    void push_back(const T &value);
    void resize(size_t count, T value);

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

namespace glitch {
namespace memory {
enum E_MEMORY_HINT { EMH_DEFAULT };
}
namespace core {
template <typename T, memory::E_MEMORY_HINT Hint>
class SAllocator {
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
    quaternion &set(float x, float y, float z);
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

#endif
