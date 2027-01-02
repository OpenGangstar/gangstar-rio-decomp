// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// VehicleCamera::goToSide: moves the camera to one side of the vehicle.
// The explicit instance of vector3d::operator* delays its expansion, as in retail's file, where other functions call it.
// That decides the operand order of the three products, as in the twin FlyingCamera::goToSide.
// Adapted from gangstar-mv-decomp, src/game/core/VehicleCamera.cpp, and
// gangstar-wch-decomp, src/game/vehicles/VehicleCamera.cpp. Rio turns the
// camera with a separate look-at node.

namespace glitch {
namespace core {

template <class T> class vector3d {
public:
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
    vector3d operator-(const vector3d &other) const
    {
        vector3d result;
        result.X = X - other.X;
        result.Y = Y - other.Y;
        result.Z = Z - other.Z;
        return result;
    }
    vector3d operator*(T scale) const
    {
        vector3d result(*this);
        result *= scale;
        return result;
    }
    vector3d &operator*=(T scale)
    {
        X *= scale;
        Y *= scale;
        Z *= scale;
        return *this;
    }

    T X, Y, Z;
};

// Stand-in for uses elsewhere in the retail file: without it one word of VehicleCamera::goToSide differs.
template vector3d<float> vector3d<float>::operator*(float) const;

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

class VehicleCamera : public Camera {
public:
    VehicleCamera(LevelObject *target, LookAt *lookAt);
    virtual ~VehicleCamera();
    virtual Vector3 getLookAt() const;
    virtual void init(LevelObject *target, int unknown);
    virtual void update(float elapsed);
    virtual void enter();
    virtual void debug(glitch::video::IVideoDriver *driver);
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

void VehicleCamera::goToSide(bool left)
{
    if (!target)
        return;
    offset = (left ? target->GetRight() : -target->GetRight()) * static_cast<float>(target->cameraDistance);
    offset.Z = static_cast<float>(-target->cameraElevation);
    setPosition(target->GetPosition() - offset);
}
