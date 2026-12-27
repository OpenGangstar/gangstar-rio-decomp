#ifndef RIO_HUD_HUDELEMENT_H
#define RIO_HUD_HUDELEMENT_H

// Adapted from the Miami Vindication and West Coast Hustle reconstructions of
// the same class. Member names starting with unknown_ and all flag meanings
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

template <typename T>
class vector3d;
template <typename T>
class aabbox3d;

}

namespace video {
struct SColor;
}
}

typedef glitch::core::rect<float> Region;

struct SpriteColor {
    void set(unsigned int alpha, unsigned int red, unsigned int green, unsigned int blue)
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

class GS3DStuff {
public:
    static bool isInGame();
    static void draw3DLineBuffered(const glitch::core::vector3d<float> &start, const glitch::core::vector3d<float> &end,
                                   glitch::video::SColor color);
    static void draw3DBoxBuffered(const glitch::core::aabbox3d<float> &box, glitch::video::SColor color);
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

#endif
