// FLAGS: -fno-strict-aliasing -fno-math-errno --param inline-unit-growth=0 --param large-unit-insns=815
// The inlining limits stand in for the larger retail unit: GCC there stopped
// inlining the getInstance functions once the unit had grown enough.
// Adapted from gangstar-mv-decomp, src/game/input/FlyingControlHandler.cpp.
// The class views are partial: only the fields and virtual slots used here are
// known. Slot names follow the retail vtables.

extern "C" float atan2f(float y, float x);
extern "C" double sqrt(double value);

void operator delete(void *memory);

class LevelObject;
class Character;
class IEventReceiver;

class IEvent {
public:
    IEvent(int id) : eventID(id) {}
    virtual ~IEvent() {}
    virtual int getEventID() const;

    int eventID;
};

class EvVirtualButton : public IEvent {
public:
    enum State { PRESSED = 1, RELEASED = 2, STATE_3 = 3 };

    EvVirtualButton(int state, int button) : IEvent(13), type(state), id(button), unknown_10(-1), unknown_14(0) {}
    virtual ~EvVirtualButton() {}

    int type;
    int id;
    int unknown_10;
    int unknown_14;
};

struct EvLeftRightStickMove {
    unsigned char unknown_00[8];
    bool released;
    float value;
};

struct EvWheelTurn {
    unsigned char unknown_00[8];
    bool released;
    float value;
};

struct EvUpDownStickMove {
    unsigned char unknown_00[8];
    bool down;
    float value;
};

struct EvStickMove {
    unsigned char unknown_00[8];
    float angle;
    float strength;
};

class EvAcceleration : public IEvent {
public:
    float x;
    float y;
    float z;
};

class EventManager {
public:
    static EventManager *getInstance()
    {
        static EventManager s_eventManager;
        return &s_eventManager;
    }
    bool attach(int type, IEventReceiver *receiver);
    bool detach(int type, IEventReceiver *receiver);
    void raise(const IEvent &event);

private:
    EventManager();
    ~EventManager();

    unsigned char unknown_00[48];
};

class DebugConsole {
public:
    static DebugConsole *getInstance();
    void activateProfile(int profile);
};

class CameraManager {
public:
    static CameraManager *getInstance();
    void updateUpVector(float angle);
    void enterMode(int mode, LevelObject *target, float blend, int flags);
};

class CControlManager {
public:
    bool isLocked() const;

    unsigned char unknown_00[34];
    bool changeCamera;
};

// Not named in retail; it holds the last accelerometer reading.
struct OrientationState {
    unsigned char unknown_00[72];
    float tilt;
};

class Application {
public:
    static Application *GetInstance() { return s_application; }
    bool isLandscapeReversed() const;

    static Application *s_application;

    unsigned char unknown_00[96984];
    OrientationState *orientation;
    unsigned char unknown_17adc[24];
    CControlManager *controlManager;
};

namespace glf {
class App {
public:
    static App *GetInstance();
};
}

namespace vox {
class EmitterHandle {
public:
    ~EmitterHandle();

private:
    unsigned char unknown_00[40];
};
}

class SoundManager {
public:
    static SoundManager *getInstance();
    vox::EmitterHandle playMenuSound(const char *name); // not named in retail
    void stopRadio();
    void playRadio(int station);
    void pauseAllSounds();
};

class StateMachine {
public:
    static bool s_isInMainMenu;
};

class Script {
public:
    enum eType { TYPE_0 = 0 };
    void run();
    void update(int elapsed);
};

class ScriptManager {
public:
    static ScriptManager *getInstance();
    bool isInCinematic() const;
    Script *getScriptFromName(const char *name, Script::eType type) const;
};

class MenuMgr {
public:
    static MenuMgr *getInstance();

    unsigned char unknown_00[222];
    bool unknown_de;
};

struct ObjectMetaData {
    enum Type { HELICOPTER = 7, AIRPLANE = 8 };

    unsigned char unknown_00[16];
    int type;
};

class LevelObject {
public:
    virtual void unknown_00();

    int unknown_04;
    unsigned int flags; // bit 0: enabled
    unsigned char unknown_0c[64];
    ObjectMetaData *metaData;
};

class Vehicle : public LevelObject {
public:
    static bool s_radioOn;
    static int accelerometerLeanCenter;

    unsigned char unknown_50[64];
    float turn;
    float pitch;
};

class Helicopter : public Vehicle {
public:
    void tipRotorBlades(float angle, float strength);
};

class Airplane : public Vehicle {
public:
    void tilt(float angle, float strength);
};

class Weapon {
public:
    void checkSound(Character *owner);
};

class Character : public LevelObject {
public:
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
    virtual void unknown_30();
    virtual void unknown_34();
    virtual void unknown_38();
    virtual void unknown_3c();
    virtual void unknown_40();
    virtual void unknown_44();
    virtual void unknown_48();
    virtual void unknown_4c();
    virtual void unknown_50();
    virtual void unknown_54();
    virtual void unknown_58();
    virtual void unknown_5c();
    virtual void unknown_60();
    virtual void unknown_64();
    virtual void unknown_68();
    virtual void unknown_6c();
    virtual void unknown_70();
    virtual void unknown_74();
    virtual void unknown_78();
    virtual void unknown_7c();
    virtual void unknown_80();
    virtual void unknown_84();
    virtual void unknown_88();
    virtual void unknown_8c();
    virtual void unknown_90();
    virtual void unknown_94();
    virtual void unknown_98();
    virtual void unknown_9c();
    virtual void unknown_a0();
    virtual void unknown_a4();
    virtual void unknown_a8();
    virtual void unknown_ac();
    virtual void unknown_b0();
    virtual void unknown_b4();
    virtual void unknown_b8();
    virtual void unknown_bc();
    virtual void unknown_c0();
    virtual void unknown_c4();
    virtual void unknown_c8();
    virtual void unknown_cc();
    virtual void unknown_d0();
    virtual void unknown_d4();
    virtual void unknown_d8();
    virtual void unknown_dc();
    virtual void unknown_e0();
    virtual void unknown_e4();
    virtual void unknown_e8();
    virtual void unknown_ec();
    virtual void unknown_f0();
    virtual void unknown_f4();
    virtual void unknown_f8();
    virtual void unknown_fc();
    virtual void unknown_100();
    virtual void unknown_104();
    virtual void accelerate(float value);
    virtual void brake(float value) const;
    virtual void turn(bool released, float value);
    virtual void unknown_114();
    virtual void unknown_118();
    virtual void unknown_11c();
    virtual void setWeapon(int weapon);
    virtual void unknown_124();
    virtual void unknown_128();
    virtual void unknown_12c();
    virtual void unknown_130();
    virtual void unknown_134();
    virtual void unknown_138();
    virtual void unknown_13c();
    virtual Vehicle *getVehicle() const;
    virtual void unknown_144();
    virtual void unknown_148();
    virtual void unknown_14c();
    virtual void unknown_150();
    virtual void unknown_154();
    virtual void unknown_158();
    virtual void unknown_15c();
    virtual void unknown_160();
    virtual Weapon *getWeapon() const;
    virtual void unknown_168();
    virtual void unknown_16c();
    virtual void unknown_170();
    virtual void unknown_174();
    virtual void unknown_178();
    virtual void unknown_17c();
    virtual void unknown_180();
    virtual void unknown_184();
    virtual void unknown_188();
    virtual void unknown_18c();
    virtual void unknown_190();
    virtual void unknown_194();
    virtual void unknown_198();
    virtual void unknown_19c();
    virtual void unknown_1a0();
    virtual void unknown_1a4();
    virtual void unknown_1a8();
    virtual void unknown_1ac();
    virtual void unknown_1b0();
    virtual void unknown_1b4();
    virtual void unknown_1b8();
    virtual void unknown_1bc();
    virtual void unknown_1c0();
    virtual void unknown_1c4();
    virtual void unknown_1c8();
    virtual void unknown_1cc();
    virtual void unknown_1d0();
    virtual void unknown_1d4();
    virtual void unknown_1d8();
    virtual void unknown_1dc();
    virtual void unknown_1e0();
    virtual void unknown_1e4();
    virtual void triggerExitVehicle(bool, bool);

    void useWeapon();
    void stopShooting();
};

class Player : public Character {
public:
    static Player *s_player;
    void switchWeapon(int direction, bool immediate);

    unsigned char unknown_50[2152];
    unsigned long long stateFlags; // 0x800: flying controls
};

class RadioToggle {
public:
    bool isOn() const { return state & 1; }

private:
    unsigned char unknown_00[192];
    unsigned int state;
};

class CHudManager {
public:
    enum SteeringMode { SteeringModeFlying = 0x00800000 };

    static CHudManager *getInstance()
    {
        static CHudManager s_hudManager;
        return &s_hudManager;
    }
    void driving();
    void flying();
    void setSteeringMode(SteeringMode mode);
    void pokeCash();
    void deactivateScreen();
    void lock();

    unsigned char unknown_00[32];
    SteeringMode steeringMode;
    unsigned char unknown_24[128];
    RadioToggle *radioToggle;

private:
    CHudManager();
    ~CHudManager();

    unsigned char unknown_a8[112];
};

class IEventReceiver {
public:
    virtual ~IEventReceiver() {}
    virtual void onEvent(const IEvent *event, const EventManager *manager);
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
    virtual void setTarget(LevelObject *target);
};

class FlyingControlHandler : public IControlHandler {
public:
    FlyingControlHandler();
    virtual ~FlyingControlHandler();
    virtual void onEvent(const IEvent *event, const EventManager *manager);
    virtual void enter(float blend);
    virtual void exit();
    virtual void activate();
    virtual void deactivate();
    virtual void setTarget(LevelObject *target);

    void enableAccelerometer();
    void disableAccelerometer();
    void handleStickMove(const EvStickMove *event);
    void handleLeftRightStickMove(const EvLeftRightStickMove *event);
    void handleUpDownStickMove(const EvUpDownStickMove *event);
    void handleWheelTurn(const EvWheelTurn *event);
    void handleAcceleration(const EvAcceleration *event);
    void handleVirtualButton(const EvVirtualButton *button);
    void handleAttackButton(const EvVirtualButton *button);
    void handleSwitchWeaponButton(const EvVirtualButton *button, int direction);
    void handleSwitchWeaponSlider(const EvVirtualButton *button);
    void handleEnterCarButton(const EvVirtualButton *button);
    void handleMiniMapButton(const EvVirtualButton *button);
    void handleRadioToggleButton(const EvVirtualButton *button);
    void handleRadioButton(const EvVirtualButton *button);

private:
    void clearFilter()
    {
        for (int i = 0; i < 3; i++)
            filtered[i] = 0.0f;
        for (int i = 0; i < 3; i++)
            delta[i] = 0.0f;
    }

    Vehicle *target;
    bool accelerometerEnabled;
    float filtered[3]; // y, x, z
    float delta[3];
    CHudManager::SteeringMode savedSteeringMode;
};

extern int IsFlyBefore;
extern bool XPERIAisSTU;
extern bool isKeyEnabled;
extern bool isSlideChange;

FlyingControlHandler::FlyingControlHandler()
{
    clearFilter();
}

FlyingControlHandler::~FlyingControlHandler()
{
    target = 0;
    FlyingControlHandler::deactivate();
}

void FlyingControlHandler::enter(float blend)
{
    if (Application::GetInstance()->controlManager->changeCamera)
        CameraManager::getInstance()->enterMode(2, target, blend, 0);
}

void FlyingControlHandler::exit()
{
}

void FlyingControlHandler::activate()
{
    clearFilter();
    switch (target->metaData->type) {
    case ObjectMetaData::HELICOPTER:
    case ObjectMetaData::AIRPLANE:
        CHudManager::getInstance()->flying();
        break;
    default:
        CHudManager::getInstance()->driving();
        break;
    }
    EventManager *events = EventManager::getInstance();
    events->attach(7, this);
    events->attach(9, this);
    events->attach(11, this);
    events->attach(14, this);
    events->attach(13, this);
    events->attach(6, this);
    DebugConsole::getInstance()->activateProfile(3);
    IsFlyBefore = 1;
    savedSteeringMode = CHudManager::getInstance()->steeringMode;
    if (savedSteeringMode != CHudManager::SteeringModeFlying)
        CHudManager::getInstance()->setSteeringMode(CHudManager::SteeringModeFlying);
    Player::s_player->stateFlags |= 0x800;
}

void FlyingControlHandler::deactivate()
{
    EventManager *events = EventManager::getInstance();
    events->detach(7, this);
    events->detach(9, this);
    events->detach(11, this);
    events->detach(14, this);
    events->detach(13, this);
    events->detach(6, this);
    IsFlyBefore = 0;
    DebugConsole::getInstance()->activateProfile(3);
    if (savedSteeringMode != CHudManager::SteeringModeFlying)
        CHudManager::getInstance()->setSteeringMode(savedSteeringMode);
}

void FlyingControlHandler::setTarget(LevelObject *value)
{
    target = static_cast<Vehicle *>(value);
}

void FlyingControlHandler::enableAccelerometer()
{
    accelerometerEnabled = true;
}

void FlyingControlHandler::disableAccelerometer()
{
    accelerometerEnabled = false;
    if (target)
        target->turn = 0.0f;
    CameraManager::getInstance()->updateUpVector(0.0f);
}

// Events are ignored without an enabled vehicle, while the control manager is
// locked, during cinematics or in the main menu. The pause button (15) only
// needs an unlocked control manager.
void FlyingControlHandler::onEvent(const IEvent *event, const EventManager *)
{
    const EvVirtualButton *button = static_cast<const EvVirtualButton *>(event);
    if (!(event->getEventID() == 13 && button->id == 15)) {
        if (!target || !(target->flags & 1) || Application::GetInstance()->controlManager->isLocked()
            || ScriptManager::getInstance()->isInCinematic() || StateMachine::s_isInMainMenu)
            return;
    } else {
        if (Application::GetInstance()->controlManager->isLocked())
            return;
    }
    switch (event->getEventID()) {
    case 14:
        handleWheelTurn(reinterpret_cast<const EvWheelTurn *>(event));
        break;
    case 13:
        handleVirtualButton(static_cast<const EvVirtualButton *>(event));
        break;
    case 11:
        handleUpDownStickMove(reinterpret_cast<const EvUpDownStickMove *>(event));
        break;
    case 9:
        handleLeftRightStickMove(reinterpret_cast<const EvLeftRightStickMove *>(event));
        break;
    case 7:
        handleStickMove(reinterpret_cast<const EvStickMove *>(event));
        break;
    case 6:
        handleAcceleration(static_cast<const EvAcceleration *>(event));
        break;
    }
}

void FlyingControlHandler::handleStickMove(const EvStickMove *event)
{
    Vehicle *vehicle = Player::s_player->getVehicle();
    if (vehicle->metaData->type == ObjectMetaData::HELICOPTER)
        static_cast<Helicopter *>(vehicle)->tipRotorBlades(event->angle, event->strength);
    else if (vehicle->metaData->type == ObjectMetaData::AIRPLANE)
        static_cast<Airplane *>(vehicle)->tilt(event->angle, event->strength);
}

void FlyingControlHandler::handleLeftRightStickMove(const EvLeftRightStickMove *event)
{
    Player::s_player->turn(event->released, event->value);
}

void FlyingControlHandler::handleUpDownStickMove(const EvUpDownStickMove *event)
{
    if (event->down)
        Player::s_player->accelerate(event->value);
    else
        Player::s_player->brake(event->value);
}

void FlyingControlHandler::handleWheelTurn(const EvWheelTurn *event)
{
    Player::s_player->turn(event->released, event->value);
}

// Steers the vehicle from the accelerometer: the doubled, clamped tilt on y
// gives the turn input, the lean around the calibrated centre gives the pitch
// input. The low-pass filtered vector then drives the camera's up vector.
void FlyingControlHandler::handleAcceleration(const EvAcceleration *event)
{
    event->getEventID();
    float y = event->y;
    float z = event->z;

    float turn = __builtin_fabsf(y);
    if (turn > 0.0f) {
        turn = turn * 2.0f;
        if (turn > 1.0f)
            turn = 1.0f;
    } else {
        turn = 0.0f;
    }
    if (Application::GetInstance()->isLandscapeReversed())
        turn = -turn;
    if (y > 0.0f)
        target->turn = turn;
    else if (y < 0.0f)
        target->turn = -turn;
    else
        target->turn = 0.0f;

    float x = Application::GetInstance()->orientation->tilt;
    if (Application::GetInstance()->isLandscapeReversed())
        x = -x;

    float center = Vehicle::accelerometerLeanCenter / 90.0f;
    float lean = x * 2.0f / 3.14159265f;
    float pitch = __builtin_fabsf(lean - center);
    if (pitch > 0.0f) {
        pitch = pitch * 2.0f;
        if (pitch > 1.0f)
            pitch = 1.0f;
    } else {
        pitch = 0.0f;
    }
    if (XPERIAisSTU && isKeyEnabled) {
        glf::App::GetInstance();
        if (isSlideChange)
            target->pitch = 0.0f;
    } else if (center < lean) {
        target->pitch = -pitch;
    } else if (center > lean) {
        target->pitch = pitch;
    } else {
        target->pitch = 0.0f;
    }

    filtered[0] = y * 0.3f + filtered[0] * 0.7f;
    filtered[1] = x * 0.3f + filtered[1] * 0.7f;
    filtered[2] = z * 0.3f + filtered[2] * 0.7f;
    delta[0] = y - filtered[0];
    delta[1] = x - filtered[1];
    delta[2] = z - filtered[2];

    float angle = atan2f(filtered[0], (float)sqrt(filtered[1] * filtered[1] + filtered[2] * filtered[2]));
    if (Application::GetInstance()->isLandscapeReversed())
        angle = -angle;
    CameraManager::getInstance()->updateUpVector(angle * 0.5f);
}

// Buttons 5 and 6 are the throttle and the brake, at full strength.
void FlyingControlHandler::handleVirtualButton(const EvVirtualButton *button)
{
    switch (button->id) {
    case 17:
        handleRadioButton(button);
        break;
    case 0:
        handleAttackButton(button);
        break;
    case 2:
        handleEnterCarButton(button);
        break;
    case 5:
        Player::s_player->accelerate(1.0f);
        break;
    case 6:
        Player::s_player->brake(1.0f);
        break;
    case 7:
        handleSwitchWeaponSlider(button);
        break;
    case 11:
        handleSwitchWeaponButton(button, 1);
        break;
    case 13:
        handleSwitchWeaponButton(button, -1);
        break;
    case 16:
        handleRadioToggleButton(button);
        break;
    case 15:
        handleMiniMapButton(button);
        break;
    case 29:
        CHudManager::getInstance()->pokeCash();
        break;
    }
}

void FlyingControlHandler::handleAttackButton(const EvVirtualButton *button)
{
    switch (button->type) {
    case EvVirtualButton::PRESSED:
        break;
    case EvVirtualButton::RELEASED:
    case EvVirtualButton::STATE_3:
        Player::s_player->stopShooting();
        return;
    default:
        Player::s_player->getWeapon()->checkSound(Player::s_player);
        break;
    }
    Player::s_player->useWeapon();
}

void FlyingControlHandler::handleSwitchWeaponButton(const EvVirtualButton *button, int direction)
{
    switch (button->type) {
    case EvVirtualButton::RELEASED:
        Player::s_player->switchWeapon(direction, true);
        break;
    }
}

void FlyingControlHandler::handleSwitchWeaponSlider(const EvVirtualButton *button)
{
    if (button->type == EvVirtualButton::RELEASED)
        Player::s_player->setWeapon(button->unknown_10);
}

void FlyingControlHandler::handleEnterCarButton(const EvVirtualButton *button)
{
    if (button->type == EvVirtualButton::RELEASED)
        Player::s_player->triggerExitVehicle(true, false);
}

void FlyingControlHandler::handleRadioToggleButton(const EvVirtualButton *button)
{
    if (button->type != EvVirtualButton::RELEASED)
        return;
    if (!CHudManager::getInstance()->radioToggle->isOn()) {
        SoundManager::getInstance()->playRadio(-1);
        Player::s_player->getVehicle()->s_radioOn = true;
    } else {
        SoundManager::getInstance()->stopRadio();
        Player::s_player->getVehicle()->s_radioOn = false;
    }
}

void FlyingControlHandler::handleRadioButton(const EvVirtualButton *)
{
}
