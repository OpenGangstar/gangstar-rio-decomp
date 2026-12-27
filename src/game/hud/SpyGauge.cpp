// FLAGS: -O3 -fstack-protector -fno-strict-aliasing -fsigned-char
// Adapted from gangstar-mv-decomp src/game/hud/SpyGauge.cpp.

class ASprite {
public:
    void PaintFrame(int frame, int x, int y, int flags) const;
};

class Player {
public:
    static Player* s_player;
};

class ScriptManager {
public:
    static ScriptManager* getInstance();
    bool isInCinematic() const;
};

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

protected:
    bool hasFlag(unsigned int flag) const { return (flags & flag) == flag; }

    unsigned char unknown_10[20];
    unsigned int flags;         // +36, bit 0 visible
    unsigned char unknown_28[4];
    ASprite* sprite;            // +44
    unsigned char unknown_30[56];
};

class Gauge : public HudElement {
public:
    Gauge(ASprite* sprite, int frame, int fillFrame, int overlayFrame, int unknown);
    virtual void update(double elapsed);
    virtual ~Gauge();
    virtual void draw2d() const;

protected:
    unsigned char unknown_68[32];
    int needleX;                // +136
    unsigned char unknown_8c[36];
    int backgroundFrame;        // +176
    int frontFrame;             // +180
    unsigned char unknown_b8[20];
};

class SpyGauge : public Gauge {
public:
    // Declared first, draw2d is the key function: the SpyGauge vtable is emitted here.
    virtual void draw2d() const;
    virtual void update(double elapsed);
    SpyGauge(ASprite* sprite, int frame, int spyFrame, int overlayFrame, int driveWellFrame, int driveBadFrame);
    virtual ~SpyGauge();

    void useDriveWellBG();
    void useDriveBadBG();
    void useSpyBG();

private:
    int driveWellFrame;         // +204
    int driveBadFrame;          // +208
    int spyFrame;               // +212
};

void SpyGauge::update(double)
{
}

void SpyGauge::useDriveWellBG() { backgroundFrame = driveWellFrame; }

void SpyGauge::useDriveBadBG() { backgroundFrame = driveBadFrame; }

void SpyGauge::useSpyBG() { backgroundFrame = spyFrame; }

void SpyGauge::draw2d() const
{
    if (Player::s_player && hasFlag(1) && !ScriptManager::getInstance()->isInCinematic()) {
        HudElement::draw2d();
        sprite->PaintFrame(backgroundFrame, 0, 0, 0);
        sprite->PaintFrame(frontFrame, 0, 0, 0);
        sprite->PaintFrame(157, needleX, 0, 0);
    }
}

SpyGauge::~SpyGauge() {}

SpyGauge::SpyGauge(ASprite* sprite, int frame, int spyFrame, int overlayFrame, int driveWellFrame,
                   int driveBadFrame)
    : Gauge(sprite, frame, spyFrame, overlayFrame, -1), driveWellFrame(driveWellFrame),
      driveBadFrame(driveBadFrame), spyFrame(spyFrame)
{
}
