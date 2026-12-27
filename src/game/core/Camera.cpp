// FLAGS: -O3 -fno-strict-aliasing
// Adapted from gangstar-mv-decomp src/game/core/Camera.cpp.
extern "C" {
void __assert2(const char *file, int line, const char *function, const char *expression);
float sqrtf(float value);
}

void *CustomAlloc(unsigned int size, const char *file, int line, int flags);

inline void *operator new(unsigned int size, const char *file, int line)
{
    return CustomAlloc(size, file, line, 1);
}

namespace boost {
template <class T> class intrusive_ptr {
public:
    T *operator->() const
    {
        if (!(px != 0))
            __assert2("../../lib/glitch/include/boost/smart_ptr/intrusive_ptr.hpp", 166, __PRETTY_FUNCTION__,
                      "px != 0");
        return px;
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
    vector3d &operator-=(const vector3d &other)
    {
        X -= other.X;
        Y -= other.Y;
        Z -= other.Z;
        return *this;
    }
    vector3d &normalize()
    {
        T length = X * X + Y * Y + Z * Z;
        if (length == T(0))
            return *this;
        length = T(1) / sqrtf(length);
        X *= length;
        Y *= length;
        Z *= length;
        return *this;
    }

    T X, Y, Z;
};

template <class T> class CMatrix4 {
public:
    CMatrix4(const CMatrix4 &other);
    const T &operator[](int index) const { return M[index]; }

private:
    T M[16];
    bool definitelyIdentityMatrix;
};
}
namespace scene {
class ISceneNode {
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
    virtual const core::CMatrix4<float> &getRelativeTransformation() const;
};
}
namespace video {
class IRenderTarget {
public:
    int getWidth() const { return right - left; }
    int getHeight() const { return bottom - top; }

private:
    unsigned char unknown_00[20];
    int left;
    int top;
    int right;
    int bottom;
};

class IVideoDriver {
public:
    const boost::intrusive_ptr<IRenderTarget> &getCurrentRenderTarget() const { return renderTargetsEnd[-1]; }

private:
    unsigned char unknown_00[180];
    boost::intrusive_ptr<IRenderTarget> *renderTargetsEnd;
};
}
}

typedef glitch::core::vector3d<float> vector3df;

glitch::video::IVideoDriver *GetVideoDriver();

class b2Body;
class b2Joint;

class b2World {
public:
    void DestroyBody(b2Body *body);
    void DestroyJoint(b2Joint *joint);
};

class PhysicInfo {
public:
    bool IsCurrentMaterialID(int id);
};

class PhysicAttributes {
public:
    PhysicAttributes(int type, b2Body *body, bool dynamic);
    ~PhysicAttributes();
    void SetIsOnGround(int unknown_1, bool onGround);
    void SetPhysicInfo(const PhysicAttributes &other, int unknown_1, int unknown_2);
    float GetHeight(const vector3df &position, float range, int flags, float unknown_1);

    static b2World *s_world;

    unsigned char unknown_00[148];
    PhysicInfo *info;
    unsigned char unknown_98[8];
};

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

    unsigned char unknown_04[40];
    PhysicAttributes *physicAttributes;
};

extern float g_cameraDistance;
extern float g_cameraElevation;
extern bool g_invertHorizontal;
extern bool g_invertVertical;
extern float g_horizontalFactor;
extern float g_verticalFactor;

class Camera {
public:
    // Scene node that follows the camera's point of interest.
    class LookAt {
    public:
        vector3df getPosition() const;
        vector3df getRight() const;
        vector3df getFront() const;

    private:
        glitch::scene::ISceneNode *node;
    };

    Camera(LookAt *lookAt);
    virtual ~Camera();
    virtual const vector3df &getPosition() const;
    virtual vector3df getLookAt() const;
    virtual bool isOnWater() const;
    virtual void init(LevelObject *object, int mode) = 0;
    virtual void update(float elapsed) = 0;
    __attribute__((used)) virtual void enter() {}
    __attribute__((used)) virtual void exit() {}
    virtual vector3df getFacing() const;
    virtual void updateAngles(int x, int y);
    virtual void debug(glitch::video::IVideoDriver *driver) = 0;
    virtual void zoom(float distance);
    virtual void resetZoom();
    __attribute__((used)) virtual void goToSide(bool) {}
    __attribute__((used)) virtual void lookAt(LevelObject *) {}
    __attribute__((used)) virtual void onShoot() {}

    void setPosition(const vector3df &value);
    void setLookAt(const vector3df &value);
    PhysicAttributes *getPhysicAttr() const;
    float getHeight(vector3df point) const;
    static void clean();

protected:
    LevelObject *target;
    vector3df position;
    vector3df lookAtPosition;
    bool entered;
    float initialDistance;
    bool zoomed;
    float horizontalAngle;
    float verticalAngle;
    bool unknown_34;
    b2Body *body;
    b2Joint *joint;
    LookAt *lookAtNode;
    PhysicAttributes *physicAttributes;
};

vector3df Camera::LookAt::getRight() const
{
    glitch::core::CMatrix4<float> transform = node->getRelativeTransformation();
    return vector3df(transform[0], transform[1], transform[2]);
}

vector3df Camera::LookAt::getFront() const
{
    glitch::core::CMatrix4<float> transform = node->getRelativeTransformation();
    return vector3df(transform[4], transform[5], transform[6]);
}

void Camera::clean()
{
}

Camera::Camera(LookAt *lookAt)
    : target(0), position(0.0f, 0.0f, 0.0f), lookAtPosition(0.0f, 0.0f, 0.0f), entered(false),
      initialDistance(0.0f), zoomed(false), horizontalAngle(0.0f), verticalAngle(0.0f), unknown_34(false),
      body(0), joint(0), lookAtNode(lookAt)
{
    physicAttributes = new ("e:\\HRP\\GangstarRio\\project_vs2008/../sources/Game/Camera/Camera.cpp", 29)
        PhysicAttributes(1, 0, false);
}

Camera::~Camera()
{
    if (joint)
        PhysicAttributes::s_world->DestroyJoint(joint);
    if (body)
        PhysicAttributes::s_world->DestroyBody(body);
    delete physicAttributes;
}

PhysicAttributes *Camera::getPhysicAttr() const
{
    return physicAttributes;
}

void Camera::init(LevelObject *object, int)
{
    target = object;
    getPhysicAttr()->SetIsOnGround(0, false);
    if (target) {
        getPhysicAttr()->SetPhysicInfo(*object->physicAttributes, 0, 0);
        getPhysicAttr()->GetHeight(object->getPosition(), 10.0f, 0, 0.0f);
    }
}

void Camera::setPosition(const vector3df &value)
{
    position = value;
}

void Camera::setLookAt(const vector3df &value)
{
    lookAtPosition = value;
}

const vector3df &Camera::getPosition() const
{
    return position;
}

vector3df Camera::getLookAt() const
{
    return lookAtPosition;
}

float Camera::getHeight(vector3df point) const
{
    return getPhysicAttr()->GetHeight(point, 10.0f, 0, 0.0f);
}

bool Camera::isOnWater() const
{
    getPhysicAttr()->GetHeight(position, 10.0f, 0, 0.0f);
    return getPhysicAttr()->info->IsCurrentMaterialID(6);
}

vector3df Camera::getFacing() const
{
    vector3df lookAt = getLookAt();
    const vector3df &eye = getPosition();
    vector3df facing = lookAt;
    facing -= eye;
    facing.normalize();
    return facing;
}

void Camera::zoom(float distance)
{
    if (!zoomed)
        initialDistance = g_cameraDistance;
    float previous = g_cameraDistance;
    g_cameraDistance = previous - distance;
    if (g_cameraDistance <= 1.0f)
        g_cameraDistance = 1.0f;
    float ratio = g_cameraDistance / previous;
    g_cameraElevation *= ratio;
    zoomed = true;
}

void Camera::resetZoom()
{
    if (zoomed) {
        float ratio = initialDistance / g_cameraDistance;
        g_cameraDistance = initialDistance;
        g_cameraElevation *= ratio;
    }
    zoomed = false;
}

// The horizontal drag is measured against the height because the view is rotated.
void Camera::updateAngles(int x, int y)
{
    float relativeX = (float)x / (float)GetVideoDriver()->getCurrentRenderTarget()->getHeight() * 100.0f;
    float relativeY = (float)y / (float)GetVideoDriver()->getCurrentRenderTarget()->getWidth() * 100.0f;
    horizontalAngle = (g_invertHorizontal ? -1.0f : 1.0f) * relativeX * g_horizontalFactor;
    verticalAngle = (g_invertVertical ? -1.0f : 1.0f) * relativeY * g_verticalFactor;
}
