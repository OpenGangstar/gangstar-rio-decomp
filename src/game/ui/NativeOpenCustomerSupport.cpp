// FLAGS: -fno-strict-aliasing
namespace gameswf { struct FunctionCall; }
namespace glf { template <class To, class From> To *DynamicCast(From *object); }

class StateBase {
};

class GSInGameMenu : public StateBase {
public:
    unsigned char unknown_00[133];
    bool customerSupportRequested; // Name inferred from the caller.
};

class StateMachine {
public:
    static StateMachine *getInstance();
    StateBase *currentState() const { return size() ? end[-1] : 0; }

private:
    int size() const { return end - begin; }

    unsigned char unknown_00[16];
    StateBase **begin;
    StateBase **end;
};

void NativeOpenCustomerSupport(const gameswf::FunctionCall &)
{
    if (glf::DynamicCast<GSInGameMenu, StateBase>(StateMachine::getInstance()->currentState()))
        glf::DynamicCast<GSInGameMenu, StateBase>(StateMachine::getInstance()->currentState())->customerSupportRequested = true;
}
