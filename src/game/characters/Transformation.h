#ifndef RIO_CHARACTERS_TRANSFORMATION_H
#define RIO_CHARACTERS_TRANSFORMATION_H

// Partial layouts. The order of the virtual functions follows the retail
// vtables; most return types and all unknown_ members are uncertain.

#include <stddef.h>

#include "../world/GameObjectType.h"

void *CustomAlloc(size_t size, const char *file, int line, int category);
void operator delete(void *memory) throw();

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

// Partial reference-counted string of libstdc++.
template <typename Char, typename Traits, typename Alloc>
class basic_string {
    struct _Rep {
        size_t length;
        size_t capacity;
        int references;

        static size_t _S_empty_rep_storage[];
        static _Rep &empty() { return *reinterpret_cast<_Rep *>(&_S_empty_rep_storage); }
        Char *text() { return reinterpret_cast<Char *>(this + 1); }
        void _M_dispose(const Alloc &allocator);
    };

public:
    basic_string() : data(_Rep::empty().text()) {}
    basic_string(const Char *text, const Alloc &allocator = Alloc());
    ~basic_string() { rep()->_M_dispose(Alloc()); }

private:
    _Rep *rep() const { return &reinterpret_cast<_Rep *>(data)[-1]; }

    Char *data;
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
    int release() const { return __sync_sub_and_fetch(&references, 1); }

private:
    mutable int references;
};

class IReferenceCounted : public ReferenceCounter {
public:
    virtual ~IReferenceCounted();
    virtual void onDelete();

    void drop() const
    {
        if (release() == 0) {
            const_cast<IReferenceCounted *>(this)->onDelete();
            delete this;
        }
    }
};

void intrusive_ptr_release(const IReferenceCounted *object);

}

extern "C" float sqrtf(float value);
extern "C" void __assert2(const char *file, int line, const char *function, const char *condition);

namespace boost {

template <typename T>
class intrusive_ptr {
public:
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
    vector3d<T> &operator-=(const vector3d<T> &other)
    {
        X -= other.X;
        Y -= other.Y;
        Z -= other.Z;
        return *this;
    }
    vector3d<T> operator*(T scale) const { return vector3d<T>(X * scale, Y * scale, Z * scale); }
    vector3d<T> operator-(const vector3d<T> &other) const { return vector3d<T>(X - other.X, Y - other.Y, Z - other.Z); }
    vector3d<T> &normalize()
    {
        const T length = X * X + Y * Y + Z * Z;
        if (length != 0) {
            const T scale = 1 / sqrtf(length);
            X *= scale;
            Y *= scale;
            Z *= scale;
        }
        return *this;
    }
    T getLengthSQ() const { return X * X + Y * Y + Z * Z; }
    T getDistanceFromSQ(const vector3d<T> &other) const;

    T X;
    T Y;
    T Z;
};

class quaternion {
public:
    quaternion(float x, float y, float z, float w) : X(x), Y(y), Z(z), W(w) {}
    quaternion(const vector3d<float> &angles) { set(angles.X, angles.Y, angles.Z); }
    quaternion &operator=(const quaternion &other)
    {
        X = other.X;
        Y = other.Y;
        Z = other.Z;
        W = other.W;
        return *this;
    }
    void set(float x, float y, float z);
    quaternion &rotationFromTo(const vector3d<float> &from, const vector3d<float> &to);
    vector3d<float> operator*(const vector3d<float> &vector) const;

    float X;
    float Y;
    float Z;
    float W;
};

template <typename T>
class CMatrix4;
template <typename T>
class aabbox3d;

}

namespace collada {
class CColladaFactory {
};
}

namespace io {
class IAttributes;
struct SAttributeReadWriteOptions;
}

namespace video {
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
    virtual void unknown_slot_44();
    virtual void getTransformedBoundingBox() const;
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
    virtual void getMaterial(unsigned int) const;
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
    void updateAbsolutePosition(bool recursive);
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

struct Marker : GameObjectBasic {
};

}

class LevelObject;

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

// Description shared by all objects of a type; names invented.
struct ObjectType {
    enum { FLAG_CHARACTER = 2 };

    unsigned char unknown_00[24];
    unsigned long long flags;
    bool isVehicle;
};

class LevelObject : public ILevelObject, public IEventTarget {
public:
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
    virtual glitch::core::vector3d<float> getTargetingOffset() const;
    virtual void loadSceneNode(bool);
    virtual void WarmUp();
    virtual void OnSpawn();
    virtual void OnDespawn();
    virtual void setSpawnType(int);
    virtual int getSpawnType();
    virtual int getReputationReward() const;
    virtual glitch::core::vector3d<float> getHighlightOffset() const;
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
    virtual glitch::core::vector3d<float> getLockOffset() const;
    virtual void notifyTargeted(bool, Character*);
    virtual glitch::scene::ISceneNode *getSkinMesh();
    virtual void *getBoundingBox();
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
    virtual float getSunOcclusion();
    virtual void updateSunOcclusion();
    virtual void onSetLod(unsigned char);
    virtual bool hasLod() const;
    virtual bool canDelete() const;
    virtual void addToDebugger();
    virtual void removeFromDebugger();

    void Load(const Structs::GameObjectBasic &data, glitch::collada::CColladaFactory *factory);
    bool hasNodePool() const;
    bool isEnabled() const;
    void showHighlight(int mode);
    int getMapIcon() const;

    enum { FLAG_ENABLED = 1, FLAG_VISIBLE = 2 };

    unsigned int flags;
    unsigned char unknown_0c[0x24 - 0x0c];
    glitch::scene::ISceneNode *sceneNode;
    unsigned char unknown_28[0x30 - 0x28];
    const char *name;
    BodyGroup *group;
    unsigned char unknown_38[0x4c - 0x38];
    const ObjectType *type;
    int metatype;
    unsigned char unknown_54[0x6c - 0x54];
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

private:
    glitch::core::vector3d<float> position;
    glitch::core::quaternion rotation;
    static GameObjectType::Enum sType;
};

// Meaning inferred from its use at creation time.
class CLightFactory : public glitch::collada::CColladaFactory {
public:
    CLightFactory(bool unknown);
    ~CLightFactory();
    static CLightFactory *getInstance();

private:
    int unknown_00;
};

#endif
