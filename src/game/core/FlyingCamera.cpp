// FLAGS: -O3 -fno-strict-aliasing
// Adapted from gangstar-mv-decomp src/game/camera/FlyingCamera.cpp.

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
    vector3d operator*(T scale) const { return vector3d(X * scale, Y * scale, Z * scale); }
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
    virtual void slot_44();
    virtual void slot_48();
    virtual void slot_4c();
    virtual void slot_50();
    virtual void slot_54();
    virtual void slot_58();
    virtual void slot_5c();
    virtual void slot_60();
    virtual void slot_64();
    virtual void slot_68();
    virtual void slot_6c();
    virtual void addChild(boost::intrusive_ptr<ISceneNode> child);

    void setRelativeTransformation(const core::CMatrix4<float> &transformation);
    void updateAbsolutePosition(bool recursive);
};
}
namespace video {
class IVideoDriver;
}
}

typedef glitch::core::vector3d<float> vector3df;

class LevelObject {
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
    virtual void slot_44();
    virtual void slot_48();
    virtual void slot_4c();
    virtual void slot_50();
    virtual void slot_54();
    virtual void slot_58();
    virtual void slot_5c();
    virtual void slot_60();
    virtual void slot_64();
    virtual void slot_68();
    virtual vector3df getPosition() const;
    virtual void slot_70();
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
    __attribute__((used)) virtual void debug(glitch::video::IVideoDriver *) {}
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

FlyingCamera::FlyingCamera(LevelObject *object, LookAt *lookAt)
    : Camera(lookAt), positionOffset(0.0f, 0.0f, 0.0f), direction(0.0f, 0.0f, 0.0f), unknown_6c(false),
      unknown_6d(false), unknown_70(2000)
{
    g_minCameraAngle = -5.0f;
    g_maxCameraAngle = 45.0f;
    init(object, 0);
}

FlyingCamera::~FlyingCamera()
{
}

vector3df FlyingCamera::getLookAt() const
{
    return lookAtNode->getPosition();
}

void FlyingCamera::setDistance(int distance)
{
    g_cameraDistance = static_cast<float>(distance);
}

void FlyingCamera::enter()
{
    if (!entered) {
        static_cast<Vehicle *>(target)->onCameraEnter();
        entered = true;
    }
}
