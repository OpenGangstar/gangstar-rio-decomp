// FLAGS: -fno-strict-aliasing
// Adapted from gangstar-mv-decomp, src/game/core/VehicleCamera.cpp, and
// gangstar-wch-decomp, src/game/vehicles/VehicleCamera.cpp. Rio turns the
// camera with a separate look-at node.

namespace glitch {
namespace core {

template <class T> class vector3d {
public:
    vector3d() : X(0), Y(0), Z(0) {}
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
    vector3d operator-(const vector3d &other) const
    {
        vector3d result(*this);
        result.X -= other.X;
        result.Y -= other.Y;
        result.Z -= other.Z;
        return result;
    }
    vector3d operator*(T scale) const { return vector3d(X * scale, Y * scale, Z * scale); }

    T X, Y, Z;
};

}

namespace video { class IVideoDriver; }
}

typedef glitch::core::vector3d<float> Vector3;

// The slots before GetFront are named in LevelObject's vtable; only the ones
// used here have their real signatures.
class LevelObject {
public:
    virtual void GetRtti();
    virtual void grabSceneNode();
    virtual void dropSceneNode();
    virtual void setupSceneNode();
    virtual void enable();
    virtual void disable();
    virtual ~LevelObject();
    virtual void Release();
    virtual void getProperty();
    virtual void setProperty();
    virtual void isTaggedForKill();
    virtual void notify();
    virtual void getTargetingOffset();
    virtual void loadSceneNode();
    virtual void WarmUp();
    virtual void OnSpawn();
    virtual void OnDespawn();
    virtual void setSpawnType();
    virtual void getSpawnType();
    virtual void getReputationReward();
    virtual void getHighlightOffset();
    virtual void GetMeshID();
    virtual void GetMatID();
    virtual void GetTriID();
    virtual void GetTriUID();
    virtual void IsVisible();
    virtual Vector3 GetPosition() const;
    virtual void GetRotation() const;
    virtual Vector3 GetRight() const;
    virtual Vector3 GetFront() const;

    unsigned char unknown_04[1688];
    int cameraDistance;
    int cameraElevation;
    int lookAtHeight;
    int lookAtDepth;
};

class Vehicle : public LevelObject {
public:
    void onCameraEnter();
};

class Camera {
public:
    class LookAt {
    public:
        Vector3 getPosition() const;
    };

    explicit Camera(LookAt *lookAt);
    virtual ~Camera();
    virtual const Vector3 &getPosition() const;
    virtual Vector3 getLookAt() const = 0;
    virtual bool isOnWater() const;
    virtual void init(LevelObject *target, int unknown) = 0;
    virtual void update(float elapsed) = 0;
    virtual void enter();
    virtual void exit();
    virtual Vector3 getFacing() const;
    virtual void updateAngles(int x, int y);
    virtual void debug(glitch::video::IVideoDriver *driver) = 0;
    virtual void zoom(float amount);
    virtual void resetZoom();
    virtual void goToSide(bool left);
    virtual void lookAt(LevelObject *object);
    virtual void onShoot();

    void setPosition(const Vector3 &newPosition);

protected:
    LevelObject *target;
    Vector3 position;
    unsigned char unknown_14[12];
    bool entered;
    unsigned char unknown_21[31];
    LookAt *lookAtNode;
    int unknown_44;
};

extern float g_cameraDistance;
extern float g_maxCameraAngle;
extern float g_minCameraAngle;

class VehicleCamera : public Camera {
public:
    VehicleCamera(LevelObject *target, LookAt *lookAt);
    virtual ~VehicleCamera();
    virtual Vector3 getLookAt() const;
    virtual void init(LevelObject *target, int unknown);
    virtual void update(float elapsed);
    virtual void enter();
    __attribute__((used)) virtual void debug(glitch::video::IVideoDriver *) {}
    virtual void goToSide(bool left);
    virtual void lookAt(LevelObject *object);

    void setDistance(int distance);

private:
    float unknown_48;
    Vector3 offset;
    float unknown_58;
    Vector3 direction;
    int unknown_68;
    bool unknown_6c;
    bool unknown_6d;
    int unknown_70; // Compared with 2000 by update(); probably milliseconds.
};

VehicleCamera::VehicleCamera(LevelObject *target, LookAt *lookAt)
    : Camera(lookAt), unknown_6c(false), unknown_6d(false), unknown_70(2000)
{
    g_minCameraAngle = -5.0f;
    g_maxCameraAngle = 45.0f;
    init(target, 0);
}

VehicleCamera::~VehicleCamera()
{
}

Vector3 VehicleCamera::getLookAt() const
{
    return lookAtNode->getPosition();
}

// Differs from retail: one word at +0x70, the operand order of the Z product.
void VehicleCamera::goToSide(bool left)
{
    if (!target)
        return;
    offset = (left ? target->GetRight() : -target->GetRight()) * static_cast<float>(target->cameraDistance);
    offset.Z = static_cast<float>(-target->cameraElevation);
    setPosition(target->GetPosition() - offset);
}

void VehicleCamera::setDistance(int distance)
{
    g_cameraDistance = static_cast<float>(distance);
}

void VehicleCamera::enter()
{
    if (!entered) {
        static_cast<Vehicle *>(target)->onCameraEnter();
        entered = true;
    }
}
