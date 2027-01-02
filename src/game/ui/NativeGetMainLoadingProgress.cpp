// FLAGS: -O3 -fno-strict-aliasing --param large-unit-insns=100 --param inline-unit-growth=15
namespace gameswf {

class ASArray;

class ASValue {
public:
    enum Type { UNDEFINED = 0, NUMBER = 2, OBJECT = 5 };

    ASValue(const char *value) : type(UNDEFINED), flags(0) { setString(value); }
    ASValue(double value) : type(NUMBER), flags(0) { __builtin_memcpy(number, &value, sizeof(number)); }
    ~ASValue() { dropRefs(); }

    ASValue &operator=(const ASValue &other);
    void setString(const char *value);
    void dropRefs();
    ASArray *toArray() const { return type == OBJECT ? array : 0; }

private:
    signed char type;
    unsigned char flags;
    union {
        ASArray *array;
        int number[2];
    };
};

class ASArray {
public:
    void push(const ASValue &value);
};

struct ArgumentList {
    ASValue *data;
};

struct FunctionCall {
    ASValue *result;
    unsigned char unknown_04[8];
    ArgumentList *values;
    unsigned char unknown_10[4];
    int firstArgument;

    ASValue &argument(int index) const { return values->data[firstArgument + index]; }
};

}

namespace std {

template<class T> class vector {
public:
    unsigned int size() const { return last - first; }
    T &back() { return *(last - 1); }

private:
    T *first;
    T *last;
    T *endOfStorage;
};

}

struct Rtti {
    const char *name;
    const Rtti *parent;
};

class StateBase {
public:
    virtual ~StateBase();
    virtual const Rtti *GetRtti() const = 0;
};

struct LoadingState {
unsigned char unknown_00[8];
int progress;
unsigned char unknown_0c[169];
bool finished; // name inferred
};

class GSMain : public StateBase {
public:
    static const Rtti sRtti;

    LoadingState *menu;
    LoadingState *loading;
};

class StateMachine {
public:
    static StateMachine *getInstance();

    StateBase *getState()
    {
        if (states.size() == 0)
            return 0;
        return states.back();
    }

private:
    unsigned char unknown_00[16];
    std::vector<StateBase *> states;
};

namespace glf {

inline bool isKindOf(const Rtti *rtti, const Rtti *other)
{
    while (rtti) {
        if (rtti == other)
            return true;
        rtti = rtti->parent;
    }
    return false;
}

template<class T, class U> inline T *DynamicCast(U *object)
{
    if (object && isKindOf(object->GetRtti(), &T::sRtti))
        return static_cast<T *>(object);
    return 0;
}

void AndroidSetPSKeyEnable(bool enable);

}

// Inferred: retail keeps a copy of getState() for other users in this file, which stops GCC from inlining the last call.
// Taking the address here has the same effect. The two growth limits in the flags are fitted to the retail inlining.
static StateBase *(StateMachine::*const useState)() __attribute__((used)) = &StateMachine::getState;

// Stand-in for uses elsewhere in the retail file: without it NativeGetMainLoadingProgress does not match.
template GSMain *glf::DynamicCast<GSMain, StateBase>(StateBase *object);

extern bool gWaitCoarseHide;

static bool s_backKeyEnabled;

// Reports how far the main menu has loaded, as a percentage.
void NativeGetMainLoadingProgress(const gameswf::FunctionCall &call)
{
    if (glf::DynamicCast<GSMain>(StateMachine::getInstance()->getState())->loading->finished) {
        *call.result = 100.0;
        if (!s_backKeyEnabled) {
            glf::AndroidSetPSKeyEnable(true);
            s_backKeyEnabled = true;
        }
    } else {
        int progress = glf::DynamicCast<GSMain>(StateMachine::getInstance()->getState())->menu->progress;
        *call.result = static_cast<double>(progress < 100 ? progress : 100);
        if (progress > 0)
            gWaitCoarseHide = false;
    }
}
