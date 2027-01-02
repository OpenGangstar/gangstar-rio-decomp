// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fno-early-inlining
// -fno-early-inlining is fitted and stands for other callers or larger helpers in retail's file, which are not known:
// without it ThrowBar::update() has 480 bytes in place of 476.
//
// ThrowBar::update needs -fno-early-inlining, which places the cold part of the
// inlined WeaponManager::getInstance as retail does.
// Adapted from gangstar-mv-decomp src/game/hud/ThrowBar.cpp; the
// layout, constants and logic below follow Rio.
class Character {
};

class Player : public Character {
public:
    static Player *s_player;
};

class Weapon {
public:
    unsigned int getRange() const;
};

class WeaponManager {
public:
    WeaponManager();
    ~WeaponManager();
    static WeaponManager &getInstance()
    {
        static WeaponManager s_weaponManager;
        return s_weaponManager;
    }
    Weapon *getWeaponOfClass(Character *character, int weaponClass) const;
};

class Timer {
public:
    virtual void slot_000();
    virtual void slot_004();
    virtual void slot_008();
    virtual void slot_00c();
    virtual int getTime();
};

struct TimeSource {
    unsigned char unknown_00[28];
    Timer *timer;
};

class Application {
public:
    static Application *s_application;

    unsigned char unknown_00000[96956];
    TimeSource *time;
};

extern int g_throwTimer;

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

struct TouchRegion {
    TouchRegion() : left(0.0f), top(0.0f), right(0.0f), bottom(0.0f) {}
    bool contains(float x, float y) const { return x >= left && y >= top && x <= right && y <= bottom; }

    float left;
    float top;
    float right;
    float bottom;
};

// The virtual functions follow the retail vtable slot for slot.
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
    enum { FLAG_VISIBLE = 1, FLAG_USED = 2 };

    unsigned char unknown_10[20];
    unsigned int flags;
    int unknown_28;
    ASprite *sprite;
    int frame;
    int unknown_34;
    int unknown_38;
    int unknown_3c;
    int unknown_40;
    unsigned char unknown_44[16];
    int flashTime;
    TouchRegion region;
};

class Gauge : public HudElement {
public:
    Gauge(ASprite *sprite, int frame, int unknown_1, int unknown_2, int unknown_3);
    virtual ~Gauge();
    virtual void update(double elapsed);
    virtual void draw2d() const;

protected:
    int unknown_68;
    int capacity;
    unsigned char unknown_70[20];
    int value;
    unsigned char unknown_88[68];
    };

// Shows how far the held grenade will be thrown.
class ThrowBar : public Gauge {
public:
    ThrowBar(ASprite *sprite, int frame, int unknown_1, int unknown_2);
    virtual ~ThrowBar();
    virtual void update(double elapsed);
    virtual void show();
    virtual void draw2d() const;

private:
    float missingRatio;
};

void ThrowBar::update(double elapsed)
{
    Player *player = Player::s_player;
    Weapon *weapon = WeaponManager::getInstance().getWeaponOfClass(Player::s_player, 4);
    if (!flashTime || !player || !weapon) {
        flags &= ~FLAG_VISIBLE;
        return;
    }
    int held = Application::s_application->time->timer->getTime() - g_throwTimer;
    if (held != 0) {
        flags |= FLAG_VISIBLE;
        value = capacity - held * capacity / weapon->getRange();
        if (value < 0)
            value = 0;
        else if (value > capacity)
            value = capacity;
        missingRatio = float(capacity - value) / float(capacity);
    }
    if (flashTime == 0)
        value = capacity;
    Gauge::update(elapsed);
}
