// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// FlyingCamera::goToSide: moves the camera to one side of the target.
// The explicit instance of vector3d::operator* delays its expansion, as in retail's file, where other functions call it.
// It then frees enough SSA names for the three coordinates to get numbers above and below that of the scale, which
// decides the operand order of the three products.
// Adapted from gangstar-mv-decomp src/game/camera/FlyingCamera.cpp.
// Virtual functions carry the names and parameters of retail's vtables. Return types are not part of those names: they
// are inferred, and void may also stand for an unknown one.

extern "C" double sqrt(double value);

namespace glitch {
class IReferenceCounted {
public:
    virtual void slot_00();

private:
    int referenceCount;
};

void intrusive_ptr_release(const IReferenceCounted *object);
}

namespace boost {
template <class T> class intrusive_ptr {
public:
    intrusive_ptr(T *object);
    ~intrusive_ptr()
    {
        if (px)
            glitch::intrusive_ptr_release(px);
    }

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
class ICullingDataConsumer;
class SRenderTree;
}
}
namespace std {
template <class T, class Traits, class Allocator> class basic_string;
template <class T> class char_traits;
}

namespace glitch {
namespace core {
template <class T> struct vector3d {
    vector3d() {}
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    vector3d(const vector3d &other) : X(other.X), Y(other.Y), Z(other.Z) {}
    vector3d &operator=(const vector3d &other)
    {
        X = other.X;
        Y = other.Y;
        Z = other.Z;
        return *this;
    }
    vector3d operator-() const { return vector3d(-X, -Y, -Z); }
    vector3d operator+(const vector3d &other) const { vector3d r; r.X = X + other.X; r.Y = Y + other.Y; r.Z = Z + other.Z; return r; }
    vector3d operator-(const vector3d &other) const { vector3d r; r.X = X - other.X; r.Y = Y - other.Y; r.Z = Z - other.Z; return r; }
    vector3d operator*(T scale) const { vector3d r(*this); r *= scale; return r; }
    vector3d &operator*=(T scale) { X *= scale; Y *= scale; Z *= scale; return *this; }
    vector3d &normalize();

    T X, Y, Z;
};

template <class T> class CMatrix4 {
public:
    CMatrix4() : definitelyIdentityMatrix(false) { makeIdentity(); }
    CMatrix4 &makeIdentity();
    T &operator[](int index)
    {
        definitelyIdentityMatrix = false;
        return M[index];
    }

private:
    T M[16];
    bool definitelyIdentityMatrix;
};
}
namespace scene {
class ISceneNode : virtual public IReferenceCounted {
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
    virtual void setVisible(bool visible);
    virtual bool isVisible(const void *pass) const;
    virtual void getCullingData(ICullingDataConsumer &consumer);
    virtual int getID() const;
    virtual void setID(int id);
    virtual const char *getUID() const;
    virtual unsigned int getScopeID() const;
    virtual void addChild(boost::intrusive_ptr<ISceneNode> child);

    void setRelativeTransformation(const core::CMatrix4<float> &transformation);
    void updateAbsolutePosition(bool recursive);
};
}
namespace video {
class IVideoDriver;
}
}

namespace glitch { namespace core {
// Stand-in for uses elsewhere in the retail file: without it one word of FlyingCamera::goToSide differs.
template vector3d<float> vector3d<float>::operator*(float) const;
} }
typedef glitch::core::vector3d<float> vector3df;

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
    virtual vector3df getPosition() const;
    virtual const glitch::core::quaternion &GetRotation() const;
    virtual vector3df getUp() const;

    unsigned char unknown_04[32];
    glitch::scene::ISceneNode *sceneNode;
    unsigned char unknown_28[1652];
    int sideDistance;
    int cameraElevation;
    int lookAtHeight;
    int lookAtDepth;
};

class Vehicle : public LevelObject {
public:
    void onCameraEnter();
};

extern float g_cameraDistance;
extern float g_cameraElevation;
extern float g_lookAtDepth;
extern float g_lookAtHeight;
extern float g_maxCameraAngle;
extern float g_minCameraAngle;

class Camera {
public:
    class LookAt {
    public:
        vector3df getPosition() const;
        vector3df getFront() const;

        glitch::scene::ISceneNode *node;
    };

    Camera(LookAt *lookAt);
    virtual ~Camera();
    virtual const vector3df &getPosition() const;
    virtual vector3df getLookAt() const;
    virtual bool isOnWater() const;
    virtual void init(LevelObject *object, int mode) = 0;
    virtual void update(float elapsed) = 0;
    virtual void enter();
    virtual void exit();
    virtual vector3df getFacing() const;
    virtual void updateAngles(int x, int y);
    virtual void debug(glitch::video::IVideoDriver *driver) = 0;
    virtual void zoom(float distance);
    virtual void resetZoom();
    virtual void goToSide(bool side);
    virtual void lookAt(LevelObject *object);
    virtual void onShoot();

    void setPosition(const vector3df &value);

protected:
    LevelObject *target;
    vector3df position;
    vector3df lookAtPosition;
    bool entered;
    unsigned char unknown_24[28];
    LookAt *lookAtNode;
    void *physicAttributes;
};

class FlyingCamera : public Camera {
public:
    FlyingCamera(LevelObject *object, LookAt *lookAt);
    ~FlyingCamera();
    virtual vector3df getLookAt() const;
    virtual void init(LevelObject *object, int mode);
    virtual void update(float elapsed);
    virtual void enter();
    virtual void debug(glitch::video::IVideoDriver *driver);
    virtual void goToSide(bool side);

    void setDistance(int distance);

private:
    float elapsedTime;
    vector3df positionOffset;
    float height;
    vector3df direction;
    int unknown_68;
    bool unknown_6c;
    bool unknown_6d;
    int unknown_70;
};

void FlyingCamera::goToSide(bool side)
{
    if (!target)
        return;
    positionOffset = (side ? target->getUp() : -target->getUp()) * static_cast<float>(target->sideDistance);
    positionOffset.Z = static_cast<float>(-target->cameraElevation);
    setPosition(target->getPosition() - positionOffset);
}
