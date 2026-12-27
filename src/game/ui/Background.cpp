// FLAGS: -O3 -fstack-protector -fno-strict-aliasing -fsigned-char
// Adapted from gangstar-mv-decomp src/game/ui/Background.cpp.

namespace glitch {
namespace core {

template<class T> class position2d {
public:
    position2d(T x, T y) : X(x), Y(y) {}

    T X, Y;
};

template<class T> class rect {
public:
    rect(T left, T top, T right, T bottom)
        : UpperLeftCorner(left, top), LowerRightCorner(right, bottom) {}

    position2d<T> UpperLeftCorner;
    position2d<T> LowerRightCorner;
};

}  // namespace core

namespace video {

class SColor {
public:
    SColor(unsigned int alpha, unsigned int red, unsigned int green, unsigned int blue)
    {
        channels.b = blue;
        channels.g = green;
        channels.r = red;
        channels.a = alpha;
    }

private:
    union {
        struct {
            unsigned char b, g, r, a;
        } channels;
        unsigned int color;
    };
};

class C2DDriver {
public:
    void draw2DRectangle(SColor color, const core::rect<int>& rectangle,
                         const core::rect<int>* clip);
};

}  // namespace video

class IDevice {
public:
    video::C2DDriver* getDriver() const { return driver; }

private:
    unsigned char unknown_00[12];
    video::C2DDriver* driver;
};

}  // namespace glitch

class Application {
public:
    static Application* s_application;

    glitch::IDevice* getDevice() const { return device; }
    void GetScreenDimensions(int& width, int& height) const;

private:
    unsigned char unknown_00000[0x17abc];
    glitch::IDevice* device;
};

class ASprite;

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

struct HudTouchRegion;

class HudElement : public IUpdatable, public IDrawable, public ITouchable {
public:
    HudElement(ASprite* sprite, int frame, bool hand);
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

private:
    unsigned char unknown_10[88];
};

class Background : public HudElement {
public:
    virtual void update(double elapsed);
    virtual ~Background();
    virtual void draw2d() const;
    Background(ASprite* sprite, int frame);

private:
    bool blackoutActive;  // +104
    int blackoutElapsed;  // +108
};

void Background::update(double elapsed)
{
    if (blackoutActive) {
        blackoutElapsed += elapsed;
        if (blackoutElapsed > 250) {
            blackoutElapsed = 0;
            blackoutActive = false;
        }
    }
}

void Background::draw2d() const
{
    if (blackoutActive) {
        Application* application = Application::s_application;
        glitch::video::C2DDriver* driver = application->getDevice()->getDriver();
        int width, height;
        application->GetScreenDimensions(width, height);
        driver->draw2DRectangle(glitch::video::SColor(255, 0, 0, 0),
                               glitch::core::rect<int>(0, 0, width, height), 0);
    }
    HudElement::draw2d();
}

Background::~Background()
{
}

Background::Background(ASprite* sprite, int frame) : HudElement(sprite, frame, false)
{
    blackoutElapsed = 0;
    blackoutActive = false;
}
