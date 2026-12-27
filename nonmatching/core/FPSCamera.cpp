// FLAGS: -O3 -fno-strict-aliasing -fsigned-char --param large-unit-insns=100 --param inline-unit-growth=5
// Adapted from gangstar-mv-decomp src/game/core/FPSCamera.cpp. Rio adds inertia, recoil,
// a wobble and stick input to the camera.

extern "C" float sqrtf(float value);
extern "C" double sqrt(double value);
extern "C" double pow(double base, double exponent);
extern "C" float sinf(float value);
extern "C" float cosf(float value);
extern "C" float acosf(float value);
extern "C" long lrand48();

void *CustomAlloc(unsigned int size);
void CustomFree(void *memory, int type);

inline void *operator new(unsigned int, void *place) throw() { return place; }

namespace glitch {

namespace core {

const float DEGTORAD = 3.1415926535897932384626433832795f / 180.0f;
const float RADTODEG = 180.0f / 3.1415926535897932384626433832795f;

template<class T> inline T clamp(T value, T low, T high)
{
    return value > high ? high : (value < low ? low : value);
}

template<class T> class vector3d {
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
    vector3d &operator*=(T scalar)
    {
        X *= scalar;
        Y *= scalar;
        Z *= scalar;
        return *this;
    }
    vector3d &operator+=(const vector3d &other)
    {
        X += other.X;
        Y += other.Y;
        Z += other.Z;
        return *this;
    }
    vector3d operator*(T scalar) const { return vector3d(*this) *= scalar; }
    vector3d operator+(const vector3d &other) const { return vector3d(X + other.X, Y + other.Y, Z + other.Z); }
    vector3d operator-(const vector3d &other) const 
    {
        vector3d result(*this);
        result.X -= other.X;
        result.Y -= other.Y;
        result.Z -= other.Z;
        return result;
    }
    vector3d &normalize();
    T dotProduct(const vector3d &other) const { return X * other.X + Y * other.Y + Z * other.Z; }

    T X;
    T Y;
    T Z;
};

class quaternion {
public:
    quaternion() : X(0), Y(0), Z(0), W(1) {}
    quaternion(float x, float y, float z) { set(x, y, z); }
    quaternion operator*(const quaternion &other) const;
    vector3d<float> operator*(const vector3d<float> &v) const;
    quaternion &set(float x, float y, float z);
    quaternion &set(float x, float y, float z, float w)
    {
        X = x;
        Y = y;
        Z = z;
        W = w;
        return *this;
    }

    quaternion &fromAngleAxis(float angle, const vector3d<float> &axis);
    quaternion &normalize()
    {
        float n = X * X + Y * Y + Z * Z + W * W;
        if (n == 0.0f)
            return *this;
        n = 1.0f / sqrtf(n);
        X *= n;
        Y *= n;
        Z *= n;
        W *= n;
        return *this;
    }

    float X;
    float Y;
    float Z;
    float W;
};

}

namespace video {
class IVideoDriver;
}

namespace scene {

class ISceneNode {
public:
    core::vector3d<float> getAbsolutePosition() const;
};

}

}

typedef glitch::core::vector3d<float> CameraVector;

namespace std {

struct _List_node_base {
    _List_node_base *_M_next;
    _List_node_base *_M_prev;

    void hook(_List_node_base *position); // unnamed in retail
};

template<class T> struct _List_node : public _List_node_base {
    T _M_data;
};

template<class T, class Allocator> class list {
    typedef _List_node<T> Node;

public:
    class const_iterator {
    public:
        explicit const_iterator(const _List_node_base *node) : node(node) {}
        const T &operator*() const { return static_cast<const Node *>(node)->_M_data; }
        const_iterator &operator++()
        {
            node = node->_M_next;
            return *this;
        }
        const_iterator &operator--()
        {
            node = node->_M_prev;
            return *this;
        }
        bool operator!=(const const_iterator &other) const { return node != other.node; }

    private:
        const _List_node_base *node;
    };

    list()
    {
        header._M_next = &header;
        header._M_prev = &header;
    }
    list(const list &other);
    ~list()
    {
        Node *current = static_cast<Node *>(header._M_next);
        while (current != &header) {
            Node *temporary = current;
            current = static_cast<Node *>(current->_M_next);
            CustomFree(temporary, 0);
        }
    }

    const_iterator begin() const { return const_iterator(header._M_next); }
    const_iterator end() const { return const_iterator(&header); }
    unsigned int size() const
    {
        unsigned int count = 0;
        const _List_node_base *node = header._M_next;
        while (node != &header) {
            node = node->_M_next;
            ++count;
        }
        return count;
    }
    const T &front() const { return *begin(); }
    const T &back() const
    {
        const_iterator last = end();
        --last;
        return *last;
    }
    void push_back(const T &value)
    {
        Node *node = static_cast<Node *>(CustomAlloc(sizeof(Node)));
        new (&node->_M_data) T(value);
        node->hook(&header);
    }

private:
    _List_node_base header;
};

}

template<class T> class GameAllocator {
};

namespace glf {

template<class T> class Point {
public:
    T x;
    T y;
};

class App {
public:
    static App *GetInstance();

    unsigned char unknown_00[16];
    float stickX; // both names inferred from the camera movement they cause
    float stickY;
};

}

typedef std::list<long, GameAllocator<long> > TouchIDList;
typedef std::list<glf::Point<short> *, GameAllocator<glf::Point<short> *> > PointList;

class TouchScreenBase {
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
    virtual glf::Point<short> *getTouchPoint(long id);
    virtual void slot_40();
    virtual glf::Point<short> *getFirstTouchPoint(long id);
    virtual void slot_48();
    virtual void slot_4c();
    virtual void slot_50();
    virtual TouchIDList getTouchIDList() const;

    static TouchScreenBase *s_touchScreenBase;
};

class CameraManager {
public:
    static CameraManager *getInstance();
    void setFOV(float degrees);
    float getFOV() const;

    unsigned char unknown_00[92];
    float transition;
};

class ITimer {
public:
    virtual void slot_00();
    virtual void slot_04();
    virtual void slot_08();
    virtual void slot_0c();
    virtual unsigned int getTime() const;
};

struct Device {
    unsigned char unknown_00[28];
    ITimer *timer;
};

class Application {
public:
    static Application *s_application;

    static int GetViewportHeight();
    static int GetViewportWidth();

    unsigned char unknown_00[0x17abc];
    Device *device;
};

class Weapon;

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
    virtual int getTargetingHeight() const; // name inferred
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
    virtual CameraVector GetPosition() const;
    virtual const glitch::core::quaternion &GetRotation() const;
    virtual CameraVector GetRight() const;
    virtual CameraVector GetFront() const;
    virtual void slot_7c();
    virtual void slot_80();
    virtual void SetRotation(const glitch::core::quaternion &rotation);
    virtual void slot_88();
    virtual void slot_8c();
    virtual void slot_90();
    virtual void slot_94();
    virtual void slot_98();
    virtual void slot_9c();
    virtual void slot_a0();
    virtual void slot_a4();
    virtual void slot_a8();
    virtual void slot_ac();
    virtual void slot_b0();
    virtual void slot_b4();
    virtual void slot_b8();
    virtual void slot_bc();
    virtual void slot_c0();
    virtual void slot_c4();
    virtual void slot_c8();
    virtual void slot_cc();
    virtual void slot_d0();
    virtual void slot_d4();
    virtual void slot_d8();
    virtual void show(bool visible); // both names inferred
    virtual void setAiming(bool aiming);
    virtual void slot_e4();
    virtual void slot_e8();
    virtual void slot_ec();
    virtual void slot_f0();
    virtual void slot_f4();
    virtual void slot_f8();
    virtual void slot_fc();
    virtual void slot_100();
    virtual void slot_104();
    virtual void slot_108();
    virtual void slot_10c();
    virtual void slot_110();
    virtual void slot_114();
    virtual void slot_118();
    virtual void slot_11c();
    virtual void slot_120();
    virtual void slot_124();
    virtual void slot_128();
    virtual void slot_12c();
    virtual void slot_130();
    virtual void slot_134();
    virtual void slot_138();
    virtual void slot_13c();
    virtual void slot_140();
    virtual void slot_144();
    virtual void slot_148();
    virtual void slot_14c();
    virtual void slot_150();
    virtual void slot_154();
    virtual void slot_158();
    virtual void slot_15c();
    virtual void slot_160();
    virtual Weapon *getWeapon() const;
    virtual void slot_168();
    virtual void slot_16c();
    virtual void slot_170();
    virtual void slot_174();
    virtual void slot_178();
    virtual void slot_17c();
    virtual void slot_180();
    virtual bool isAiming() const; // name inferred

    CameraVector GetUp() const;

unsigned char unknown_04[32];
glitch::scene::ISceneNode *sceneNode;;
};

class Weapon : public LevelObject {
public:
    bool hasSpecialHUD() const;
    glitch::scene::ISceneNode *getNode() const { return muzzleNode ? muzzleNode : sceneNode; }

unsigned char unknown_28[320];
glitch::scene::ISceneNode *muzzleNode;;
};

class Character : public LevelObject {
public:
    void setTurnTowardPoint(const CameraVector &point);

unsigned char unknown_28[2360];
LevelObject *attachment;;
};

class Player : public Character {
public:
    static Player *s_player;
};

class Camera {
public:
    struct LookAt;

    Camera(LookAt *lookAt);
    ~Camera();

    virtual void slot_00();
    virtual void slot_04();
    virtual void slot_08();
    virtual CameraVector getLookAt() const;
    virtual void slot_10();
    virtual void slot_14();
    virtual void slot_18();
    virtual void slot_1c();
    virtual void slot_20();
    virtual void slot_24();
    virtual void slot_28();
    virtual void slot_2c();
    virtual void zoom(float fov);

    void init(LevelObject *object, int unknown);
    void setPosition(const CameraVector &position);
    void setLookAt(const CameraVector &lookAt);

protected:
Character *target;;
unsigned char unknown_08[24];
bool active;;
unsigned char unknown_21[39];
};

class FPSCamera : public Camera {
public:
    FPSCamera();
    virtual ~FPSCamera();

    void init(LevelObject *object, int unknown);
    void enter();
    void exit();
    void incVerticalAngle(float delta);
    virtual void zoom(float fov);
    void update(float elapsed);
    void debug(glitch::video::IVideoDriver *driver);
    void updateTouchInputs();
    void updateScroll();
    void scroll(float x, float y);
    void scroll(const PointList &points);
    void zoom(const PointList &points);
    CameraVector wobble() const;
    void onShoot();

private:
    float verticalAngle;
    int pointCount;
    int pointDistance;
    int previousX;
    int previousY;
    int scrollX;
    int scrollY;
    float velocityX;
    float velocityY;
    float recoilX;
    float recoilY;
    float fov;
    float zoomStep;
};

struct TouchDelta {
    int x;
    int y;
};

extern bool XPERIAisSTU;
extern TouchDelta xpe_vecTouch;
extern bool g_sniperAttackButtonPressed;
extern float g_recoilReturnCutoff;
extern float g_inertiaFactor;
extern float g_swipeSpeed;
extern float g_recoilReturnInertiaFactor;
extern float g_wobbleFactor;
extern float g_recoilX;
extern float g_recoilY;
extern float g_recoilReturnRatioX;
extern float g_recoilReturnRatioY;

bool AndroidIsPowerAConnected();

// Not matching: size matches, 103 of 260 words differ from +0x28: registers of the xpe_vecTouch test, order of cold blocks and
// order of the component additions.
void FPSCamera::update(float)
{
    if (XPERIAisSTU && (xpe_vecTouch.x != 0 || xpe_vecTouch.y != 0)) {
        velocityX = xpe_vecTouch.x;
        velocityY = xpe_vecTouch.y;
        xpe_vecTouch.x = 0;
        xpe_vecTouch.y = 0;
    }
    if (Player::s_player && Player::s_player->isAiming() && AndroidIsPowerAConnected()
        && (glf::App::GetInstance()->stickX != 0.0f || glf::App::GetInstance()->stickY != 0.0f)) {
        if (glf::App::GetInstance()->stickX > 0.1)
            velocityX = -20.0f;
        else if (glf::App::GetInstance()->stickX < -0.1)
            velocityX = 20.0f;
        if (glf::App::GetInstance()->stickY > 0.1)
            velocityY = -15.0f;
        else if (glf::App::GetInstance()->stickY < -0.1)
            velocityY = 15.0f;
    }
    if (active) {
        updateTouchInputs();
        updateScroll();
        if (target && target->getWeapon()->hasSpecialHUD()) {
            CameraVector origin = target->GetPosition();
            origin.Z = target->getWeapon()->getNode()->getAbsolutePosition().Z;
            const CameraVector up = target->GetUp();
            const CameraVector right = target->GetRight();
            const CameraVector front = target->GetFront();
            glitch::core::quaternion rotation;
            rotation.fromAngleAxis(verticalAngle * -glitch::core::DEGTORAD, right);
            rotation.normalize();
            setLookAt(origin + (rotation * front) * 300.0f);
        }
        setLookAt(getLookAt() + wobble());
    } else if (CameraManager::getInstance()->transition >= 0.1f) {
        target->show(false);
    }
}

// Not matching: 708 bytes against 780: retail places the reset block between the two reset tests.
void FPSCamera::updateTouchInputs()
{
    TouchScreenBase *touch = TouchScreenBase::s_touchScreenBase;
    const TouchIDList ids = touch->getTouchIDList();
    PointList points;
    for (TouchIDList::const_iterator i = ids.begin(); i != ids.end(); ++i) {
        touch->getFirstTouchPoint(*i);
        points.push_back(touch->getTouchPoint(*i));
    }
    if (!g_sniperAttackButtonPressed && recoilX * recoilX + recoilY * recoilY <= 0.1) {
        if (static_cast<int>(points.size()) != pointCount) {
            pointCount = points.size();
            if (pointCount == 1) {
                const glf::Point<short> *point = points.front();
                previousX = point->x;
                previousY = point->y;
                scrollX = point->x;
                scrollY = point->y;
                velocityX = 0.0f;
                velocityY = 0.0f;
                recoilX = 0.0f;
                recoilY = 0.0f;
            } else if (pointCount == 2) {
                const glf::Point<short> *first = points.front();
                const glf::Point<short> *last = points.back();
                const double y = first->y - last->y;
                const double x = first->x - last->x;
                pointDistance = static_cast<int>(sqrt(pow(x, 2.0) + pow(y, 2.0)));
                velocityX = 0.0f;
                velocityY = 0.0f;
            } else {
                previousX = previousY = 0;
            }
        } else {
            if (pointCount == 1)
                scroll(points);
            else if (pointCount == 2)
                zoom(points);
        }
    } else {
        pointCount = -1;
        previousX = 0;
        previousY = 0;
        scrollX = 0;
        scrollY = 0;
    }
}

// Not matching: 636 bytes against 632: scheduling and register choice in the inertia branch differ.
void FPSCamera::updateScroll()
{
    if (scrollX * scrollX + scrollY * scrollY <= 0.0f && velocityX * velocityX + velocityY * velocityY <= 0.01f
        && recoilX * recoilX + recoilY * recoilY <= 0.1f) {
        velocityX = 0.0f;
        velocityY = 0.0f;
        return;
    }
    const float height = Application::GetViewportHeight();
    const float width = Application::GetViewportWidth();
    const float degrees = CameraManager::getInstance()->getFOV();
    float horizontal;
    float vertical;
    if (velocityY < g_recoilReturnCutoff && recoilX * recoilX + recoilY * recoilY > 0.1f) {
        velocityX = 0.0f;
        velocityY = 0.0f;
        recoilY *= g_recoilReturnInertiaFactor;
        recoilX *= g_recoilReturnInertiaFactor;
        horizontal = degrees / width * g_swipeSpeed * recoilX;
        vertical = degrees / height * g_swipeSpeed * recoilY;
    } else {
        velocityX = (previousX - scrollX) * (1.0f - g_inertiaFactor) + velocityX * g_inertiaFactor;
        velocityY = (previousY - scrollY) * (1.0f - g_inertiaFactor) + velocityY * g_inertiaFactor;
        previousX = scrollX;
        previousY = scrollY;
        scrollX = scrollY = 0;
        horizontal = degrees / width * g_swipeSpeed * velocityX;
        vertical = degrees / height * g_swipeSpeed * velocityY;
    }
    Player *player = Player::s_player;
    player->SetRotation(player->GetRotation()
                        * glitch::core::quaternion(0.0f, 0.0f, horizontal * glitch::core::DEGTORAD));
    incVerticalAngle(-vertical);
}
