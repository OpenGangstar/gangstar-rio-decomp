// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// FlyingCamera::update, apart from FlyingCamera.cpp, which defines other versions of the vector3d operators.
// Adapted from FollowCamera::update in FollowCameraUpdate.cpp.
//
// Irrlicht 1.4.2: altered excerpts of the vector3d and scene node interfaces.
// Copyright (C) 2002-2008 Nikolaus Gebhardt
// This software is provided 'as-is', without any express or implied
// warranty. In no event will the authors be held liable for any damages
// arising from the use of this software.
// Permission is granted to anyone to use this software for any purpose,
// including commercial applications, and to alter it and redistribute it
// freely, subject to the following restrictions:
// 1. The origin of this software must not be misrepresented; you must not
// claim that you wrote the original software. If you use this software
// in a product, an acknowledgment in the product documentation would be
// appreciated but is not required.
// 2. Altered source versions must be plainly marked as such, and must not be
// misrepresented as being the original software.
// 3. This notice may not be removed or altered from any source distribution.
// Virtual functions carry the names and parameters of retail's vtables. Return types are not part of those names: they
// are inferred, and void may also stand for an unknown one.
extern "C" double sqrt(double value);
extern "C" double acos(double value);

extern "C" void *memset(void *destination, int value, unsigned int size);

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
    vector3d operator-() const;
    vector3d operator+(const vector3d &other) const;
    vector3d operator-(const vector3d &other) const;
    vector3d operator*(T scale) const;
    vector3d &operator*=(T scale)
    {
        X *= scale;
        Y *= scale;
        Z *= scale;
        return *this;
    }
    vector3d &normalize();
    void rotateXYBy(double degrees, const vector3d &center);
    void rotateYZBy(double degrees, const vector3d &center);

    T X, Y, Z;
};

template <class T> class CMatrix4 {
public:
    CMatrix4() : definitelyIdentityMatrix(false) { makeIdentity(); }
    CMatrix4 &makeIdentity()
    {
        memset(M, 0, sizeof(M));
        M[0] = 1;
        M[5] = 1;
        M[10] = 1;
        M[15] = 1;
        definitelyIdentityMatrix = true;
        return *this;
    }
    T &operator[](unsigned int index)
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
    virtual glitch::core::vector3d<float> GetRight() const;
    virtual vector3df getFront() const;
    virtual void SetPosition(const glitch::core::vector3d<float> &value);
    virtual void SetRotation(const glitch::core::vector3d<float> &direction);
    virtual void SetRotation(const glitch::core::quaternion &rotation);
    virtual void moveTo(LevelObject *target);
    virtual const void *getBody() const;
    virtual int getMaxHealth() const;
    virtual int getHealth() const;
    virtual bool isDead() const;
    virtual bool isAlive() const;
    virtual float getSpeed() const;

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
    void setWeaponDestinationVector(const vector3df &direction, float elapsed, bool unknown);
};

extern float g_cameraDistance;
extern float g_cameraElevation;
extern float g_lookAtDepth;
extern float g_lookAtHeight;
extern float g_maxCameraAngle;
extern float g_minCameraAngle;
extern bool g_lockFreelook;

struct HudControl {
    unsigned char unknown_00[106];
    bool active;
};

class CHudManager {
public:
    static CHudManager *getInstance();

    unsigned char unknown_00[188];
    HudControl *cameraControl;
};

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
    unsigned char unknown_24[8];
    float yaw;   // Degrees.
    float pitch; // Degrees.
    unsigned char unknown_34[12];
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

extern "C" double cos(double value);
extern "C" double sin(double value);

namespace glitch {
namespace core {
template <class T> inline void vector3d<T>::rotateYZBy(double degrees, const vector3d &center)
{
    degrees *= 0.017453292519943295;
    const T cosine = static_cast<T>(cos(degrees));
    const T sine = static_cast<T>(sin(degrees));
    Z -= center.Z;
    Y -= center.Y;
    *this = vector3d(X, Y * cosine - Z * sine, Y * sine + Z * cosine);
    Z += center.Z;
    Y += center.Y;
}

template <class T> inline void vector3d<T>::rotateXYBy(double degrees, const vector3d &center)
{
    degrees *= 0.017453292519943295;
    const T cosine = static_cast<T>(cos(degrees));
    const T sine = static_cast<T>(sin(degrees));
    X -= center.X;
    Y -= center.Y;
    *this = vector3d(X * cosine - Y * sine, X * sine + Y * cosine, Z);
    X += center.X;
    Y += center.Y;
}
}
}

// The same as operator-, which retail calls in one place of update() and expands in another.
static inline vector3df subtract(const vector3df &left, const vector3df &right)
{
    vector3df result(left);
    result.X -= right.X;
    result.Y -= right.Y;
    result.Z -= right.Z;
    return result;
}

static inline float clampValue(float value, float low, float high)
{
    if (value > high)
        return high;
    if (value < low)
        return low;
    return value;
}

void FlyingCamera::update(float elapsed)
{
    glitch::core::CMatrix4<float> transformation;
    transformation[13] = -g_lookAtDepth;
    transformation[14] = g_lookAtHeight;
    lookAtNode->node->setRelativeTransformation(transformation);
    target->sceneNode->updateAbsolutePosition(true);

    if (CHudManager::getInstance()->cameraControl->active && !unknown_6c) {
        direction = subtract(getPosition(), lookAtNode->getPosition());
        direction.normalize();
        unknown_6d = true;
        unknown_6c = true;
        height = lookAtNode->getPosition().Z;
    } else if (!CHudManager::getInstance()->cameraControl->active && target->getSpeed() != 0.0f) {
        if (!unknown_6c && unknown_70 >= 2000) {
            unknown_6d = false;
        } else {
            if (unknown_6c) {
                unknown_70 = 0;
                unknown_6c = false;
            }
            unknown_70 += static_cast<int>(elapsed * 1000.0f);
        }
    }

    if (unknown_6c || unknown_6d || g_lockFreelook) {
        const double degreesPerRadian = 57.2957763671875;
        Vehicle *vehicle = static_cast<Vehicle *>(target);
        height = lookAtNode->getPosition().Z;
        vector3df flat(direction.X, direction.Y, 0.0f);
        flat.normalize();
        float cosine = clampValue(direction.X * flat.X + direction.Y * flat.Y + direction.Z * flat.Z, -1.0f, 1.0f);
        float vertical = static_cast<float>(acos(cosine) * degreesPerRadian);
        if (direction.Z < 0.0f)
            vertical = -vertical;
        vertical -= pitch;
        if (vertical > g_maxCameraAngle)
            vertical = g_maxCameraAngle;
        else if (vertical < g_minCameraAngle)
            vertical = g_minCameraAngle;
        const vector3df forward(0.0f, 1.0f, 0.0f);
        cosine = clampValue(flat.X * forward.X + flat.Y * forward.Y + flat.Z * forward.Z, -1.0f, 1.0f);
        float horizontal = static_cast<float>(acos(cosine) * degreesPerRadian);
        if (forward.X * flat.Y - forward.Y * flat.X + 0.0f < 0.0f)
            horizontal = -horizontal;
        vector3df rotated(0.0f, 1.0f, 0.0f);
        rotated.rotateYZBy(vertical, vector3df());
        horizontal -= yaw;
        rotated.rotateXYBy(horizontal, vector3df());
        rotated.normalize();
        yaw = 0.0f;
        pitch = 0.0f;
        direction = rotated;
        const vector3df scaled(g_cameraDistance * rotated.X, g_cameraDistance * rotated.Y, g_cameraDistance * rotated.Z);
        g_cameraElevation = scaled.Z;
        const vector3df &center = lookAtNode->getPosition();
        position = vector3df(scaled.X + center.X, scaled.Y + center.Y, scaled.Z + center.Z);
        vehicle->setWeaponDestinationVector(direction, elapsed, false);
    } else {
        if (!target || !target->sceneNode)
            return;
        const float elevation = static_cast<float>(target->cameraElevation);
        g_cameraElevation = elevation;
        const float distance = g_cameraDistance;
        height = lookAtNode->getPosition().Z;
        const float back = static_cast<float>(sqrt(distance * distance - elevation * elevation));
        positionOffset = -target->getFront() * back + vector3df(0.0f, 0.0f, elevation);
        const vector3df destination = lookAtNode->getPosition() + positionOffset;
        vector3df movement = destination - position;
        movement *= elapsed / 0.2f;
        setPosition(position + movement);
        Vehicle *vehicle = static_cast<Vehicle *>(target);
        direction = getPosition() - lookAtNode->getPosition();
        direction.normalize();
        vehicle->setWeaponDestinationVector(direction, elapsed, false);
    }
}
