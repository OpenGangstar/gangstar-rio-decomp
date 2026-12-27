#ifndef RIO_CORE_CAMERA_MANAGER_H
#define RIO_CORE_CAMERA_MANAGER_H

// Partial layouts adapted from gangstar-mv-decomp and gangstar-wch-decomp. The order of the
// virtual functions follows the retail vtables.

#include <stddef.h>

extern "C" float sqrtf(float value);

void *CustomAlloc(size_t size, const char *file, int line, int category);
void operator delete(void *memory) throw();

inline void *operator new(size_t size, const char *file, int line, int category)
{
    return CustomAlloc(size, file, line, category);
}

namespace glitch {

class IReferenceCountedBase {
public:
    mutable int references;
};

void intrusive_ptr_add_ref(const IReferenceCountedBase *object);

class IReferenceCounted : public IReferenceCountedBase {
public:
    virtual ~IReferenceCounted();
    virtual void onDelete();
};

void intrusive_ptr_release(const IReferenceCounted *object);

}

namespace boost {

template <typename T>
class intrusive_ptr {
public:
    intrusive_ptr(T *pointer) : px(pointer)
    {
        if (px)
            intrusive_ptr_add_ref(px);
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

namespace core {

template <typename T>
class vector3d {
public:
    vector3d() {}
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    vector3d(const vector3d<T> &other) : X(other.X), Y(other.Y), Z(other.Z) {}
    vector3d<T> &operator=(const vector3d<T> &other)
    {
        X = other.X;
        Y = other.Y;
        Z = other.Z;
        return *this;
    }
    vector3d<T> &operator-=(const vector3d<T> &other)
    {
        X -= other.X;
        Y -= other.Y;
        Z -= other.Z;
        return *this;
    }
    vector3d<T> &operator+=(const vector3d<T> &other) { X += other.X; Y += other.Y; Z += other.Z; return *this; }
    vector3d<T> operator+(const vector3d<T> &other) const { vector3d<T> result(*this); result += other; return result; }
    vector3d<T> operator-(const vector3d<T> &other) const { vector3d<T> result(*this); result -= other; return result; }
    vector3d<T> &operator*=(T scale) { X *= scale; Y *= scale; Z *= scale; return *this; }
    vector3d<T> operator*(T scale) const { return vector3d<T>(*this) *= scale; }
    vector3d<T> &normalize();
    void rotateXYBy(double degrees, const vector3d<T> &center);

    T X;
    T Y;
    T Z;
};

typedef vector3d<float> vector3df;

class quaternion {
public:
    quaternion() : X(0.0f), Y(0.0f), Z(0.0f), W(1.0f) {}
    quaternion &fromAngleAxis(float angle, const vector3d<float> &axis);
    vector3d<float> operator*(const vector3d<float> &vector) const;

    float X;
    float Y;
    float Z;
    float W;
};

template <typename T>
class CMatrix4;
template <typename T>
class aabbox3d;

}

namespace io {
class IAttributes;
struct SAttributeReadWriteOptions;
}

namespace video {
class IVideoDriver;
}

namespace scene {

class CSceneManager;
class ICullingDataConsumer;
class ISceneNode;
class ISceneNodeAnimator;
class ITriangleSelector;
class SRenderTree;
enum E_CULLING_TYPE { EAC_OFF };

class ISceneNode : public virtual IReferenceCounted {
public:
    virtual void serializeAttributes(io::IAttributes*, io::SAttributeReadWriteOptions*) const;
    virtual void deserializeAttributes(io::IAttributes*, io::SAttributeReadWriteOptions*);
    virtual ~ISceneNode();
    virtual void onRegisterSceneNode(void const*);
    virtual void onRegisterSceneNodeCompile(void const*);
    virtual void onAnimate(float);
    virtual void onAnimate(unsigned int);
    virtual void onUpdateTime(float);
    virtual void onUpdateTime(unsigned int);
    virtual void unknown_slot_28();
    virtual void renderCompile(void*);
    virtual void getRenderTree(SRenderTree*);
    virtual void getRenderVertexCount(void*) const;
    virtual const char *getName() const;
    virtual void setName(char const*);
    virtual void setNameString(const void *name); // overload of setName taking a string
    virtual void unknown_slot_44();
    virtual void getTransformedBoundingBox() const;
    virtual void getTransformedBoundingBox(void const*, core::aabbox3d<float>&) const;
    virtual const core::CMatrix4<float> &getAbsoluteTransformation() const;
    virtual void setVisible(bool);
    virtual bool isVisible(void const*) const;
    virtual void getCullingData(ICullingDataConsumer&);
    virtual int getID() const;
    virtual void setID(int);
    virtual void getUID() const;
    virtual void getScopeID() const;
    virtual void addChild(boost::intrusive_ptr<ISceneNode> const&);
    virtual void removeChild(boost::intrusive_ptr<ISceneNode> const&);
    virtual void removeAll();
    virtual void remove();
    virtual void addAnimator(boost::intrusive_ptr<ISceneNodeAnimator> const&);
    virtual void removeAnimator(boost::intrusive_ptr<ISceneNodeAnimator> const&);
    virtual void removeAnimators();
    virtual void getMaterial(unsigned int) const;
    virtual void getMaterialCount() const;
    virtual const core::vector3d<float> &getScale() const;
    virtual void setScale(core::vector3d<float> const&);
    virtual const core::quaternion &getRotation() const;
    virtual void setRotation(core::quaternion const&);
    virtual const core::vector3d<float> &getPosition() const;
    virtual void setPosition(core::vector3d<float> const&);
    virtual void setAutomaticCulling(void const*, E_CULLING_TYPE);
    virtual void getAutomaticCulling(void const*) const;
    virtual void getUserProperty() const;
    virtual void getUserPropertyStr() const;
    virtual void setTriangleSelector(boost::intrusive_ptr<ITriangleSelector> const&);
    virtual void updateAbsolutePositionInternal();
    virtual void getType() const;
    virtual void unknown_slot_c8();
    virtual void setCameraOffset(float);
    virtual void getCameraOffset() const;
    virtual void setRenderingLayer(int);
    virtual void getRenderingLayer() const;
    virtual void resetTransform(bool);
    virtual void setAsShadowCaster(bool);
    virtual void onDelete();
    virtual void setSceneManager(CSceneManager*);
    virtual void onVisibilityChange(bool);
    virtual void onChangedSceneManager();

    void updateAbsolutePosition(bool recursive);
};

class ICameraSceneNode : public ISceneNode {
public:
    virtual void unknown_slot_f4();
    virtual void unknown_slot_f8();
    virtual void unknown_slot_fc();
    virtual void setTarget(const core::vector3df &target);
    virtual const core::vector3df &getTarget() const;
    virtual void unknown_slot_108();
    virtual void setUpVector(const core::vector3df &up);
    virtual void unknown_slot_110();
    virtual void unknown_slot_114();
    virtual void unknown_slot_118();
    virtual void unknown_slot_11c();
    virtual float getFOV() const;
    virtual void unknown_slot_124();
    virtual void setNearValue(float value);
    virtual void setFarValue(float value);
    virtual void unknown_slot_130();
    virtual void setFOV(float fov);
};

class CEmptySceneNode : public ISceneNode {
public:
    explicit CEmptySceneNode(int id);

private:
    unsigned char unknown_04[284];
};

class CSceneManager {
public:
    virtual void unknown_slot_00();
    virtual void unknown_slot_04();
    virtual void unknown_slot_08();
    virtual void unknown_slot_0c();
    virtual void unknown_slot_10();
    virtual void unknown_slot_14();
    virtual void unknown_slot_18();
    virtual void unknown_slot_1c();
    virtual void unknown_slot_20();
    virtual void unknown_slot_24();
    virtual void unknown_slot_28();
    virtual void unknown_slot_2c();
    virtual void unknown_slot_30();
    virtual void unknown_slot_34();
    virtual void unknown_slot_38();
    virtual void unknown_slot_3c();
    virtual void unknown_slot_40();
    virtual void unknown_slot_44();
    virtual void unknown_slot_48();
    virtual void unknown_slot_4c();
    virtual void unknown_slot_50();
    virtual void unknown_slot_54();
    virtual void unknown_slot_58();
    virtual void unknown_slot_5c();
    virtual boost::intrusive_ptr<ICameraSceneNode> addCameraSceneNode(const char *name, ISceneNode *parent);

    void setActiveCamera(const boost::intrusive_ptr<ICameraSceneNode> &camera);

    unsigned char unknown_04[212];
    ICameraSceneNode *activeCamera;
};

}

namespace video {

class SColor {
public:
    SColor(unsigned int alpha, unsigned int red, unsigned int green, unsigned int blue)
    {
        r = red;
        g = green;
        b = blue;
        a = alpha;
    }

    union {
        struct {
            unsigned char r;
            unsigned char g;
            unsigned char b;
            unsigned char a;
        };
        unsigned int value;
    };
};

}
}

typedef glitch::core::vector3df vector3df;

struct ObjectInfo {
    enum {
        FLAG_CHARACTER = 2 // Name inferred.
    };

    unsigned char unknown_00[16];
    int type;
    unsigned long long flags;
};

class b2Fixture;

class LevelObject {
public:
    virtual void unknown_slot_00();
    virtual void unknown_slot_04();
    virtual void unknown_slot_08();
    virtual void unknown_slot_0c();
    virtual void unknown_slot_10();
    virtual void unknown_slot_14();
    virtual void unknown_slot_18();
    virtual void unknown_slot_1c();
    virtual void unknown_slot_20();
    virtual void unknown_slot_24();
    virtual void unknown_slot_28();
    virtual void unknown_slot_2c();
    virtual void unknown_slot_30();
    virtual void unknown_slot_34();
    virtual void unknown_slot_38();
    virtual void unknown_slot_3c();
    virtual void unknown_slot_40();
    virtual void unknown_slot_44();
    virtual void unknown_slot_48();
    virtual void unknown_slot_4c();
    virtual void unknown_slot_50();
    virtual void unknown_slot_54();
    virtual void unknown_slot_58();
    virtual void unknown_slot_5c();
    virtual void unknown_slot_60();
    virtual void unknown_slot_64();
    virtual void unknown_slot_68();
    virtual vector3df GetPosition() const;

    // Names of the parameters are inferred.
    bool TestRay(const vector3df &start, const vector3df &direction, bool unknown_1, bool unknown_2, bool unknown_3,
                 bool unknown_4, vector3df *hitPosition, vector3df *hitNormal, b2Fixture **fixture, int *material);
    bool isCharacter() const { return (info->flags & ObjectInfo::FLAG_CHARACTER) != 0; }

    unsigned char unknown_04[72];
    ObjectInfo *info;
    unsigned char unknown_50[28];
};

class Device {
public:
    unsigned char unknown_00[24];
    glitch::scene::CSceneManager *sceneManager;
};

class Application {
public:
    static Application *GetInstance() { return s_application; }

    static Application *s_application;

    unsigned char unknown_00[96956];
    Device *device;
};

class World {
public:
    glitch::scene::ISceneNode *GetObjectRoot();

    static World sWorld;
};

class GS3DStuff {
public:
    static void draw3DLineBuffered(const vector3df &start, const vector3df &end, glitch::video::SColor color);
};

class Player : public LevelObject {
public:
    static Player *s_player;

    unsigned char unknown_6c[1316 - 108];
    float unknown_524; // Meaning unknown.
    float unknown_528; // Meaning unknown.
};

class HudScreen {
public:
    void resetTouch();

    unsigned char unknown_00[106];
    bool freeLookPressed;
};

class CHudManager {
public:
    static CHudManager *getInstance();

    unsigned char unknown_00[188];
    HudScreen *screen;
};

// Members of a character that the transitions look at.
class Character : public LevelObject {
public:
    enum {
        TYPE_CHARACTER = 13
    };

    enum {
        STATE_IN_VEHICLE = 0x100 // Meaning inferred.
    };

    bool hasState(unsigned long long state) const { return (stateFlags & state) == state; }
    bool hasUnknownState() const { return (stateFlags & 1) != 0; }
    bool isInAVehicle() const { return vehicle && hasState(STATE_IN_VEHICLE); }

    unsigned char unknown_6c[2180 - 108];
    LevelObject *vehicle;
    unsigned char unknown_888[48];
    unsigned long long stateFlags;
    unsigned char unknown_8c0[2484 - 2240];
    bool unknown_9b4; // Meaning unknown.
};

class Camera {
public:
    // Scene node that follows the camera's point of interest.
    class LookAt {
    public:
        LookAt()
            : node(new ("../../sources/Game/Camera/Camera.h", 18, 1) glitch::scene::CEmptySceneNode(0)) {}
        void remove() { node->remove(); }

    private:
        glitch::scene::ISceneNode *node;
    };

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
    virtual void goToSide(bool left);
    virtual void lookAt(LevelObject *object);
    virtual void onShoot();

    void setPosition(const vector3df &value);
    void setLookAt(const vector3df &value);
    static void clean();
    float getHeight(vector3df point) const;

    LevelObject *target;
    vector3df position;
    vector3df lookAtPosition;
    bool entered;
    unsigned char unknown_24[36];
};

class FollowCamera : public Camera {
public:
    enum eFollowMode {
        FOLLOW_MODE_0
    };

    FollowCamera(Character *target, Camera::LookAt *lookAt);
    virtual ~FollowCamera();
    virtual void init(LevelObject *object, int mode);
    virtual void update(float elapsed);
    virtual void debug(glitch::video::IVideoDriver *driver);
    void goBehind(LevelObject *object);
    void setFollowMode(eFollowMode mode);
    void setClimbingMode(bool climbing);

private:
    unsigned char unknown_48[40];
};

class VehicleCamera : public Camera {
public:
    VehicleCamera(LevelObject *target, Camera::LookAt *lookAt);
    virtual ~VehicleCamera();
    virtual void init(LevelObject *object, int mode);
    virtual void update(float elapsed);
    virtual void debug(glitch::video::IVideoDriver *driver);

private:
    unsigned char unknown_48[44];
};

class FlyingCamera : public Camera {
public:
    FlyingCamera(LevelObject *target, Camera::LookAt *lookAt);
    virtual ~FlyingCamera();
    virtual void init(LevelObject *object, int mode);
    virtual void update(float elapsed);
    virtual void debug(glitch::video::IVideoDriver *driver);

private:
    unsigned char unknown_48[44];
};

class JetpackingCamera : public Camera {
public:
    JetpackingCamera(LevelObject *target, Camera::LookAt *lookAt);
    virtual ~JetpackingCamera();
    virtual void init(LevelObject *object, int mode);
    virtual void update(float elapsed);
    virtual void debug(glitch::video::IVideoDriver *driver);

private:
    unsigned char unknown_48[48];
};

class FPSCamera : public Camera {
public:
    FPSCamera();
    virtual ~FPSCamera();
    virtual void init(LevelObject *object, int mode);
    virtual void update(float elapsed);
    virtual void debug(glitch::video::IVideoDriver *driver);

private:
    unsigned char unknown_48[52];
};

class DebugCamera : public Camera {
public:
    DebugCamera();
    virtual ~DebugCamera();
    virtual void init(LevelObject *object, int mode);
    virtual void update(float elapsed);
    virtual void debug(glitch::video::IVideoDriver *driver);

private:
    unsigned char unknown_48[44];
};

// The base class Transformation at +72 is not modelled.
class CinematicCamera : public Camera {
public:
    explicit CinematicCamera(bool unknown);
    virtual ~CinematicCamera();
    virtual void init(LevelObject *object, int mode);
    virtual void update(float elapsed);
    virtual void debug(glitch::video::IVideoDriver *driver);
    void setCameraNode(glitch::scene::ICameraSceneNode *node);

    unsigned char unknown_48[184];
    glitch::scene::ICameraSceneNode *cameraNode;
};

template <class T>
class AnimatableType {
public:
    AnimatableType()
        : start(0.0f, 0.0f, 0.0f), end(0.0f, 0.0f, 0.0f), current(0.0f, 0.0f, 0.0f), interpolationMode(0),
          interpolate(true)
    {
    }

    void update(float elapsed);

    void begin(T from, T to, float time)
    {
        start = from;
        current = from;
        end = to;
        progress = 0.0f;
        interpolationMode = 1;
        duration = time;
        interpolate = true;
    }

    bool isFinished() const { return progress >= 1.0f; }

    void begin(T from, T to)
    {
        start = from;
        current = from;
        progress = 0.0f;
        interpolationMode = 1;
        interpolate = true;
        end = to;
    }

    T start;
    T end;
    T current;
    float progress;
    int interpolationMode;
    bool interpolate;
    float duration;
};

extern bool gDisableCameraSwitch;

class CameraManager {
public:
    CameraManager(float nearValue, float farValue, float fov, LevelObject *target);
    ~CameraManager();

    static CameraManager *getInstance();
    static void clean();

    void addFov(int milliseconds, int limit, float scale);
    void subFov(int milliseconds, int limit, float scale);
    void setTarget(LevelObject *target);
    LevelObject *getTarget() const;
    void setFOV(float degrees);
    float getFOV() const;
    void zoom(float amount, float duration);
    void resetZoom(float duration);
    const vector3df &getPosition() const;
    void setPosition(const vector3df &position);
    vector3df getLookAt() const;
    void setLookAt(const vector3df &lookAt);
    bool isActiveCamera(int type) const;
    DebugCamera *getDebugCamera();
    bool hasEntered() const;
    void updateUpVector(float angle);
    void enterMode(int newMode, LevelObject *target, float transition, int flags);
    void goBehind(LevelObject *object);
    void goToSide(bool left);
    bool canStart(const AnimatableType<vector3df> &transition) const { return !inTransition || transition.isFinished(); }
    bool isFollowMode() const { return mode == 7 || (unsigned int)mode <= 2; }
    void update(float elapsed);
    void startPositionTransition(vector3df target, float duration);
    void startLookAtTransition(vector3df target, float duration);
    void updateFreeLook(int milliseconds);
    void setCinematicCameraNode(glitch::scene::ICameraSceneNode *node);
    void debug(glitch::video::IVideoDriver *driver);
    glitch::scene::ICameraSceneNode *getCamera() const;
    void setFollowMode(FollowCamera::eFollowMode mode);
    void setClimbingMode(bool climbing);

    static CameraManager *s_instance;

private:
    bool unknown_00;
    glitch::scene::ICameraSceneNode *sceneCamera;
    int mode;
    FollowCamera *followCamera;
    VehicleCamera *vehicleCamera;
    FlyingCamera *flyingCamera;
    JetpackingCamera *jetpackingCamera;
    Camera *currentCamera;
    FPSCamera *fpsCamera;
    DebugCamera *debugCamera;
    Camera *camera_28; // Mode 3; nothing in retail sets it here.
    CinematicCamera *cinematicCamera;
    Camera::LookAt lookAtNode;
    bool freeLook;
    bool inTransition;
    bool modeChanged;
    bool unknown_37;
    AnimatableType<vector3df> positionTransition;
    AnimatableType<vector3df> lookAtTransition;
    float upAngle;       // Meaning inferred.
    float targetUpAngle; // Meaning inferred.
    float unknown_a8;
};

#endif
