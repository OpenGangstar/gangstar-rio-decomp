// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// Kept apart from ParentMarker.cpp because the shared LevelObject.h does not declare
// the quaternion product. Partial layouts; member names are inferred.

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
    vector3d<T> operator-(const vector3d<T> &other) const
    {
        vector3d<T> result(*this);
        result.X -= other.X;
        result.Y -= other.Y;
        result.Z -= other.Z;
        return result;
    }

    T X;
    T Y;
    T Z;
};

class quaternion {
public:
    quaternion() : X(0), Y(0), Z(0), W(1) {}
    quaternion &operator=(const quaternion &other)
    {
        X = other.X;
        Y = other.Y;
        Z = other.Z;
        W = other.W;
        return *this;
    }
    quaternion operator*(const quaternion &other) const;
    void makeInverse()
    {
        X = -X;
        Y = -Y;
        Z = -Z;
    }

    float X;
    float Y;
    float Z;
    float W;
};

}
}

namespace glitch {
namespace scene {
class ISceneNode;
}
}

class Rtti;
typedef void (*SceneNodeCleanup)(int, glitch::scene::ISceneNode *, int, void **);

// The names and the parameters of the virtual functions are those of the retail virtual table; their return types are
// inferred.
class LevelObject {
public:
    virtual const Rtti *GetRtti() const;
    virtual glitch::scene::ISceneNode *grabSceneNode(int, void ***, bool);
    virtual void dropSceneNode();
    virtual SceneNodeCleanup setupSceneNode(int, glitch::scene::ISceneNode *, int, void **);
    virtual void enable();
    virtual void disable();
    virtual ~LevelObject();
    virtual void Release();
    virtual int getProperty(int) const;
    virtual void setProperty(int, int);
    virtual bool isTaggedForKill() const;
    virtual void notify(int, LevelObject *);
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
};

class ParentMarker {
public:
    // The place of a child as seen from the marker.
    struct ChildrenInfo {
        ChildrenInfo(LevelObject *child, LevelObject *parent);

        LevelObject *object;
        glitch::core::vector3d<float> offset;
        glitch::core::quaternion rotation;
    };
};

ParentMarker::ChildrenInfo::ChildrenInfo(LevelObject *child, LevelObject *parent) : object(child)
{
    offset = object->GetPosition() - parent->GetPosition();
    glitch::core::quaternion inverse = parent->GetRotation();
    inverse.makeInverse();
    rotation = inverse * child->GetRotation();
}
