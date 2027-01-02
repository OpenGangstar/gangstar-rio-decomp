// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fstack-protector
// Partial layouts; members named unknown_ and most other member names are inferred.
typedef __SIZE_TYPE__ size_t;

void *CustomAlloc(size_t size, const char *file, int line, int category);

inline void *operator new(size_t size, const char *file, int line, int category)
{
    return CustomAlloc(size, file, line, category);
}

template <class T>
class GameAllocator {
public:
    GameAllocator() {}
    ~GameAllocator() {}
};

namespace std {

template <class Char>
struct char_traits;

template <class Char, class Traits, class Alloc>
class basic_string {
    struct _Rep {
        size_t length;
        size_t capacity;
        int references;

        void _M_dispose(const Alloc &allocator);
    };

public:
    basic_string(const Char *text, const Alloc &allocator = Alloc());
    ~basic_string() { (reinterpret_cast<_Rep *>(data) - 1)->_M_dispose(Alloc()); }

private:
    Char *data;
};

}

typedef std::basic_string<char, std::char_traits<char>, GameAllocator<char> > GameString;

namespace gameswf {

class Character;
class ASValue;

// Partial layout of a 36-byte handle.
class CharacterHandle {
public:
    CharacterHandle(Character *character = 0);
    ~CharacterHandle();
    bool isVisible() const;
    bool invokeMethod(const char *name, const ASValue *arguments, int count);

private:
    unsigned char unknown_00[36];
};

class RenderFX {
public:
    virtual ~RenderFX();
    virtual void unknown_08();
    virtual void unknown_0c();
    CharacterHandle find(const char *name, CharacterHandle root = CharacterHandle());
    CharacterHandle getRootHandle() const;
    void unloadTextures();
};

}

namespace vox {

class EmitterHandle {
public:
    ~EmitterHandle();

private:
    int unknown_00[10];
};

}

class SoundManager {
public:
    static SoundManager *getInstance();
    vox::EmitterHandle play(const char *name, int unknown); // Not named in retail.
};

class Application {
public:
    static int GetViewportWidth();
    static int GetViewportHeight();
};

// A rectangle on the screen.
struct TouchZone {
    TouchZone() {}
    TouchZone(float left_, float top_, float right_, float bottom_)
        : left(left_), top(top_), right(right_), bottom(bottom_) {}
    TouchZone scaled(float x, float y) const { return TouchZone(left * x, top * y, right * x, bottom * y); }
    // Reads all four edges of the source before it writes the first: this decides the order of the loads.
    void setScaled(const TouchZone &zone, float x, float y)
    {
        const float zoneLeft = zone.left;
        const float zoneTop = zone.top;
        const float zoneRight = zone.right;
        const float zoneBottom = zone.bottom;
        left = zoneLeft * x;
        top = zoneTop * y;
        right = zoneRight * x;
        bottom = zoneBottom * y;
    }
    float left;
    float top;
    float right;
    float bottom;
};

class TouchScreenBase {
public:
    virtual void unknown_00();
    virtual void unknown_04();
    virtual void unknown_08();
    virtual void unknown_0c();
    virtual void unknown_10();
    virtual void unknown_14();
    virtual void unknown_18();
    virtual void unknown_1c();
    virtual void unknown_20();
    virtual void unknown_24();
    virtual void unknown_28();
    virtual void unknown_2c();
    virtual bool isZoneTouched(const TouchZone &zone); // Name inferred.

    int getTouchIDList(long *identifiers, unsigned int capacity) const;
    void clear();

    static TouchScreenBase *s_touchScreenBase;
};

class StateBase {
};

class GSCustomShopMenu : public StateBase {
public:
    GSCustomShopMenu();
    void setShop(bool unknown, const GameString &name);

private:
    unsigned char unknown_00[88];
};

class GSWeaponShopMenu : public StateBase {
public:
    GSWeaponShopMenu();
    void setShop(bool unknown, const GameString &name);

private:
    unsigned char unknown_00[56];
};

class GSCarRentalMenu : public StateBase {
public:
    GSCarRentalMenu();
    void setShop(bool unknown, const GameString &name);

private:
    unsigned char unknown_00[40];
};

class GSRespectShopMenu : public StateBase {
public:
    GSRespectShopMenu();

private:
    unsigned char unknown_00[8];
};

class GSCashShopMenu : public StateBase {
public:
    GSCashShopMenu();

private:
    unsigned char unknown_00[32];
};

namespace glf {
template <class To, class From>
To *DynamicCast(From *object);
}

class StateMachine {
public:
    static StateMachine *getInstance();
    void popState();
    void _pushState(StateBase *state);

    template <class State>
    bool isState() { return glf::DynamicCast<State>(currentState()) != 0; }

    template <class State>
    State *getState() { return glf::DynamicCast<State>(currentState()); }

    template <class State>
    State *pushState()
    {
        State *state = new ("../../sources_spec/StateMachine/StateMachine.h", 95, 1) State;
        _pushState(state);
        return state;
    }

private:
    int size() const { return last - first; }
    StateBase *currentState() const { return size() ? last[-1] : 0; }

    unsigned char unknown_00[16];
    StateBase **first;
    StateBase **last;
};

template <>
bool StateMachine::isState<GSWeaponShopMenu>();
template <>
bool StateMachine::isState<GSCarRentalMenu>();
template <>
bool StateMachine::isState<GSRespectShopMenu>();
template <>
bool StateMachine::isState<GSCashShopMenu>();

class MenuFlash : public gameswf::RenderFX {
};

// Owns the flash movie of a menu.
class MenuHolder {
public:
    // "used" delays the expansion of find(), which gives the two temporary handles of isCashVisible() their stack slots.
    // Stand-in for callers elsewhere in the retail file: without used MenuMgr::Update does not match.
    __attribute__((used)) gameswf::CharacterHandle find(const char *name) const { return flash->find(name); }
    bool isCashVisible() const { return flash && find("menu_cash").isVisible(); }

    int unknown_00;
    gameswf::RenderFX *flash;
};

extern bool g_devCheat;
extern bool g_openWithIgm;

class MenuMgr {
public:
    MenuMgr();
    static MenuMgr *getInstance();

    void Update(int elapsed);
    MenuFlash *GetShopsFlash();

private:
    enum Shop { CLOTHES_SHOP, WEAPON_SHOP, CAR_RENTAL, RESPECT_SHOP, CASH_SHOP };

    static int s_currentSequenceId;
    static TouchZone s_cheatActivationZones[2];
    // The compiler treats the array as read-only only if its size is known; retail's symbol has 32 bytes.
    static const int s_cheatActivationSequence[8];

    unsigned char unknown_00[24];
    MenuHolder *unknown_18;
    unsigned char unknown_1c[16];
    MenuHolder *unknown_2c;
    MenuHolder *unknown_30;
    unsigned char unknown_34[124];
    MenuFlash *shopsFlash;
    unsigned char unknown_b4[2];
    bool inShopMenu;
    unsigned char unknown_b7[45];
    int requestedShop;
    bool shopRequested;
};

// The zones for a screen of 960 by 640 pixels. Not named in retail.
static TouchZone cheatZones[2];

struct TouchPoint {
    TouchPoint() : x(0), y(0), isDown(false) {}

    float x;
    float y;
    bool isDown;
};

// Watches for the touches that switch the cheats on, frees the movie of a shop that was left, and opens the
// shop that was asked for.
void MenuMgr::Update(int)
{
    static TouchPoint points[4];

    TouchScreenBase *touchScreen = TouchScreenBase::s_touchScreenBase;
    long touches[64];
    const int touchCount = touchScreen->getTouchIDList(touches, 64);
    const bool hasMenu = getInstance()->unknown_30 || getInstance()->unknown_2c;
    const bool isCashVisible = hasMenu && ((getInstance()->unknown_30 && getInstance()->unknown_30->isCashVisible()) ||
                                           (getInstance()->unknown_2c && getInstance()->unknown_2c->isCashVisible()));
    if (!g_devCheat && hasMenu && isCashVisible && touchCount) {
        const int width = Application::GetViewportWidth();
        const int height = Application::GetViewportHeight();
        const float scaleX = width / 960.0f;
        const float scaleY = height / 640.0f;
        s_cheatActivationZones[0].setScaled(cheatZones[0], scaleX, scaleY);
        s_cheatActivationZones[1] = cheatZones[1].scaled(scaleX, scaleY);
        if (touchScreen->isZoneTouched(s_cheatActivationZones[s_cheatActivationSequence[s_currentSequenceId]])) {
            ++s_currentSequenceId;
            g_devCheat = false;
            touchScreen->clear();
            touchScreen->getTouchIDList(touches, 64);
            if (g_devCheat)
                SoundManager::getInstance()->play("trophy", 0);
        } else {
            s_currentSequenceId = 0;
        }
    }

    if (!inShopMenu && shopsFlash) {
        shopsFlash->unloadTextures();
        shopsFlash->unknown_0c();
        delete shopsFlash;
        shopsFlash = 0;
        if (unknown_18)
            unknown_18->flash->getRootHandle().invokeMethod("backFromShop", 0, 0);
    }

    if (shopRequested) {
        g_openWithIgm = true;
        if (StateMachine::getInstance()->isState<GSWeaponShopMenu>() && getInstance()->requestedShop != WEAPON_SHOP)
            StateMachine::getInstance()->popState();
        else if (StateMachine::getInstance()->getState<GSCustomShopMenu>() && getInstance()->requestedShop != CLOTHES_SHOP)
            StateMachine::getInstance()->popState();
        else if (StateMachine::getInstance()->isState<GSCarRentalMenu>() && getInstance()->requestedShop != CAR_RENTAL)
            StateMachine::getInstance()->popState();
        else if (StateMachine::getInstance()->isState<GSRespectShopMenu>() && getInstance()->requestedShop != RESPECT_SHOP)
            StateMachine::getInstance()->popState();
        else if (StateMachine::getInstance()->isState<GSCashShopMenu>() && getInstance()->requestedShop != CASH_SHOP)
            StateMachine::getInstance()->popState();
        switch (getInstance()->requestedShop) {
        case CLOTHES_SHOP:
            if (!StateMachine::getInstance()->getState<GSCustomShopMenu>())
                StateMachine::getInstance()->pushState<GSCustomShopMenu>()->setShop(true, "IGM_ClothShop");
            break;
        case WEAPON_SHOP:
            if (!StateMachine::getInstance()->isState<GSWeaponShopMenu>())
                StateMachine::getInstance()->pushState<GSWeaponShopMenu>()->setShop(true, "IGM_WeaponShop");
            break;
        case CAR_RENTAL:
            if (!StateMachine::getInstance()->isState<GSCarRentalMenu>())
                StateMachine::getInstance()->pushState<GSCarRentalMenu>()->setShop(true, "IGM_VehicleShop");
            break;
        case RESPECT_SHOP:
            if (!StateMachine::getInstance()->isState<GSRespectShopMenu>())
                StateMachine::getInstance()->pushState<GSRespectShopMenu>();
            break;
        case CASH_SHOP:
            if (!StateMachine::getInstance()->isState<GSCashShopMenu>())
                StateMachine::getInstance()->pushState<GSCashShopMenu>();
            break;
        }
        shopRequested = false;
        getInstance()->GetShopsFlash()->getRootHandle().invokeMethod("InitWeaponMenu", 0, 0);
    }
}
