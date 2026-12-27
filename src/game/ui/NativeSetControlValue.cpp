// FLAGS: -fno-strict-aliasing
namespace gameswf {

class ASValue {
public:
    double toNumber() const;

private:
    unsigned char unknown_00[12];
};

struct ASEnvironment {
    ASValue *m_stack;
};

struct FunctionCall {
    const ASValue &arg(int index) const { return m_env->m_stack[m_firstArg - index]; }

    ASValue *m_result;
    int unknown_04;
    int unknown_08;
    ASEnvironment *m_env;
    int m_argCount;
    int m_firstArg;
};

}

class CHudManager {
public:
    enum SteeringMode {
        STEERING_MODE_FIRST
    };
    enum ThrottleMode {
        THROTTLE_MODE_FIRST
    };

    static CHudManager *getInstance();
    void setSteeringMode(SteeringMode mode);
    void setThrottleMode(ThrottleMode mode);
};

class MenuMgr {
public:
    static MenuMgr *getInstance();

    unsigned char unknown_00[52];
    CHudManager::SteeringMode unknown_34;
    int unknown_38;
    CHudManager::SteeringMode unknown_3c;
    int unknown_40;
    CHudManager::SteeringMode unknown_44;
    int unknown_48;
    CHudManager::ThrottleMode unknown_4c;
    int unknown_50;
    CHudManager::ThrottleMode unknown_54;
    int unknown_58;
    int m_controlValue; // name inferred from this function
};

class Preferences {
public:
    Preferences();
    ~Preferences();
    static const char *GetDefaultFilename();
    void SampleAndSave(const char *filename);

private:
    unsigned char unknown_00[8];
};

void NativeSetControlValue(const gameswf::FunctionCall &call)
{
    MenuMgr *menus = MenuMgr::getInstance();
    menus->m_controlValue = (int)call.arg(0).toNumber();

    switch (menus->m_controlValue) {
    case 5:
        CHudManager::getInstance()->setSteeringMode(menus->unknown_34);
        CHudManager::getInstance()->setThrottleMode(menus->unknown_54);
        break;
    default:
        menus->m_controlValue = -1;
        break;
    case 0:
        CHudManager::getInstance()->setSteeringMode(menus->unknown_3c);
        CHudManager::getInstance()->setThrottleMode(menus->unknown_54);
        break;
    case 1:
        CHudManager::getInstance()->setSteeringMode(menus->unknown_3c);
        CHudManager::getInstance()->setThrottleMode(menus->unknown_4c);
        break;
    case 2:
        CHudManager::getInstance()->setSteeringMode(menus->unknown_44);
        CHudManager::getInstance()->setThrottleMode(menus->unknown_54);
        break;
    case 3:
        CHudManager::getInstance()->setSteeringMode(menus->unknown_44);
        CHudManager::getInstance()->setThrottleMode(menus->unknown_4c);
        break;
    case 4:
        CHudManager::getInstance()->setSteeringMode(menus->unknown_34);
        CHudManager::getInstance()->setThrottleMode(menus->unknown_4c);
        break;
    }

    Preferences preferences;
    preferences.SampleAndSave(Preferences::GetDefaultFilename());
}
