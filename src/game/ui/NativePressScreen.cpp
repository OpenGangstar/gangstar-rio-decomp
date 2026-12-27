// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
namespace gameswf {
struct FunctionCall;
}

namespace glf {

struct Rtti {
    const char *name;
    const Rtti *parent;
};

template <class To, class From> inline To *DynamicCast(From *object)
{
    if (object) {
        for (const Rtti *rtti = object->getRtti(); rtti; rtti = rtti->parent) {
            if (rtti == &To::sRtti)
                return static_cast<To *>(object);
        }
    }
    return 0;
}

}

class StateBase {
public:
    virtual ~StateBase();
    virtual const glf::Rtti *getRtti() const;
};

class GSFailure : public StateBase {
public:
    static const glf::Rtti sRtti;

    unsigned char unknown_04[13];
    bool screenPressed; // name provisional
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

extern bool isPlayerDie;

void NativePressScreen(const gameswf::FunctionCall &)
{
    isPlayerDie = false;
    GSFailure *state = glf::DynamicCast<GSFailure>(StateMachine::getInstance()->currentState());
    state->screenPressed = true;
}
