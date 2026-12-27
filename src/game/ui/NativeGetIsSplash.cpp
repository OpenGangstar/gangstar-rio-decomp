// FLAGS: -fno-strict-aliasing -fsigned-char
namespace gameswf {

class ASValue {
public:
    ASValue(bool value) : type(BOOLEAN), flags(0) { data.boolean = value; }
    ~ASValue() { dropRefs(); }
    ASValue &operator=(const ASValue &other);
    void dropRefs();

private:
    enum Type { BOOLEAN = 1, NUMBER = 2 };

    unsigned char type;
    unsigned char flags;
    union {
        bool boolean;
        unsigned char number[8]; // An unaligned double.
        void *object;
    } data;
};

struct FunctionCall {
    ASValue *result;
};

}

namespace glf {

struct Rtti {
    const char *name;
    const Rtti *parent;
};

template <typename To, typename From>
inline To *DynamicCast(From *object)
{
    if (object) {
        for (const Rtti *rtti = object->GetRtti(); rtti; rtti = rtti->parent)
            if (rtti == &To::sRtti)
                return static_cast<To *>(object);
    }
    return 0;
}

}

class StateBase {
public:
    virtual void unknown_00();
    virtual void unknown_04();
    virtual const glf::Rtti *GetRtti() const;
};

class Menu {
public:
    unsigned char unknown_00[0xb7];
    bool splashIsOver;
};

class GSMain : public StateBase {
public:
    static const glf::Rtti sRtti;

    int unknown_04;
    Menu *menu;
};

class StateMachine {
public:
    static StateMachine *getInstance();
    StateBase *getState() { return size() == 0 ? 0 : statesEnd[-1]; }

    static bool s_isInSplashScreen;

private:
    unsigned int size() const { return statesEnd - statesBegin; }

    unsigned char unknown_00[16];
    StateBase **statesBegin;
    StateBase **statesEnd;
};

void NativeGetIsSplash(const gameswf::FunctionCall &call)
{
    GSMain *state = glf::DynamicCast<GSMain>(StateMachine::getInstance()->getState());
    bool splashIsOver = state->menu->splashIsOver;
    StateMachine::s_isInSplashScreen = !splashIsOver;
    *call.result = gameswf::ASValue(splashIsOver);
}
