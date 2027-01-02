// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
void operator delete(void *) throw();

namespace glitch {
namespace video {
struct SColor {
    SColor() {}
    SColor(unsigned char red, unsigned char green, unsigned char blue, unsigned char alpha)
        : red(red), green(green), blue(blue), alpha(alpha) {}
    unsigned char red, green, blue, alpha;
};
}
}

class ASprite {
public:
    static glitch::video::SColor *s_global_color;
    void PaintFrame(int frame, int x, int y, int flags) const;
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

class ITouchable {
public:
    virtual void processTouch(long touch) = 0;
    virtual void processTouchRelease() = 0;
    virtual bool isUsed() const = 0;
};

struct TouchRegion {
    float getLeft() const { return left; }
    float getTop() const { return top; }
    float getRight() const { return right; }
    float getBottom() const { return bottom; }

    float left, top, right, bottom;
};

// Partial layout: 104 bytes in total.
class HudElement : public IUpdatable, public IDrawable, public ITouchable {
public:
    HudElement(ASprite *sprite, int frame, bool unknown);
    virtual ~HudElement();
    virtual void update(double elapsed);
    virtual bool canUpdate() const;
    virtual void hide();
    virtual void show();
    virtual bool isVisible() const;
    virtual bool isBlinking() const;
    virtual bool isLocked() const;
    virtual TouchRegion getTouchRegion();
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
    enum { ACTIVE = 1 };
    // Inferred: with the two returns update() has its retail order of blocks.
    bool isActive() const
    {
        if (flags & ACTIVE)
            return true;
        return false;
    }

    unsigned char unknown_10[0x14];
    unsigned int flags;                      // +0x24
    unsigned char unknown_28[4];
    ASprite *sprite;                         // +0x2c
    int frame;                               // +0x30
    unsigned char unknown_34[0x10];
    mutable glitch::video::SColor colors[4]; // +0x44
    unsigned char unknown_54[4];
    TouchRegion touchRegion;                 // +0x58
};

class Application {
public:
    static Application *s_application;
    void GetScreenScaleFactors(float &x, float &y) const;
};

class TouchScreenBase {
public:
    virtual ~TouchScreenBase();
    virtual void update(double elapsed);
    virtual bool canUpdate() const;
    virtual float getLeftBound() const = 0;
    virtual float getRightBound() const = 0;
    virtual float getTopBound() const = 0;
    virtual float getBottomBound() const = 0;
    virtual void touchBegan();
    virtual void touchMoved();
    virtual void touchEnded();
    virtual void touchCancelled();
    virtual bool isRegionPressed(const TouchRegion &region) const;
    virtual long getTouchIDInitiatedInRegion(const TouchRegion &region) const;
    virtual long getTouchIDInRegion(const TouchRegion &region) const;
    virtual void getTouchPoint(long touch);
    virtual int getTouchType(long touch);
    virtual void getFirstTouchPoint(long touch);
    virtual int getNumPoints(long touch) const;
    virtual void getTouchDisplacement(long touch) const;
    virtual int getSwipeDirection(long touch) const;

    void clearTouchPoint(long touch);

    static TouchScreenBase *s_touchScreenBase;
};

class SwipeButton : public HudElement {
public:
    SwipeButton(ASprite *sprite, int frame);
    virtual ~SwipeButton() {}
    virtual void update(double elapsed);
    virtual void processTouch(long touch);
    virtual void processTouchRelease();
    virtual void draw2d() const;

private:
    int swipeDirection; // +0x68
};

SwipeButton::SwipeButton(ASprite *sprite, int frame)
    : HudElement(sprite, frame, false), swipeDirection(0)
{
}

void SwipeButton::processTouch(long touch)
{
    if (isActive()) {
        TouchScreenBase *touchScreen = TouchScreenBase::s_touchScreenBase;
        int direction = touchScreen->getSwipeDirection(touch);
        if (direction) {
            swipeDirection = direction;
            touchScreen->clearTouchPoint(touch);
        } else {
            swipeDirection = 0;
        }
    }
}

void SwipeButton::processTouchRelease()
{
}

void SwipeButton::update(double)
{
    float scaleX = 0.0f;
    float scaleY = 0.0f;
    Application::s_application->GetScreenScaleFactors(scaleX, scaleY);
    if (isActive()) {
        TouchScreenBase *touchScreen = TouchScreenBase::s_touchScreenBase;
        TouchRegion region;
        region.left = scaleX * touchRegion.getLeft();
        region.top = scaleY * touchRegion.getTop();
        region.right = scaleX * touchRegion.getRight();
        region.bottom = scaleY * touchRegion.getBottom();
        long touch = touchScreen->getTouchIDInitiatedInRegion(region);
        if (touch != -1)
            processTouch(touch);
    }
}

void SwipeButton::draw2d() const
{
    if (isActive())
        sprite->PaintFrame(frame, 0, 0, 0);
}
