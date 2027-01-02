#ifndef RIO_INPUT_TOUCHSCREENBASE_H
#define RIO_INPUT_TOUCHSCREENBASE_H

namespace glf {

template <typename T>
struct Point {
    Point() {}
    Point(T x, T y) : x(x), y(y) {}
    Point(const Point &other) : x(other.x), y(other.y) {}

    T x;
    T y;
};

struct CoreEvent;

}

namespace glitch {
namespace core {

template <typename T>
struct vector2d {
    vector2d(T x, T y) : X(x), Y(y) {}
    bool operator<=(const vector2d<T> &other) const { return X <= other.X && Y <= other.Y; }
    bool operator>=(const vector2d<T> &other) const { return X >= other.X && Y >= other.Y; }

    T X;
    T Y;
};

template <typename T>
class rect {
public:
    bool isPointInside(const vector2d<T> &point) const
    {
        return UpperLeftCorner <= point && LowerRightCorner >= point;
    }

    vector2d<T> UpperLeftCorner;
    vector2d<T> LowerRightCorner;
};

}
}

// Only for the return type of getTouchIDList(); TouchScreenBaseList.cpp defines both.
template <typename T> class GameAllocator;
namespace std {
template <typename T, typename Allocator> class list;
}

class IUpdatable {
public:
    virtual ~IUpdatable() {}
    virtual void update(double elapsed) = 0;
    virtual bool canUpdate() const;
};

// Collects the touches of the screen, and of the touch pads of the Xperia Play.
class TouchScreenBase : public IUpdatable {
public:
    // Names inferred from the use of the pads.
    enum TouchType { TOUCH_SCREEN, TOUCH_RIGHT_PAD, TOUCH_LEFT_PAD };

    TouchScreenBase();
    virtual ~TouchScreenBase();
    virtual void update(double time);
    virtual float getLeftBound() const = 0;
    virtual float getRightBound() const = 0;
    virtual float getTopBound() const = 0;
    virtual float getBottomBound() const = 0;
    virtual void touchBegan(const glf::Point<short> &point, long id, int type);
    virtual void touchMoved(const glf::Point<short> &point, long id, int type);
    virtual void touchEnded(const glf::Point<short> &point, long id, int type);
    virtual void touchCancelled(const glf::Point<short> &point, long id, int type);
    virtual bool isRegionPressed(const glitch::core::rect<float> &region) const;
    virtual long getTouchIDInitiatedInRegion(const glitch::core::rect<float> &region) const;
    virtual long getTouchIDInRegion(const glitch::core::rect<float> &region) const;
    virtual glf::Point<short> *getTouchPoint(long id);
    virtual int getTouchType(long id);
    virtual glf::Point<short> *getFirstTouchPoint(long id);
    virtual int getNumPoints(long id) const;
    virtual glf::Point<short> getTouchDisplacement(long id) const;
    virtual int getSwipeDirection(long id) const;
    virtual std::list<long, GameAllocator<long> > getTouchIDList() const;

    void clear();
    void clearTouchPoint(long id);
    void enable();
    void disable();
    bool isEnabled() const;
    unsigned int getTouchIDList(long *ids, unsigned int capacity) const;

    static TouchScreenBase *s_touchScreenBase;

protected:
    long getID(long externalId);

private:
    enum { TOUCH_COUNT = 8 };

    struct TouchPoint {
        TouchPoint() : hasPoints(false), active(false) {}

        glf::Point<short> first;
        glf::Point<short> current;
        glf::Point<short> updated; // The current point at the last update.
        glf::Point<short> displacement; // Movement between the last two updates.
        glf::Point<short> previous;
        double lastTouchTime;
        bool hasPoints;
        int numPoints;
        int swipeDirection;
        bool active;
        long externalId;
        int type;
    };

    void _trace(const char *message) const;

    TouchPoint points[TOUCH_COUNT];
    double currentTime;
    bool enabled;
    int slotCount;
    static const double CLEAN_UP_DELAY;
};

extern bool XPERIAisSTU;

// State of the touch pads of the Xperia Play. The names are those of retail.
extern int i_firstPoint_X;
extern int i_firstPoint_Y;
extern int i_firstPonnt_X_RighTouchPad;
extern int i_firstPonnt_Y_RighTouchPad;
extern int m_AccelerationTurnXpe;
extern int m_AccelerationLeanXpe;
extern int m_KeyboardTurnXpe;
extern float m_intensity;
extern float m_angle;
extern long leftTouchId;

struct TouchVector {
    TouchVector(int x, int y) : x(x), y(y) {}

    int x;
    int y;
};

extern TouchVector xpe_firstTouch;
extern TouchVector xpe_vecTouch;

extern "C" double sqrt(double value);
extern "C" double atan2(double y, double x);

namespace glf {
class Console {
public:
    static void Println(const char *format, ...);
};
}

namespace gameswf {

class ASValue {
public:
    ASValue(int value);
    ~ASValue() { dropRefs(); }
    void dropRefs();

private:
    int unknown_00[3];
};

class CharacterHandle {
public:
    ~CharacterHandle();
    void invokeMethod(const char *name, const ASValue *arguments, int count);

private:
    int unknown_00[4];
    char unknown_10[20]; // Retail guards the stack of every function with such an object, so it has a text buffer.
};

class RenderFX {
public:
    CharacterHandle getRootHandle() const;
};

}

class MenuFlash {
public:
    int unknown_00;
    gameswf::RenderFX *renderFX;
};

class MenuMgr {
public:
    static MenuMgr *getInstance();

    int unknown_00[4];
    MenuFlash *unknown_10;
    int unknown_14;
    MenuFlash *unknown_18;
};

class StateMachine {
public:
    static bool s_isInMainMenu;
    static bool s_isInInGameMenu;
};

class Application {
public:
    static Application *GetInstance() { return s_application; }
    bool getPowerAConnected();

private:
    static Application *s_application;
};

class Vehicle {
public:
    unsigned char unknown_00[80];
    int vehicleType;
    unsigned char unknown_54[140 - 84];
    float keyboardTurn; // Names of these three inferred from the pad variables.
    float turn;
    float lean;
};

// Only the slot used here is declared by name.
class Character {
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
    virtual void unknown_slot_03c();
    virtual void unknown_slot_040();
    virtual void unknown_slot_044();
    virtual void unknown_slot_048();
    virtual void unknown_slot_04c();
    virtual void unknown_slot_050();
    virtual void unknown_slot_054();
    virtual void unknown_slot_058();
    virtual void unknown_slot_05c();
    virtual void unknown_slot_060();
    virtual void unknown_slot_064();
    virtual void unknown_slot_068();
    virtual void unknown_slot_06c();
    virtual void unknown_slot_070();
    virtual void unknown_slot_074();
    virtual void unknown_slot_078();
    virtual void unknown_slot_07c();
    virtual void unknown_slot_080();
    virtual void unknown_slot_084();
    virtual void unknown_slot_088();
    virtual void unknown_slot_08c();
    virtual void unknown_slot_090();
    virtual void unknown_slot_094();
    virtual void unknown_slot_098();
    virtual void unknown_slot_09c();
    virtual void unknown_slot_0a0();
    virtual void unknown_slot_0a4();
    virtual void unknown_slot_0a8();
    virtual void unknown_slot_0ac();
    virtual void unknown_slot_0b0();
    virtual void unknown_slot_0b4();
    virtual void unknown_slot_0b8();
    virtual void unknown_slot_0bc();
    virtual void unknown_slot_0c0();
    virtual void unknown_slot_0c4();
    virtual void unknown_slot_0c8();
    virtual void unknown_slot_0cc();
    virtual void unknown_slot_0d0();
    virtual void unknown_slot_0d4();
    virtual void unknown_slot_0d8();
    virtual void unknown_slot_0dc();
    virtual void unknown_slot_0e0();
    virtual void unknown_slot_0e4();
    virtual void unknown_slot_0e8();
    virtual void unknown_slot_0ec();
    virtual void unknown_slot_0f0();
    virtual void unknown_slot_0f4();
    virtual void unknown_slot_0f8();
    virtual void unknown_slot_0fc();
    virtual void unknown_slot_100();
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
};

class Player {
public:
    static Character *s_player;
};

struct VehicleType {
    unsigned char unknown_00[16];
    int category;
    unsigned char unknown_14[36];
};

class GameObjectManager {
public:
    static bool isAirplane(int vehicleType);

    static GameObjectManager sGom;

    unsigned char unknown_00[16];
    VehicleType *vehicleTypes;
};

class ICamera {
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
    virtual void rotate(int x, int y); // Name invented.
};

class CameraManager {
public:
    static CameraManager *getInstance();

    unsigned char unknown_00[28];
    ICamera *camera;
};

struct HudControl {
    unsigned char unknown_00[106];
    bool unknown_6a;
};

class CHudManager {
public:
    static CHudManager *getInstance();

    unsigned char unknown_00[188];
    HudControl *unknown_bc;
};

class IEvent {
public:
    IEvent(int id) : id(id) {}
    virtual ~IEvent() {}
    virtual int getEventID() const;

private:
    int id;
};

class EvStickMove : public IEvent {
public:
    EvStickMove(float direction, float strength) : IEvent(7), direction(direction), strength(strength) {}

private:
    float direction;
    float strength;
};

class EvStickReleased : public IEvent {
public:
    EvStickReleased(float direction, float strength) : IEvent(8), direction(direction), strength(strength) {}

private:
    float direction;
    float strength;
};

class EventManager {
public:
    static EventManager *getInstance();
    void raise(const IEvent &event);
};

#endif
