// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// SlideSelector::draw2d and its thunk, apart from the rest of the class because HudElement.h lacks
// ASprite::PaintFModule and the clip functions. The clipping is written out for both icons: in a
// helper function GCC predicts the branch differently and does not move it behind the function.
// Member names starting with unknown_ are uncertain.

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

void SlideSelector::draw2d() const
{
    if (!isVisible() || ScriptManager::getInstance()->isInCinematic())
        return;
    setAlpha();
    sprite->PaintFrame(frame, 0, 0, 0);
    if (slideOffset != 0) {
        SpriteColor colors[4];
        if (region.right - region.left > 0.0f) {
            const int firstModule = sprite->GetFrame(displayedIcon)->firstModule;
            const SpriteFrameModule *module = sprite->GetFModule(firstModule);
            sprite->setClip(static_cast<int>(region.left - module->x - slideOffset),
                            static_cast<int>(region.top - module->y), static_cast<int>(region.right - region.left),
                            static_cast<int>(region.bottom - region.top));
        }
        for (int i = 0; i < 4; ++i)
            colors[i].set(255 - neighborAlpha, 255, 255, 255);
        ASprite::s_global_color = colors;
        sprite->PaintFModule(displayedIcon, 0, static_cast<int>(slideOffset), 0, 0);
        if (region.right - region.left > 0.0f) {
            const int firstModule = sprite->GetFrame(neighborIcon)->firstModule;
            const SpriteFrameModule *module = sprite->GetFModule(firstModule);
            sprite->setClip(static_cast<int>(region.left - module->x - neighborOffset),
                            static_cast<int>(region.top - module->y), static_cast<int>(region.right - region.left),
                            static_cast<int>(region.bottom - region.top));
        }
        for (int i = 0; i < 4; ++i)
            colors[i].set(neighborAlpha, 255, 255, 255);
        ASprite::s_global_color = colors;
        sprite->PaintFModule(neighborIcon, 0, static_cast<int>(neighborOffset), 0, 0);
    } else {
        sprite->PaintFModule(displayedIcon, 0, 0, 0, 0);
    }
    sprite->setClip(0, 0, -1, -1);
    resetAlpha();
}
