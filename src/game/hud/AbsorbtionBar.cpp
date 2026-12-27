// FLAGS: -O3 -fno-strict-aliasing
// Adapted from gangstar-mv-decomp src/game/hud/ArmorBar.cpp.
class ASprite;

class IUpdatable {
public:
    virtual ~IUpdatable();
    virtual void update(double elapsed) = 0;
    virtual bool canUpdate() const = 0;
};

class IDrawable {
public:
    virtual ~IDrawable();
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

// The virtual functions follow the retail vtable of the bar slot for slot.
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
    virtual void *getTouchRegion();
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
    enum { FLAG_VISIBLE = 1, FLAG_USED = 2 };

    unsigned char unknown_0c[20];
    unsigned int flags;
    unsigned char unknown_28[24];
    int pokeTime; // name provisional
    unsigned char unknown_44[16];
    int opacity;  // name provisional
    unsigned char unknown_58[16];
};

class Gauge : public HudElement {
public:
    Gauge(ASprite *sprite, int frame, int unknown_1, int unknown_2, int unknown_3);
    virtual ~Gauge();
    virtual void update(double elapsed);
    virtual void draw2d() const;

protected:
    int fullWidth;
    unsigned char unknown_6c[20];
    int emptyWidth;
    unsigned char unknown_84[4];
    int filledWidth;
};

class Player {
public:
    static Player *s_player;

    unsigned char unknown_000[2216];
    int absorbtion;        // name provisional
    int maximumAbsorbtion; // name provisional
};

class CHudManager {
public:
    static CHudManager *getInstance();
    bool isInDriveHud() const;
};

class AbsorbtionBar : public Gauge {
public:
    AbsorbtionBar(ASprite *sprite, int frame, int unknown_1, int unknown_2, int unknown_3);
    virtual ~AbsorbtionBar();
    virtual void update(double elapsed);
    virtual void processTouch(long touch);
    virtual void draw2d() const;
};

AbsorbtionBar::AbsorbtionBar(ASprite *sprite, int frame, int unknown_1, int unknown_2, int unknown_3)
    : Gauge(sprite, frame, unknown_1, unknown_2, unknown_3)
{
}

AbsorbtionBar::~AbsorbtionBar()
{
}

void AbsorbtionBar::processTouch(long)
{
    pokeTime = 0;
    opacity = 255;
    if (isVisible() && !isLocked())
        flags |= FLAG_USED;
}

void AbsorbtionBar::update(double elapsed)
{
    Player *player = Player::s_player;
    if (!player || player->maximumAbsorbtion <= 0) {
        flags &= ~FLAG_VISIBLE;
        return;
    }
    int width = fullWidth;
    int absorbtion = player->absorbtion;
    emptyWidth = width - width * absorbtion / player->maximumAbsorbtion;
    filledWidth = width - emptyWidth;
    if (absorbtion > 0 && !CHudManager::getInstance()->isInDriveHud())
        flags |= FLAG_VISIBLE;
    else
        flags &= ~FLAG_VISIBLE;
    Gauge::update(elapsed);
}

void AbsorbtionBar::draw2d() const
{
    if (flags & FLAG_VISIBLE)
        Gauge::draw2d();
}
