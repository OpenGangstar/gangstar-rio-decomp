// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// The declarations follow HudElement.h, which lacks ASprite::PaintFModule. Member names starting with unknown_ and all flag meanings
// that no retail function name supports are uncertain.

void operator delete(void *memory) throw();

namespace glitch {
namespace core {

template <typename T>
class rect {
public:
    rect() : left(0), top(0), right(0), bottom(0) {}
    rect(const rect<T> &other) : left(other.left), top(other.top), right(other.right), bottom(other.bottom) {}

    rect(T left, T top, T right, T bottom) : left(left), top(top), right(right), bottom(bottom) {}

    bool isRectCollided(const rect<T> &other) const
    {
        return bottom > other.top && top < other.bottom && right > other.left && left < other.right;
    }

    T left;
    T top;
    T right;
    T bottom;
};

}
}

typedef glitch::core::rect<float> Region;

struct SpriteColor {
    void set(unsigned char alpha, unsigned char red, unsigned char green, unsigned char blue)
    {
        a = alpha;
        b = blue;
        g = green;
        r = red;
    }

    unsigned char b;
    unsigned char g;
    unsigned char r;
    unsigned char a;
};

// Sprite data holds its 16-bit fields without alignment.
struct __attribute__((packed)) SpriteFrame {
    short moduleCount;
    unsigned char unknown_02[18];
    short firstModule;
};

struct __attribute__((packed)) SpriteFrameModule {
    unsigned short module;
    short x;
    short y;
};

struct __attribute__((packed)) SpriteModule {
    unsigned char unknown_00[6];
    short width;
    short height;
};

struct SpriteBounds {
    int left;
    int right;
    int top;
    int bottom;
};

struct ClipRectangle {
    ClipRectangle() : left(0), top(0), right(-1), bottom(-1) {}

    int left;
    int top;
    int right;
    int bottom;
};

class ASprite {
public:
    const SpriteFrame *GetFrame(int frame) const;
    const SpriteFrameModule *GetFModule(int index) const;
    const SpriteModule *GetModule(int module) const;
    const SpriteBounds &GetFrameBoundingRect(int frame) const;
    void PaintFrame(int frame, int x, int y, int flags) const;
    void PaintFModule(int module, int x, int y, int unknown_1, int unknown_2) const;

    int GetFrameWidth(int frame) const // Name inferred; inlined in retail.
    {
        return GetFrameBoundingRect(frame).right - GetFrameBoundingRect(frame).left;
    }

    void setClip(int left, int top, int right, int bottom)
    {
        clip.left = left;
        clip.top = top;
        clip.right = right;
        clip.bottom = bottom;
    }

    static SpriteColor *s_global_color;

    unsigned char unknown_00[40];
    ClipRectangle clip;
};

class IUpdatable {
public:
    virtual ~IUpdatable() {}
    virtual void update(double elapsed) = 0;
    virtual bool canUpdate() const = 0;
};

class IDrawable {
public:
    IDrawable() : unknown_04(0) {}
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
    HudElement(ASprite *sprite, int frame, bool hand);
    virtual ~HudElement();
    virtual void update(double elapsed);
    virtual bool canUpdate() const;
    virtual void hide();
    virtual void show();
    virtual bool isVisible() const;
    virtual bool isBlinking() const;
    virtual bool isLocked() const;
    virtual Region getTouchRegion();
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

    void SetElemRegion(float left, float top, float right, float bottom);
    void ReSetElemRegion(float scaleX, float scaleY);
    void calculateFrameRegion(Region &region, int frame) const;
    void setAlpha() const;
    void resetAlpha() const;
    void drawNumber(int number, int x, int y, int spacing) const;
    void drawBigNumber(int number, int x, int y, int spacing) const;
    void blink(bool enabled, bool force);
    void lock(bool locked);
    void setWasInRegionLastFrame(bool value);
    void SetFrame(int frame);
    void setXY(int x, int y);
    void getXY(int &x, int &y) const;

    static int s_dt;

    // Shows the element at full strength again; name from the sibling projects.
    void poke()
    {
        fadeTimer = 0;
        alpha = 255;
    }

protected:
    enum {
        FLAG_VISIBLE = 1,
        FLAG_USED = 2,
        FLAG_FADES = 4,
        FLAG_HAND = 8,
        FLAG_BLINKING = 16,
        FLAG_TRANSLUCENT = 32,
        FLAG_LOCKED = 64
    };

    bool keepsPosition; // Not moved by i_moveHud.
    int offsetX;
    int offsetY;
    int originX;
    int originY;
    unsigned int flags;
    bool wasInRegionLastFrame;
    ASprite *sprite;
    int frame;
    int minimumAlpha;
    unsigned int fadeDelay;
    int fadeDuration;
    mutable unsigned int fadeTimer;
    mutable SpriteColor colors[4];
    mutable int alpha;
    Region touchRegion;
};

class ScriptManager {
public:
    static ScriptManager *getInstance();
    bool isInCinematic() const;
};

struct TouchPoint {
    short x;
    short y;
};

// Unnamed slots keep the called virtual functions at their retail positions.
class TouchScreenBase {
public:
    virtual void unknown_00();
    virtual void unknown_04();
    virtual void unknown_08();
    virtual void unknown_0c();
    virtual void unknown_10();
    virtual void unknown_14();
    virtual void unknown_18();
    virtual void unknown_1c();
    virtual void unknown_20();
    virtual void unknown_24();
    virtual void unknown_28();
    virtual void unknown_2c();
    virtual void unknown_30();
    virtual void unknown_34();
    virtual void unknown_38();
    virtual const TouchPoint &getPosition(long touch) const; // The name is a guess.
    virtual void unknown_40();
    virtual const TouchPoint &getStartPosition(long touch) const; // The name is a guess.

    static TouchScreenBase *s_touchScreenBase;
};

// An icon that the player changes with a sideways slide or a tap on either half.
class SlideSelector : public HudElement {
public:
    enum eEventType { EVENT_PRESS, EVENT_HOLD, EVENT_RELEASE };
    enum eEventAction { ACTION_CANCEL = -1, ACTION_SELECT, ACTION_NEXT, ACTION_PREVIOUS, ACTION_TAP };

    SlideSelector(ASprite *sprite, int frame, int firstIcon, int tapFrame);
    virtual ~SlideSelector();
    virtual void update(double elapsed);
    virtual bool isVisible() const;
    virtual void processTouch(long touch);
    virtual void processTouchRelease();
    virtual void draw2d() const;
    virtual int getNextIcon(int icon) = 0;
    virtual int getPrevIcon(int icon) = 0;
    virtual void notify(eEventType type, eEventAction action) = 0;

protected:
    void processSnapAnimation(double elapsed);
    short getModuleWidth(int icon);

    // Same work as HudElement's touch functions, which retail expands here.
    void beginUse()
    {
        if (isVisible() && !isLocked())
            flags |= FLAG_USED;
    }
    void endUse()
    {
        if (isVisible() && !isLocked()) {
            poke();
            flags &= ~FLAG_USED;
        }
    }
    // Whether this step would carry the icon past its resting position.
    bool passesRest(float step, double speed) const
    {
        if (speed > 0) {
            if (!(slideOffset + step > 0))
                return false;
        } else if (!(slideOffset + step < 0)) {
            return false;
        }
        return true;
    }

    int icon;
    int displayedIcon;
    int neighborIcon;
    double slideOffset;
    double neighborOffset;
    double startOffset;
    int slideWidth;
    int neighborAlpha;
    bool iconChanged;
    bool touchedRightHalf;
    bool touchedTapFrame;
    int tapFrame;
    double snapDuration;
    double snapSpeed;
    Region region;
};

SlideSelector::SlideSelector(ASprite *sprite, int frame, int firstIcon, int tapFrame)
    : HudElement(sprite, frame, true), icon(firstIcon), displayedIcon(firstIcon), neighborIcon(firstIcon),
      slideOffset(0), neighborOffset(0), startOffset(0), iconChanged(false), tapFrame(tapFrame), snapDuration(100)
{
}

SlideSelector::~SlideSelector()
{
}

void SlideSelector::processTouch(long touch)
{
    if (isVisible() && !isLocked()) {
        TouchScreenBase *screen = TouchScreenBase::s_touchScreenBase;
        const bool used = flags & FLAG_USED;
        if (!used) {
            iconChanged = false;
            displayedIcon = icon;
            const TouchPoint &position = screen->getPosition(touch);
            touchedRightHalf = position.x > (touchRegion.left + touchRegion.right) * 0.5f;
            if (tapFrame == -1) {
                touchedTapFrame = false;
            } else {
                Region tapRegion;
                calculateFrameRegion(tapRegion, tapFrame);
                touchedTapFrame = position.x > tapRegion.left && position.x < tapRegion.right;
            }
            notify(EVENT_PRESS, ACTION_CANCEL);
        } else {
            notify(EVENT_HOLD, ACTION_CANCEL);
            const TouchPoint &position = screen->getPosition(touch);
            const TouchPoint &start = screen->getStartPosition(touch);
            slideOffset = position.x - start.x + startOffset;
        }
    }
    beginUse();
}

void SlideSelector::processTouchRelease()
{
    if (isVisible() && !isLocked() && (flags & FLAG_USED)) {
        bool changed = false;
        if (displayedIcon != icon) {
            notify(EVENT_RELEASE, ACTION_SELECT);
            changed = true;
        } else if (slideOffset - startOffset == 0) {
            neighborIcon = displayedIcon;
            neighborOffset = 0;
            if (touchedTapFrame) {
                notify(EVENT_RELEASE, ACTION_TAP);
            } else if (touchedRightHalf) {
                displayedIcon = getNextIcon(displayedIcon);
                slideWidth = (getModuleWidth(displayedIcon) + getModuleWidth(neighborIcon)) / 2;
                slideOffset = slideWidth;
                notify(EVENT_RELEASE, ACTION_NEXT);
                changed = true;
            } else {
                displayedIcon = getPrevIcon(displayedIcon);
                slideWidth = (getModuleWidth(displayedIcon) + getModuleWidth(neighborIcon)) / 2;
                slideOffset = -slideWidth;
                notify(EVENT_RELEASE, ACTION_PREVIOUS);
                changed = true;
            }
        }
        if (displayedIcon == icon && !changed)
            notify(EVENT_RELEASE, ACTION_CANCEL);
        if (neighborIcon != displayedIcon)
            iconChanged = true;
        snapSpeed = -slideOffset / snapDuration;
    }
    endUse();
}

bool SlideSelector::isVisible() const
{
    return (flags & FLAG_VISIBLE) && !ScriptManager::getInstance()->isInCinematic();
}

void SlideSelector::update(double elapsed)
{
    const int next = getNextIcon(displayedIcon);
    if (iconChanged) {
        processSnapAnimation(elapsed);
        return;
    }
    if (next == displayedIcon) {
        slideOffset = 0;
        return;
    }
    if (slideOffset == 0)
        return;
    if (slideOffset > 0) {
        neighborOffset = -1;
        neighborIcon = getPrevIcon(displayedIcon);
    } else {
        neighborOffset = 1;
        neighborIcon = next;
    }
    slideWidth = (getModuleWidth(displayedIcon) + getModuleWidth(neighborIcon)) / 2;
    neighborOffset *= slideWidth;
    const float progress = static_cast<float>(slideOffset) / -static_cast<float>(neighborOffset);
    if (progress >= 0.5f) {
        const int previous = displayedIcon;
        displayedIcon = neighborIcon;
        neighborIcon = previous;
        slideOffset += neighborOffset;
        startOffset += neighborOffset;
        neighborOffset = -neighborOffset;
    }
    neighborAlpha = static_cast<int>(progress * 255.0f);
    neighborOffset += slideOffset;
}

short SlideSelector::getModuleWidth(int icon)
{
    Region iconRegion;
    calculateFrameRegion(iconRegion, icon);
    return static_cast<short>(iconRegion.right - iconRegion.left);
}

void SlideSelector::processSnapAnimation(double elapsed)
{
    if (slideOffset != 0) {
        const double speed = snapSpeed;
        float step = elapsed * speed;
        if (passesRest(step, speed))
            step = -static_cast<float>(slideOffset);
        neighborOffset += step;
        slideOffset += step;
        const int distance = static_cast<int>(slideOffset);
        neighborAlpha =
            static_cast<int>(static_cast<float>(distance < 0 ? -distance : distance) / slideWidth * 255.0f);
    } else {
        slideOffset = 0;
        startOffset = 0;
        iconChanged = false;
        displayedIcon = icon;
    }
}
