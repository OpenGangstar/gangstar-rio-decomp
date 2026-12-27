// FLAGS: -fno-strict-aliasing -fsigned-char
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

class StateBase;
class GSCashShopMenu {
public:
    void BuyDevCheat(int cheat, bool unknown);
};

class StateMachine {
public:
    static StateMachine *getInstance();
    StateBase *getState();
};

namespace glf {
template <typename To, typename From>
To *DynamicCast(From *object);
}

extern bool g_devCheat;

void NativeActivateDevCheat(const gameswf::FunctionCall &call)
{
    if (!g_devCheat)
        return;

    int cheat = static_cast<int>(call.arg(0).toNumber());
    if (call.argument_count == 2) {
        bool option = call.arg(1).toBool();
        glf::DynamicCast<GSCashShopMenu>(StateMachine::getInstance()->getState())->BuyDevCheat(cheat, option);
    } else {
        glf::DynamicCast<GSCashShopMenu>(StateMachine::getInstance()->getState())->BuyDevCheat(cheat, false);
    }
}
