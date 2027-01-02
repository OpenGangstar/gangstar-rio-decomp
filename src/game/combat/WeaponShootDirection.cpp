// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// Weapon::getWeaponShootDirection, apart from Weapon.cpp because retail calls the asserting access to a scene node here
// instead of expanding it.
// Virtual functions carry the names and parameters of retail's vtables. Return types are not part of those names: they
// are inferred, and void may also stand for an unknown one.
namespace boost {
template <class T> class intrusive_ptr {
public:
    T *get() const { return px; }
    T *operator->() const;

private:
    T *px;
};
}

namespace glitch {
namespace memory {
enum E_MEMORY_HINT { EMH_DEFAULT = 0 };
}
}
namespace glitch {
namespace core {
template <class T, glitch::memory::E_MEMORY_HINT Hint> class SAllocator;
template <class T> class aabbox3d;
}
namespace io {
class IAttributes;
class SAttributeReadWriteOptions;
}
namespace scene {
class SRenderTree;
}
}
namespace std {
template <class T, class Traits, class Allocator> class basic_string;
template <class T> class char_traits;
}

namespace glitch {
namespace core {
template <class T> class vector3d {
public:
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    vector3d(const vector3d &other) : X(other.X), Y(other.Y), Z(other.Z) {}
    vector3d operator-() const { return vector3d(-X, -Y, -Z); }

    T X;
    T Y;
    T Z;
};

template <class T> class CMatrix4 {
public:
    const T &operator[](unsigned int index) const { return elements[index]; }

private:
    T elements[16];
    bool definitelyIdentityMatrix;
};
}

namespace scene {
class ISceneNode {
public:
    virtual void serializeAttributes(io::IAttributes *, io::SAttributeReadWriteOptions *) const;
    virtual void deserializeAttributes(io::IAttributes *, io::SAttributeReadWriteOptions *);
    virtual ~ISceneNode();
    virtual bool onRegisterSceneNode(const void *pass);
    virtual void onRegisterSceneNodeCompile(const void *pass);
    virtual void onAnimate(float time);
    virtual void onAnimate(unsigned int);
    virtual void onUpdateTime(float time);
    virtual void onUpdateTime(unsigned int);
    virtual void render(void *pass);
    virtual void renderCompile(void *pass);
    virtual void getRenderTree(SRenderTree *tree);
    virtual unsigned int getRenderVertexCount(void *pass) const;
    virtual const char *getName() const;
    virtual void setName(const char *name);
    virtual void setName(
        const std::basic_string<char, std::char_traits<char>, core::SAllocator<char, memory::EMH_DEFAULT> > &);
    virtual const core::aabbox3d<float> &getBoundingBox() const;
    virtual core::aabbox3d<float> getTransformedBoundingBox() const;
    virtual void getTransformedBoundingBox(const void *, core::aabbox3d<float> &) const;
    virtual const core::CMatrix4<float> &getAbsoluteTransformation() const;
};
}
}

typedef glitch::core::vector3d<float> Vector3;

class LevelObject;
namespace glf {
class Rtti;
}
namespace glitch {
namespace core {
class quaternion;
}
}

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
    virtual Vector3 GetFront() const;

    unsigned char unknown_004[356];
};

class Weapon : public LevelObject {
public:
    int getWeaponType() const;
    Vector3 getWeaponShootDirection() const;

private:
    static Vector3 getFrontOf(const glitch::scene::ISceneNode *node)
    {
        const glitch::core::CMatrix4<float> &matrix = node->getAbsoluteTransformation();
        return -Vector3(matrix[4], matrix[5], matrix[6]);
    }

    boost::intrusive_ptr<glitch::scene::ISceneNode> flashNode;
    unsigned char unknown_16c[4];
    boost::intrusive_ptr<glitch::scene::ISceneNode> unknown_170;
    boost::intrusive_ptr<glitch::scene::ISceneNode> shootStartNode;
};

Vector3 Weapon::getWeaponShootDirection() const
{
    if (shootStartNode.get())
        return getFrontOf(shootStartNode.get());
    if (getWeaponType() == 35)
        return getFrontOf(unknown_170.operator->());
    if (flashNode.get())
        return getFrontOf(flashNode.get());
    return GetFront();
}
