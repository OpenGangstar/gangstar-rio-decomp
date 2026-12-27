#ifndef RIO_INPUT_ANALOGSTICK_H
#define RIO_INPUT_ANALOGSTICK_H

#include "../hud/HudElement.h"

namespace glf {
template <typename T>
struct Point {
    T x;
    T y;
};
}

class Application {
public:
    static Application *GetInstance() { return s_application; }
    void GetScreenScaleFactors(float &x, float &y) const;

private:
    static Application *s_application;
};

// Only the slots used here are declared by name.
class TouchScreenBase {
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
    virtual bool isRegionPressed(const Region &region) const;
    virtual long getTouchIDInitiatedInRegion(const Region &region) const;
    virtual long getTouchIDInRegion(const Region &region) const;
    virtual const glf::Point<short> *getTouchPoint(long id);
    virtual int getTouchType(long id);
    virtual const glf::Point<short> *getFirstTouchPoint(long id);

    static TouchScreenBase *s_touchScreenBase;
};

class IEvent {
public:
    IEvent(int id) : id(id) {}
    virtual ~IEvent() {}
    virtual int getEventID() const;

private:
    int id;
};

class EventManager {
public:
    static EventManager *getInstance();
    void raise(const IEvent &event);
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

class EvLeftRightStickMove : public IEvent {
public:
    EvLeftRightStickMove(bool right, float strength) : IEvent(9), right(right), strength(strength) {}

private:
    bool right;
    float strength;
};

class EvLeftRightStickReleased : public IEvent {
public:
    EvLeftRightStickReleased(bool right, float strength) : IEvent(10), right(right), strength(strength) {}

private:
    bool right;
    float strength;
};

class EvUpDownStickMove : public IEvent {
public:
    EvUpDownStickMove(bool up, float strength) : IEvent(11), up(up), strength(strength) {}

private:
    bool up;
    float strength;
};

class EvUpDownStickReleased : public IEvent {
public:
    EvUpDownStickReleased(bool up, float strength) : IEvent(12), up(up), strength(strength) {}

private:
    bool up;
    float strength;
};

class AnalogStick : public HudElement {
public:
    enum Mode { MODE_LEFT_RIGHT, MODE_UP_DOWN, MODE_FREE, MODE_FORCE_INT = 0x7fffffff };

    AnalogStick(ASprite *sprite, int frame, int knobFrame);
    virtual ~AnalogStick() {}
    virtual void update(double elapsed);
    virtual void reset();
    virtual void processTouch(long id);
    virtual void processTouchRelease();
    virtual void draw2d() const;
    void switchMode(Mode mode);

private:
    int unknown_68;
    int radius;
    float direction;
    bool right;
    bool up;
    float strength;
    float knobX;
    float knobY;
    float knobCenterX;
    float knobCenterY;
    float drawPositionX;
    float drawPositionY;
    Mode mode;
    int knobFrame;
};

#endif
