// FLAGS: -O3 -fno-strict-aliasing
// Adapted from the matched Miami Vindication VirtualButton.cpp. Rio adds two
// optional callbacks, two event values, locking and the hardware key checks.
class IEvent {
public:
    explicit IEvent(int id) : eventID(id) {}
    virtual ~IEvent() {}
    virtual int getEventID() const;

protected:
    int eventID;
};

struct EvVButton {
    struct ButtonType {
        // Two buttons are ignored while hardware keys are available.
        enum Type { FirstKeyButton = 22, SecondKeyButton = 23, ForceWidth = 0x7fffffff };
    };
};

class EvVirtualButton : public IEvent {
public:
    enum Action { Pressed, Held, Released, Canceled, ForceWidth = 0x7fffffff };

    EvVirtualButton(Action action, EvVButton::ButtonType::Type type, int unknown_10 = -1, int unknown_14 = 0)
        : IEvent(13), action(action), buttonType(type), unknown_10(unknown_10), unknown_14(unknown_14)
    {
    }
    virtual ~EvVirtualButton() {}

private:
    Action action;
    EvVButton::ButtonType::Type buttonType;
    int unknown_10;
    int unknown_14;
};

class EventManager {
public:
    static EventManager *getInstance();
    void raise(const IEvent &event);
};

struct vector2df {
    float X;
    float Y;
};

struct HudTouchRegion {
    vector2df UpperLeftCorner;
    vector2df LowerRightCorner;
};

class Application {
public:
    static Application *s_application;

    int getPowerAConnected();
    void GetScreenScaleFactors(float &x, float &y) const;
};

extern bool isKeyEnabled;

class TouchScreenBase {
public:
    static TouchScreenBase *s_touchScreenBase;

    virtual void unknownSlot00();
    virtual void unknownSlot04();
    virtual void unknownSlot08();
    virtual void unknownSlot0c();
    virtual void unknownSlot10();
    virtual void unknownSlot14();
    virtual void unknownSlot18();
    virtual void unknownSlot1c();
    virtual void unknownSlot20();
    virtual void unknownSlot24();
    virtual void unknownSlot28();
    virtual void unknownSlot2c();
    virtual void unknownSlot30();
    virtual long getTouchIDInitiatedInRegion(const HudTouchRegion &region);
    virtual long getTouchIDInRegion(const HudTouchRegion &region);
};

class IUpdatable {
public:
    virtual ~IUpdatable();
    virtual void update(double elapsed) = 0;
    virtual bool canUpdate() const;
};

class IDrawable {
public:
    virtual ~IDrawable();
    virtual void draw() const = 0;
    virtual void draw2d() const = 0;
    virtual int getDrawingLayer() const = 0;
    virtual bool canDraw() const;

private:
    int unknown_04;
};

class ITouchable { // the name is inferred
public:
    virtual void processTouch(long touch) = 0;
    virtual void processTouchRelease() = 0;
    virtual bool isUsed() const = 0;
};

class ASprite;

class HudElement : public IUpdatable, public IDrawable, public ITouchable {
public:
    HudElement(ASprite *sprite, int frame, bool hand);
    virtual ~HudElement();
    virtual void update(double elapsed);
    virtual bool canUpdate() const;
    virtual void hide();
    virtual void show();
    virtual bool isVisible() const;
    virtual bool isBlinking() const;
    virtual bool isLocked() const;
    virtual HudTouchRegion getTouchRegion();
    virtual void reset();
    virtual void setHand(bool hand);
    virtual void processTouch(long touch);
    virtual void processTouchRelease();
    virtual bool isUsed() const;
    virtual void setUsed(bool used);
    virtual void draw() const;
    virtual void draw2d() const;
    virtual int getDrawingLayer() const;
    virtual bool canDraw() const;

protected:
    enum { VISIBLE = 1, PRESSED = 2 };

    unsigned char unknown_10[20];
    unsigned int flags;
    bool wasInRegionLastFrame;
    ASprite *sprite;
    int frame;
    unsigned char unknown_34[12];
    int touchTime;
    unsigned char unknown_44[16];
    int touchId;
    HudTouchRegion touchRegion;
};

class VirtualButton : public HudElement {
public:
    VirtualButton(ASprite *sprite, int frame, EvVButton::ButtonType::Type type, bool hand,
                  void (*updateCallback)(void *), void (*drawCallback)(const void *));
    virtual ~VirtualButton() {}
    virtual void update(double elapsed);
    virtual void processTouch(long touch);
    virtual void processTouchRelease();
    virtual void draw2d() const;
    void setFrame(int frame);

private:
    EvVButton::ButtonType::Type buttonType;
    int unknown_6c;
    int unknown_70;
    void (*updateCallback)(void *);
    void (*drawCallback)(const void *);
};

VirtualButton::VirtualButton(ASprite *sprite, int frame, EvVButton::ButtonType::Type type, bool hand,
                             void (*updateCallback)(void *), void (*drawCallback)(const void *))
    : HudElement(sprite, frame, hand), buttonType(type), unknown_6c(-1), unknown_70(0),
      updateCallback(updateCallback), drawCallback(drawCallback)
{
}

void VirtualButton::processTouch(long)
{
    if ((Application::s_application->getPowerAConnected() || isKeyEnabled)
        && (buttonType == EvVButton::ButtonType::FirstKeyButton
            || buttonType == EvVButton::ButtonType::SecondKeyButton))
        return;
    if (flags & VISIBLE) {
        if (flags & PRESSED)
            EventManager::getInstance()->raise(EvVirtualButton(EvVirtualButton::Held, buttonType));
        else
            EventManager::getInstance()->raise(
                EvVirtualButton(EvVirtualButton::Pressed, buttonType, unknown_6c, unknown_70));
    }
    if (isVisible() && !isLocked())
        flags |= PRESSED;
}

void VirtualButton::processTouchRelease()
{
    if ((flags & VISIBLE) && (flags & PRESSED)) {
        if (wasInRegionLastFrame)
            EventManager::getInstance()->raise(
                EvVirtualButton(EvVirtualButton::Released, buttonType, unknown_6c, unknown_70));
        else
            EventManager::getInstance()->raise(
                EvVirtualButton(EvVirtualButton::Canceled, buttonType, unknown_6c, unknown_70));
    }
    if (isVisible() && !isLocked()) {
        flags &= ~PRESSED;
        touchTime = 0;
        touchId = 255;
    }
}

void VirtualButton::update(double)
{
    if (!(flags & VISIBLE))
        return;
    float scaleX = 0.0f;
    float scaleY = 0.0f;
    Application::s_application->GetScreenScaleFactors(scaleX, scaleY);
    TouchScreenBase *screen = TouchScreenBase::s_touchScreenBase;
    const float &x = scaleX;
    const float &y = scaleY;
    HudTouchRegion region;
    region.UpperLeftCorner.X = x * touchRegion.UpperLeftCorner.X;
    region.UpperLeftCorner.Y = y * touchRegion.UpperLeftCorner.Y;
    region.LowerRightCorner.X = x * touchRegion.LowerRightCorner.X;
    region.LowerRightCorner.Y = y * touchRegion.LowerRightCorner.Y;
    long touch = screen->getTouchIDInitiatedInRegion(region);
    if (touch != -1)
        processTouch(touch);
    else if (isUsed())
        processTouchRelease();
    wasInRegionLastFrame = screen->getTouchIDInRegion(region) != -1;
    if (updateCallback)
        updateCallback(this);
}

void VirtualButton::draw2d() const
{
    if (!(flags & VISIBLE))
        return;
    HudElement::draw2d();
    if (drawCallback)
        drawCallback(this);
}

void VirtualButton::setFrame(int value)
{
    frame = value;
}
