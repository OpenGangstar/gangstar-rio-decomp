// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// Partial layouts; members without a retail accessor have inferred names. The names with a leading underscore are fixed
// by retail symbols.
void CustomFree(void *memory, int hint);

template <class T> class GameAllocator {};

namespace std {
template <class C> struct char_traits;

template <class C, class Traits, class Allocator> class basic_string {
    struct _Rep {
        C *characters() { return reinterpret_cast<C *>(this + 1); }
        void _M_dispose(const Allocator &allocator);

        unsigned int length;
        unsigned int capacity;
        int references;
    };

public:
    basic_string(const C *text, const Allocator &allocator = Allocator());
    ~basic_string() { rep()->_M_dispose(Allocator()); }

    int compare(const C *text) const;

private:
    _Rep *rep() const { return &reinterpret_cast<_Rep *>(data)[-1]; }

    C *data;
};

template <class C, class Traits, class Allocator>
inline bool operator==(const basic_string<C, Traits, Allocator> &left, const C *right)
{
    return left.compare(right) == 0;
}

template <class T> class Iterator {
public:
    explicit Iterator(T *const &position) : position(position) {}
    T &operator*() const { return *position; }
    T *operator->() const { return position; }
    Iterator &operator++()
    {
        ++position;
        return *this;
    }
    T *const &base() const { return position; }

private:
    T *position;
};

template <class T> inline bool operator!=(const Iterator<T> &left, const Iterator<T> &right)
{
    return left.base() != right.base();
}

// The element destructors are trivial here, so only the storage is released.
template <class T, class Allocator> class vector {
public:
    typedef Iterator<T> iterator;

    vector() : first(0), last(0), limit(0) {}
    ~vector()
    {
        if (first)
            CustomFree(first, 0);
    }
    iterator begin() { return iterator(first); }
    iterator end() { return iterator(last); }
    unsigned int size() const { return last - first; }
    T &back() { return *(last - 1); }
    void push_back(const T &value);

private:
    T *first;
    T *last;
    T *limit;
};
}

typedef std::basic_string<char, std::char_traits<char>, GameAllocator<char> > GameString;

namespace gameswf {
class ASObject;
class ASArray;

class ASValue {
public:
    const char *toCStr() const;
    bool isString() const { return type == 3 || type == 4; }
    const char *toString() const { return isString() ? toCStr() : 0; }
    ASArray *toArray() const { return type == 5 ? (ASArray *)data.object : 0; }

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
    int argumentCount; // unverified
    int firstArgument;
};
}

class Player {
public:
    static Player *s_player;
};

class CustomItem {
public:
    virtual bool isAvailable(Player *player); // name inferred

private:
    unsigned char unknown_04[76];
};

typedef std::vector<CustomItem, GameAllocator<CustomItem> > CustomItems;
typedef std::vector<CustomItem *, GameAllocator<CustomItem *> > CustomItemList;

class ShopItemManager {
public:
    unsigned char unknown_00[24];
    CustomItems headItems;
    CustomItems torsoItems;
    CustomItems legsItems;
    unsigned char unknown_3c[24];
    GameString head;
    GameString legs;
    GameString torso;
};

class Application {
public:
    static Application *GetInstance() { return s_application; }

    static Application *s_application;

    unsigned char unknown_00[97004];
    ShopItemManager *shopItemManager;
};

class CustomShop {
public:
    unsigned char unknown_00[12];
    CustomItemList headItems;
    CustomItemList torsoItems;
    CustomItemList legsItems;
};

struct Rtti {
    const char *name;
    const Rtti *parent;
};

class State {
public:
    virtual ~State();
    virtual const Rtti *GetRtti() const;

    bool isKindOf(const Rtti &wanted) const
    {
        for (const Rtti *type = GetRtti(); type; type = type->parent) {
            if (type == &wanted)
                return true;
        }
        return false;
    }
};

template <class T> inline T *StateCast(State *state)
{
    return state && state->isKindOf(T::sRtti) ? static_cast<T *>(state) : 0;
}

class StateMachine {
public:
    static StateMachine *getInstance();
    template <class T> T *getStateT()
    {
        State *state = states.size() ? states.back() : 0;
        T *result = 0;
        if (state && state->isKindOf(T::sRtti))
            result = static_cast<T *>(state);
        return result;
    }
    template <class T> bool isState() { return StateCast<T>(states.size() ? states.back() : 0) != 0; }

private:
    int unknown_00[4];
    std::vector<State *, GameAllocator<State *> > states;
};

class GSCustomShopMenu : public State {
public:
    void CurrentCustomListLoadInFlash(const GameString &name);

    static const Rtti sRtti;

    unsigned char unknown_04[72];
    CustomShop *shop;
    bool hasStock; // name inferred
};

GSCustomShopMenu *GetShopState();
void FillArray(gameswf::ASArray *array, const CustomItemList &items);

// Fills the array in the first argument with the items for the part of the body that the second argument names.
void NativeGetCustomizationList(const gameswf::FunctionCall &call)
{
    if (!StateMachine::getInstance()->isState<GSCustomShopMenu>())
        return;
    StateMachine::getInstance()->getStateT<GSCustomShopMenu>()->CurrentCustomListLoadInFlash(call.arg(1).toString());

    ShopItemManager *const manager = Application::GetInstance()->shopItemManager;
    call.arg(1).toString();
    Player *const player = Player::s_player;
    if (!StateMachine::getInstance()->getStateT<GSCustomShopMenu>()->hasStock) {
        CustomItemList items;
        if (manager->head == call.arg(1).toString()) {
            for (CustomItems::iterator item = manager->headItems.begin(); item != manager->headItems.end(); ++item) {
                if (item->isAvailable(player))
                    items.push_back(&*item);
            }
        } else if (manager->torso == call.arg(1).toString()) {
            for (CustomItems::iterator item = manager->torsoItems.begin(); item != manager->torsoItems.end(); ++item) {
                if (item->isAvailable(player))
                    items.push_back(&*item);
            }
        } else if (manager->legs == call.arg(1).toString()) {
            for (CustomItems::iterator item = manager->legsItems.begin(); item != manager->legsItems.end(); ++item) {
                if (item->isAvailable(player))
                    items.push_back(&*item);
            }
        }
        FillArray(call.arg(0).toArray(), items);
    } else {
        if (manager->head == call.arg(1).toString())
            FillArray(call.arg(0).toArray(), GetShopState()->shop->headItems);
        else if (manager->torso == call.arg(1).toString())
            FillArray(call.arg(0).toArray(), GetShopState()->shop->torsoItems);
        else if (manager->legs == call.arg(1).toString())
            FillArray(call.arg(0).toArray(), GetShopState()->shop->legsItems);
    }
}
