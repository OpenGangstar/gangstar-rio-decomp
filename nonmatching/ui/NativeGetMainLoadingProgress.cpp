// FLAGS: -O3 -fno-strict-aliasing --param large-unit-insns=100 --param inline-unit-growth=12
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
int progress;;
unsigned char unknown_0c[169];
bool finished;; // name inferred from the zero progress it returns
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

template<class T, class U> inline T *DynamicCast(U *object)
{
    if (object) {
        for (const Rtti *rtti = object->GetRtti(); rtti; rtti = rtti->parent) {
            if (rtti == &T::sRtti)
                return static_cast<T *>(object);
        }
    }
    return 0;
}

void AndroidSetPSKeyEnable(bool enable);

}

extern bool gWaitCoarseHide;

static bool s_backKeyEnabled;

// Not matching: 488 bytes instead of 408. Retail calls the second DynamicCast<GSMain> out of
// line; here GCC inlines both or neither, depending on the unit growth limit.
void NativeGetMainLoadingProgress(const gameswf::FunctionCall &call)
{
    if (glf::DynamicCast<GSMain>(StateMachine::getInstance()->getState())->loading->finished) {
        *call.result = 0.0;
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
