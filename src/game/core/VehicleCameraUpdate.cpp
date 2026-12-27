// FLAGS: -O3 -fno-strict-aliasing -fsigned-char --param inline-unit-growth=0 --param large-unit-insns=400
// Separate from VehicleCamera.cpp: the two parameters are fitted. Retail expands rotateXYBy() in the first half of
// update() and calls it in the second half; the unit limit stops the compiler's inliner at that point.
//
// Irrlicht 1.4.2: altered excerpts of the vector3d, CMatrix4 and scene node interfaces.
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
extern "C" double sqrt(double value);
extern "C" double acos(double value);
extern "C" double cos(double value);
extern "C" double sin(double value);
extern "C" void *memset(void *destination, int value, unsigned int size);

namespace std {
template <class T> struct char_traits;
template <class T, class Traits, class Allocator> class basic_string;
}

namespace boost {
template <class T> class intrusive_ptr {
public:
    typedef T *intrusive_ptr::*unspecified_bool_type;
    operator unspecified_bool_type() const { return px == 0 ? 0 : &intrusive_ptr::px; }
    bool operator!() const { return px == 0; }
    T *get() const { return px; }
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

private:
    T *px;
};
}

namespace glitch {
namespace memory {
enum E_MEMORY_HINT { EMH_DEFAULT = 0 };
}

namespace core {
template <class T, memory::E_MEMORY_HINT Hint> class SAllocator;
template <class T> class aabbox3d;
class quaternion;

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
    vector3d operator+(const vector3d &other) const;
    vector3d operator-(const vector3d &other) const;
    T dotProduct(const vector3d &other) const { return X * other.X + Y * other.Y + Z * other.Z; }
    vector3d operator*(T scale) const;
    vector3d &operator*=(T scale)
    {
        X *= scale;
        Y *= scale;
        Z *= scale;
        return *this;
    }
    T getLength() const;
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

typedef vector3d<float> SceneVector;
typedef std::basic_string<char, std::char_traits<char>, SAllocator<char, memory::EMH_DEFAULT> > SceneName;
}

struct ReferenceCount {
    void grab() const { __sync_add_and_fetch(&references, 1); }

    mutable int references;
};

class IReferenceCounted : public ReferenceCount {
public:
    virtual ~IReferenceCounted() {}
    virtual void onDelete();
};

void intrusive_ptr_release(const IReferenceCounted *object);

namespace io {
class IAttributes;
struct SAttributeReadWriteOptions;

class IAttributeExchangingObject : public virtual IReferenceCounted {
public:
    virtual void serializeAttributes(IAttributes *out, SAttributeReadWriteOptions *options) const;
    virtual void deserializeAttributes(IAttributes *in, SAttributeReadWriteOptions *options);
    virtual ~IAttributeExchangingObject() {}
};
}

namespace scene {
class ISceneNodeAnimator;
class ITriangleSelector;
class ICullingDataConsumer;
class SRenderTree;
enum E_CULLING_TYPE { EAC_OFF = 0 };

class CSceneManager;

class ISceneNode : public virtual io::IAttributeExchangingObject {
public:
    virtual void serializeAttributes(io::IAttributes *out, io::SAttributeReadWriteOptions *options) const;
    virtual void deserializeAttributes(io::IAttributes *in, io::SAttributeReadWriteOptions *options);
    virtual ~ISceneNode();
    virtual bool onRegisterSceneNode(const void *data);
    virtual void onRegisterSceneNodeCompile(const void *data);
    virtual void onAnimate(float time);
    virtual void onAnimate(unsigned int time);
    virtual void onUpdateTime(float time);
    virtual void onUpdateTime(unsigned int time);
    virtual void render(void *data) = 0;
    virtual void renderCompile(void *data);
    virtual void getRenderTree(SRenderTree *tree);
    virtual unsigned int getRenderVertexCount(void *data) const;
    virtual const char *getName() const;
    virtual void setName(const char *name);
    virtual void setName(const core::SceneName &name);
    virtual const core::aabbox3d<float>& getBoundingBox() const = 0;
    virtual core::aabbox3d<float> getTransformedBoundingBox() const;
    virtual void getTransformedBoundingBox(const void *data, core::aabbox3d<float>& box) const;
    virtual const core::CMatrix4<float>& getAbsoluteTransformation() const;
    virtual void setVisible(bool visible);
    virtual bool isVisible(const void *data) const;
    virtual void getCullingData(ICullingDataConsumer &consumer);
    virtual int getID() const;
    virtual void setID(int id);
    virtual const char *getUID() const;
    virtual unsigned int getScopeID() const;
    virtual void addChild(const boost::intrusive_ptr<ISceneNode>& child);
    virtual bool removeChild(const boost::intrusive_ptr<ISceneNode>& child);
    virtual void removeAll();
    virtual void remove();
    virtual void addAnimator(const boost::intrusive_ptr<ISceneNodeAnimator>& animator);
    virtual void removeAnimator(const boost::intrusive_ptr<ISceneNodeAnimator>& animator);
    virtual void removeAnimators();
    virtual void *getMaterial(unsigned int index) const;
    virtual unsigned int getMaterialCount() const;
    virtual const core::SceneVector &getScale() const;
    virtual void setScale(const core::SceneVector &scale);
    virtual const core::quaternion &getRotation() const;
    virtual void setRotation(const core::quaternion &rotation);
    virtual const core::SceneVector &getPosition() const;
    virtual void setPosition(const core::SceneVector &position);
    virtual void setAutomaticCulling(const void *data, E_CULLING_TYPE type);
    virtual E_CULLING_TYPE getAutomaticCulling(const void *data) const;
    virtual void *getUserProperty() const;
    virtual const char *getUserPropertyStr() const;
    virtual void setTriangleSelector(const boost::intrusive_ptr<ITriangleSelector>& selector);
    virtual void updateAbsolutePositionInternal();
    virtual int getType() const;
    virtual ISceneNode *clone() const;
    virtual void setCameraOffset(float offset);
    virtual float getCameraOffset() const;
    virtual void setRenderingLayer(int layer);
    virtual int getRenderingLayer() const;
    virtual void resetTransform(bool recursive);
    virtual void setAsShadowCaster(bool caster);
    virtual void onDelete();
    virtual void setSceneManager(CSceneManager *manager);
    virtual void onVisibilityChange(bool visible);
    virtual void onChangedSceneManager();

    void updateAbsolutePosition(bool recursive);
    void setRelativeTransformation(const core::CMatrix4<float> &transformation);
    boost::intrusive_ptr<ISceneNode> getSceneNodeFromUID(const char *uid);

    unsigned char unknown_004[236];
    CSceneManager *sceneManager;
    unsigned char unknown_0f4[44];
};

class CEmptySceneNode : public ISceneNode {
public:
    explicit CEmptySceneNode(int id);
    virtual void render(void *data);
    virtual const core::aabbox3d<float>& getBoundingBox() const;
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

    virtual void SetPosition(const Vector3 &position);
    virtual void SetRotation(const Vector3 &rotation);
    virtual void SetRotation(const glitch::core::quaternion &rotation);
    virtual void moveTo(LevelObject *object);
    virtual const void *getBody() const;
    virtual int getMaxHealth() const;
    virtual int getHealth() const;
    virtual bool isDead() const;
    virtual void slot_9c();
    virtual float getSpeed() const;

    unsigned char unknown_04[32];
    boost::intrusive_ptr<glitch::scene::ISceneNode> sceneNode;
    unsigned char unknown_28[36];
    void *unknown_4c; // Byte 32 selects the own look-at values of the object.
    int metatype;
    unsigned char unknown_54[784];
    void *unknown_364;
    unsigned char unknown_368[820];
    int cameraDistance;
    int cameraElevation;
    int lookAtHeight;
    int lookAtDepth;
};

class Vehicle : public LevelObject {
public:
    void onCameraEnter();
    int getVelDirec();
    void setWeaponDestinationVector(const Vector3 &direction, float elapsed, bool unknown);
};

class Camera {
public:
    class LookAt {
    public:
        Vector3 getPosition() const;
        Vector3 getFront() const;

        glitch::scene::ISceneNode *node;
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
    unsigned char unknown_21[11];
    float yaw;   // Set by updateAngles() and cleared by update(); degrees.
    float pitch; // The same.
    unsigned char unknown_34[12];
    LookAt *lookAtNode;
    int unknown_44;
};

struct GameObjectMetatype {
    unsigned char unknown_00[16];
    int type;
    unsigned char unknown_14[36];
};

class GameObjectManager {
public:
    static GameObjectManager sGom;

    unsigned char unknown_00[16];
    GameObjectMetatype *metatypes;
};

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

template <class T> inline T clamp(T value, const T &low, const T &high)
{
    if (value > high)
        value = high;
    else if (value < low)
        value = low;
    return value;
}

extern bool g_lockFreelook;
extern float g_cameraDistance;
extern float g_cameraElevation;
extern float g_lookAtHeight;
extern float g_lookAtDepth;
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

// The same as operator-, which retail calls in the second half of update() and expands in the first half.
static inline Vector3 subtract(const Vector3 &left, const Vector3 &right)
{
    Vector3 result(left);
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

const double DEGREES = 57.29577636718750; // 180 / PI as a float.

// Follows the free look; otherwise trails the vehicle, and swings round to its other side
// when it drives against the direction of view. The first half has the code of FlyingCamera::update().
void VehicleCamera::update(float elapsed)
{
    glitch::core::CMatrix4<float> transformation;
    transformation[13] = -g_lookAtDepth;
    transformation[14] = g_lookAtHeight;
    lookAtNode->node->setRelativeTransformation(transformation);
    target->sceneNode.get()->updateAbsolutePosition(true);

    if ((target->getSpeed() == 0.0f && target->unknown_364 && !unknown_6d)
        || (CHudManager::getInstance()->cameraControl->active && !unknown_6c
            && GameObjectManager::sGom.metatypes[target->metatype].type != 7)) {
        direction = subtract(getPosition(), lookAtNode->getPosition());
        direction.normalize();
        unknown_6d = true;
        unknown_6c = true;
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
        unknown_58 = lookAtNode->getPosition().Z;
        Vector3 flat(direction.X, direction.Y, 0.0f);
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
        const Vector3 forward(0.0f, 1.0f, 0.0f);
        cosine = clampValue(flat.X * forward.X + flat.Y * forward.Y + flat.Z * forward.Z, -1.0f, 1.0f);
        float horizontal = static_cast<float>(acos(cosine) * degreesPerRadian);
        if (forward.X * flat.Y - forward.Y * flat.X + 0.0f < 0.0f)
            horizontal = -horizontal;
        Vector3 rotated(0.0f, 1.0f, 0.0f);
        rotated.rotateYZBy(vertical, Vector3());
        horizontal -= yaw;
        rotated.rotateXYBy(horizontal, Vector3());
        rotated.normalize();
        yaw = 0.0f;
        pitch = 0.0f;
        direction = rotated;
        const Vector3 scaled(g_cameraDistance * rotated.X, g_cameraDistance * rotated.Y, g_cameraDistance * rotated.Z);
        g_cameraElevation = scaled.Z;
        const Vector3 &center = lookAtNode->getPosition();
        position = Vector3(scaled.X + center.X, scaled.Y + center.Y, scaled.Z + center.Z);
        vehicle->setWeaponDestinationVector(direction, elapsed, false);
    } else {
        // The comparison goes through the pointer's conversion for tests, as retail's block order shows.
        if (!target || target->sceneNode == 0)
            return;
        const int velocityDirection = static_cast<Vehicle *>(target)->getVelDirec();
        const float speed = target->getSpeed();
        const Vector3 facing = getFacing();
        const Vector3 &right = target->GetRight();
        const float side = right.dotProduct(facing);
        const float ahead = target->GetFront().dotProduct(facing);
        Vector3 away = position - lookAtNode->getPosition();
        away.Z = 0.0f;
        if ((velocityDirection == 1 && ahead < 0.0f) || (velocityDirection == 3 && ahead > 0.0f)) {
            Vector3 front = lookAtNode->getFront();
            front.Z = 0.0f;
            const float cosine = away.dotProduct(front) / (away.getLength() * front.getLength());
            float angle = acos(clamp(cosine, -1.0f, 1.0f));
            const bool isRight = side > 0.0f;
            if (!isRight)
                angle = -angle;
            float turn = 0.0f;
            if (velocityDirection == 1)
                turn = ahead * -5.0f;
            else if (velocityDirection == 3)
                turn = ahead * -5.0f;
            turn = turn * speed * elapsed * (isRight ? -1.0f : 1.0f);
            const float turned = turn + angle * static_cast<float>(DEGREES);
            if ((velocityDirection == 1
                 && (ahead < 0.0f || (angle > 0.0f && turned > 0.0f) || (angle < 0.0f && turned < 0.0f)))
                || (velocityDirection == 3 && turned < 180.0f && turned > -180.0f))
                away.rotateXYBy(-turn, Vector3(0.0f, 0.0f, 0.0f));
        }
        const float distance = g_cameraDistance;
        const float elevation = position.Z - unknown_58;
        g_cameraElevation = elevation;
        unknown_58 = lookAtNode->getPosition().Z;
        const float length = sqrt(distance * distance - elevation * elevation);
        away.normalize();
        offset = away * length + Vector3(0.0f, 0.0f, elevation);
        const Vector3 destination = lookAtNode->getPosition() + offset;
        setPosition(destination);
        Vehicle *vehicle = static_cast<Vehicle *>(target);
        direction = getPosition() - lookAtNode->getPosition();
        direction.normalize();
        vehicle->setWeaponDestinationVector(direction, elapsed, false);
    }
}
