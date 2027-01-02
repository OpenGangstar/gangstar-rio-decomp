// FLAGS: -O3 -fno-strict-aliasing -fsigned-char --param large-unit-insns=0 --param inline-unit-growth=5
// The inlining limits are fitted and stand for the size of retail's larger source file: without them
// ConsumableSelector::notify() has 904 bytes in place of 700.
// Shares its class shapes with WeaponSelector.cpp.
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

namespace ConsumableType {
enum Enum {};
}

class ConsumableItem {
public:
    int getAmount();
};

class Player {
public:
    static Player* s_player;
    bool showConsumableSelector();
    int getNextConsumableType(int type);
    int getPrevConsumableType(int type);
    ConsumableItem* getCurrentConsumable() const { return consumables[currentConsumable]; }

private:
    unsigned char unknown0[2900];
    ConsumableItem* consumables[4];  // +2900
    int currentConsumable;           // +2916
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

class ConsumableSelector : public SlideSelector {
public:
    ConsumableSelector(ASprite* sprite, int frame, int ammoFrame, int regionFrame);
    virtual ~ConsumableSelector();
    virtual bool isVisible() const;
    virtual void draw2d() const;
    virtual int getNextIcon(int icon);
    virtual int getPrevIcon(int icon);
    virtual void notify(eEventType type, eEventAction action);

    void setConsumable(ConsumableType::Enum type);
    void replaceByDefault();
    void drawNumber(int number, int& x, int y, int spacing) const;
    void drawAmmo() const;

private:
    int translateConsumableType(int type) const;
    int translateConsumableFrame(int frame) const;

    int ammoX;
    int ammoY;
};

ConsumableSelector::ConsumableSelector(ASprite* sprite, int frame, int ammoFrame, int regionFrame)
    : SlideSelector(sprite, frame, 226, 224)
{
    unknown56 = 2000;
    unknown60 = 1000;
    unknown52 = 100;
    const SpriteFModule* anchor = this->sprite->GetFModule(this->sprite->GetFrame(ammoFrame)->firstModule);
    ammoX = anchor->x;
    ammoY = anchor->y;
    calculateFrameRegion(region, regionFrame);
}

ConsumableSelector::~ConsumableSelector() {}

void ConsumableSelector::draw2d() const
{
    if (!(flags & 1))
        return;
    if (!Player::s_player->showConsumableSelector())
        return;
    SlideSelector::draw2d();
    setAlpha();
    if (slideOffset == 0.0)
        drawAmmo();
    resetAlpha();
}

void ConsumableSelector::setConsumable(ConsumableType::Enum type)
{
    icon = translateConsumableType(type);
}

int ConsumableSelector::translateConsumableType(int type) const
{
    switch (type) {
    case 0:
        return 226;
    case 1:
        return 228;
    case 2:
        return 229;
    case 3:
        return 227;
    }
    return -1;
}

int ConsumableSelector::translateConsumableFrame(int frame) const
{
    switch (frame) {
    case 226:
        return 0;
    case 227:
        return 3;
    case 228:
        return 1;
    case 229:
        return 2;
    }
    return -1;
}

void ConsumableSelector::replaceByDefault()
{
    EventManager::getInstance()->raise(EvVirtualButton(2, 8, translateConsumableFrame(icon)));
}

void ConsumableSelector::drawAmmo() const
{
    int amount = Player::s_player->getCurrentConsumable()->getAmount();
    int spacing = Application::GetViewportWidth() >= 800 ? -2 : 1;
    int x = ammoX;
    drawNumber(amount, x, ammoY, spacing);
}

bool ConsumableSelector::isVisible() const
{
    return Player::s_player && Player::s_player->showConsumableSelector() && SlideSelector::isVisible();
}

int ConsumableSelector::getNextIcon(int)
{
    return translateConsumableType(Player::s_player->getNextConsumableType(translateConsumableFrame(displayedIcon)));
}

int ConsumableSelector::getPrevIcon(int)
{
    return translateConsumableType(Player::s_player->getPrevConsumableType(translateConsumableFrame(displayedIcon)));
}

void ConsumableSelector::notify(eEventType type, eEventAction action)
{
    switch (type) {
    case EVENT_PRESS:
        EventManager::getInstance()->raise(EvVirtualButton(0, 8));
        break;
    case EVENT_HOLD:
        EventManager::getInstance()->raise(EvVirtualButton(1, 8));
        break;
    case EVENT_RELEASE:
        switch (action) {
        case ACTION_SELECT:
            EventManager::getInstance()->raise(EvVirtualButton(2, 8, translateConsumableFrame(displayedIcon)));
            playInterfaceSound(SoundManager::getInstance(), "sfx_menu_minus_plus");
            break;
        case ACTION_NEXT:
            EventManager::getInstance()->raise(EvVirtualButton(2, 12));
            playInterfaceSound(SoundManager::getInstance(), "sfx_menu_minus_plus");
            break;
        case ACTION_PREVIOUS:
            EventManager::getInstance()->raise(EvVirtualButton(2, 14));
            playInterfaceSound(SoundManager::getInstance(), "sfx_menu_minus_plus");
            break;
        case ACTION_CANCEL:
            EventManager::getInstance()->raise(EvVirtualButton(2, 10));
            break;
        }
        break;
    }
}

// Paints up to five digits from right to left; x moves to the left edge.
void ConsumableSelector::drawNumber(int number, int& x, int y, int spacing) const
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
