// FLAGS: -fno-strict-aliasing
// Adapted from gangstar-mv-decomp src/game/core/DebugCamera.cpp; the
// layout, constants and logic below follow Rio.
// Virtual functions carry the names and parameters of retail's vtables. Return types are not part of those names: they
// are inferred, and void may also stand for an unknown one.
extern "C" double sqrt(double);
extern "C" double pow(double, double);
inline int abs(int value) { return __builtin_abs(value); }


void *CustomAlloc(unsigned int size);
void CustomFree(void *memory, int hint);
inline void *operator new(unsigned int, void *place) throw() { return place; }

namespace glitch {
namespace core {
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
    vector3d operator+(const vector3d &other) const { return vector3d(X + other.X, Y + other.Y, Z + other.Z); }
    vector3d operator-(const vector3d &other) const { return vector3d(X - other.X, Y - other.Y, Z - other.Z); }
    vector3d operator*(T scale) const { return vector3d(X * scale, Y * scale, Z * scale); }

    T X, Y, Z;
};
}
namespace scene {
class ISceneNode {
public:
    core::vector3d<float> getAbsolutePosition() const;
};
}
namespace video {
class IVideoDriver;
}
}

typedef glitch::core::vector3d<float> vector3df;

namespace glf {
template <class T> struct Point {
    T x;
    T y;
};
}

template <class T> class GameAllocator {};

namespace std {
struct _List_node_base {
    void hook(_List_node_base *position);

    _List_node_base *_M_next;
    _List_node_base *_M_prev;
};

// The subset of the library list that is used here.
template <class T, class Allocator> class list {
    struct Node : _List_node_base {
        T value;
    };

public:
    class const_iterator {
    public:
        explicit const_iterator(const _List_node_base *node) : node(node) {}
        const T &operator*() const { return static_cast<const Node *>(node)->value; }
        const_iterator &operator++()
        {
            node = node->_M_next;
            return *this;
        }
        bool operator!=(const const_iterator &other) const { return node != other.node; }

        const _List_node_base *node;
    };

    list()
    {
        head._M_next = &head;
        head._M_prev = &head;
    }
    ~list()
    {
        _List_node_base *node = head._M_next;
        while (node != &head) {
            _List_node_base *next = node->_M_next;
            CustomFree(node, 0);
            node = next;
        }
    }
    const_iterator begin() const { return const_iterator(head._M_next); }
    const_iterator end() const { return const_iterator(&head); }
    const T &front() const { return *begin(); }
    const T &back() const { return static_cast<const Node *>(head._M_prev)->value; }
    unsigned int size() const
    {
        unsigned int count = 0;
        for (const_iterator i = begin(); i != end(); ++i)
            ++count;
        return count;
    }
    void push_back(const T &value)
    {
        Node *node = static_cast<Node *>(CustomAlloc(sizeof(Node)));
        ::new (&node->value) T(value);
        node->hook(&head);
    }

private:
    _List_node_base head;
};
}

typedef std::list<glf::Point<short> *, GameAllocator<glf::Point<short> *> > PointList;
typedef std::list<long, GameAllocator<long> > TouchIDList;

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
    virtual glf::Point<short> *getTouchPoint(long touch);
    virtual int getTouchType(long id);
    virtual glf::Point<short> *getFirstTouchPoint(long touch);
    virtual int getNumPoints(long id) const;
    virtual glf::Point<short> getTouchDisplacement(long id) const;
    virtual int getSwipeDirection(long id) const;
    virtual TouchIDList getTouchIDList();

    static TouchScreenBase *s_touchScreenBase;
};

struct ObjectAttributes {
    unsigned char unknown_00[24];
    unsigned long long flags;  // bit 1 selects the scene node position
};

class LevelObject;
namespace glf {
class Rtti;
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
    virtual vector3df GetPosition() const;
    virtual vector3df GetRotation() const;
    virtual vector3df GetRight() const;
    virtual vector3df GetFront() const;

    vector3df GetUp() const;

    unsigned char unknown_004[72];
    ObjectAttributes *attributes;
    unsigned char unknown_050[1004];
    glitch::scene::ISceneNode *sceneNode;
};

class Player : public LevelObject {
public:
    static Player *s_player;

    unsigned char unknown_440[232];
    float cameraSensitivity;  // name inferred
};

class Application {
public:
    static int GetViewportHeight();
    static int GetViewportWidth();
};

class CHudManager {
public:
    static CHudManager *getInstance();
    void show();
    void hide();
};

class CameraManager {
public:
    static CameraManager *getInstance();
    void setFOV(float fov);
    float getFOV() const;
};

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

static inline int distanceBetween(const glf::Point<short> &first, const glf::Point<short> &last)
{
    return static_cast<int>(sqrt(pow(double(first.x - last.x), 2) + pow(double(first.y - last.y), 2)));
}

DebugCamera::DebugCamera()
    : Camera(0), pointCount(0), pointDistance(0), previousX(0), previousY(0), fov(50.0f), zoomStep(0.1f)
{
    DebugCamera::init(0, 0);
    verticalAngle = 0.0f;
    horizontalAngle = 0.0f;
    moveSteps = 0;
    strafeSteps = 0;
    elevateSteps = 0;
    active = false;
}

DebugCamera::~DebugCamera()
{
}

void DebugCamera::enter()
{
    verticalAngle = 0.0f;
    horizontalAngle = 0.0f;
    moveSteps = 0;
    strafeSteps = 0;
    elevateSteps = 0;
    active = true;
}

void DebugCamera::exit()
{
    CHudManager::getInstance()->show();
    CameraManager::getInstance()->setFOV(50.0f);
    active = false;
}

void DebugCamera::incVerticalAngle(float delta)
{
    verticalAngle += delta;
}

void DebugCamera::incHorizontalAngle(float delta)
{
    horizontalAngle += delta;
}

void DebugCamera::zoom(float fov)
{
    CameraManager::getInstance()->setFOV(fov);
}

void DebugCamera::debug(glitch::video::IVideoDriver *)
{
}

void DebugCamera::zoom(const PointList &points)
{
    glf::Point<short> *first = points.front();
    glf::Point<short> *last = points.back();
    int distance = static_cast<int>(sqrt(pow(double(first->x - last->x), 2) + pow(double(first->y - last->y), 2)));
    int delta = abs(distance - pointDistance);
    float old = fov;
    if (distance > pointDistance) {
        fov -= delta * zoomStep;
        if (fov < 6.0f)
            fov = 6.0f;
    } else if (distance < pointDistance) {
        fov += delta * zoomStep;
        if (fov > 50.0f)
            fov = 50.0f;
    }
    pointDistance = distance;
    if (fov != old)
        zoom(fov);
}

void DebugCamera::move(int steps)
{
    moveSteps = steps;
}

void DebugCamera::strafe(int steps)
{
    strafeSteps = steps;
}

void DebugCamera::elevate(int steps)
{
    elevateSteps = steps;
}
