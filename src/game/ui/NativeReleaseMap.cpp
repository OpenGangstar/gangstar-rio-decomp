// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
namespace gameswf {

// Partial layout of a 12-byte script value.
class ASValue {
public:
    double toNumber() const;
    bool toBool() const;

private:
    int unknown_00[3];
};

struct ArgumentStack {
    ASValue *values;
};

struct FunctionCall {
    const ASValue &arg(int index) const { return stack->values[first_argument - index]; }

    ASValue *result;
    void *unknown_04;
    void *unknown_08;
    ArgumentStack *stack;
    int argument_count;
    int first_argument;
};

}


namespace glitch {
namespace core {

template <typename T>
struct vector2d {
    vector2d(T x, T y) : X(x), Y(y) {}
    vector2d(const vector2d &other) : X(other.X), Y(other.Y) {}
    vector2d &operator=(const vector2d &other)
    {
        X = other.X;
        Y = other.Y;
        return *this;
    }

    T X, Y;
};

template <typename T>
struct vector3d {
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    vector3d(const vector3d &other) : X(other.X), Y(other.Y), Z(other.Z) {}

    T X, Y, Z;
};

}
}

namespace vox {

class EmitterHandle {
public:
    ~EmitterHandle();

private:
    long long unknown_00[5];
};

}

class SoundManager {
public:
    static SoundManager *getInstance();
    // Retail keeps this function without a name.
    vox::EmitterHandle play(const char *name);
};

class StateBase;

class GSInGameMenu {
public:
    bool setNewGPSPosition(glitch::core::vector2d<int> position);

    unsigned char unknown_00[0x78];
    bool unknown_78;
    unsigned char unknown_79[5];
    bool unknown_7e;
};

class StateMachine {
public:
    static StateMachine *getInstance();
    StateBase *currentState() const { return stateCount() ? states_end[-1] : 0; }
    unsigned int stateCount() const { return states_end - states_begin; }

private:
    int unknown_00[4];
    StateBase **states_begin;
    StateBase **states_end;
};

namespace glf {
template <typename To, typename From>
To *DynamicCast(From *object);
}

class GPS {
public:
    bool isGPSEnabled() const;
};

class GPSManager {
public:
    static GPSManager *getInstance();
    void disableManualGPS();

    int unknown_00;
    GPS *gps;
};

class Map {
public:
    static Map *s_map;
    glitch::core::vector2d<int> getWorldPointInWorldCoords(const glitch::core::vector2d<int> &point);
};

class MiniMap {
public:
    void registerForMapTracking(glitch::core::vector3d<float> position, int icon, bool unknown);
    void deregisterForMapTracking(int icon);
};

class CHudManager {
public:
    static CHudManager *getInstance();

    unsigned char unknown_00[0xc8];
    MiniMap *mini_map;
};

class InGameMenuLayout {
public:
    void drawGpsDestination(glitch::core::vector2d<int> position);
};

class MenuMgr {
public:
    static MenuMgr *getInstance();

    int unknown_00[6];
    InGameMenuLayout *in_game_menu;
};

extern glitch::core::vector2d<int> g_gpsDestination;

enum { MAP_ICON_GPS_DESTINATION = 42 };

void NativeReleaseMap(const gameswf::FunctionCall &call)
{
    double x = call.arg(0).toNumber();
    double y = call.arg(1).toNumber();
    if (!(x > 0.0 || y > 0.0))
        return;

    GSInGameMenu *menu = glf::DynamicCast<GSInGameMenu>(StateMachine::getInstance()->currentState());
    if (!menu)
        return;
    menu->unknown_78 = false;
    if (menu->unknown_7e)
        return;
    menu->unknown_7e = false;

    GPSManager *manager = GPSManager::getInstance();
    if (!manager->gps->isGPSEnabled()
        && menu->setNewGPSPosition(glitch::core::vector2d<int>(static_cast<int>(x), static_cast<int>(y)))) {
        glitch::core::vector2d<int> position = Map::s_map->getWorldPointInWorldCoords(
            glitch::core::vector2d<int>(static_cast<int>(x), static_cast<int>(y)));
        const int world_x = position.X;
        const int world_y = position.Y;
        MiniMap *mini_map = CHudManager::getInstance()->mini_map;
        if (mini_map) {
            mini_map->registerForMapTracking(
                glitch::core::vector3d<float>(world_x, world_y, 0.0f), MAP_ICON_GPS_DESTINATION, true);
        }
        SoundManager::getInstance()->play("sfx_menu_select");
        return;
    }

    if (manager->gps->isGPSEnabled())
        SoundManager::getInstance()->play("sfx_menu_select");
    manager->disableManualGPS();
    MiniMap *mini_map = CHudManager::getInstance()->mini_map;
    if (mini_map)
        mini_map->deregisterForMapTracking(MAP_ICON_GPS_DESTINATION);
    g_gpsDestination = glitch::core::vector2d<int>(-1, -1);
    MenuMgr::getInstance()->in_game_menu->drawGpsDestination(glitch::core::vector2d<int>(-1, -1));
}
