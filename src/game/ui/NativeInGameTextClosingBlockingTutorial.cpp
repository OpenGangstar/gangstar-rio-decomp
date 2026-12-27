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

namespace glf {
// Runtime type record used by the game's own dynamic casts.
struct Rtti {
    const void *name;
    const Rtti *parent;
};
}

class StateBase {
public:
    virtual ~StateBase();
    virtual const glf::Rtti *GetRtti() const;
};

class GSBlockingTutorial {
public:
    static const glf::Rtti sRtti;
};

class StateMachine {
public:
    static StateMachine *getInstance();
    StateBase *getState();
    void popState();
};

class Radio {
public:
    void showRadio();
};

class CHudManager {
public:
    static CHudManager *getInstance();

    unsigned char unknown_00[0xa4];
    Radio *radio;
};

class InGameTextLayout {
public:
    void closeTutorial();
};

class MenuMgr {
public:
    static MenuMgr *getInstance();

    int unknown_00;
    InGameTextLayout *in_game_text;
};

static inline bool isKindOf(const glf::Rtti *type, const glf::Rtti *wanted)
{
    for (; type; type = type->parent) {
        if (type == wanted)
            return true;
    }
    return false;
}

void NativeInGameTextClosingBlockingTutorial(const gameswf::FunctionCall &call)
{
    switch (static_cast<int>(call.arg(0).toNumber())) {
    case 0:
        CHudManager::getInstance()->radio->showRadio();
        break;
    case 1:
        if (MenuMgr::getInstance()->in_game_text)
            MenuMgr::getInstance()->in_game_text->closeTutorial();
        StateBase *state = StateMachine::getInstance()->getState();
        if (state && isKindOf(state->GetRtti(), &GSBlockingTutorial::sRtti))
            StateMachine::getInstance()->popState();
    }
}
