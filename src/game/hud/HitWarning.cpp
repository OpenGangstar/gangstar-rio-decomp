// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
void operator delete(void *) throw();

namespace glitch {
namespace video {
struct SColor {
    void set(unsigned int a, unsigned int r, unsigned int g, unsigned int b)
    {
        alpha = a;
        red = r;
        green = g;
        blue = b;
    }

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

class HitWarning : public HudElement {
public:
    HitWarning(ASprite *sprite, int firstFrame);
    virtual ~HitWarning();
    virtual void update(double elapsed);
    virtual void draw2d() const;

private:
    enum { DIRECTIONS = 4 };

    void drawDirection(int direction) const
    {
        if (timers[direction] > 0) {
            colors[0].set(timers[direction], 255, 255, 255);
            colors[1].set(timers[direction], 255, 255, 255);
            colors[2].set(timers[direction], 255, 255, 255);
            colors[3].set(timers[direction], 255, 255, 255);
            ASprite::s_global_color = colors;
            sprite->PaintFrame(frames[direction], 0, 0, 0);
        }
    }

    int timers[DIRECTIONS]; // +0x68
    int frames[DIRECTIONS]; // +0x78
};

HitWarning::HitWarning(ASprite *sprite, int firstFrame)
    : HudElement(sprite, firstFrame, true)
{
    for (int i = 0; i < DIRECTIONS; ++i)
        timers[i] = 0;
    for (int i = 0; i < DIRECTIONS; ++i)
        frames[i] = firstFrame + i;
}

HitWarning::~HitWarning()
{
}

void HitWarning::update(double elapsed)
{
    int step = (int)(elapsed * 0.51f);
    if (timers[0] > 0)
        timers[0] -= step;
    if (timers[1] > 0)
        timers[1] -= step;
    if (timers[2] > 0)
        timers[2] -= step;
    if (timers[3] > 0)
        timers[3] -= step;
}

void HitWarning::draw2d() const
{
    drawDirection(0);
    drawDirection(1);
    drawDirection(2);
    drawDirection(3);
    ASprite::s_global_color = 0;
}
