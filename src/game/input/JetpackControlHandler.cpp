// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fno-math-errno -fno-builtin-atan2f --param large-unit-insns=0 --param inline-unit-growth=5
// The inlining limits stand in for the larger retail unit, which kept most
// getInstance calls out of line.
// The unused angle in handleAcceleration shows that GCC did not treat atan2f
// as a function without side effects.
// Adapted from the matching FlyingControlHandler.cpp. The class views are
// partial; slot names follow the retail virtual tables.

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
    bool hasEntered() const;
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
    enum Type { JETPACK = 41 };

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

struct JetpackFlame { // the name is inferred
    unsigned char unknown_000[1552];
    float unknown_610;
};

class Jetpack : public Vehicle {
public:
    void move(float angle, float strength);
    void boost(float amount);

    unsigned char unknown_098[1848];
    int flameCount;
    int unknown_7d4[2];
    JetpackFlame **flames;
};

namespace ConsumableType {
enum Enum { NONE };
}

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
    virtual void unknown_164();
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

};

class Player : public Character {
public:
    static Player *s_player;
    void switchWeapon(int direction, bool immediate);
    void switchConsumable(int direction, bool immediate);
    void setConsumable(ConsumableType::Enum type);
    void useCurrentConsumable();
    void attackPressed();
    void attackHeld();
    void attackReleased();

    unsigned char unknown_050[1838];
    bool unknown_77e; // events pass a locked control manager when it is set
    unsigned char unknown_77f[313];
    unsigned long long stateFlags; // 0x800: flying controls
    unsigned char unknown_8c0[492];
    bool unknown_aac;
    unsigned char unknown_aad;
    bool unknown_aae;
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
    static CHudManager *getInstance()
    {
        static CHudManager s_hudManager;
        return &s_hudManager;
    }
    void jetpacking();
    void pokeCash();
    void deactivateScreen();
    void lock();

    unsigned char unknown_00[164];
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

class JetpackControlHandler : public IControlHandler {
public:
    JetpackControlHandler();
    virtual ~JetpackControlHandler();
    virtual void onEvent(const IEvent *event, const EventManager *manager);
    virtual void enter(float blend);
    virtual void exit();
    virtual bool entering();
    virtual bool exiting();
    virtual void activate();
    virtual void deactivate();
    virtual void setTarget(LevelObject *target);

    void enableAccelerometer();
    void disableAccelerometer();
    void handleAcceleration(const EvAcceleration *event);
    void handleStickMove(const EvStickMove *event);
    void handleStickReleased();
    void handleVirtualButton(const EvVirtualButton *button);
    void handleAttackButton(const EvVirtualButton *button);
    void handleSwitchWeaponSlider(const EvVirtualButton *button);
    void handleSwitchConsumableSlider(const EvVirtualButton *button);
    void handleSwitchWeaponButton(const EvVirtualButton *button, int direction);
    void handleSwitchConsumableButton(const EvVirtualButton *button, int direction);
    void handleUseConsumableButton(const EvVirtualButton *button);
    void handleMiniMapButton(const EvVirtualButton *button);
    void handleEnterCarButton(const EvVirtualButton *button);
    void handleRadioToggleButton(const EvVirtualButton *button);
    void handleRadioButton(const EvVirtualButton *button);
    void handleSprintButton(const EvVirtualButton *button);

private:
    Vehicle *target;
    float unknown_08;
    bool accelerometerEnabled;
    float filtered[3]; // y, x, z
    float delta[3];
};

JetpackControlHandler::JetpackControlHandler() : unknown_08(0.0f)
{
    for (int i = 0; i < 3; i++)
        filtered[i] = 0.0f;
    for (int i = 0; i < 3; i++)
        delta[i] = 0.0f;
}

JetpackControlHandler::~JetpackControlHandler()
{
    target = 0;
    JetpackControlHandler::deactivate();
}

void JetpackControlHandler::enter(float blend)
{
    CameraManager::getInstance()->updateUpVector(0.0f);
    if (Application::GetInstance()->controlManager->changeCamera)
        CameraManager::getInstance()->enterMode(7, target, blend, 0);
}

void JetpackControlHandler::exit()
{
    Player *player = Player::s_player;
    player->unknown_aac = false;
    player->unknown_aae = false;
}

bool JetpackControlHandler::entering()
{
    return CameraManager::getInstance()->hasEntered();
}

bool JetpackControlHandler::exiting()
{
    return true;
}

void JetpackControlHandler::activate()
{
    EventManager *events = EventManager::getInstance();
    CHudManager::getInstance()->jetpacking();
    events->attach(7, this);
    events->attach(8, this);
    events->attach(13, this);
    events->attach(6, this);
    Player::s_player->stateFlags |= 0x800;
    DebugConsole::getInstance()->activateProfile(5);
}

void JetpackControlHandler::deactivate()
{
    EventManager *events = EventManager::getInstance();
    events->detach(7, this);
    events->detach(8, this);
    events->detach(13, this);
    events->detach(6, this);
    DebugConsole::getInstance()->activateProfile(5);
}

void JetpackControlHandler::setTarget(LevelObject *value)
{
    target = static_cast<Vehicle *>(value);
}

void JetpackControlHandler::enableAccelerometer()
{
    accelerometerEnabled = true;
}

void JetpackControlHandler::disableAccelerometer()
{
    accelerometerEnabled = false;
    if (target)
        target->turn = 0.0f;
    CameraManager::getInstance()->updateUpVector(0.0f);
}

// The pause button (15) only needs an unlocked control manager.
void JetpackControlHandler::onEvent(const IEvent *event, const EventManager *)
{
    const EvVirtualButton *button = static_cast<const EvVirtualButton *>(event);
    if (!(event->getEventID() == 13 && button->id == 15)) {
        if (!target
            || (Application::GetInstance()->controlManager->isLocked() && !Player::s_player->unknown_77e)
            || ScriptManager::getInstance()->isInCinematic() || StateMachine::s_isInMainMenu)
            return;
    } else {
        if (Application::GetInstance()->controlManager->isLocked())
            return;
    }
    switch (event->getEventID()) {
    case 13:
        handleVirtualButton(static_cast<const EvVirtualButton *>(event));
        break;
    case 8:
        handleStickReleased();
        break;
    case 7:
        handleStickMove(reinterpret_cast<const EvStickMove *>(event));
        break;
    case 6:
        handleAcceleration(static_cast<const EvAcceleration *>(event));
        break;
    }
}

void JetpackControlHandler::handleStickMove(const EvStickMove *event)
{
    if (event->strength > 0.0f) {
        Vehicle *vehicle = Player::s_player->getVehicle();
        if (vehicle && vehicle->metaData->type == ObjectMetaData::JETPACK)
            static_cast<Jetpack *>(vehicle)->move(event->angle, event->strength);
    }
}

void JetpackControlHandler::handleStickReleased()
{
}

void JetpackControlHandler::handleVirtualButton(const EvVirtualButton *button)
{
    switch (button->id) {
    case 29:
        CHudManager::getInstance()->pokeCash();
        break;
    case 0:
        handleAttackButton(button);
        break;
    case 2:
        handleEnterCarButton(button);
        break;
    case 7:
        handleSwitchWeaponSlider(button);
        break;
    case 8:
        handleSwitchConsumableSlider(button);
        break;
    case 10:
        handleUseConsumableButton(button);
        break;
    case 11:
        handleSwitchWeaponButton(button, 1);
        break;
    case 12:
        handleSwitchConsumableButton(button, 1);
        break;
    case 13:
        handleSwitchWeaponButton(button, -1);
        break;
    case 14:
        handleSwitchConsumableButton(button, -1);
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
    case 26:
        handleSprintButton(button);
        break;
    }
}

void JetpackControlHandler::handleAttackButton(const EvVirtualButton *button)
{
    switch (button->type) {
    case EvVirtualButton::PRESSED:
        break;
    case EvVirtualButton::RELEASED:
    case EvVirtualButton::STATE_3:
        Player::s_player->attackReleased();
        return;
    default:
        Player::s_player->attackPressed();
        break;
    }
    Player::s_player->attackHeld();
}

void JetpackControlHandler::handleSwitchWeaponSlider(const EvVirtualButton *button)
{
    if (button->type == EvVirtualButton::RELEASED)
        Player::s_player->setWeapon(button->unknown_10);
}

void JetpackControlHandler::handleSwitchConsumableSlider(const EvVirtualButton *button)
{
    if (button->type == EvVirtualButton::RELEASED)
        Player::s_player->setConsumable(static_cast<ConsumableType::Enum>(button->unknown_10));
}

void JetpackControlHandler::handleSwitchWeaponButton(const EvVirtualButton *button, int direction)
{
    if (button->type == EvVirtualButton::RELEASED)
        Player::s_player->switchWeapon(direction, true);
}

void JetpackControlHandler::handleSwitchConsumableButton(const EvVirtualButton *button, int direction)
{
    if (button->type == EvVirtualButton::RELEASED)
        Player::s_player->switchConsumable(direction, true);
}

void JetpackControlHandler::handleUseConsumableButton(const EvVirtualButton *button)
{
    if (button->type == EvVirtualButton::RELEASED)
        Player::s_player->useCurrentConsumable();
}

void JetpackControlHandler::handleMiniMapButton(const EvVirtualButton *button)
{
    if (button->type == EvVirtualButton::RELEASED && !MenuMgr::getInstance()->unknown_de) {
        SoundManager::getInstance()->pauseAllSounds();
        CHudManager::getInstance()->deactivateScreen();
        CHudManager::getInstance()->lock();
        SoundManager::getInstance()->playMenuSound("menu_pause");
        Script *script = ScriptManager::getInstance()->getScriptFromName("OpenInGameMenu", Script::TYPE_0);
        script->run();
        script->update(0);
    }
}

void JetpackControlHandler::handleEnterCarButton(const EvVirtualButton *button)
{
    if (button->type == EvVirtualButton::RELEASED)
        Player::s_player->triggerExitVehicle(true, false);
}

void JetpackControlHandler::handleRadioToggleButton(const EvVirtualButton *button)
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

void JetpackControlHandler::handleRadioButton(const EvVirtualButton *)
{
}

void JetpackControlHandler::handleSprintButton(const EvVirtualButton *button)
{
    Vehicle *vehicle = Player::s_player->getVehicle();
    switch (button->type) {
    case EvVirtualButton::PRESSED:
        if (vehicle && vehicle->metaData->type == ObjectMetaData::JETPACK)
            static_cast<Jetpack *>(vehicle)->boost(1.0f);
        break;
    }
}

void JetpackControlHandler::handleAcceleration(const EvAcceleration *event)
{
    event->getEventID();
    float y = event->y;
    float x = event->x;
    float z = event->z;

    if (y == 0.0f && x == 0.0f && z == 0.0f) {
        target->pitch = 0.0f;
        Jetpack *jetpack = static_cast<Jetpack *>(target);
        if (jetpack->flameCount > 0 && jetpack->flames[0])
            jetpack->flames[0]->unknown_610 = 0.0f;
        CameraManager::getInstance()->updateUpVector(0.0f);
        return;
    }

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

    x = Application::GetInstance()->orientation->tilt;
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
    if (center < lean) {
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

    // The angle is not used any more.
    float angle = atan2f(filtered[0], (float)sqrt(filtered[1] * filtered[1] + filtered[2] * filtered[2]));
    if (Application::GetInstance()->isLandscapeReversed())
        angle = -angle;
}
