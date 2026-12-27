// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
void operator delete(void *memory);

class ASprite {
public:
    void PaintFrame(int frame, int x, int y, int flags) const;
};

struct HudTouchRegion;

namespace EvVButton {
struct ButtonType {
    enum Type { Type16 = 16 };
};
}

class IUpdatable {
public:
    virtual ~IUpdatable() {}
    virtual void update(double elapsed) = 0;
    virtual bool canUpdate() const = 0;
};

class IDrawable {
public:
    virtual ~IDrawable() {}
    virtual void draw() const = 0;
    virtual void draw2d() const = 0;
    virtual int getDrawingLayer() const = 0;
    virtual bool canDraw() const = 0;

private:
    int unknown_04;
};

class ITouchable {
public:
    virtual void processTouch(long touch) = 0;
    virtual void processTouchRelease() = 0;
    virtual bool isUsed() const = 0;
};

class HudElement : public IUpdatable, public IDrawable, public ITouchable {
public:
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
    unsigned char unknown_10[20];
    unsigned int flags;  // bit 0 is set while the element is active
    int unknown_28;
    ASprite *sprite;
    unsigned char unknown_30[44];
};

class VirtualButton : public HudElement {
public:
    VirtualButton(ASprite *sprite, int frame, EvVButton::ButtonType::Type type, bool flag,
                  void (*onTouch)(void *), void (*onRelease)(const void *));
    virtual ~VirtualButton() {}
    virtual void update(double elapsed);
    virtual void processTouch(long touch);
    virtual void processTouchRelease();
    virtual void draw2d() const;

private:
    unsigned char unknown_5c[32];
};

class ToggleButton : public VirtualButton {
public:
    ToggleButton(ASprite *sprite, int frame, int inactiveFrame);
    virtual ~ToggleButton() {}
    virtual void processTouch(long touch);
    virtual void processTouchRelease();
    virtual void draw2d() const;

private:
    int inactiveFrame;
    bool toggled;
    bool touchLatched;
};

ToggleButton::ToggleButton(ASprite *sprite, int frame, int inactiveFrame)
    : VirtualButton(sprite, frame, EvVButton::ButtonType::Type16, false, 0, 0),
      inactiveFrame(inactiveFrame), toggled(true), touchLatched(false)
{
}

void ToggleButton::processTouchRelease()
{
    VirtualButton::processTouchRelease();
    touchLatched = false;
}

void ToggleButton::processTouch(long touch)
{
    if (flags & 1) {
        VirtualButton::processTouch(touch);
        if (!touchLatched)
            toggled = !toggled;
        touchLatched = true;
    }
}

void ToggleButton::draw2d() const
{
    if (flags & 1) {
        if (toggled)
            VirtualButton::draw2d();
        else
            sprite->PaintFrame(inactiveFrame, 0, 0, 0);
    }
}
