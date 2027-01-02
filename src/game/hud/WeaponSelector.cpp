// FLAGS: -O3 -fno-strict-aliasing -fsigned-char --param large-unit-insns=0 --param inline-unit-growth=5
// The inlining limits are fitted and stand for the size of retail's larger source file: without them
// WeaponSelector::drawAmmo() has 524 bytes in place of 444.
// Adapted from gangstar-mv-decomp src/game/hud/WeaponSelector.cpp. In Rio the selector derives
// from SlideSelector and shows one icon per weapon, so most of the logic follows Rio.
// Members and functions without a retail name carry descriptive placeholders.

extern "C" int sprintf(char* buffer, const char* format, ...);
void operator delete(void* pointer);

struct SpriteBounds {
    int left, right, top, bottom;
};

// The sprite tables are unaligned.
struct SpriteFrame {
    unsigned char unknown0[20];
    short firstModule;
} __attribute__((packed));

struct SpriteFModule {
    unsigned short module;
    short x;
    short y;
} __attribute__((packed));

class ASprite {
public:
    const SpriteFrame* GetFrame(int frame) const;
    const SpriteFModule* GetFModule(int module) const;
    const SpriteBounds& GetFrameBoundingRect(int frame) const;
    void PaintFrame(int frame, int x, int y, int flags) const;
    int GetFrameWidth(int frame) const { return GetFrameBoundingRect(frame).right - GetFrameBoundingRect(frame).left; }
};

class WeaponInfos;

class Weapon {
public:
    int getWeaponType() const;
    int getAmmoType() const;
    bool isVehicleMounted() const;
    int getClip() const { return clip; }

private:
    unsigned char unknown0[156];
    int clip;  // +156
};

class WeaponManager {
public:
    WeaponManager();
    ~WeaponManager();
    static WeaponManager* getInstance()
    {
        static WeaponManager s_weaponManager;
        return &s_weaponManager;
    }
    bool areAmmoUnlimited(WeaponInfos& infos) const;
    int getAmmo(int ammoType, WeaponInfos& infos);
};

class Player {
public:
    static Player* s_player;
    bool showWeaponSelector();
    int getNextWeaponType(int type);
    int getPrevWeaponType(int type);
    WeaponInfos& getWeaponInfos() const { return *weaponInfos; }

private:
    unsigned char unknown0[1792];
    WeaponInfos* weaponInfos;  // +1792
};

class Application {
public:
    static int GetViewportWidth();
};

class IEvent {
public:
    explicit IEvent(int id) : eventID(id) {}
    virtual ~IEvent() {}
    virtual int getEventID() const;

private:
    int eventID;
};

class EvVirtualButton : public IEvent {
public:
    EvVirtualButton(int action, int button, int value = -1)
        : IEvent(13), action(action), button(button), value(value), unknown20(0)
    {
    }
    virtual ~EvVirtualButton() {}
    virtual void keyFunction();

private:
    int action;     // +8
    int button;     // +12
    int value;      // +16
    int unknown20;  // +20
};

class EventManager {
public:
    EventManager();
    ~EventManager();
    static EventManager* getInstance()
    {
        static EventManager s_eventManager;
        return &s_eventManager;
    }
    void raise(const IEvent& event);
};

namespace vox {
class EmitterHandle {
public:
    ~EmitterHandle();

private:
    int unknown0[10];
};
} // namespace vox

class SoundManager {
public:
    static SoundManager* getInstance();
};

// This function has no name in the retail symbol table.
vox::EmitterHandle playInterfaceSound(SoundManager* manager, const char* name);

namespace glitch {
namespace core {
template <class T>
class rect {
public:
    rect() {}

private:
    T left, top, right, bottom;
};
} // namespace core
} // namespace glitch

typedef glitch::core::rect<float> TouchRegion;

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
    int unknown4;
};

class ITouchable {
public:
    virtual void processTouch(long touch) = 0;
    virtual void processTouchRelease() = 0;
    virtual bool isUsed() const = 0;
};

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

    void setAlpha() const;
    void resetAlpha() const;
    void calculateFrameRegion(TouchRegion& region, int frame) const;

protected:
    unsigned char unknown16[20];
    unsigned int flags;  // +36, bit 0 is set while the element is shown
    int unknown40;
    ASprite* sprite;     // +44
    int frame;           // +48
    int unknown52;
    int unknown56;
    int unknown60;
    unsigned char unknown64[24];
};

class SlideSelector : public HudElement {
public:
    enum eEventType { EVENT_PRESS, EVENT_HOLD, EVENT_RELEASE };
    enum eEventAction { ACTION_CANCEL = -1, ACTION_SELECT, ACTION_NEXT, ACTION_PREVIOUS };

    SlideSelector(ASprite* sprite, int frame, int firstIcon, int unknown);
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
    unsigned char unknown88[16];
    int icon;             // +104
    int displayedIcon;    // +108
    unsigned char unknown112[8];
    double slideOffset;   // +120
    unsigned char unknown128[24];
    bool iconChanged;     // +152
    unsigned char unknown153[23];
    TouchRegion region;   // +176
};

class WeaponSelector : public SlideSelector {
public:
    WeaponSelector(ASprite* sprite, int frame, int ammoFrame, int regionFrame);
    virtual ~WeaponSelector();
    virtual bool isVisible() const;
    virtual void draw2d() const;
    virtual int getNextIcon(int icon);
    virtual int getPrevIcon(int icon);
    virtual void notify(eEventType type, eEventAction action);

    void setWeapon(Weapon* weapon);
    void replaceByDefault();
    void drawNumber(int number, int& x, int y, int spacing) const;
    void drawAmmo() const;

private:
    int translateWeaponType(int type) const;
    int translateWeaponFrame(int frame) const;

    Weapon* weapon;     // +192
    int ammoX;
    int ammoY;
};

WeaponSelector::WeaponSelector(ASprite* sprite, int frame, int ammoFrame, int regionFrame)
    : SlideSelector(sprite, frame, 125, 7)
{
    weapon = 0;
    unknown56 = 2000;
    unknown60 = 1000;
    unknown52 = 100;
    const SpriteFModule* anchor = this->sprite->GetFModule(this->sprite->GetFrame(ammoFrame)->firstModule);
    ammoX = anchor->x;
    ammoY = anchor->y;
    calculateFrameRegion(region, regionFrame);
}

WeaponSelector::~WeaponSelector() {}

void WeaponSelector::draw2d() const
{
    if (!(flags & 1))
        return;
    if (!Player::s_player->showWeaponSelector())
        return;
    SlideSelector::draw2d();
    setAlpha();
    if (slideOffset == 0.0)
        drawAmmo();
    resetAlpha();
}

int WeaponSelector::translateWeaponType(int type) const
{
    switch (type) {
    case 1:
        return 125;
    case 2:
        return 182;
    case 3:
        return 137;
    case 4:
        return 136;
    case 6:
        return 145;
    case 7:
        return 146;
    case 8:
        return 126;
    case 9:
        return 133;
    case 10:
        return 134;
    case 11:
        return 135;
    case 12:
        return 134;
    case 13:
        return 135;
    case 14:
        return 127;
    case 15:
        return 132;
    case 16:
        return 127;
    case 17:
        return 132;
    case 18:
        return 149;
    case 19:
        return 131;
    case 20:
        return 143;
    case 21:
        return 142;
    case 22:
        return 128;
    case 23:
        return 128;
    case 24:
        return 138;
    case 25:
        return 144;
    case 26:
        return 130;
    case 27:
        return 147;
    case 28:
        return 184;
    case 29:
        return 185;
    case 30:
        return 139;
    case 31:
        return 141;
    case 32:
        return 183;
    case 33:
        return 129;
    case 34:
        return 129;
    case 35:
        return 140;
    case 36:
        return 187;
    case 37:
        return 188;
    case 38:
        return 189;
    case 39:
        return 190;
    case 40:
        return 191;
    case 41:
        return 192;
    case 42:
        return 193;
    case 43:
        return 186;
    }
    return -1;
}

int WeaponSelector::translateWeaponFrame(int frame) const
{
    switch (frame) {
    case 125:
        return 1;
    case 126:
        return 8;
    case 127:
        return 14;
    case 128:
        return 22;
    case 129:
        return 33;
    case 130:
        return 26;
    case 131:
        return 19;
    case 132:
        return 15;
    case 133:
        return 9;
    case 134:
        return 10;
    case 135:
        return 11;
    case 136:
        return 4;
    case 137:
        return 3;
    case 138:
        return 24;
    case 139:
        return 30;
    case 140:
        return 35;
    case 141:
        return 31;
    case 142:
        return 21;
    case 143:
        return 20;
    case 144:
        return 25;
    case 145:
        return 6;
    case 146:
        return 7;
    case 147:
        return 27;
    case 149:
        return 18;
    case 182:
        return 2;
    case 183:
        return 32;
    case 184:
        return 28;
    case 185:
        return 29;
    case 186:
        return 43;
    case 187:
        return 36;
    case 188:
        return 37;
    case 189:
        return 38;
    case 190:
        return 39;
    case 191:
        return 40;
    case 192:
        return 41;
    }
    return -1;
}

// The reserve, a separator and the clip, painted from right to left.
void WeaponSelector::drawAmmo() const
{
    if (weapon && !WeaponManager::getInstance()->areAmmoUnlimited(Player::s_player->getWeaponInfos())) {
        int ammoType = weapon->getAmmoType();
        if (ammoType >= 0 && ammoType != 15 && !weapon->isVehicleMounted()) {
            int ammo = WeaponManager::getInstance()->getAmmo(ammoType, Player::s_player->getWeaponInfos());
            int spacing = Application::GetViewportWidth() >= 800 ? -2 : 1;
            int x = ammoX;
            int y = ammoY;
            int clip = weapon->getClip();
            drawNumber(ammo - clip, x, y, spacing);
            x -= sprite->GetFrameWidth(51) + spacing;
            sprite->PaintFrame(51, x, y, 0);
            drawNumber(clip, x, y, spacing);
        }
    }
}

bool WeaponSelector::isVisible() const
{
    return Player::s_player && Player::s_player->showWeaponSelector() && SlideSelector::isVisible();
}

int WeaponSelector::getNextIcon(int)
{
    return translateWeaponType(Player::s_player->getNextWeaponType(translateWeaponFrame(displayedIcon)));
}

int WeaponSelector::getPrevIcon(int)
{
    return translateWeaponType(Player::s_player->getPrevWeaponType(translateWeaponFrame(displayedIcon)));
}

void WeaponSelector::notify(eEventType type, eEventAction action)
{
    switch (type) {
    case EVENT_PRESS:
        EventManager::getInstance()->raise(EvVirtualButton(0, 7));
        break;
    case EVENT_HOLD:
        EventManager::getInstance()->raise(EvVirtualButton(1, 7));
        break;
    case EVENT_RELEASE:
        switch (action) {
        case ACTION_SELECT:
            EventManager::getInstance()->raise(EvVirtualButton(2, 7, translateWeaponFrame(displayedIcon)));
            playInterfaceSound(SoundManager::getInstance(), "sfx_menu_minus_plus");
            break;
        case ACTION_NEXT:
            EventManager::getInstance()->raise(EvVirtualButton(2, 11));
            playInterfaceSound(SoundManager::getInstance(), "sfx_menu_minus_plus");
            break;
        case ACTION_PREVIOUS:
            EventManager::getInstance()->raise(EvVirtualButton(2, 13));
            playInterfaceSound(SoundManager::getInstance(), "sfx_menu_minus_plus");
            break;
        case ACTION_CANCEL:
            EventManager::getInstance()->raise(EvVirtualButton(2, 9));
            break;
        }
        break;
    }
}

// Paints up to five digits from right to left; x moves to the left edge.
void WeaponSelector::drawNumber(int number, int& x, int y, int spacing) const
{
    if (number < -9999 || number > 99999)
        return;
    // The size of the array sets the number of rounds that GCC expects of the loops, and with it their layout. Only 5
    // gives the retail code, although "-9999" and "99999" need 6 bytes.
    char text[5];
    sprintf(text, "%i", number);
    int length = 0;
    while (text[length] && length < 5)
        ++length;
    for (int i = length - 1; i >= 0; --i) {
        int digit = text[i] + 4;
        x -= sprite->GetFrameWidth(digit) + spacing;
        sprite->PaintFrame(digit, x, y, 0);
    }
}

