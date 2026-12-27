// FLAGS: -O3 -fno-strict-aliasing --param large-unit-insns=0 --param inline-unit-growth=0
// Adapted from gangstar-mv-decomp src/game/hud/ArmorBar.cpp. The inlining limits stand for the size of
// the original translation unit, which kept getInstance out of line in update.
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

// The virtual functions follow the retail vtable of ArmorBar slot for slot.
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
    unsigned char unknown_28[64];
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

    unsigned char unknown_000[2208];
    int armor;
    int maximumArmor;
};

class CHudManager {
public:
    static CHudManager *getInstance()
    {
        static CHudManager s_hudManager;
        return &s_hudManager;
    }
    void pokeArmorBar(bool poke);
    bool isInDriveHud() const;

private:
    CHudManager();
    ~CHudManager();

    void *unknown_00;
};

class ArmorBar : public Gauge {
public:
    ArmorBar(ASprite *sprite, int frame, int unknown_1, int unknown_2, int unknown_3);
    virtual ~ArmorBar();
    virtual void update(double elapsed);
    virtual void show();
    virtual void processTouch(long touch);
    virtual void draw2d() const;
};

ArmorBar::ArmorBar(ASprite *sprite, int frame, int unknown_1, int unknown_2, int unknown_3)
    : Gauge(sprite, frame, unknown_1, unknown_2, unknown_3)
{
}

ArmorBar::~ArmorBar()
{
}

void ArmorBar::show()
{
}

void ArmorBar::processTouch(long)
{
    CHudManager::getInstance()->pokeArmorBar(false);
    if (isVisible() && !isLocked())
        flags |= FLAG_USED;
}

void ArmorBar::update(double elapsed)
{
    Player *player = Player::s_player;
    if (!player || player->maximumArmor <= 0) {
        flags &= ~FLAG_VISIBLE;
        return;
    }
    int width = fullWidth;
    int armor = player->armor;
    emptyWidth = width - width * armor / player->maximumArmor;
    filledWidth = width - emptyWidth;
    if (armor > 0 && !CHudManager::getInstance()->isInDriveHud())
        flags |= FLAG_VISIBLE;
    else
        flags &= ~FLAG_VISIBLE;
    Gauge::update(elapsed);
}

void ArmorBar::draw2d() const
{
    if (flags & FLAG_VISIBLE)
        Gauge::draw2d();
}
