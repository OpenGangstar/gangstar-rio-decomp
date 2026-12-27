// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// Adapted from gangstar-mv-decomp src/game/core/DebugConsole.cpp.
// Class views are partial.
struct LevelObjectType {
    unsigned char unknown_00[32];
    bool isVehicle;
};

class LevelObject {
public:
    unsigned char unknown_00[76];
    LevelObjectType *type;
};

class Vehicle;

class CControlManager {
public:
    LevelObject *getTarget() const;
};

class Application {
public:
    static Application *GetInstance() { return s_application; }

    static Application *s_application;

    unsigned char unknown_00[97012];
    CControlManager *controlManager;
};

class DebugProfile {
public:
    void showHelp();
    void activate();
    void deactivate();
};

// Debug keys that tune the handling of the driven vehicle.
class DP_Driving : public DebugProfile {
public:
    void showHelp();
    void activate();
    void deactivate();

private:
    unsigned char unknown_00[12];
    Vehicle *vehicle;
    int selection;
};

void DP_Driving::showHelp()
{
    DebugProfile::showHelp();
}

void DP_Driving::activate()
{
    LevelObject *target = Application::GetInstance()->controlManager->getTarget();
    if (target && target->type->isVehicle)
        vehicle = (Vehicle *)target;
    selection = -1;
    DebugProfile::activate();
}

void DP_Driving::deactivate()
{
    vehicle = 0;
    DebugProfile::deactivate();
}
