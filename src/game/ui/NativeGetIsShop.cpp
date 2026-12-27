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

class GSCustomShopMenu : public GameState {
public:
    static const Rtti sRtti;

    unsigned char unknown_04[76];
    bool isShop;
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

struct ASValue {
    ASValue(bool value) : type(1), flags(0), boolean(value) {}
    ~ASValue() { dropRefs(); }
    ASValue &operator=(const ASValue &other);
    void dropRefs();

    unsigned char type;
    unsigned char flags;
    bool boolean __attribute__((aligned(4)));
    unsigned char unknown_05[7];
};

struct FunctionCall {
    ASValue *result;
};

}

void NativeGetIsShop(const gameswf::FunctionCall &call)
{
    *call.result = gameswf::ASValue(stateCast<GSCustomShopMenu>(StateMachine::getInstance()->currentState())->isShop);
}
