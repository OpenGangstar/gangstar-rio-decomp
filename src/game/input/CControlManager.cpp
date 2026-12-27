// FLAGS: -O3 -fno-strict-aliasing --param large-unit-insns=0 --param inline-unit-growth=5
// Adapted from the matched Miami Vindication CControlManager.cpp. Rio adds the
// jetpack handler and immediate vehicle changes, and drops the timed fallback
// of the transition. The inlining limits stand for the size of the original
// translation unit, which kept one getInstance() call out of line.
#define CONTROL_MANAGER_FILE \
    "e:\\HRP\\GangstarRio\\project_vs2008/../sources_spec/Game/ControlHandlers/CControlManager.cpp"

void *CustomAlloc(unsigned int size, const char *file, int line, int tag);

inline void *operator new(unsigned int size, const char *file, int line)
{
    return CustomAlloc(size, file, line, 1);
}

struct ObjectType { // the name is inferred
    unsigned char unknown_00[16];
    int subtype;
};

class LevelObject {
public:
    virtual ~LevelObject();

    unsigned char unknown_04[72];
    ObjectType *type;
};

class Character : public LevelObject {
};

class Vehicle : public LevelObject {
};

// Only the positions of show() and getVehicle() in the virtual table are used.
class Player : public Character {
public:
    virtual void unknownSlot008();
    virtual void unknownSlot00c();
    virtual void unknownSlot010();
    virtual void unknownSlot014();
    virtual void unknownSlot018();
    virtual void unknownSlot01c();
    virtual void unknownSlot020();
    virtual void unknownSlot024();
    virtual void unknownSlot028();
    virtual void unknownSlot02c();
    virtual void unknownSlot030();
    virtual void unknownSlot034();
    virtual void unknownSlot038();
    virtual void unknownSlot03c();
    virtual void unknownSlot040();
    virtual void unknownSlot044();
    virtual void unknownSlot048();
    virtual void unknownSlot04c();
    virtual void unknownSlot050();
    virtual void unknownSlot054();
    virtual void unknownSlot058();
    virtual void unknownSlot05c();
    virtual void unknownSlot060();
    virtual void unknownSlot064();
    virtual void unknownSlot068();
    virtual void unknownSlot06c();
    virtual void unknownSlot070();
    virtual void unknownSlot074();
    virtual void unknownSlot078();
    virtual void unknownSlot07c();
    virtual void unknownSlot080();
    virtual void unknownSlot084();
    virtual void unknownSlot088();
    virtual void unknownSlot08c();
    virtual void unknownSlot090();
    virtual void unknownSlot094();
    virtual void unknownSlot098();
    virtual void unknownSlot09c();
    virtual void unknownSlot0a0();
    virtual void unknownSlot0a4();
    virtual void unknownSlot0a8();
    virtual void unknownSlot0ac();
    virtual void unknownSlot0b0();
    virtual void unknownSlot0b4();
    virtual void unknownSlot0b8();
    virtual void unknownSlot0bc();
    virtual void unknownSlot0c0();
    virtual void unknownSlot0c4();
    virtual void unknownSlot0c8();
    virtual void unknownSlot0cc();
    virtual void unknownSlot0d0();
    virtual void unknownSlot0d4();
    virtual void unknownSlot0d8();
    virtual void unknownSlot0dc();
    virtual void show(bool shown);
    virtual void unknownSlot0e4();
    virtual void unknownSlot0e8();
    virtual void unknownSlot0ec();
    virtual void unknownSlot0f0();
    virtual void unknownSlot0f4();
    virtual void unknownSlot0f8();
    virtual void unknownSlot0fc();
    virtual void unknownSlot100();
    virtual void unknownSlot104();
    virtual void unknownSlot108();
    virtual void unknownSlot10c();
    virtual void unknownSlot110();
    virtual void unknownSlot114();
    virtual void unknownSlot118();
    virtual void unknownSlot11c();
    virtual void unknownSlot120();
    virtual void unknownSlot124();
    virtual void unknownSlot128();
    virtual void unknownSlot12c();
    virtual void unknownSlot130();
    virtual void unknownSlot134();
    virtual void unknownSlot138();
    virtual void unknownSlot13c();
    virtual Vehicle *getVehicle() const;

    static Player *s_player;
};

class CHudManager {
public:
    CHudManager();
    ~CHudManager();

    static CHudManager *getInstance()
    {
        static CHudManager s_hudManager;
        return &s_hudManager;
    }
    void lockWeaponSelector(bool locked);

private:
    int unknown_00;
};

class ScriptManager {
public:
    ScriptManager();
    ~ScriptManager();

    static ScriptManager *getInstance()
    {
        static ScriptManager s_scriptManager;
        return &s_scriptManager;
    }
    bool isInCinematic() const;

private:
    int unknown_00;
};

class IControlHandler {
public:
    virtual ~IControlHandler();
    virtual void unknownSlot08();
    virtual void enter(float duration);
    virtual void deactivate();
    virtual bool isReady();
    virtual bool hasLeft();
    virtual void activate();
    virtual void exit();
    virtual void setTarget(LevelObject *target);

    LevelObject *target;
};

class OnFootControlHandler : public IControlHandler {
public:
    OnFootControlHandler();

private:
    int unknown_08;
};

class DrivingControlHandler : public IControlHandler {
public:
    DrivingControlHandler();

private:
    unsigned char unknown_08[28];
};

class FlyingControlHandler : public IControlHandler {
public:
    FlyingControlHandler();

private:
    unsigned char unknown_08[32];
};

class SniperControlHandler : public IControlHandler {
public:
    SniperControlHandler();
};

class JetpackControlHandler : public IControlHandler {
public:
    JetpackControlHandler();

private:
    unsigned char unknown_08[32];
};

class CControlManager {
public:
    CControlManager();
    ~CControlManager();
    void init();
    void enterVehicle(Character *character, Vehicle *vehicle, bool changeCamera, bool immediate);
    void exitVehicle(bool changeCamera, bool immediate);
    void enterSniping(bool changeCamera);
    void exitSniping(bool changeCamera, bool immediate);
    void enter(int mode);
    void exit();
    bool isInTransition();
    void update();
    void lock();
    void unlock();
    bool isLocked() const;
    void setTarget(LevelObject *target);
    LevelObject *getTarget() const;
    void resetToPlayer();

private:
    enum Mode { ON_FOOT, DRIVING, FLYING, SNIPING, UNKNOWN_MODE, JETPACK };
    enum State { SELECT, ENTERING, ACTIVATING, IDLE, LEAVING, WAIT_FOR_EXIT, SWITCH_MODE };

    IControlHandler *activeHandler;
    OnFootControlHandler *onFoot;
    DrivingControlHandler *driving;
    FlyingControlHandler *flying;
    SniperControlHandler *sniper;
    int unknown_14;
    JetpackControlHandler *jetpack;
    int unknown_1c;
    bool locked;
    bool pending;
    bool cameraChange;
    bool entering;
    int state;
    int currentMode;
    int requestedMode;
};

extern bool isInSniping;
extern bool g_hasEnteredSniping;
extern bool isActiveProfile;

CControlManager::CControlManager()
{
    activeHandler = 0;
    onFoot = 0;
    driving = 0;
    sniper = 0;
    locked = false;
    pending = false;
    cameraChange = true;
    entering = false;
    state = SELECT;
    currentMode = -1;
    requestedMode = ON_FOOT;
    onFoot = new (CONTROL_MANAGER_FILE, 41) OnFootControlHandler();
    driving = new (CONTROL_MANAGER_FILE, 42) DrivingControlHandler();
    flying = new (CONTROL_MANAGER_FILE, 43) FlyingControlHandler();
    sniper = new (CONTROL_MANAGER_FILE, 44) SniperControlHandler();
    jetpack = new (CONTROL_MANAGER_FILE, 45) JetpackControlHandler();
    init();
}

CControlManager::~CControlManager()
{
    delete onFoot;
    onFoot = 0;
    delete driving;
    driving = 0;
    delete flying;
    flying = 0;
    delete sniper;
    sniper = 0;
    delete jetpack;
    jetpack = 0;
}

void CControlManager::init()
{
    onFoot->setTarget(Player::s_player);
    sniper->setTarget(Player::s_player);
    activeHandler = onFoot;
}

void CControlManager::enterVehicle(Character *, Vehicle *vehicle, bool changeCamera, bool immediate)
{
    cameraChange = changeCamera;
    entering = true;

    IControlHandler *handler;
    int mode;
    switch (vehicle->type->subtype) {
    case 7:
    case 8:
        handler = flying;
        mode = FLYING;
        break;
    case 41:
        handler = jetpack;
        mode = JETPACK;
        break;
    default:
        handler = driving;
        mode = DRIVING;
        break;
    }
    if (immediate) {
        activeHandler->exit();
        activeHandler->deactivate();
        activeHandler = handler;
        handler->setTarget(vehicle);
        activeHandler->enter(0.3f);
        activeHandler->activate();
        currentMode = mode;
    } else {
        handler->setTarget(vehicle);
        enter(mode);
    }
}

void CControlManager::exitVehicle(bool changeCamera, bool immediate)
{
    cameraChange = changeCamera;
    if (immediate) {
        activeHandler->exit();
        activeHandler->deactivate();
        activeHandler = onFoot;
        activeHandler->enter(0.3f);
        activeHandler->activate();
        currentMode = ON_FOOT;
    } else {
        enter(ON_FOOT);
    }
}

void CControlManager::enterSniping(bool changeCamera)
{
    cameraChange = changeCamera;
    entering = true;
    CHudManager::getInstance()->lockWeaponSelector(true);
    enter(SNIPING);
    if (!g_hasEnteredSniping)
        g_hasEnteredSniping = true;
}

void CControlManager::exitSniping(bool changeCamera, bool immediate)
{
    cameraChange = changeCamera;
    isInSniping = false;
    if (immediate) {
        activeHandler->exit();
        activeHandler->deactivate();
        activeHandler = onFoot;
        activeHandler->enter(0.3f);
        activeHandler->activate();
        currentMode = ON_FOOT;
        Player::s_player->show(false);
    } else {
        enter(ON_FOOT);
    }
    if (g_hasEnteredSniping)
        g_hasEnteredSniping = false;
    CHudManager::getInstance()->lockWeaponSelector(false);
}

void CControlManager::enter(int mode)
{
    if (state == IDLE || ScriptManager::getInstance()->isInCinematic()) {
        pending = true;
        requestedMode = mode;
        state = LEAVING;
    }
}

void CControlManager::exit()
{
    if (activeHandler) {
        activeHandler->exit();
        activeHandler->deactivate();
    }
    state = SELECT;
    currentMode = ON_FOOT;
    cameraChange = true;
    entering = false;
}

bool CControlManager::isInTransition()
{
    return state != IDLE;
}

void CControlManager::update()
{
    if (ScriptManager::getInstance()->isInCinematic())
        return;

    switch (state) {
    case SELECT:
        pending = true;
        switch (currentMode) {
        case ON_FOOT:
            activeHandler = onFoot;
            break;
        case DRIVING:
            activeHandler = driving;
            break;
        case FLYING:
            activeHandler = flying;
            break;
        case SNIPING:
            activeHandler = sniper;
            break;
        case JETPACK:
            activeHandler = jetpack;
            break;
        }
        if (entering) {
            activeHandler->enter(0.3f);
        } else {
            cameraChange = true;
            activeHandler->enter(-1.0f);
        }
        state = ENTERING;
        break;
    case ENTERING:
        if (activeHandler->isReady())
            state = ACTIVATING;
        break;
    case ACTIVATING:
        isActiveProfile = true;
        activeHandler->activate();
        pending = false;
        state = IDLE;
        break;
    case IDLE:
        break;
    case LEAVING:
        isActiveProfile = false;
        pending = true;
        if (activeHandler) {
            activeHandler->exit();
            activeHandler->deactivate();
        }
        state = WAIT_FOR_EXIT;
        break;
    case WAIT_FOR_EXIT:
        if (!activeHandler || activeHandler->hasLeft())
            state = SWITCH_MODE;
        break;
    case SWITCH_MODE:
        currentMode = requestedMode;
        state = SELECT;
        break;
    }
}

void CControlManager::lock()
{
    locked = true;
}

void CControlManager::unlock()
{
    locked = false;
}

bool CControlManager::isLocked() const
{
    return locked;
}

void CControlManager::setTarget(LevelObject *target)
{
    if (activeHandler)
        activeHandler->setTarget(target);
}

LevelObject *CControlManager::getTarget() const
{
    if (activeHandler
        && (activeHandler == onFoot || activeHandler == driving || activeHandler == flying
            || activeHandler == sniper || activeHandler == jetpack))
        return activeHandler->target;
    return 0;
}

void CControlManager::resetToPlayer()
{
    if (onFoot)
        onFoot->setTarget(Player::s_player);
    if (driving)
        driving->setTarget(Player::s_player->getVehicle());
    if (flying)
        flying->setTarget(Player::s_player->getVehicle());
    if (sniper)
        sniper->setTarget(Player::s_player);
    if (jetpack)
        jetpack->setTarget(Player::s_player->getVehicle());
}
