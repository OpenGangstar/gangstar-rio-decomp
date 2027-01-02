// FLAGS: -O3 -fno-strict-aliasing -fsigned-char

// Adapted from gangstar-mv-decomp src/game/hud/CarBar.cpp with Rio's layout.

class ASprite;

class IUpdatable {
public:
    virtual ~IUpdatable() {}
    virtual void update(double elapsed) = 0;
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

struct vector2df {
    vector2df() {}
    vector2df(float x, float y) : X(x), Y(y) {}
    vector2df(const vector2df &other) : X(other.X), Y(other.Y) {}

    float X;
    float Y;
};

struct HudTouchRegion {
    HudTouchRegion() {}

    vector2df UpperLeftCorner;
    vector2df LowerRightCorner;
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
    void setAlpha() const;
    void resetAlpha() const;

protected:
    unsigned char unknown_10[12];
    int m_x;
    int m_y;
    unsigned int m_flags; // bit 0 visible, bit 1 used
    unsigned char unknown_28[4];
    ASprite *m_sprite;
    int m_frame;
    unsigned char unknown_34[12];
    int m_touchTime;
    unsigned char unknown_44[16];
    int m_alpha;
    HudTouchRegion m_touchRegion;
};

class Vehicle {
public:
    // Slot numbers come from retail call sites; unnamed slots are padding.
    virtual void unknown_v000(); virtual void unknown_v004(); virtual void unknown_v008();
    virtual void unknown_v00c(); virtual void unknown_v010(); virtual void unknown_v014();
    virtual void unknown_v018(); virtual void unknown_v01c(); virtual void unknown_v020();
    virtual void unknown_v024(); virtual void unknown_v028(); virtual void unknown_v02c();
    virtual void unknown_v030(); virtual void unknown_v034(); virtual void unknown_v038();
    virtual void unknown_v03c(); virtual void unknown_v040(); virtual void unknown_v044();
    virtual void unknown_v048(); virtual void unknown_v04c(); virtual void unknown_v050();
    virtual void unknown_v054(); virtual void unknown_v058(); virtual void unknown_v05c();
    virtual void unknown_v060(); virtual void unknown_v064(); virtual void unknown_v068();
    virtual void unknown_v06c(); virtual void unknown_v070(); virtual void unknown_v074();
    virtual void unknown_v078(); virtual void unknown_v07c(); virtual void unknown_v080();
    virtual void unknown_v084(); virtual void unknown_v088(); virtual void unknown_v08c();
    virtual int getMaxHealth();
    virtual int getHealth();
};

class Player {
public:
    static Player *s_player;

    virtual void unknown_v000(); virtual void unknown_v004(); virtual void unknown_v008();
    virtual void unknown_v00c(); virtual void unknown_v010(); virtual void unknown_v014();
    virtual void unknown_v018(); virtual void unknown_v01c(); virtual void unknown_v020();
    virtual void unknown_v024(); virtual void unknown_v028(); virtual void unknown_v02c();
    virtual void unknown_v030(); virtual void unknown_v034(); virtual void unknown_v038();
    virtual void unknown_v03c(); virtual void unknown_v040(); virtual void unknown_v044();
    virtual void unknown_v048(); virtual void unknown_v04c(); virtual void unknown_v050();
    virtual void unknown_v054(); virtual void unknown_v058(); virtual void unknown_v05c();
    virtual void unknown_v060(); virtual void unknown_v064(); virtual void unknown_v068();
    virtual void unknown_v06c(); virtual void unknown_v070(); virtual void unknown_v074();
    virtual void unknown_v078(); virtual void unknown_v07c(); virtual void unknown_v080();
    virtual void unknown_v084(); virtual void unknown_v088(); virtual void unknown_v08c();
    virtual void unknown_v090(); virtual void unknown_v094(); virtual void unknown_v098();
    virtual void unknown_v09c(); virtual void unknown_v0a0(); virtual void unknown_v0a4();
    virtual void unknown_v0a8(); virtual void unknown_v0ac(); virtual void unknown_v0b0();
    virtual void unknown_v0b4(); virtual void unknown_v0b8(); virtual void unknown_v0bc();
    virtual void unknown_v0c0(); virtual void unknown_v0c4(); virtual void unknown_v0c8();
    virtual void unknown_v0cc(); virtual void unknown_v0d0(); virtual void unknown_v0d4();
    virtual void unknown_v0d8(); virtual void unknown_v0dc(); virtual void unknown_v0e0();
    virtual void unknown_v0e4(); virtual void unknown_v0e8(); virtual void unknown_v0ec();
    virtual void unknown_v0f0(); virtual void unknown_v0f4(); virtual void unknown_v0f8();
    virtual void unknown_v0fc(); virtual void unknown_v100(); virtual void unknown_v104();
    virtual void unknown_v108(); virtual void unknown_v10c(); virtual void unknown_v110();
    virtual void unknown_v114(); virtual void unknown_v118(); virtual void unknown_v11c();
    virtual void unknown_v120(); virtual void unknown_v124(); virtual void unknown_v128();
    virtual void unknown_v12c(); virtual void unknown_v130(); virtual void unknown_v134();
    virtual void unknown_v138(); virtual void unknown_v13c();
    virtual Vehicle *getVehicle();

    bool hasState(unsigned long long state) const { return (m_stateFlags & state) == state; }
    bool isDriving() const 
    {
        if (unknown_884)
            return hasState(0x100);
        return false;
    }

    unsigned char unknown_004[2176];
    int unknown_884; // uncertain: nonzero while the player is in a vehicle
    unsigned char unknown_888[48];
    unsigned long long m_stateFlags;
};

class Gauge : public HudElement {
public:
    Gauge(ASprite *sprite, int frame, int fillFrame, int overlayFrame, int unknown);
    virtual ~Gauge();
    virtual void update(double elapsed);
    virtual void draw2d() const;
    void triggerFlash(int duration, int count);

protected:
    int m_maximum;
    unsigned char unknown_6c[20];
    int unknown_80;
};

class CarBar : public Gauge {
public:
    CarBar(ASprite *sprite, int frame, int fillFrame, int overlayFrame);
    virtual ~CarBar();
    virtual void update(double elapsed);
    virtual void draw2d() const;
};

CarBar::CarBar(ASprite *sprite, int frame, int fillFrame, int overlayFrame)
    : Gauge(sprite, frame, fillFrame, overlayFrame, -1)
{
}

CarBar::~CarBar()
{
}

// The inverted null test is in retail.
void CarBar::draw2d() const
{
    Player *player = Player::s_player;
    if (!(m_flags & 1))
        return;
    if (player == 0) {
        if (!player->isDriving())
            return;
    }
    Gauge::draw2d();
}

// Retail places the early return last, so the null test is marked as unlikely here.
void CarBar::update(double elapsed)
{
    Player *player = Player::s_player;
    // Fitted branch hint: without it 9 of the 85 words of CarBar::update differ.
    if (__builtin_expect(!player, false))
        return;
    if (player->isDriving()) {
        int health = player->getVehicle()->getHealth();
        int maxHealth = player->getVehicle()->getMaxHealth();
        if ((float)health / (float)maxHealth < 0.3)
            triggerFlash(250, -1);
        int top = m_maximum;
        unknown_80 = top - top * player->getVehicle()->getHealth() / player->getVehicle()->getMaxHealth();
    }
    Gauge::update(elapsed);
}
