// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// Retail calls the getInstance functions out of line here; FlyingControlHandler.cpp needs them inline.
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
    static EventManager *getInstance();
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

    static CHudManager *getInstance();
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

void FlyingControlHandler::handleMiniMapButton(const EvVirtualButton *button)
{
    if (button->type == EvVirtualButton::RELEASED) {
        if (!MenuMgr::getInstance()->unknown_de) {
            EventManager::getInstance()->raise(EvVirtualButton(EvVirtualButton::RELEASED, 0));
            SoundManager::getInstance()->pauseAllSounds();
            CHudManager::getInstance()->deactivateScreen();
            CHudManager::getInstance()->lock();
            SoundManager::getInstance()->playMenuSound("menu_pause");
            Script *script = ScriptManager::getInstance()->getScriptFromName("OpenInGameMenu", Script::TYPE_0);
            script->run();
            script->update(0);
        }
    }
}
