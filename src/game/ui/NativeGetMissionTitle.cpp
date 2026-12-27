// FLAGS: -fno-strict-aliasing
namespace gameswf {

class ASValue;
class ASObject;

class ASValue {
public:
    ASValue(bool value) : type(1), flags(0) { data.boolean = value; }
    ASValue(double value) : type(2), flags(0) { data.number = value; }
    ASValue(const char *text) : type(0), flags(0) { setString(text); }
    ~ASValue() { dropRefs(); }

    ASValue &operator=(const ASValue &other);
    void setString(const char *text);
    double toNumber() const;
    void dropRefs();
    ASObject *toObject() const { return type == 5 ? data.object : 0; }

private:
    signed char type;
    unsigned char flags;
    union {
        bool boolean;
        double number;
        ASObject *object;
    } __attribute__((packed, aligned(4))) data;
};

// Only the value stack is known here.
struct ASEnvironment {
    ASValue *values;
};

struct FunctionCall {
    const ASValue &arg(int index) const { return environment->values[firstArgument - index]; }

    ASValue *result;
    int unknown_04;
    int unknown_08;
    ASEnvironment *environment;
    int argumentCount;  // unverified
    int firstArgument;
};

}

struct Rtti {
    const char *name;
    const Rtti *parent;
};

class StateBase {
public:
    virtual ~StateBase();
    virtual const Rtti *GetRtti() const;
};

class StateMachine {
public:
    static StateMachine *getInstance();

    int unknown_00[4];
    StateBase **statesBegin;
    StateBase **statesEnd;
};

class GSMissionIntro : public StateBase {
public:
    static const Rtti sRtti;
    int getTitle();
};

class StringManager {
public:
    const char *getString(int id) const;
};

class Application {
public:
    static Application *s_application;

    unsigned char unknown_00000[97000];
    StringManager *stringManager;
};

static inline bool isKindOf(const Rtti *type, const Rtti *wanted)
{
    for (; type; type = type->parent)
        if (type == wanted)
            return true;
    return false;
}

template <class State> static inline State *stateCast(StateBase *state)
{
    return state && isKindOf(state->GetRtti(), &State::sRtti) ? static_cast<State *>(state) : 0;
}

static inline StateBase *currentState(StateMachine *machine)
{
    unsigned int count = machine->statesEnd - machine->statesBegin;
    return count > 0 ? machine->statesEnd[-1] : 0;
}

void NativeGetMissionTitle(const gameswf::FunctionCall &call)
{
    GSMissionIntro *intro = stateCast<GSMissionIntro>(currentState(StateMachine::getInstance()));
    int title = intro->getTitle();
    *call.result = gameswf::ASValue(Application::s_application->stringManager->getString(title));
}
