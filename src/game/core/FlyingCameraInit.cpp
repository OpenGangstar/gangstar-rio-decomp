// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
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
    intrusive_ptr(T *pointer);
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
    vector3d(T x, T y, T z, bool) { Z = z; X = x; Y = y; }
    vector3d(const vector3d &other) : X(other.X), Y(other.Y), Z(other.Z) {}

    vector3d &operator=(const vector3d &other)
    {
        X = other.X;
        Y = other.Y;
        Z = other.Z;
        return *this;
    }
    vector3d operator+(const vector3d &other) const { return vector3d(X + other.X, Y + other.Y, Z + other.Z, true); }
    vector3d operator-(const vector3d &other) const { vector3d r(*this); r.X -= other.X; r.Y -= other.Y; r.Z -= other.Z; return r; }
    T dotProduct(const vector3d &other) const { return X * other.X + Y * other.Y + Z * other.Z; }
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
    void rotateXYBy(double degrees, const vector3d &center);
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
inline void intrusive_ptr_add_ref(const IReferenceCounted *object) { __sync_fetch_and_add(const_cast<int *>(&object->referenceCount), 1); }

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
    virtual float getSpeed() const;
    virtual bool slot_a4() const;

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

extern float g_cameraDistance;
extern float g_cameraElevation;
extern float g_lookAtHeight;
extern float g_lookAtDepth;
extern float g_maxCameraAngle;
extern float g_minCameraAngle;

class FlyingCamera : public Camera {
public:
    FlyingCamera(LevelObject *target, LookAt *lookAt);
    virtual ~FlyingCamera();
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

// FlyingCamera::init: the same code as VehicleCamera::init (VehicleCameraInit.cpp), from which this file was adapted.
// Attaches the node that the camera looks at to the vehicle, and places the camera behind the vehicle.
void FlyingCamera::init(LevelObject *object, int)
{
    Camera::init(object, 0);
    LevelObject *vehicle = target;
    entered = false;
    unknown_6c = false;
    unknown_6d = false;
    if (vehicle && vehicle->sceneNode) {
        g_cameraDistance = static_cast<float>(vehicle->cameraDistance);
        glitch::core::CMatrix4<float> transformation;
        transformation[13] = static_cast<float>(-vehicle->lookAtDepth);
        transformation[14] = static_cast<float>(vehicle->lookAtHeight);
        g_lookAtDepth = -transformation[13];
        g_lookAtHeight = transformation[14];
        lookAtNode->node->setRelativeTransformation(transformation);
        vehicle->sceneNode.get()->addChild(lookAtNode->node);
        target->sceneNode.get()->updateAbsolutePosition(true);
        unknown_58 = lookAtNode->getPosition().Z;

        const float distance = static_cast<float>(vehicle->cameraDistance);
        const float elevation = static_cast<float>(vehicle->cameraElevation);
        g_cameraElevation = elevation;
        const float length = sqrt(distance * distance - elevation * elevation);
        Vector3 front = lookAtNode->getFront();
        front.Z = 0.0f;
        front.normalize();
        offset = front * length + Vector3(0.0f, 0.0f, elevation);
        setPosition(lookAtNode->getPosition() + offset);
        direction = getPosition() - lookAtNode->getPosition();
        direction.normalize();
    }
    unknown_48 = 0.0f;
}
