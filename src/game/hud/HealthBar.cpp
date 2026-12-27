// FLAGS: -O3 -fno-strict-aliasing --param large-unit-insns=0 --param inline-unit-growth=0
// Adapted from gangstar-mv-decomp src/game/hud/HealthBar.cpp. The inlining limits stand for the size of
// the original translation unit, which kept getInstance out of line in some callers.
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
    unsigned char unknown_28[12];
    int colorOffset; // name provisional
    unsigned char unknown_38[8];
    unsigned char unknown_40[40];
};

class Gauge : public HudElement {
public:
    Gauge(ASprite *sprite, int frame, int unknown_1, int unknown_2, int unknown_3);
    virtual ~Gauge();
    virtual void update(double elapsed);
    virtual void draw2d() const;
    void triggerFlash(int period, int duration);

protected:
    int fullWidth;
    unsigned char unknown_6c[20];
    int emptyWidth;
    unsigned char unknown_84[4];
    int filledWidth;
};

// Slots 0-35 are not observed here.
class Player {
public:
    virtual void unknownSlot00();
    virtual void unknownSlot01();
    virtual void unknownSlot02();
    virtual void unknownSlot03();
    virtual void unknownSlot04();
    virtual void unknownSlot05();
    virtual void unknownSlot06();
    virtual void unknownSlot07();
    virtual void unknownSlot08();
    virtual void unknownSlot09();
    virtual void unknownSlot10();
    virtual void unknownSlot11();
    virtual void unknownSlot12();
    virtual void unknownSlot13();
    virtual void unknownSlot14();
    virtual void unknownSlot15();
    virtual void unknownSlot16();
    virtual void unknownSlot17();
    virtual void unknownSlot18();
    virtual void unknownSlot19();
    virtual void unknownSlot20();
    virtual void unknownSlot21();
    virtual void unknownSlot22();
    virtual void unknownSlot23();
    virtual void unknownSlot24();
    virtual void unknownSlot25();
    virtual void unknownSlot26();
    virtual void unknownSlot27();
    virtual void unknownSlot28();
    virtual void unknownSlot29();
    virtual void unknownSlot30();
    virtual void unknownSlot31();
    virtual void unknownSlot32();
    virtual void unknownSlot33();
    virtual void unknownSlot34();
    virtual void unknownSlot35();
    virtual int getMaxHealth() const;
    virtual int getHealth() const;

    static Player *s_player;
};

class CHudManager {
public:
    static CHudManager *getInstance()
    {
        static CHudManager s_hudManager;
        return &s_hudManager;
    }
    void pokeHealthBar(bool poke);
    bool isInDriveHud() const;

private:
    CHudManager();
    ~CHudManager();

    void *unknown_00;
};

class HealthBar : public Gauge {
public:
    HealthBar(ASprite *sprite, int frame, int unknown_1, int unknown_2, int unknown_3);
    virtual ~HealthBar();
    virtual void update(double elapsed);
    virtual void processTouch(long touch);
    virtual void draw2d() const;
};

HealthBar::HealthBar(ASprite *sprite, int frame, int unknown_1, int unknown_2, int unknown_3)
    : Gauge(sprite, frame, unknown_1, unknown_2, unknown_3)
{
}

HealthBar::~HealthBar()
{
}

void HealthBar::processTouch(long)
{
    CHudManager::getInstance()->pokeHealthBar(false);
    if (isVisible() && !isLocked())
        flags |= FLAG_USED;
}

void HealthBar::update(double elapsed)
{
    Player *player = Player::s_player;
    if (player) {
        // Flash below 10 percent; change color below 50 percent.
        if (player->getHealth() <= player->getMaxHealth() * 10 * 0.01f)
            triggerFlash(250, -1);
        else if (player->getHealth() <= player->getMaxHealth() * 50 * 0.01f)
            colorOffset = 128;
        else
            colorOffset = 0;
        emptyWidth = fullWidth - fullWidth * player->getHealth() / player->getMaxHealth();
        filledWidth = fullWidth - emptyWidth;
        Gauge::update(elapsed);
    }
}

void HealthBar::draw2d() const
{
    if (flags & FLAG_VISIBLE)
        Gauge::draw2d();
}
