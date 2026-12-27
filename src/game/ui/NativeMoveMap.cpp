// FLAGS: -fno-strict-aliasing

namespace glitch {
namespace core {

template <typename T>
class vector2d {
public:
    vector2d(T x, T y) : X(x), Y(y) {}
    vector2d(const vector2d<T> &other) : X(other.X), Y(other.Y) {}

    T X;
    T Y;
};

}
}

namespace gameswf {

class ASValue {
public:
    double toNumber() const;

private:
    unsigned char unknown_00[12];
};

struct FunctionCall {
    const ASValue &arg(int index) const { return (*stack)[firstArgument - index]; }

    ASValue *result;
    unsigned char unknown_04[8];
    ASValue **stack;
    int argumentCount;
    int firstArgument;
};

}

class StateBase {
};

class GSInGameMenu : public StateBase {
public:
    void translate(glitch::core::vector2d<int> offset);
};

namespace glf {
template <typename T, typename U>
T *DynamicCast(U *object);
}

class StateMachine {
public:
    static StateMachine *getInstance();
    StateBase *getCurrentState() const
    {
        int count = statesEnd - statesBegin;
        return count ? statesEnd[-1] : 0;
    }

    unsigned char unknown_00[16];
    StateBase **statesBegin;
    StateBase **statesEnd;
};

void NativeMoveMap(const gameswf::FunctionCall &call)
{
    int x = call.arg(0).toNumber();
    int y = call.arg(1).toNumber();
    glf::DynamicCast<GSInGameMenu>(StateMachine::getInstance()->getCurrentState())
        ->translate(glitch::core::vector2d<int>(x, y));
}
