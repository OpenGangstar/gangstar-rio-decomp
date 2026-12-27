// FLAGS: -fno-strict-aliasing
namespace gameswf { struct FunctionCall; }

namespace glitch { namespace core {
template <class T> class vector2d {
public:
    vector2d(T x, T y) : X(x), Y(y) {}
    vector2d(const vector2d &other) : X(other.X), Y(other.Y) {}

    T X;
    T Y;
};
} }

class StateBase;

class GSInGameMenu {
public:
    void translate(glitch::core::vector2d<int> offset);
};

namespace glf {
template <class To, class From> To *DynamicCast(From *object);
}

class Application {
public:
    static Application *s_application;
    void cleanAllReleasedGamePadBtns();
};

class StateMachine {
public:
    static StateMachine *getInstance();

    int stateCount() const { return statesEnd - statesBegin; }
    StateBase *currentState() const { return stateCount() ? statesEnd[-1] : 0; }

private:
    int unknown_00[4];
    StateBase **statesBegin;
    StateBase **statesEnd;
};

class MenuMgr {
public:
    static MenuMgr *getInstance();
    void AssociateTrackingSpotAndScript();
};

void NativeOpenIgm(const gameswf::FunctionCall &)
{
    Application::s_application->cleanAllReleasedGamePadBtns();
    GSInGameMenu *menu = glf::DynamicCast<GSInGameMenu>(StateMachine::getInstance()->currentState());
    menu->translate(glitch::core::vector2d<int>(0, 0));
    MenuMgr::getInstance()->AssociateTrackingSpotAndScript();
}
