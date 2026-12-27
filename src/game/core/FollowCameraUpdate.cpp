// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// FollowCamera::update, apart from FollowCamera.cpp, which defines different versions of the inline helpers.
//
// The camera behind the player. Adapted from gangstar-mv-decomp src/game/core/FollowCamera.cpp; Rio
// turns the camera around a separate look-at node.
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
extern "C" double sqrt(double value);
extern "C" double acos(double value);

extern "C" void __assert2(const char *file, int line, const char *function, const char *expression);

void *CustomAlloc(unsigned int size, const char *file, int line, int type);

inline void *operator new(unsigned int size, const char *file, int line, int type)
{
    return CustomAlloc(size, file, line, type);
}

namespace std {
template <class T> struct char_traits;
template <class T, class Traits, class Allocator> class basic_string;
}

namespace boost {
template <class T> class intrusive_ptr {
public:
    intrusive_ptr(T *pointer);
    ~intrusive_ptr()
    {
        if (px)
            intrusive_ptr_release(px);
    }
    T *operator->() const
    {
        if (!px)
            __assert2("../../lib/glitch/include/boost/smart_ptr/intrusive_ptr.hpp", 166, __PRETTY_FUNCTION__,
                      "px != 0");
        return px;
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
    vector3d operator-() const;
    vector3d operator+(const vector3d &other) const;
    vector3d operator-(const vector3d &other) const;
    vector3d operator*(T scale) const { return vector3d(X * scale, Y * scale, Z * scale); }
    vector3d &operator*=(T scale)
    {
        X *= scale;
        Y *= scale;
        Z *= scale;
        return *this;
    }
    T getLength() const;
    vector3d &normalize();
    // The name does not show the return type; retail schedules the call as one that returns a value.
    vector3d &rotateXYBy(double degrees, const vector3d &center);
    void rotateYZBy(double degrees, const vector3d &center);

    T X, Y, Z;
};

template <class T> class CMatrix4 {
public:
    CMatrix4() : definitelyIdentityMatrix(false) { makeIdentity(); }
    CMatrix4 &makeIdentity();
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

class IReferenceCounted {
public:
    virtual ~IReferenceCounted() {}
    virtual void onDelete();

    int referenceCount;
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

extern template glitch::scene::ISceneNode *boost::intrusive_ptr<glitch::scene::ISceneNode>::operator->() const;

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
    virtual bool IsVisible() const;
    virtual Vector3 GetPosition() const;
    virtual void GetRotation() const;
    virtual Vector3 GetRight() const;
    virtual Vector3 GetFront() const;

    unsigned char unknown_04[32];
    glitch::scene::ISceneNode *sceneNode;
};

class CharacterAnimator {
public:
    bool isCurrentMainAnimation(int animation) const;
};

// The part of a character's definition that this file reads.
struct CharacterFlags {
    enum { PLAYABLE = 2 }; // The name is a guess.

    unsigned char unknown_00[24];
    unsigned long long flags;
};

// Only the fields that the camera uses.
class Character : public LevelObject {
public:
    virtual void unknown_78();
    virtual void unknown_7c();
    virtual void unknown_80();
    virtual void unknown_84();
    virtual void unknown_88();
    virtual void unknown_8c();
    virtual void unknown_90();
    virtual void unknown_94();
    virtual void unknown_98();
    virtual void unknown_9c();
    virtual void unknown_a0();
    virtual void unknown_a4();
    virtual void unknown_a8();
    virtual void unknown_ac();
    virtual void unknown_b0();
    virtual void unknown_b4();
    virtual void unknown_b8();
    virtual void unknown_bc();
    virtual void unknown_c0();
    virtual void unknown_c4();
    virtual void unknown_c8();
    virtual void unknown_cc();
    virtual void unknown_d0();
    virtual void unknown_d4();
    virtual void unknown_d8();
    virtual void show(bool visible);

    bool isPlayable() const { return (definition->flags & CharacterFlags::PLAYABLE) != 0; }
    bool hasState(unsigned long long state) const { return (states & state) == state; }

    unsigned char unknown_028[36];
    const CharacterFlags *definition;
    unsigned char unknown_050[28];
    CharacterAnimator animator;
    unsigned char unknown_06d[1257];
    bool coverFacingLeft;
    bool followed; // Set by FollowCamera::enter().
    unsigned char unknown_558[28];
    Vector3 coverNormal;
    unsigned char unknown_580[164];
    bool unknown_624;
    unsigned char unknown_625[659];
    unsigned long long states;
    unsigned char unknown_8c0[160];
    LevelObject *lockTarget;
    unsigned char unknown_964[80];
    bool locked;
};

class Player : public Character {
public:
    static Player *s_player;
};

struct PhysicAttributes {
    unsigned char unknown_00[148];
    const int *unknown_94;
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

class CameraManager {
public:
    static CameraManager *getInstance();

    unsigned char unknown_00[92];
    float unknown_5c;
};

class Camera {
public:
    class LookAt {
    public:
        Vector3 getPosition() const;
        Vector3 getRight() const;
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
    const PhysicAttributes *getPhysicAttr() const;

protected:
    Character *target;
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

extern float g_cameraDistance;
extern float g_cameraElevation;
extern float g_lookAtHeight;
extern float g_lookAtDepth;
extern float g_maxCameraAngle;
extern float g_minCameraAngle;
extern int IsFlyBefore;

class FollowCamera : public Camera {
public:
    enum eCamDirection { BEHIND, FRONT, LEFT, RIGHT, COVER, COVER_SIDE };
    enum eFollowMode { FOLLOW_NORMAL, FOLLOW_CLOSE };

    FollowCamera(Character *target, LookAt *lookAt);
    virtual ~FollowCamera();
    virtual Vector3 getLookAt() const;
    virtual void init(LevelObject *object, int unknown);
    virtual void update(float elapsed);
    virtual void enter();
    virtual void debug(glitch::video::IVideoDriver *driver);

    void _init(LevelObject *object, eCamDirection direction);
    void goBehind(LevelObject *object);
    void setFollowMode(eFollowMode mode);
    void setGlobals(eFollowMode mode);
    void setClimbingMode(bool climb);

private:
    bool unknown_48;
    float lookAtZ;
    bool resetNeeded; // The target was not visible; update() starts again.
    Vector3 offset;   // From the look-at node, normalized.
    float distance;
    eFollowMode followMode;
    float climbingHeight;
    bool climbing;
};

// The same as operator-, which retail calls in update() and expands elsewhere.
static inline Vector3 subtract(const Vector3 &left, const Vector3 &right)
{
    Vector3 result(left);
    result.X -= right.X;
    result.Y -= right.Y;
    result.Z -= right.Z;
    return result;
}

// The same as operator+.
static inline Vector3 add(const Vector3 &left, const Vector3 &right)
{
    Vector3 result(left);
    result.X += right.X;
    result.Y += right.Y;
    result.Z += right.Z;
    return result;
}

static inline float horizontalDistance()
{
    return static_cast<float>(sqrt(static_cast<double>(g_cameraDistance) * g_cameraDistance
                                   - static_cast<double>(g_cameraElevation) * g_cameraElevation));
}

static inline float clampValue(float value, float low, float high)
{
    if (value > high)
        return high;
    if (value < low)
        return low;
    return value;
}

void FollowCamera::update(float)
{
    if (!target->IsVisible()) {
        resetNeeded = true;
        return;
    }
    if (resetNeeded) {
        _init(target, BEHIND);
        resetNeeded = false;
    }
    if (!entered && !target->IsVisible() && CameraManager::getInstance()->unknown_5c >= 0.25f)
        target->show(false);
    if (!target)
        return;
    glitch::core::CMatrix4<float> transformation;
    transformation[13] = -g_lookAtDepth;
    transformation[14] = g_lookAtHeight;
    lookAtNode->node->setRelativeTransformation(transformation);
    target->sceneNode->updateAbsolutePosition(true);
    if (CHudManager::getInstance()->cameraControl->active) {
        const double degreesPerRadian = 57.2957763671875;
        lookAtZ = lookAtNode->getPosition().Z;
        Vector3 flat(offset.X, offset.Y, 0.0f);
        flat.normalize();
        float cosine = clampValue(offset.X * flat.X + offset.Y * flat.Y + offset.Z * flat.Z, -1.0f, 1.0f);
        float vertical = static_cast<float>(acos(cosine) * degreesPerRadian);
        if (offset.Z < 0.0f)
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
        offset = rotated;
        const Vector3 scaled(distance * rotated.X, distance * rotated.Y, distance * rotated.Z);
        g_cameraElevation = scaled.Z;
        const Vector3 &center = lookAtNode->getPosition();
        position = Vector3(scaled.X + center.X, scaled.Y + center.Y, scaled.Z + center.Z);
    } else {
        if (*getPhysicAttr()->unknown_94 == -1)
            _init(target, BEHIND);
        Vector3 direction;
        if (target->isPlayable() && target->locked && target->lockTarget) {
            direction = lookAtNode->getPosition() - target->lockTarget->GetPosition();
        } else {
            direction = getPosition() - lookAtNode->getPosition();
        }
        direction.Z = 0.0f;
        direction.normalize();
        const float elevation = g_cameraElevation;
        const float back = horizontalDistance();
        Vector3 newPosition = add(lookAtNode->getPosition(), direction * back);
        newPosition.Z += elevation;
        setPosition(newPosition);
        lookAtZ = lookAtNode->getPosition().Z;
        offset = subtract(getPosition(), lookAtNode->getPosition());
        distance = offset.getLength();
        offset.normalize();
    }
}
