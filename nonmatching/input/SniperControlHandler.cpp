// FLAGS: -fno-strict-aliasing -fno-early-inlining
// NONMATCHING: activate, deactivate: the sizes and all instructions agree, but this and the slot of the
// sound manager swap r6 and r7 (20 of 137 and 16 of 109 words). GCC estimates 39% for the suspended
// branch. A __builtin_expect(isSuspended(), false) gives the registers of retail, but then the block
// of the suspended branch stands after the block that creates the manager, 27 words in both. Tried:
// inverted and nested tests, a switch, members instead of helpers, hints on the creation of the manager.
// The other functions here match and live in src/game; they are kept so the file compiles.
// Adapted from gangstar-mv-decomp src/game/input/SniperControlHandler.cpp; offsets and logic follow Rio.

namespace glitch {
namespace core {
template <class T> struct vector3d {
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    T X, Y, Z;
};
}
}

class LevelObject;
class WeaponInfos;

void* CustomAlloc(unsigned int size, const char* file, int line, int type);

inline void* operator new(unsigned int size, const char* file, int line, int type)
{
    return CustomAlloc(size, file, line, type);
}

namespace vox {
class VoxEngine {
public:
    static VoxEngine& GetVoxEngine();
};

enum EmitterExternState {
    EMITTER_STATE_FIRST
};

// Name inferred; retail's code for an empty EmitterHandle requires a polymorphic base.
class HandleBase {
public:
    HandleBase() : unknown_08(-1), unknown_10(0), unknown_14(0), unknown_18(0), unknown_1c(0), unknown_20(0) {}
    virtual ~HandleBase() {}

private:
    long long unknown_08;
    int unknown_10;
    int unknown_14;
    int unknown_18;
    int unknown_1c;
    int unknown_20;
};

class EmitterHandle : public HandleBase {
public:
    EmitterHandle() {}
    virtual ~EmitterHandle();
};
}

class SoundManager {
public:
    // Marks the manager while an interface sound starts. Name and purpose inferred.
    class SoundScope {
    public:
        explicit SoundScope(SoundManager* manager) : manager(manager) { manager->unknown_13c = true; }
        ~SoundScope() { manager->unknown_13c = false; }

    private:
        SoundManager* manager;
    };

    SoundManager(vox::VoxEngine& engine);

    static SoundManager* getInstance()
    {
        if (!s_soundManager) {
            vox::VoxEngine& engine = vox::VoxEngine::GetVoxEngine();
            s_soundManager = new ("../../sources_spec/IO/Audio/SoundManager.h", 479, 1) SoundManager(engine);
        }
        return s_soundManager;
    }

    static bool isSuspended();
    vox::EmitterHandle playEx(const char* name, const glitch::core::vector3d<float>* position, bool,
                              float, float, bool, float,
                              void (*callback)(vox::EmitterHandle&, void*, vox::EmitterExternState));

    static SoundManager* s_soundManager;

private:
    unsigned char unknown_000[316];
    bool unknown_13c;
    unsigned char unknown_13d[27];
};

static inline vox::EmitterHandle playInterfaceSound(SoundManager* manager, const char* name)
{
    if (SoundManager::isSuspended())
        return vox::EmitterHandle();
    SoundManager::SoundScope scope(manager);
    return manager->playEx(name, 0, false, 1.0f, 0.0f, true, 1.0f, 0);
}

extern bool g_sniperAttackButtonPressed;

struct EvStickMove {
    unsigned char unobserved0[8];
    float angle;     // +8
    float strength;  // +12
};

// EvVirtualButton type: 1..3 are touch states (2 = released).
struct EvVirtualButton {
    unsigned char unobserved0[8];
    int type;  // +8
    int id;    // +12: which button
};

class IEvent {
public:
    virtual ~IEvent();
    virtual int getEventID() const;  // +8

    int eventID;  // +4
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
    bool detach(int type, class IEventReceiver* receiver);
    bool attach(int type, class IEventReceiver* receiver);

private:
    int unknown_00;
};

class Weapon {
public:
    bool hasAmmo(WeaponInfos* infos) const;
    void checkSound(class Character* owner);

    unsigned char unknown_00[156];
    int m_clip;  // +156, name inferred
};

class Character {
public:
    virtual ~Character();
    virtual void unknownSlot2();
    virtual void unknownSlot3();
    virtual void unknownSlot4();
    virtual void unknownSlot5();
    virtual void unknownSlot6();
    virtual void unknownSlot7();
    virtual void unknownSlot8();
    virtual void unknownSlot9();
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
    virtual void unknownSlot36();
    virtual void unknownSlot37();
    virtual void unknownSlot38();
    virtual void unknownSlot39();
    virtual void unknownSlot40();
    virtual void unknownSlot41();
    virtual void unknownSlot42();
    virtual void unknownSlot43();
    virtual void unknownSlot44();
    virtual void unknownSlot45();
    virtual void unknownSlot46();
    virtual void unknownSlot47();
    virtual void unknownSlot48();
    virtual void unknownSlot49();
    virtual void unknownSlot50();
    virtual void unknownSlot51();
    virtual void unknownSlot52();
    virtual void unknownSlot53();
    virtual void unknownSlot54();
    virtual void unknownSlot55();
    virtual void unknownSlot56();
    virtual void unknownSlot57();
    virtual void unknownSlot58();
    virtual void unknownSlot59();
    virtual void unknownSlot60();
    virtual void unknownSlot61();
    virtual void unknownSlot62();
    virtual void unknownSlot63();
    virtual void unknownSlot64();
    virtual void unknownSlot65();
    virtual void unknownSlot66();
    virtual void unknownSlot67();
    virtual void unknownSlot68();
    virtual void unknownSlot69();
    virtual void unknownSlot70();
    virtual void unknownSlot71();
    virtual void unknownSlot72();
    virtual void unknownSlot73();
    virtual void unknownSlot74();
    virtual void unknownSlot75();
    virtual void unknownSlot76();
    virtual void unknownSlot77();
    virtual void unknownSlot78();
    virtual void unknownSlot79();
    virtual void unknownSlot80();
    virtual void unknownSlot81();
    virtual void unknownSlot82();
    virtual void unknownSlot83();
    virtual void unknownSlot84();
    virtual void unknownSlot85();
    virtual void unknownSlot86();
    virtual void unknownSlot87();
    virtual void unknownSlot88();
    virtual Weapon* getWeapon();                // slot 89 (+356)
    virtual void unknownSlot90();
    virtual void unknownSlot91();
    virtual void unknownSlot92();
    virtual void unknownSlot93();
    virtual void unknownSlot94();
    virtual void unknownSlot95();
    virtual void unknownSlot96();
    virtual void unknownSlot97();
    virtual void unknownSlot98();
    virtual void setStick(float x, float y);    // slot 99 (+396)
    virtual void unknownSlot100();
    virtual void unknownSlot101();
    virtual void unknownSlot102();
    virtual void unknownSlot103();
    virtual void unknownSlot104();
    virtual void unknownSlot105();
    virtual void unknownSlot106();
    virtual void unknownSlot107();
    virtual void unknownSlot108();
    virtual void unknownSlot109();
    virtual void unknownSlot110();
    virtual void unknownSlot111();
    virtual void unknownSlot112();
    virtual void unknownSlot113();
    virtual void unknownSlot114();
    virtual void unknownSlot115();
    virtual void unknownSlot116();
    virtual void unknownSlot117();
    virtual void unknownSlot118();
    virtual void unknownSlot119();
    virtual void unknownSlot120();
    virtual void unknownSlot121();
    virtual void unknownSlot122();
    virtual void unknownSlot123();
    virtual void unknownSlot124();
    virtual void unknownSlot125();
    virtual void unknownSlot126();
    virtual void unknownSlot127();
    virtual void unknownSlot128();
    virtual void unknownSlot129();
    virtual void unknownSlot130();
    virtual void takeCover();                   // slot 131 (+524)

    bool isLockedToTarget() const;
    void aim(float x, float y);
    void useWeapon();
};

class Player : public Character {
public:
    void switchToBestSafeWeapon();

    static Player* s_player;

    unsigned char unknown_004[1788];
    WeaponInfos* m_weapons;  // +1792
};

class CameraManager {
public:
    static CameraManager* getInstance();
    void enterMode(int mode, LevelObject* target, float blend, int flags);
    bool hasEntered() const;
    bool isActiveCamera(int mode) const;
};

class CControlManager {
public:
    bool isLocked() const;
    void exitSniping(bool restoreCamera, bool force);

    unsigned char unknown_00[34];
    bool changeCamera;  // +34
};

class Application {
public:
    static Application* s_application;

    unsigned char unknown_00000[0x17af4];
    CControlManager* controlManager;  // +0x17af4
};

class ScriptManager {
public:
    static ScriptManager* getInstance();
    bool isInCinematic() const;
};

class StateMachine {
public:
    static bool s_isInMainMenu;
};

class CHudManager {
public:
    CHudManager();
    ~CHudManager();
    static CHudManager* getInstance()
    {
        static CHudManager s_hudManager;
        return &s_hudManager;
    }
    void sniping();

private:
    int unknown_00;
};

// onEvent is pure in the WCH header. It is declared non-pure here so that IEventReceiver has a
// key function outside this file: GCC 4.4 would otherwise emit IEventReceiver's unreferenced
// weak vtable and destructors, whose retail copies are attributed to GS3DStuff.cpp.
class IEventReceiver {
public:
    virtual ~IEventReceiver() {}
    virtual void onEvent(const IEvent* event, const EventManager* manager);
};

class IControlHandler : public IEventReceiver {
public:
    virtual ~IControlHandler() {}
    virtual void enter(float blend);
    virtual void exit();
    virtual bool entering();
    virtual bool exiting();
    virtual void activate() = 0;
    virtual void deactivate() = 0;
    virtual void setTarget(LevelObject* target);

protected:
    template <bool (EventManager::*operation)(int, IEventReceiver*)>
    inline __attribute__((always_inline)) void updateOnFootEvents()
    {
        EventManager* events = EventManager::getInstance();
        (events->*operation)(7, this);
        (events->*operation)(8, this);
        (events->*operation)(13, this);
    }
};

class SniperControlHandler : public IControlHandler {
public:
    SniperControlHandler();
    virtual ~SniperControlHandler();
    virtual void onEvent(const IEvent* event, const EventManager* manager);
    virtual void enter(float blend);
    virtual void exit();
    virtual bool entering();
    virtual bool exiting();
    virtual void activate();
    virtual void deactivate();
    virtual void setTarget(LevelObject* target);

    void handleStickMove(const EvStickMove* event);
    void handleStickReleased();
    void handleSwitchWeaponButton(const EvVirtualButton* button, int direction);
    void handleTakeCoverButton(const EvVirtualButton* event);
    void handleExitSight(const EvVirtualButton* event);
    void handleAttackButton(const EvVirtualButton* event);
    void handleVirtualButton(const EvVirtualButton* button);

private:
    Character* character;  // +4: the controlled character (the player)
};

SniperControlHandler::SniperControlHandler()
{
}

bool SniperControlHandler::exiting()
{
    return true;
}

void SniperControlHandler::setTarget(LevelObject* value)
{
    character = reinterpret_cast<Character*>(value);
}

// A stick with no deflection is ignored (handleStickReleased resets it).
void SniperControlHandler::handleStickMove(const EvStickMove* event)
{
    float strength = event->strength;
    if (strength > 0.0f)
        character->setStick(event->angle, strength);
}

void SniperControlHandler::handleStickReleased()
{
    character->setStick(0.0f, 0.0f);
}

void SniperControlHandler::handleSwitchWeaponButton(const EvVirtualButton*, int)
{
}

void SniperControlHandler::handleTakeCoverButton(const EvVirtualButton* event)
{
    if (event->type == 2)
        character->takeCover();
}

void SniperControlHandler::handleExitSight(const EvVirtualButton* event)
{
    switch (event->type) {
    case 2:
        Application::s_application->controlManager->exitSniping(true, false);
        break;
    }
}

// A held trigger (type 0) leaves the sniper view when the player has no ammunition left;
// otherwise it behaves like a press. A release also fires once more.
void SniperControlHandler::handleAttackButton(const EvVirtualButton* event)
{
    switch (event->type) {
    default:
        g_sniperAttackButtonPressed = true;
        character->getWeapon()->checkSound(character);
        if (character == Player::s_player && character->getWeapon()->m_clip == 0
            && !Player::s_player->getWeapon()->hasAmmo(Player::s_player->m_weapons)) {
            Application::s_application->controlManager->exitSniping(true, false);
            Player::s_player->switchToBestSafeWeapon();
            break;
        }
        // fall through
    case 1:
        g_sniperAttackButtonPressed = true;
        character->useWeapon();
        break;
    case 2:
        g_sniperAttackButtonPressed = false;
        character->useWeapon();
        break;
    case 3:
        g_sniperAttackButtonPressed = false;
        break;
    }
}

// The other buttons do nothing while sniping.
void SniperControlHandler::handleVirtualButton(const EvVirtualButton* button)
{
    switch (button->id) {
    case 20:
        handleTakeCoverButton(button);
        break;
    case 0:
        handleAttackButton(button);
        break;
    case 11:
        handleSwitchWeaponButton(button, 1);
        break;
    case 18:
        handleExitSight(button);
        break;
    case 13:
        handleSwitchWeaponButton(button, -1);
        break;
    }
}

// Events are ignored while the control manager is locked, during cinematics or in the main
// menu.
void SniperControlHandler::onEvent(const IEvent* event, const EventManager*)
{
    if (!character)
        return;
    if (Application::s_application->controlManager->isLocked())
        return;
    if (ScriptManager::getInstance()->isInCinematic())
        return;
    if (StateMachine::s_isInMainMenu)
        return;
    int type = event->getEventID();
    if (type == 8)
        handleStickReleased();
    else if (type == 13)
        handleVirtualButton(reinterpret_cast<const EvVirtualButton*>(event));
    else if (type == 7)
        handleStickMove(reinterpret_cast<const EvStickMove*>(event));
}

void SniperControlHandler::deactivate()
{
    playInterfaceSound(SoundManager::getInstance(), "sfx_sniper_aim_exit");
    updateOnFootEvents<&EventManager::detach>();
}

SniperControlHandler::~SniperControlHandler()
{
    character = 0;
    SniperControlHandler::deactivate();
}

void SniperControlHandler::activate()
{
    playInterfaceSound(SoundManager::getInstance(), "sfx_sniper_aim_enter");
    CHudManager::getInstance()->sniping();
    updateOnFootEvents<&EventManager::attach>();
}

bool SniperControlHandler::entering()
{
    if (!CameraManager::getInstance()->isActiveCamera(4)) {
        Application::s_application->controlManager->exitSniping(false, true);
        return false;
    }
    return CameraManager::getInstance()->hasEntered();
}

void SniperControlHandler::exit()
{
    if (character->isLockedToTarget())
        character->aim(0.0f, 0.0f);
    g_sniperAttackButtonPressed = false;
}

void SniperControlHandler::enter(float blend)
{
    character->setStick(0.0f, 0.0f);
    if (Application::s_application->controlManager->changeCamera)
        CameraManager::getInstance()->enterMode(4, reinterpret_cast<LevelObject*>(character), blend, 0);
    g_sniperAttackButtonPressed = false;
}
