// FLAGS: -fno-strict-aliasing -fsigned-char

namespace gameswf {

class ASValue {
public:
    double toNumber() const;

private:
    unsigned char unknown_00[12];
};

struct ArgumentStack {
    ASValue *values;
};

struct FunctionCall {
    // Arguments are pushed in reverse, so argument n is at firstArgument - n.
    const ASValue &argument(int index) const { return stack->values[firstArgument - index]; }

    ASValue *result;
    void *unknown_04;
    void *unknown_08;
    ArgumentStack *stack;
    int argumentCount;
    int firstArgument;
};

}

class StateBase;
class GSInGameMenu;

namespace glf {
template <class To, class From> To *DynamicCast(From *object);
}

class StateMachine {
public:
    static StateMachine *getInstance();
    int stateCount() const { return end - begin; }
    StateBase *currentState() const { return stateCount() ? end[-1] : 0; }

private:
    unsigned char unknown_00[16];
    StateBase **begin;
    StateBase **end;
};

void NativeMissionFocus(const gameswf::FunctionCall &call)
{
    double x = call.argument(0).toNumber();
    double y = call.argument(1).toNumber();
    // The result of the cast is unused in retail.
    if (x > 0 || y > 0)
        glf::DynamicCast<GSInGameMenu>(StateMachine::getInstance()->currentState());
}
