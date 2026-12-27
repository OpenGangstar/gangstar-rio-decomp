// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fstack-protector

extern "C" unsigned int strlen(const char *text);
extern "C" int sprintf(char *buffer, const char *format, ...);

namespace gameswf {

enum MemHint { MEM_HINT_DEFAULT = 0 };

void free_internal(void *pointer, unsigned int size);
int Strcpy_s(char *destination, unsigned int size, const char *source);

}

void *operator new(__SIZE_TYPE__ size, gameswf::MemHint hint);
void operator delete(void *pointer, gameswf::MemHint hint);

namespace gameswf {

class Player;
class ASValue;

// Short texts live in the object; a length byte of -1 marks one on the heap.
class String {
public:
    String(const char *text)
    {
        local.length = 1;
        local.text[0] = 0;
        const int length = strlen(text);
        resize(length);
        Strcpy_s(data(), length + 1, text);
        hash = -1;
        unknown_13 = false;
    }
    ~String()
    {
        if (isOnHeap())
            free_internal(heap.text, heap.capacity);
    }
    void resize(int length);

private:
    bool isOnHeap() const { return local.length == -1; }
    char *data() { return isOnHeap() ? heap.text : local.text; }

    union {
        struct {
            signed char length;
            char text[15];
        } local;
        struct {
            signed char length;
            int size;
            unsigned int capacity;
            char *text;
        } heap;
    };
    int hash : 24;
    unsigned int unknown_13 : 1;
};

class StringI : public String {
public:
    StringI(const char *text) : String(text) {}
};

class RefCounted {
public:
    void addRef() const;
};

class ASObject : public RefCounted {
public:
    ASObject(Player *player);
    virtual void unknown_00();
    virtual void unknown_04();
    virtual void unknown_08();
    virtual void unknown_0c();
    virtual void unknown_10();
    virtual void unknown_14();
    virtual void unknown_18();
    virtual bool setMember(const StringI &name, const ASValue &value);

private:
    unsigned char members[56];
};

class ASArray : public ASObject {
public:
    void push(const ASValue &value);
};

// Partial layout of a 12-byte script value.
class ASValue {
public:
    ASValue(const char *text) : type(UNDEFINED), flags(0) { setString(text); }
    ASValue(bool boolean) : type(BOOLEAN), flags(0) { value.boolean = boolean; }
    ASValue(ASObject *object) : type(OBJECT), flags(0)
    {
        value.object = object;
        if (value.object != 0)
            value.object->addRef();
    }
    ~ASValue() { dropRefs(); }
    void setString(const char *text);
    void dropRefs();
    ASObject *toObject() const { return type == OBJECT ? value.object : 0; }

private:
    enum Type { UNDEFINED = 0, BOOLEAN = 1, OBJECT = 5 };

    signed char type;
    unsigned char flags;
    union {
        bool boolean;
        ASObject *object;
        int number[2]; // An unaligned double.
    } value;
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

void EraseArray(gameswf::ASArray *array);

template <typename T>
class GameAllocator {
};

namespace std {

template <typename T, typename Allocator>
class vector {
public:
    class iterator {
    public:
        explicit iterator(T *const &current) : current(current) {}
        T &operator*() const { return *current; }
        T *operator->() const { return current; }
        iterator &operator++()
        {
            ++current;
            return *this;
        }
        bool operator!=(const iterator &other) const { return base() != other.base(); }
        T *const &base() const { return current; }

    private:
        T *current;
    };

    iterator begin() { return iterator(first); }
    iterator end() { return iterator(last); }
    unsigned int size() const { return last - first; }
    bool empty() const { return first == last; }
    T &back() { return *(last - 1); }

private:
    T *first;
    T *last;
    T *endOfStorage;
};

}

// The names of the members are inferred.
struct DevPayToCheat {
    bool isOn() const;

    int id;
    const char *name;
    const char *description;
    bool canBeTurnedOff;
    bool isAvailable;
    void (*action)();
};

struct Rtti {
    const char *name;
    const Rtti *parent;
};

class StateBase {
public:
    virtual ~StateBase();
    virtual const Rtti *GetRtti() const;
    bool isKindOf(const Rtti *type) const
    {
        for (const Rtti *rtti = GetRtti(); rtti; rtti = rtti->parent) {
            if (rtti == type)
                return true;
        }
        return false;
    }
};

class GSCashShopMenu : public StateBase {
public:
    static Rtti sRtti;

    std::vector<DevPayToCheat, GameAllocator<DevPayToCheat> > devCheats;
};

class StateMachine {
public:
    static StateMachine *getInstance();

    StateBase *getCurrentState() { return states.size() ? states.back() : 0; }
    template <typename State>
    State *getCurrentStateT()
    {
        StateBase *state = getCurrentState();
        if (!state || !state->isKindOf(&State::sRtti))
            return 0;
        return static_cast<State *>(state);
    }

private:
    int unknown_00[4];
    std::vector<StateBase *, GameAllocator<StateBase *> > states;
};

extern bool g_devCheat;

typedef std::vector<DevPayToCheat, GameAllocator<DevPayToCheat> > DevCheats;

// Adds one cheat to the list. This helper is inferred: the order of the temporaries in retail's
// stack frame is the one that an inlined function gives.
static inline void pushCheat(gameswf::ASArray *items, const DevPayToCheat *cheat)
{
    gameswf::ASObject *item = new (gameswf::MEM_HINT_DEFAULT) gameswf::ASObject(0);
    gameswf::ASValue value(item);
    item->setMember("item_info", cheat->description);
    if (cheat->canBeTurnedOff) {
        char title[32];
        if (cheat->isOn())
            sprintf(title, "%s%s", "(on) ", cheat->name);
        else
            sprintf(title, "%s%s", "(off) ", cheat->name);
        item->setMember("item_title", title);
    } else {
        item->setMember("item_title", cheat->name);
    }
    item->setMember("state", cheat->isAvailable);
    items->push(value);
}

// Lists the developer cheats of the cash shop.
void NativeCheatForDevGetItems(const gameswf::FunctionCall &call)
{
    if (g_devCheat) {
        gameswf::ASArray *items = static_cast<gameswf::ASArray *>(call.arg(0).toObject());
        GSCashShopMenu *menu = StateMachine::getInstance()->getCurrentStateT<GSCashShopMenu>();
        EraseArray(items);
        for (DevCheats::iterator cheat = menu->devCheats.begin(); cheat != menu->devCheats.end(); ++cheat) {
            pushCheat(items, &*cheat);
        }
    }
}
