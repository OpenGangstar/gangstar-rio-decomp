// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fno-early-inlining
// -fno-early-inlining is fitted, not recovered: nothing in the retail file shows which flags it was built with.
// Adapted from gangstar-mv-decomp src/game/core/FPSCamera.cpp. Rio adds inertia, recoil,
// a wobble and stick input to the camera.
// Virtual functions carry the names and parameters of retail's vtables. Return types are not part of those names: they
// are inferred, and void may also stand for an unknown one.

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
    vector3d operator+(const vector3d &other) const
    {
        vector3d result(*this);
        result += other;
        return result;
    }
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

template<class T> struct vector2d {
    vector2d() : X(0), Y(0) {}
    vector2d(T x, T y) : X(x), Y(y) {}
    vector2d(const vector2d &o) : X(o.X), Y(o.Y) {}
    vector2d &operator=(const vector2d &o) { X = o.X; Y = o.Y; return *this; }
    vector2d operator*(T s) const { return vector2d(X * s, Y * s); }
    vector2d &operator*=(T s) { X *= s; Y *= s; return *this; }
    T getLengthSQ() const { return X * X + Y * Y; }

    T X, Y;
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

namespace glitch {
namespace core {
template <class T> class rect;
}
}

class TouchScreenBase {
public:
    virtual ~TouchScreenBase();
    virtual void update(double time);
    virtual bool canUpdate() const;
    virtual float getLeftBound() const;
    virtual float getRightBound() const;
    virtual float getTopBound() const;
    virtual float getBottomBound() const;
    virtual void touchBegan(const glf::Point<short> &point, long id, int type);
    virtual void touchMoved(const glf::Point<short> &point, long id, int type);
    virtual void touchEnded(const glf::Point<short> &point, long id, int type);
    virtual void touchCancelled(const glf::Point<short> &, long id, int);
    virtual bool isRegionPressed(const glitch::core::rect<float> &region) const;
    virtual long getTouchIDInitiatedInRegion(const glitch::core::rect<float> &region) const;
    virtual long getTouchIDInRegion(const glitch::core::rect<float> &region) const;
    virtual glf::Point<short> *getTouchPoint(long id);
    virtual int getTouchType(long id);
    virtual glf::Point<short> *getFirstTouchPoint(long id);
    virtual int getNumPoints(long id) const;
    virtual glf::Point<short> getTouchDisplacement(long id) const;
    virtual int getSwipeDirection(long id) const;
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
    virtual ~ITimer();
    virtual void onDelete();
    virtual unsigned int getRealTime() const;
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

class Character;
class LevelObject;
namespace glf {
class Rtti;
}
namespace glitch {
namespace core {
template <class T> class aabbox3d;
}
}

namespace Structs {
class GameObjectBasic;
}
namespace glitch {
namespace collada {
class CColladaFactory;
}
}

class Vehicle;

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
    virtual float getTargetingOffset() const; // name inferred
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
    virtual CameraVector GetPosition() const;
    virtual const glitch::core::quaternion &GetRotation() const;
    virtual CameraVector GetRight() const;
    virtual CameraVector GetFront() const;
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
    virtual glitch::core::vector3d<float> getLinearVelocity() const;
    virtual float getHeight() const;
    virtual float getLockScale() const;
    virtual float getLockOffset() const;
    virtual void notifyTargeted(bool targeted, Character *character);
    virtual glitch::scene::ISceneNode *getSkinMesh();
    virtual const glitch::core::aabbox3d<float> &getBoundingBox();
    virtual void Update(int elapsed);
    virtual void Stop();
    virtual void init();
    virtual void clean();
    virtual int applyDamage(int damage, int kind, LevelObject *source, int unknown);
    virtual void debug(glitch::video::IVideoDriver *driver);
    virtual int playSFX(int sound);
    virtual void show(bool visible); // both names inferred
    virtual void setAiming(bool aiming);
    virtual void notifyDespawned(LevelObject *object);
    virtual void *getSunOcclusion();
    virtual float updateSunOcclusion();
    virtual void onSetLod(unsigned char);
    virtual bool hasLod() const;
    virtual bool canDelete() const;
    virtual void addToDebugger();
    virtual void removeFromDebugger();
    virtual void Load(const Structs::GameObjectBasic &data, glitch::collada::CColladaFactory *factory);
    virtual void accelerate(float amount);
    virtual void brake(float amount) const;
    virtual void turn(bool right, float amount);
    virtual void motionPitch(float pitch);
    virtual void hasFinishedEnteringVehicle() const;
    virtual void die(bool unknown1, bool unknown2);
    virtual void setWeapon(int type);
    virtual void getAttacker() const;
    virtual void updatePhysic(int elapsed);
    virtual void updateSceneNode(int);
    virtual void updateVisibility();
    virtual void render();
    virtual void updateState();
    virtual void setVehicle(Vehicle *newVehicle);
    virtual void getVehicle() const;
    virtual void isCovered() const;
    virtual void pollForCover();
    virtual void takeCover(bool unknown);
    virtual void leaveCover(bool unknown);
    virtual void debug() const;
    virtual void leaveCombat();
    virtual void fall();
    virtual void land();
    virtual Weapon *getWeapon() const;
    virtual void debug();
    virtual void damageArmor(int damage);
    virtual void damageAbsorbtion(int damage);
    virtual void notifyAttacked(LevelObject *attacker);
    virtual void addHealth(int amount, bool raiseMaximum);
    virtual void getAIController() const;
    virtual void hasGun() const;
    virtual bool isAiming() const; // name inferred

    CameraVector GetUp() const;

    unsigned char unknown_04[32];
    glitch::scene::ISceneNode *sceneNode;
};

class Weapon : public LevelObject {
public:
    bool hasSpecialHUD() const;
    glitch::scene::ISceneNode *getNode() const { return muzzleNode ? muzzleNode : sceneNode; }

    unsigned char unknown_28[320];
    glitch::scene::ISceneNode *muzzleNode;
};

class Character : public LevelObject {
public:
    void setTurnTowardPoint(const CameraVector &point);

    unsigned char unknown_28[2360];
    LevelObject *attachment;
};

class Player : public Character {
public:
    static Player *s_player;
};

class Camera {
public:
    struct LookAt;

    Camera(LookAt *lookAt);

    virtual ~Camera();
    virtual const glitch::core::vector3d<float> &getPosition() const;
    virtual CameraVector getLookAt() const;
    virtual bool isOnWater() const;
    virtual void init(LevelObject *object, int unknown);
    virtual void update(float elapsed);
    virtual void enter();
    virtual void exit();
    virtual glitch::core::vector3d<float> getFacing() const;
    virtual void updateAngles(int x, int y);
    virtual void debug(glitch::video::IVideoDriver *driver);
    virtual void zoom(float fov);

    void setPosition(const CameraVector &position);
    void setLookAt(const CameraVector &lookAt);

protected:
    Character *target;
    unsigned char unknown_08[24];
    bool active;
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
    glitch::core::vector2d<float> recoil;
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

// "moved" is a named value: GCC then expects the touch vector to be zero, which sets the registers of its test.
// The two nested tests of the stick and operator+ through operator+= give the order of the blocks.
void FPSCamera::update(float)
{
    const bool moved = XPERIAisSTU && (xpe_vecTouch.x != 0 || xpe_vecTouch.y != 0);
    if (moved) {
        velocityX = xpe_vecTouch.x;
        velocityY = xpe_vecTouch.y;
        xpe_vecTouch.x = 0;
        xpe_vecTouch.y = 0;
    }
    if (Player::s_player && Player::s_player->isAiming()) {
        if (AndroidIsPowerAConnected()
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

// Both conditions are named values. That places the block of the recoil behind the end of the function until late in the
// compiler, so "vertical" gets its register before "horizontal". The scaled recoil is a temporary vector, which sets the
// operand order of the last two products.
void FPSCamera::updateScroll()
{
    const bool still = scrollX * scrollX + scrollY * scrollY <= 0.0f
        && velocityX * velocityX + velocityY * velocityY <= 0.01f
        && recoil.X * recoil.X + recoil.Y * recoil.Y <= 0.1f;
    if (still) {
        velocityX = 0.0f;
        velocityY = 0.0f;
        return;
    }
    const float height = Application::GetViewportHeight();
    const float width = Application::GetViewportWidth();
    const float degrees = CameraManager::getInstance()->getFOV();
    float horizontal;
    float vertical;
    const bool recoiling = velocityY < g_recoilReturnCutoff && recoil.X * recoil.X + recoil.Y * recoil.Y > 0.1f;
    if (recoiling) {
        velocityX = 0.0f;
        velocityY = 0.0f;
        recoil = recoil * g_recoilReturnInertiaFactor;
        horizontal = degrees / width * g_swipeSpeed * recoil.X;
        vertical = degrees / height * g_swipeSpeed * recoil.Y;
    } else {
        velocityX = (previousX - scrollX) * (1.0f - g_inertiaFactor) + velocityX * g_inertiaFactor;
        velocityY = (previousY - scrollY) * (1.0f - g_inertiaFactor) + velocityY * g_inertiaFactor;
        horizontal = degrees / width * g_swipeSpeed * velocityX;
        vertical = degrees / height * g_swipeSpeed * velocityY;
        previousX = scrollX;
        previousY = scrollY;
        scrollX = 0;
        scrollY = 0;
    }
    Player *player = Player::s_player;
    player->SetRotation(player->GetRotation()
                        * glitch::core::quaternion(0.0f, 0.0f, horizontal * glitch::core::DEGTORAD));
    incVerticalAngle(-vertical);
}
