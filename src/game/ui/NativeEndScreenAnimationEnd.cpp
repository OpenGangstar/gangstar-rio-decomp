// FLAGS: -fno-strict-aliasing -fsigned-char
struct Rtti {
    int unknown_00;
    const Rtti *base;
};

class GameState {
public:
    virtual ~GameState();
    virtual const Rtti *getRtti() const;
};

// Returns the state as T when its class chain contains T.
template <class T> inline T *stateCast(GameState *state)
{
    if (state) {
        for (const Rtti *type = state->getRtti(); type; type = type->base) {
            if (type == &T::sRtti)
                return static_cast<T *>(state);
        }
    }
    return 0;
}

class GSFailure : public GameState {
public:
    static const Rtti sRtti;

    unsigned char unknown_04[14];
    bool animationEnded;
};

class StateMachine {
public:
    static StateMachine *getInstance();

    unsigned int stateCount() const { return statesEnd - statesBegin; }
    GameState *currentState() const { return stateCount() ? statesEnd[-1] : 0; }

private:
    unsigned char unknown_00[16];
    GameState **statesBegin;
    GameState **statesEnd;
};

namespace gameswf {
struct FunctionCall;
}

void NativeEndScreenAnimationEnd(const gameswf::FunctionCall &)
{
    stateCast<GSFailure>(StateMachine::getInstance()->currentState())->animationEnded = true;
}
