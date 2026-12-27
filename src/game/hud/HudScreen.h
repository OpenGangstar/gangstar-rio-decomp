#ifndef RIO_HUD_HUDSCREEN_H
#define RIO_HUD_HUDSCREEN_H

// Adapted from the Miami Vindication reconstruction of the same class.
#include "../characters/Transformation.h"
#include "HudElement.h"

namespace glf {
template <typename T>
struct Point {
    Point() {}
    Point(T x, T y) : x(x), y(y) {}
    Point(const Point &other) : x(other.x), y(other.y) {}

    T x;
    T y;
};
}

namespace glitch {
namespace core {

template <typename T>
class position2d {
public:
    position2d(T x, T y) : X(x), Y(y) {}
    position2d(const position2d<T> &other) : X(other.X), Y(other.Y) {}

    T X;
    T Y;
};

template <typename T>
class line3d {
public:
    line3d() {}
    line3d(const line3d<T> &other) : start(other.start), end(other.end) {}

    vector3d<T> start;
    vector3d<T> end;
};

template <typename T>
class aabbox3d {
public:
    vector3d<T> MinEdge;
    vector3d<T> MaxEdge;
};

}

namespace video {
struct SColor {
    SColor(unsigned char red, unsigned char green, unsigned char blue, unsigned char alpha)
        : r(red), g(green), b(blue), a(alpha)
    {
    }

    unsigned char r;
    unsigned char g;
    unsigned char b;
    unsigned char a;
} __attribute__((aligned(4)));
}

namespace scene {
class ICameraSceneNode : public ISceneNode {
};

class ISceneCollisionManager {
public:
    virtual void unknown_slot_000();
    virtual void unknown_slot_004();
    virtual void unknown_slot_008();
    virtual void unknown_slot_00c();
    virtual void unknown_slot_010();
    virtual core::line3d<float> getRayFromScreenCoordinates(const core::position2d<int> &position,
                                                            boost::intrusive_ptr<ICameraSceneNode> camera);
    virtual core::position2d<int> getScreenCoordinatesFrom3DPosition(const core::vector3d<float> &position,
                                                                     boost::intrusive_ptr<ICameraSceneNode> camera);
};
}
}

class Timer {
public:
    virtual void unknown_slot_000();
    virtual void unknown_slot_004();
    virtual void unknown_slot_008();
    virtual void unknown_slot_00c();
    virtual unsigned int getTime();
};

struct SceneManager {
    unsigned char unknown_00[36];
    glitch::scene::ISceneCollisionManager *collisionManager;
};

struct Device {
    unsigned char unknown_00[24];
    SceneManager *sceneManager;
    Timer *timer;
};

class Application {
public:
    static Application *GetInstance() { return s_application; }
    void GetScreenDimensions(int &width, int &height) const;

    unsigned char unknown_00[0x17abc];
    Device *device;

private:
    static Application *s_application;
};

// Only the slots used here are declared by name.
class TouchScreenBase {
public:
    virtual void unknown_slot_000();
    virtual void unknown_slot_004();
    virtual void unknown_slot_008();
    virtual void unknown_slot_00c();
    virtual void unknown_slot_010();
    virtual void unknown_slot_014();
    virtual void unknown_slot_018();
    virtual void unknown_slot_01c();
    virtual void unknown_slot_020();
    virtual void unknown_slot_024();
    virtual void unknown_slot_028();
    virtual void unknown_slot_02c();
    virtual void unknown_slot_030();
    virtual void unknown_slot_034();
    virtual void unknown_slot_038();
    virtual glf::Point<short> *getTouchPoint(long id);
    virtual int getTouchType(long id);
    virtual glf::Point<short> *getFirstTouchPoint(long id);
    virtual int getNumPoints(long id) const;
    virtual glf::Point<short> getTouchDisplacement(long id) const;

    static TouchScreenBase *s_touchScreenBase;
};

class ICamera {
public:
    virtual void unknown_slot_000();
    virtual void unknown_slot_004();
    virtual const glitch::core::vector3d<float> &getPosition() const; // Name inferred.
    virtual void unknown_slot_00c();
    virtual void unknown_slot_010();
    virtual void unknown_slot_014();
    virtual void unknown_slot_018();
    virtual void unknown_slot_01c();
    virtual void unknown_slot_020();
    virtual void unknown_slot_024();
    virtual void rotate(int x, int y); // Name inferred.
};

class CameraManager {
public:
    static CameraManager *getInstance();
    glitch::scene::ICameraSceneNode *getCamera() const;
    bool isActiveCamera(int camera) const;
    void enterMode(int mode, LevelObject *target, float duration, int flags);

    bool releaseTouch; // Name from the sibling project.
    int unknown_04;
    int mode;
    unsigned char unknown_0c[28 - 12];
    ICamera *camera;
};

class Vehicle : public LevelObject {
public:
    int getVelDirec();
};

class Character : public LevelObject {
public:
    virtual void unknown_slot_104();
    virtual void unknown_slot_108();
    virtual void unknown_slot_10c();
    virtual void unknown_slot_110();
    virtual void unknown_slot_114();
    virtual void unknown_slot_118();
    virtual void unknown_slot_11c();
    virtual void unknown_slot_120();
    virtual void unknown_slot_124();
    virtual void unknown_slot_128();
    virtual void unknown_slot_12c();
    virtual void unknown_slot_130();
    virtual void unknown_slot_134();
    virtual void unknown_slot_138();
    virtual void unknown_slot_13c();
    virtual Vehicle *getVehicle() const;
    virtual bool isCovered() const;
    virtual void unknown_slot_148();
    virtual void unknown_slot_14c();
    virtual void unknown_slot_150();
    virtual void unknown_slot_154();
    virtual void leaveCombat();
    virtual void unknown_slot_15c();
    virtual void unknown_slot_160();
    virtual void unknown_slot_164();
    virtual void unknown_slot_168();
    virtual void unknown_slot_16c();
    virtual void unknown_slot_170();
    virtual void unknown_slot_174();
    virtual void unknown_slot_178();
    virtual void unknown_slot_17c();
    virtual void unknown_slot_180();
    virtual bool isInSnipingHUD() const;

    bool hasFlags(unsigned long long mask) const { return (characterFlags & mask) == mask; }

    enum { FLAG_FIRST = 1, FLAG_HARD_LOCK = 0x100 }; // Names invented.

    unsigned char unknown_06c[2180 - 108];
    int unknown_884;
    unsigned char unknown_888[2232 - 2184];
    unsigned long long characterFlags;
    unsigned char unknown_8c0[2400 - 2240];
    LevelObject *target;
    unsigned char unknown_964[2484 - 2404];
    bool targetLocked; // Name from the sibling project.
};

class Player : public Character {
public:
    static Player *s_player;
    void lockTarget(LevelObject *target, bool lock);
};

class Lock {
public:
    static Lock *getInstance();
    void setTarget(LevelObject *target, bool unknown);
};

struct VehicleType {
    unsigned char unknown_00[16];
    int category;
    unsigned char unknown_14[36];
};

class GameObjectManager {
public:
    static bool isJetpack(int vehicleType);

    static GameObjectManager sGom;

    unsigned char unknown_00[16];
    VehicleType *vehicleTypes;
};

// Lets touches move the camera and lets taps lock and release targets.
class HudScreen : public HudElement {
public:
    HudScreen();
    virtual ~HudScreen();
    virtual void update(double elapsed);
    virtual void processTouch(long id);
    virtual void processTouchRelease();
    virtual bool isUsed() const;

    void resetTouch();
    void debug(glitch::video::IVideoDriver *driver);
    bool isInsideScreenZone(LevelObject *object, glitch::core::rect<int> zone) const;
    bool isInsideScreenInnerZone(LevelObject *object) const;
    bool isInsideScreenOuterZone(LevelObject *object) const;
    LevelObject *getClickedTarget(glitch::core::line3d<float> ray, bool charactersOnly) const;
    LevelObject *tappedTarget(glf::Point<short> &point, const glitch::core::vector3d<float> &origin) const;
    glitch::core::vector3d<float> getCameraFarPoint();
    void drag();
    void endDrag();
    void singleTap();
    void doubleTap();

private:
    void setupScreenZones();

    bool enabled;
    bool touched;
    bool dragging;
    int tapCount;
    unsigned int touchTime;
    glf::Point<short> touchPoint;
    glf::Point<short> previousPoint;
    glf::Point<short> displacement;
    glitch::core::rect<int> innerZone;
    glitch::core::rect<int> outerZone;
};

class CHudManager {
public:
    CHudManager();
    ~CHudManager();
    static CHudManager *getInstance()
    {
        static CHudManager s_hudManager;
        return &s_hudManager;
    }

    unsigned char unknown_00[268];
    ITouchable *screen;
    unsigned char unknown_110[4]; // Real size unknown.
};

extern bool gDebugScreenTargeting;
extern bool g_cameraSmoothHardlocking;
extern float g_cameraSmoothHardlockingFreelookTime;
extern float g_cameraSmoothHardlockingSwitchTime;
extern glitch::core::line3d<float> _ray;

namespace std {

// Partial vector with the layout of libstdc++.
template <typename T, typename Alloc = allocator<T> >
class vector {
public:
    size_t size() const { return last - first; }
    T &operator[](size_t index) { return first[index]; }
    void clear() { last = first; }

private:
    T *first;
    T *last;
    T *capacity;
};

}

typedef std::vector<glitch::core::aabbox3d<float>, GameAllocator<glitch::core::aabbox3d<float> > > BoxList;

extern BoxList boxes;
extern BoxList tboxes;

class IDebuggerTab {
public:
    virtual ~IDebuggerTab();
};

class CharacterTab : public IDebuggerTab {
public:
    CharacterTab(Character *character, const char *next, const char *previous);

private:
    unsigned char unknown_04[476];
};

class VehicleTab : public IDebuggerTab {
public:
    VehicleTab(Vehicle *vehicle, const char *next, const char *previous);

private:
    unsigned char unknown_04[124];
};

extern IDebuggerTab *g_currentTargetDebuggerTab;

inline void glitch::intrusive_ptr_release(const IReferenceCounted *object)
{
    object->drop();
}

#endif
