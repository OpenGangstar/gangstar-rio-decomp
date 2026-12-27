// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
//
// DebugCamera::update. The angles follow FlyingCamera::update in FlyingCameraUpdate.cpp.
extern "C" double acos(double value);

namespace glitch {
namespace core {
template <class T> class vector3d {
public:
    vector3d() : X(0), Y(0), Z(0) {}
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    vector3d(const vector3d &other) : X(other.X), Y(other.Y), Z(other.Z) {}
    vector3d &normalize();
    vector3d crossProduct(const vector3d &other) const
    {
        return vector3d(Y * other.Z - Z * other.Y, Z * other.X - X * other.Z, X * other.Y - Y * other.X);
    }
    T dotProduct(const vector3d &other) const { return X * other.X + Y * other.Y + Z * other.Z; }
    vector3d &rotateXYBy(double degrees, const vector3d &center);
    vector3d &rotateYZBy(double degrees, const vector3d &center);

    T X, Y, Z;
};
}
namespace video {
class IVideoDriver;
}
}

typedef glitch::core::vector3d<float> vector3df;

namespace glf {
template <class T> struct Point;
}

template <class T> class GameAllocator;

namespace std {
template <class T, class Allocator> class list;
}

typedef std::list<glf::Point<short> *, GameAllocator<glf::Point<short> *> > PointList;

class LevelObject;

class Camera {
public:
    class LookAt;

    explicit Camera(LookAt *lookAt);
    virtual ~Camera();
    virtual const vector3df &getPosition() const;
    virtual const vector3df &getLookAt() const;
    virtual bool isOnWater() const;
    virtual void init(LevelObject *target, int mode);
    virtual void update(float elapsed) = 0;
    virtual void enter();
    virtual void exit();
    virtual vector3df getFacing() const;
    virtual void updateAngles(int, int);
    virtual void debug(glitch::video::IVideoDriver *driver) = 0;
    virtual void zoom(float fov);
    virtual void resetZoom();
    virtual void goToSide(bool side);
    virtual void lookAt(LevelObject *object);
    virtual void onShoot();

    void setPosition(const vector3df &position);
    void setLookAt(const vector3df &lookAt);

protected:
    LevelObject *target;
    vector3df unknown_08;
    vector3df unknown_14;
    bool active;
    unsigned char unknown_24[36];
};

class DebugCamera : public Camera {
public:
    DebugCamera();
    virtual ~DebugCamera();
    virtual void init(LevelObject *target, int mode);
    virtual void update(float elapsed);
    virtual void enter();
    virtual void exit();
    virtual void debug(glitch::video::IVideoDriver *driver);
    virtual void zoom(float fov);

    void incVerticalAngle(float delta);
    void incHorizontalAngle(float delta);
    void updateTouchInputs();
    void scroll(const PointList &points);
    void zoom(const PointList &points);
    void move(int steps);
    void strafe(int steps);
    void elevate(int steps);

private:
    float verticalAngle;
    float horizontalAngle;
    int moveSteps;
    int strafeSteps;
    int elevateSteps;
    int pointCount;
    int pointDistance;
    int previousX;
    int previousY;
    float fov;
    float zoomStep;
};

// Partial.
class CameraManager {
public:
    static CameraManager *getInstance();

    unsigned char unknown_00[28];
    Camera *camera;
};

static inline float clampValue(float value, float low, float high)
{
    if (value > high)
        return high;
    if (value < low)
        return low;
    return value;
}

static inline vector3df add(const vector3df &left, const vector3df &right)
{
    vector3df result(left);
    result.X += right.X;
    result.Y += right.Y;
    result.Z += right.Z;
    return result;
}

static inline vector3df multiply(const vector3df &vector, float scale)
{
    vector3df result(vector);
    result.X *= scale;
    result.Y *= scale;
    result.Z *= scale;
    return result;
}

void DebugCamera::update(float)
{
    if (!active)
        return;
    updateTouchInputs();
    if (!target)
        return;

    const double degreesPerRadian = 57.2957763671875;
    const vector3df facing = CameraManager::getInstance()->camera->getFacing();
    vector3df flat(facing.X, facing.Y, 0.0f);
    flat.normalize();
    float cosine = clampValue(facing.X * flat.X + facing.Y * flat.Y + facing.Z * flat.Z, -1.0f, 1.0f);
    float vertical = static_cast<float>(acos(cosine) * degreesPerRadian);
    if (facing.Z < 0.0f)
        vertical = -vertical;
    const vector3df forward(0.0f, 1.0f, 0.0f);
    cosine = clampValue(flat.X * forward.X + flat.Y * forward.Y + flat.Z * forward.Z, -1.0f, 1.0f);
    float horizontal = static_cast<float>(acos(cosine) * degreesPerRadian);
    if (forward.X * flat.Y - forward.Y * flat.X + 0.0f < 0.0f)
        horizontal = -horizontal;
    vertical = clampValue(vertical - verticalAngle, -89.0f, 89.0f);
    vector3df direction(0.0f, 1.0f, 0.0f);
    direction.rotateYZBy(vertical, vector3df());
    direction.rotateXYBy(horizontal + horizontalAngle, vector3df());
    direction.normalize();
    horizontalAngle = 0.0f;
    verticalAngle = 0.0f;

    const vector3df front(flat);
    const vector3df up(0.0f, 0.0f, 1.0f);
    const vector3df right = front.crossProduct(up);
    setPosition(add(add(add(getPosition(), multiply(front, moveSteps)), multiply(right, strafeSteps)),
                    multiply(up, elevateSteps)));
    moveSteps = 0;
    strafeSteps = 0;
    elevateSteps = 0;
    setLookAt(add(getPosition(), multiply(direction, 300.0f)));
}
