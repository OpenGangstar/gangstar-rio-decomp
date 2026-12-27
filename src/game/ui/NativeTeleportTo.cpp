// FLAGS: -fno-strict-aliasing -fsigned-char
namespace gameswf {

class ASValue {
public:
    double toNumber() const;

private:
    enum Type { BOOLEAN = 1, NUMBER = 2 };

    unsigned char type;
    unsigned char flags;
    union {
        bool boolean;
        unsigned char number[8]; // An unaligned double.
        void *object;
    } data;
};

struct Environment {
    ASValue *stack;
};

struct FunctionCall {
    const ASValue &arg(int index) const { return environment->stack[firstArgument - index]; }

    ASValue *result;
    unsigned char unknown_04[8];
    Environment *environment;
    int argumentCount;
    int firstArgument;
};

}

namespace glitch {
namespace core {
template <typename T>
struct vector2d {
    vector2d(T x, T y) : X(x), Y(y) {}
    T X, Y;
};

template <typename T>
struct vector3d {
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    T X, Y, Z;
};
}
}

class Map {
public:
    glitch::core::vector2d<int> getWorldPointInWorldCoords(const glitch::core::vector2d<int> &point);
    static Map *s_map;
};

// Only the slot used below is known.
class Player {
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
    virtual void setPosition(const glitch::core::vector3d<float> &position);

    static Player *s_player;
};

class Application {
public:
    void SetDrawAll(bool draw);
    static Application *s_application;
};

class MenuMgr {
public:
    static MenuMgr *getInstance();

    unsigned char unknown_00[0xdd];
    bool unknown_dd;
};

class StateBase;

class GSInGameMenu {
public:
    void askForClosing();
};

namespace glf {
template <typename To, typename From>
To *DynamicCast(From *object);
}

class StateMachine {
public:
    static StateMachine *getInstance();
    StateBase *getState();
};

extern bool g_devCheat;

void NativeTeleportTo(const gameswf::FunctionCall &call)
{
    if (g_devCheat) {
        int x = (int)call.arg(0).toNumber();
        int y = (int)call.arg(1).toNumber();
        glitch::core::vector2d<int> mapPoint(x, y);
        glitch::core::vector2d<int> point = Map::s_map->getWorldPointInWorldCoords(mapPoint);
        Player::s_player->setPosition(glitch::core::vector3d<float>(point.X, point.Y, 0.0f));
        Application::s_application->SetDrawAll(true);
        MenuMgr::getInstance()->unknown_dd = true;
        glf::DynamicCast<GSInGameMenu>(StateMachine::getInstance()->getState())->askForClosing();
    }
}
