// FLAGS: -fno-strict-aliasing
namespace gameswf {

class ASValue;
class ASObject;
class ASArray;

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

class WeaponItem;

void CustomFree(void *memory, int hint);

template <class T> class GameAllocator {};

namespace std {
// The element destructors are trivial here, so only the storage is released.
template <class T, class Allocator> class vector {
public:
    ~vector()
    {
        if (first)
            CustomFree(first, 0);
    }

private:
    T *first;
    T *last;
    T *limit;
};
}

typedef std::vector<WeaponItem *, GameAllocator<WeaponItem *> > WeaponItems;

class GSWeaponShopMenu {
public:
    void enterShop();
    WeaponItems getWeaponStock();

    int unknown_00[3];
    bool active;  // name inferred
};

class StateMachine {
public:
    static StateMachine *getInstance();
    template <class State> State *getStateT();
};

void FillArray(gameswf::ASArray *array, WeaponItems &items);

void NativeGetWeaponShopStock(const gameswf::FunctionCall &call)
{
    GSWeaponShopMenu *menu = StateMachine::getInstance()->getStateT<GSWeaponShopMenu>();
    if (!menu->active)
        return;
    menu->enterShop();
    WeaponItems stock = menu->getWeaponStock();
    FillArray((gameswf::ASArray *)call.arg(0).toObject(), stock);
}
