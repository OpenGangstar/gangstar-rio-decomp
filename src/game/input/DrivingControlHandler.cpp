// FLAGS: -O3 -fno-strict-aliasing -fsigned-char --param large-unit-insns=755 --param inline-unit-growth=0
// The inlining limits are fitted and stand for the size of retail's larger source file: without them
// DrivingControlHandler::activate() has 560 bytes in place of 364.

// The inline limits reproduce which singleton calls the larger retail unit inlined.
// Adapted from gangstar-mv-decomp src/game/input/DrivingControlHandler.cpp
// with Rio's layouts, slots and singletons.

extern "C" float atan2f(float y, float x);
extern "C" double sqrt(double value);

typedef unsigned int size_t;
void *CustomAlloc(size_t size, const char *file, int line, int hint);
inline void *operator new(size_t size, const char *file, int line, int hint)
{
    return CustomAlloc(size, file, line, hint);
}

class IEvent {
public:
    explicit IEvent(int id) : m_id(id) {}
    virtual ~IEvent() {}
    virtual int getEventID() const;

private:
    int m_id;
};

class EvAcceleration : public IEvent {
public:
    virtual int getEventID() const;

    float x;
    float y;
    float z;
};

class EvLeftRightStickMove : public IEvent {
public:
    virtual int getEventID() const;

    bool right;
    float amount;
};

class EvWheelTurn : public IEvent {
public:
    virtual int getEventID() const;

    bool right;
    float amount;
};

class EvUpDownStickMove : public IEvent {
public:
    virtual int getEventID() const;

    bool up;
    float amount;
};

class EvVirtualButton : public IEvent {
public:
    EvVirtualButton(int buttonState, int buttonID)
        : IEvent(13), state(buttonState), button(buttonID), slider(-1), unknown_14(0) {}
    virtual int getEventID() const;

    int state; // 1..3 are touch states, 2 = released
    int button;
    int slider;
    int unknown_14;
};

class IEventReceiver;

class EventManager {
public:
    EventManager();
    ~EventManager();
    static EventManager *getInstance();
    bool attach(int type, IEventReceiver *receiver);
    bool detach(int type, IEventReceiver *receiver);
    void raise(const IEvent &event);

private:
    int unknown_00[8];
};

inline EventManager *EventManager::getInstance()
{
    static EventManager s_eventManager;
    return &s_eventManager;
}

class DebugConsole {
public:
    static DebugConsole *getInstance();
    void activateProfile(int profile);
};

class LevelObject;

class CameraManager {
public:
    static CameraManager *getInstance();
    void updateUpVector(float angle);
    void enterMode(int mode, LevelObject *target, float blend, int flags);
};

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
    void stopRadio();
    void playRadio(int station);
    void pauseAllSounds();
};

// File-local in retail.
vox::EmitterHandle PlaySound(SoundManager *manager, const char *name);

class Radio {
public:
    bool isOn() const { return m_flags & 1; }

    unsigned char unknown_00[192];
    unsigned int m_flags; // bit 0 is set while the radio is on
};

class CHudManager {
public:
    CHudManager();
    ~CHudManager();
    static CHudManager *getInstance();
    void driving();
    void flying();
    void pokeCash();
    void deactivateScreen();

    unsigned char unknown_00[32];
    unsigned int m_steeringMode; // 0x800000 = accelerometer steering
    unsigned char unknown_24[128];
    Radio *m_radio;
    unsigned char unknown_a8[4];
};

inline CHudManager *CHudManager::getInstance()
{
    static CHudManager s_hudManager;
    return &s_hudManager;
}

class CControlManager {
public:
    bool isLocked() const;

    unsigned char unknown_00[34];
    bool m_changeCamera;
};

class Application {
public:
    static Application *s_application;
    bool isLandscapeReversed() const;

    unsigned char unknown_00000[97012];
    CControlManager *m_controlManager;
};

class Script {
public:
    enum eType { TYPE_0 };
    void run();
    void update(int elapsed);
};

class ScriptManager {
public:
    static ScriptManager *getInstance();
    bool isInCinematic() const;
    Script *getScriptFromName(const char *name, Script::eType type) const;
};

class SideMissionManager {
public:
    static void start();
};

class MenuMgr {
public:
    static MenuMgr *getInstance();

    unsigned char unknown_00[222];
    bool unknown_de;
};

class StateBase {
};

class GSMinisave : public StateBase {
public:
    GSMinisave();

private:
    int unknown_00;
};

class StateMachine {
public:
    static StateMachine *getInstance();
    static bool s_isInMainMenu;

    template <class T>
    void pushState()
    {
        _pushState(new ("../../sources_spec/StateMachine/StateMachine.h", 95, 1) T);
    }

private:
    void _pushState(StateBase *state);
};

struct ObjectTypeInfo {
    unsigned char unknown_00[16];
    int m_category; // 7 and 8 fly
};

class LevelObject {
public:
    virtual ~LevelObject();

    int unknown_04;
    unsigned int m_flags; // bit 0 is tested before events are handled
    unsigned char unknown_0c[64];
    ObjectTypeInfo *m_typeInfo;
};

class Character;

class Vehicle : public LevelObject {
public:
    static bool s_radioOn;
    static int accelerometerLeanCenter;

    Character *getDriver() const { return m_passengerCount > 0 ? m_passengers[0] : 0; }

    unsigned char unknown_50[64];
    float m_steer;
    float m_throttle;
    unsigned char unknown_98[1848];
    int m_passengerCount;
    unsigned char unknown_7d4[8];
    Character **m_passengers;
};

class Character {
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
    virtual void accelerate(float value);
    virtual void brake(float value);
    virtual void steer(bool right, float value);
    virtual void unknown_v114(); virtual void unknown_v118(); virtual void unknown_v11c();
    virtual void selectWeapon(int index);
    virtual void unknown_v124(); virtual void unknown_v128(); virtual void unknown_v12c();
    virtual void unknown_v130(); virtual void unknown_v134(); virtual void unknown_v138();
    virtual void unknown_v13c();
    virtual Vehicle *getVehicle();
    virtual void unknown_v144(); virtual void unknown_v148(); virtual void unknown_v14c();
    virtual void unknown_v150(); virtual void unknown_v154(); virtual void unknown_v158();
    virtual void unknown_v15c(); virtual void unknown_v160(); virtual void unknown_v164();
    virtual void unknown_v168(); virtual void unknown_v16c(); virtual void unknown_v170();
    virtual void unknown_v174(); virtual void unknown_v178(); virtual void unknown_v17c();
    virtual void unknown_v180(); virtual void unknown_v184(); virtual void unknown_v188();
    virtual void unknown_v18c(); virtual void unknown_v190(); virtual void unknown_v194();
    virtual void unknown_v198(); virtual void unknown_v19c(); virtual void unknown_v1a0();
    virtual void unknown_v1a4(); virtual void unknown_v1a8(); virtual void unknown_v1ac();
    virtual void unknown_v1b0(); virtual void unknown_v1b4(); virtual void unknown_v1b8();
    virtual void unknown_v1bc(); virtual void unknown_v1c0(); virtual void unknown_v1c4();
    virtual void unknown_v1c8(); virtual void unknown_v1cc(); virtual void unknown_v1d0();
    virtual void unknown_v1d4(); virtual void unknown_v1d8(); virtual void unknown_v1dc();
    virtual void unknown_v1e0(); virtual void unknown_v1e4();
    virtual void exitVehicle(bool unknown1, bool unknown2);

    unsigned char unknown_004[1548];
    float m_throttle;
    unsigned char unknown_614[676];
    unsigned long long m_stateFlags;
};

class Player : public Character {
public:
    static Player *s_player;

    void attackPressed();
    void attackHeld();
    void attackReleased();
    void grenadePressed();
    void grenadeHeld();
    void grenadeReleased();
    void useNitros();
    void switchWeapon(int direction, bool immediate);
};

class IEventReceiver {
public:
    virtual ~IEventReceiver() {}
    virtual void onEvent(const IEvent *event, const EventManager *manager);
};

class IControlHandler : public IEventReceiver {
public:
    virtual ~IControlHandler() {}
    virtual void onEvent(const IEvent *event, const EventManager *manager) = 0;
    virtual void enter(float blend);
    virtual void exit();
    virtual bool entering();
    virtual bool exiting();
    virtual void activate() = 0;
    virtual void deactivate() = 0;
    virtual void setTarget(LevelObject *target);

protected:
    Vehicle *m_target;
};

class DrivingControlHandler : public IControlHandler {
public:
    virtual void onEvent(const IEvent *event, const EventManager *manager);
    DrivingControlHandler();
    virtual ~DrivingControlHandler();
    virtual void enter(float blend);
    virtual void exit();
    virtual void activate();
    virtual void deactivate();
    virtual void setTarget(LevelObject *target);

    void enableAccelerometer();
    void disableAccelerometer();
    void handleLeftRightStickMove(const EvLeftRightStickMove *event);
    void handleUpDownStickMove(const EvUpDownStickMove *event);
    void handleWheelTurn(const EvWheelTurn *event);
    void handleAcceleration(const EvAcceleration *event);
    void handleVirtualButton(const EvVirtualButton *button);
    void handleAttackButton(const EvVirtualButton *button);
    void handleNitroButton(const EvVirtualButton *button);
    void handleGrenadeButton(const EvVirtualButton *button);
    void handleSwitchWeaponSlider(const EvVirtualButton *button);
    void handleSwitchWeaponButton(const EvVirtualButton *button, int direction);
    void handleEnterCarButton(const EvVirtualButton *button);
    void handleMiniMapButton(const EvVirtualButton *button);
    void handleRadioToggleButton(const EvVirtualButton *button);
    void handleRadioButton(const EvVirtualButton *button);
    void handleMiniSaveButton(const EvVirtualButton *button);

private:
    void resetFilter()
    {
        m_filteredY = 0.0f;
        m_filteredX = 0.0f;
        m_filteredZ = 0.0f;
        m_deltaY = 0.0f;
        m_deltaX = 0.0f;
        m_deltaZ = 0.0f;
    }

    bool m_accelerometerEnabled;
    float m_filteredY;
    float m_filteredX;
    float m_filteredZ;
    float m_deltaY;
    float m_deltaX;
    float m_deltaZ;
};

DrivingControlHandler::DrivingControlHandler()
{
    resetFilter();
}

DrivingControlHandler::~DrivingControlHandler()
{
    m_target = 0;
    DrivingControlHandler::deactivate();
}

void DrivingControlHandler::enter(float blend)
{
    if (Application::s_application->m_controlManager->m_changeCamera)
        CameraManager::getInstance()->enterMode(1, m_target, blend, 0);
}

void DrivingControlHandler::exit()
{
    CameraManager::getInstance()->updateUpVector(0.0f);
}

void DrivingControlHandler::activate()
{
    resetFilter();
    switch (m_target->m_typeInfo->m_category) {
    case 7:
    case 8:
        CHudManager::getInstance()->flying();
        break;
    default:
        CHudManager::getInstance()->driving();
        break;
    }
    EventManager *events = EventManager::getInstance();
    events->attach(9, this);
    events->attach(11, this);
    events->attach(14, this);
    events->attach(13, this);
    events->attach(6, this);
    DebugConsole::getInstance()->activateProfile(3);
    Player::s_player->m_stateFlags |= 0x800;
}

void DrivingControlHandler::deactivate()
{
    EventManager *events = EventManager::getInstance();
    events->detach(9, this);
    events->detach(11, this);
    events->detach(14, this);
    events->detach(13, this);
    events->detach(6, this);
    DebugConsole::getInstance()->activateProfile(3);
}

void DrivingControlHandler::setTarget(LevelObject *target)
{
    m_target = static_cast<Vehicle *>(target);
}

void DrivingControlHandler::enableAccelerometer()
{
    m_accelerometerEnabled = true;
}

void DrivingControlHandler::disableAccelerometer()
{
    m_accelerometerEnabled = false;
    if (m_target)
        m_target->m_steer = 0.0f;
    CameraManager::getInstance()->updateUpVector(0.0f);
}

void DrivingControlHandler::handleLeftRightStickMove(const EvLeftRightStickMove *event)
{
    Player::s_player->steer(event->right, event->amount);
}

void DrivingControlHandler::handleUpDownStickMove(const EvUpDownStickMove *event)
{
    if (event->up)
        Player::s_player->accelerate(event->amount);
    else
        Player::s_player->brake(event->amount);
}

void DrivingControlHandler::handleWheelTurn(const EvWheelTurn *event)
{
    Player::s_player->steer(event->right, event->amount);
}

// Steers the car from the accelerometer when accelerometer steering is selected:
// tilt on y gives the steering input, and tilt on x outside a dead zone around the
// lean center gives the throttle input, which the driver also receives. The low-pass
// filtered vector then drives the camera's up vector.
void DrivingControlHandler::handleAcceleration(const EvAcceleration *event)
{
    event->getEventID();
    float y = event->y;
    float x = event->x;
    float z = event->z;

    if (CHudManager::getInstance()->m_steeringMode != 0x800000)
        y = 0.0f;
    if (y == 0.0f && x == 0.0f && z == 0.0f) {
        m_target->m_throttle = 0.0f;
        m_target->getDriver()->m_throttle = 0.0f;
        CameraManager::getInstance()->updateUpVector(0.0f);
        return;
    }

    float steer = __builtin_fabsf(y) * 1.8f;
    if (steer > 1.0f)
        steer = 1.0f;
    if (Application::s_application->isLandscapeReversed())
        steer = -steer;
    if (y > 0.0f)
        m_target->m_steer = steer;
    else if (y < 0.0f)
        m_target->m_steer = -steer;
    else
        m_target->m_steer = 0.0f;

    float center = Vehicle::accelerometerLeanCenter * (1.0f / 90.0f);
    float low = center - 40.0f / 90.0f;
    float tilt = Application::s_application->isLandscapeReversed() ? -x : x;
    float high = center + 10.0f / 90.0f;
    float throttle;
    if (tilt < low)
        throttle = __builtin_fabsf(tilt - low) * (-1.0 / __builtin_fabsf(center - 60.0f / 90.0f - low));
    else if (tilt > high)
        throttle = __builtin_fabsf(tilt - high) * (1.0 / __builtin_fabsf(center + 30.0f / 90.0f - high));
    else
        throttle = 0.0f;
    if (throttle > 1.0f)
        throttle = 1.0f;
    else if (throttle < -1.0f)
        throttle = -1.0f;
    m_target->m_throttle = throttle;
    if (m_target->getDriver())
        m_target->getDriver()->m_throttle = throttle;

    float filteredY = y * 0.3f + m_filteredY * 0.7f;
    float filteredX = x * 0.3f + m_filteredX * 0.7f;
    float filteredZ = z * 0.3f + m_filteredZ * 0.7f;
    m_filteredY = filteredY;
    m_filteredZ = filteredZ;
    m_filteredX = filteredX;
    m_deltaY = y - filteredY;
    m_deltaX = x - filteredX;
    m_deltaZ = z - filteredZ;

    float angle = atan2f(filteredY, sqrt(filteredX * filteredX + filteredZ * filteredZ));
    if (Application::s_application->isLandscapeReversed())
        angle = -angle;
    CameraManager::getInstance()->updateUpVector(angle * 0.5f);
}

void DrivingControlHandler::handleVirtualButton(const EvVirtualButton *button)
{
    switch (button->button) {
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
    case 15:
        handleMiniMapButton(button);
        break;
    case 16:
        handleRadioToggleButton(button);
        break;
    case 17:
        handleRadioButton(button);
        break;
    case 19:
        if (button->state == 2)
            SideMissionManager::start();
        break;
    case 22:
        handleGrenadeButton(button);
        break;
    case 23:
    case 24:
        handleNitroButton(button);
        break;
    case 27:
        handleMiniSaveButton(button);
        break;
    case 29:
        CHudManager::getInstance()->pokeCash();
        break;
    }
}

void DrivingControlHandler::handleAttackButton(const EvVirtualButton *button)
{
    switch (button->state) {
    case 2:
    case 3:
        Player::s_player->attackReleased();
        return;
    case 1:
        break;
    default:
        Player::s_player->attackPressed();
        break;
    }
    Player::s_player->attackHeld();
}

void DrivingControlHandler::handleNitroButton(const EvVirtualButton *button)
{
    switch (button->state) {
    case 2:
    case 3:
        Player::s_player->useNitros();
        break;
    }
}

void DrivingControlHandler::handleGrenadeButton(const EvVirtualButton *button)
{
    switch (button->state) {
    case 2:
    case 3:
        Player::s_player->grenadeReleased();
        return;
    case 1:
        break;
    default:
        Player::s_player->grenadePressed();
        break;
    }
    Player::s_player->grenadeHeld();
}

void DrivingControlHandler::handleSwitchWeaponSlider(const EvVirtualButton *button)
{
    if (button->state == 2)
        Player::s_player->selectWeapon(button->slider);
}

void DrivingControlHandler::handleSwitchWeaponButton(const EvVirtualButton *button, int direction)
{
    if (button->state == 2)
        Player::s_player->switchWeapon(direction, true);
}

void DrivingControlHandler::handleEnterCarButton(const EvVirtualButton *button)
{
    if (button->state == 2)
        Player::s_player->exitVehicle(true, false);
}

void DrivingControlHandler::handleRadioToggleButton(const EvVirtualButton *button)
{
    switch (button->state) {
    case 1:
    case 2:
    case 3:
        break;
    default:
        if (!CHudManager::getInstance()->m_radio->isOn()) {
            SoundManager::getInstance()->stopRadio();
            Player::s_player->getVehicle()->s_radioOn = false;
        } else {
            SoundManager::getInstance()->playRadio(-1);
            Player::s_player->getVehicle()->s_radioOn = true;
        }
        break;
    }
}

void DrivingControlHandler::handleRadioButton(const EvVirtualButton *)
{
}

void DrivingControlHandler::handleMiniSaveButton(const EvVirtualButton *button)
{
    if (button->state == 2)
        StateMachine::getInstance()->pushState<GSMinisave>();
}
