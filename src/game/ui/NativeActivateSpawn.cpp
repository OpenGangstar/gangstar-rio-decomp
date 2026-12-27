// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
//
// Test command of the development menu: sets the time of day or the next vehicle or person to appear.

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

// The menu states carry a chain of type descriptors.
struct Rtti {
    const char *name;
    const Rtti *parent;
};

class StateBase {
public:
    virtual void unknown_00();
    virtual void unknown_04();
    virtual const Rtti *GetRtti() const;

    // Callers rely on the null check, as in retail.
    template <class T> bool is() const
    {
        if (this)
            for (const Rtti *type = GetRtti(); type; type = type->parent)
                if (type == &T::sRtti)
                    return true;
        return false;
    }
};

class GSCashShopMenu : public StateBase {
public:
    void askForClosing();

    static const Rtti sRtti;

    unsigned char unknown_04[14];
    bool unknown_12;
};

template <class T> inline T *castState(StateBase *state)
{
    return state->is<T>() ? static_cast<T *>(state) : 0;
}

class StateMachine {
public:
    static StateMachine *getInstance();
    StateBase *getCurrentState() const
    {
        const unsigned int count = last - first;
        return count ? last[-1] : 0;
    }

private:
    unsigned char unknown_00[16];
    StateBase **first;
    StateBase **last;
};

class DayTime {
public:
    DayTime();
    ~DayTime();
    static DayTime &Get()
    {
        static DayTime s_dayTime;
        return s_dayTime;
    }
    void setTime(int hours, int minutes);
};

class SpawnMgr {
public:
    static SpawnMgr *Get();

    unsigned char unknown_0000[57612];
    int forcedMetatype;  // name inferred
};

extern const int *g_CopMetatype;
extern const int *g_motoMetatype;
extern const int *g_boatMetatype;
extern const int *g_helicopterMetatype;
extern const int *g_airplaneMetatype;
extern const int *g_carMetatype;
extern const int *g_NPCMetatype;

void NativeActivateSpawn(const gameswf::FunctionCall &call)
{
    const int kind = static_cast<int>(call.arg(0).toNumber());
    const int value = static_cast<int>(call.arg(1).toNumber());
    const int *const *metatypes = 0;
    switch (kind) {
    case 0:
        DayTime::Get().setTime(value, 0);
        break;
    case 1:
        metatypes = &g_motoMetatype;
        break;
    case 2:
        metatypes = &g_boatMetatype;
        break;
    case 3:
        metatypes = &g_helicopterMetatype;
        break;
    case 4:
        metatypes = &g_airplaneMetatype;
        break;
    case 5:
        metatypes = &g_carMetatype;
        break;
    case 6:
        metatypes = &g_NPCMetatype;
        break;
    case 7:
        metatypes = &g_CopMetatype;
        break;
    }
    if (metatypes)
        SpawnMgr::Get()->forcedMetatype = (*metatypes)[value];
    castState<GSCashShopMenu>(StateMachine::getInstance()->getCurrentState())->unknown_12 = true;
    castState<GSCashShopMenu>(StateMachine::getInstance()->getCurrentState())->askForClosing();
}
