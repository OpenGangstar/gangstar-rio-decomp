// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
extern "C" int puts(const char *text);

namespace gameswf {
// Partial value: a type tag, a flag byte and an eight-byte payload.
class ASValue {
public:
    bool toBool() const;

    unsigned char type;
    unsigned char flags;
    union {
        bool boolean;
        unsigned char number[8]; // An unaligned double.
        void *object;
    } payload;
};

struct ASEnvironment {
    ASValue *stack;
};

class FunctionCall {
public:
    const ASValue &arg(int index) const { return environment->stack[firstArgument - index]; }

    ASValue *result;
    void *unknown_04;
    void *unknown_08;
    ASEnvironment *environment;
    int argumentCount;
    int firstArgument;
};
}

struct Rtti {
    const char *name;
    const Rtti *parent;
};

class StateBase {
public:
    virtual void unknown_00();
    virtual void unknown_04();
    virtual const Rtti *GetRtti() const;
};

class GSMain : public StateBase {
public:
    static const Rtti sRtti;

    unsigned char unknown_04[8];
    bool unknown_0c;
};

namespace glf {
template <class T, class U> T *DynamicCast(U *object);
}

class StateMachine {
public:
    static StateMachine *getInstance();
    unsigned int size() const { return last - first; }
    StateBase *getState() { return size() != 0 ? last[-1] : 0; }

private:
    unsigned char unknown_00[16];
    StateBase **first;
    StateBase **last;
};

class Application {
public:
    static Application *s_application;

    unsigned char unknown_00000[0x17af9];
    bool unknown_17af9;
};

class MainMenuLayout {
public:
    bool isUpdateMessage();
    void ResetUpdateMessage();
};

class MenuMgr {
public:
    static MenuMgr *getInstance();

    int unknown_00[4];
    MainMenuLayout *mainMenu;
};

static inline bool isMainState(const StateBase *state)
{
    if (state) {
        for (const Rtti *type = state->GetRtti(); type; type = type->parent) {
            if (type == &GSMain::sRtti)
                return true;
        }
    }
    return false;
}

void NativeOnPromptAnswer(const gameswf::FunctionCall &call)
{
    if (!isMainState(StateMachine::getInstance()->getState()))
        return;
    GSMain *main = glf::DynamicCast<GSMain, StateBase>(StateMachine::getInstance()->getState());
    if (main && main->unknown_0c)
        Application::s_application->unknown_17af9 = true;
    if (MenuMgr::getInstance()->mainMenu->isUpdateMessage()) {
        MenuMgr::getInstance()->mainMenu->ResetUpdateMessage();
        if (call.arg(0).toBool())
            puts("////////////////////////////////////\n NativeCallAppStore\n//////////////////////////////////");
    }
}
