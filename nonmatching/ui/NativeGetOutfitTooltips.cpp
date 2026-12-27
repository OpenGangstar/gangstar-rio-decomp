// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fstack-protector --param large-unit-insns=100 --param inline-unit-growth=5
// Not matching: 1156 bytes against 1152. Only the release of the line list at the end differs: retail compares with the
// loop variable, which equals the end of the list there, where this version keeps the end in another register. One
// push_back() with a growth limit of 5% gives the retail stack slots. Tried for the rest: pointer, iterator and index
// loops, both operand orders, the destructor of the library vector with its base class, and its explicit instantiation.
// Cause: after the loop GCC knows that line equals the end, and it replaces line by the end; retail does the opposite.
// About 100 forms of the loop, the iterator and the destructor do not change that. With -fno-move-loop-invariants the size
// is equal and 21 of 288 words differ (first at +0x378), so the flag is not used here.
extern "C" {
unsigned int strlen(const char *text);
int sprintf(char *buffer, const char *format, ...);
}

int exchangeAndAdd(volatile int *value, int amount); // Unnamed in retail.
void CustomFree(void *pointer, int hint);

inline void *operator new(__SIZE_TYPE__, void *pointer) throw() { return pointer; }

template <typename T>
class GameAllocator {
};

namespace __gnu_cxx {

template <typename Pointer, typename Container>
class __normal_iterator {
public:
    explicit __normal_iterator(const Pointer &pointer) : current(pointer) {}

    const Pointer &base() const { return current; }
    __normal_iterator &operator++()
    {
        ++current;
        return *this;
    }
    __typeof__(*Pointer()) operator*() const { return *current; }
    Pointer operator->() const { return current; }

private:
    Pointer current;
};

template <typename Pointer, typename Container>
inline bool operator!=(const __normal_iterator<Pointer, Container> &a, const __normal_iterator<Pointer, Container> &b)
{
    return a.base() != b.base();
}

}

// The parts of the reference-counted libstdc++ string and the vector that this file uses.
namespace std {

template <typename T>
struct char_traits;

template <typename Char, typename Traits, typename Alloc>
class basic_string {
    struct _Rep {
        static __SIZE_TYPE__ _S_empty_rep_storage[];

        Char *_M_grab(const Alloc &first, const Alloc &second);
        void _M_dispose(const Alloc &allocator);

        // The library releases the elements of a vector inline and other strings out of line.
        void release()
        {
            if (__builtin_expect(this != reinterpret_cast<_Rep *>(&_S_empty_rep_storage), false)) {
                if (exchangeAndAdd(&references, -1) <= 0)
                    CustomFree(this, 0);
            }
        }

        __SIZE_TYPE__ length;
        __SIZE_TYPE__ capacity;
        int references;
    };

public:
    basic_string(const Char *text, const Alloc &allocator = Alloc());
    basic_string(const Char *first, const Char *last, const Alloc &allocator = Alloc())
        : data(_S_construct(first, last, allocator))
    {
    }
    basic_string(const basic_string &other) : data(other.rep()->_M_grab(Alloc(), Alloc())) {}
    ~basic_string() { rep()->_M_dispose(Alloc()); }
    void destroy() { rep()->release(); }
    const Char *c_str() const { return data; }

private:
    template <typename Iterator>
    static Char *_S_construct(Iterator first, Iterator last, const Alloc &allocator);

    _Rep *rep() const { return reinterpret_cast<_Rep *>(data) - 1; }

    Char *data;
};

template <typename T, typename Alloc>
class vector {
public:
    typedef __gnu_cxx::__normal_iterator<T *, vector> iterator;

    vector() : first(0), last(0), storage_end(0) {}
    ~vector()
    {
        destroy(first, last);
        if (first != 0)
            CustomFree(first, 0);
    }

    void push_back(const T &value)
    {
        if (last != storage_end) {
            ::new (static_cast<void *>(last)) T(value);
            ++last;
        } else {
            _M_insert_aux(iterator(last), value);
        }
    }

    iterator begin() { return iterator(first); }
    iterator end() { return iterator(last); }

private:
    static void destroy(T *element, T *end)
    {
        for (; element != end; ++element)
            element->destroy();
    }

    void _M_insert_aux(iterator position, const T &value);

    T *first;
    T *last;
    T *storage_end;
};

}

typedef std::basic_string<char, std::char_traits<char>, GameAllocator<char> > GameString;

namespace gameswf {

class ASArray;

// Partial layout of a 12-byte script value.
class ASValue {
public:
    ASValue(const char *text) : type(UNDEFINED), flags(0) { setString(text); }
    ~ASValue() { dropRefs(); }
    void setString(const char *text);
    void dropRefs();
    double toNumber() const;
    ASArray *toArray() const { return type == OBJECT ? value.array : 0; }

private:
    enum Type { UNDEFINED = 0, OBJECT = 5 };

    signed char type;
    unsigned char flags;
    union {
        ASArray *array;
        int words[2];
    } value;
};

class ASArray {
public:
    void push(const ASValue &value);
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

namespace glot {
class TrackingManager {
public:
    static TrackingManager *GetInstance();
    void trackEvent(int event, int value); // Unnamed in retail.
};
}

class StringManager {
public:
    const char *getString(int id) const;
};

// Bonus of each level of an outfit part, and the text that explains it.
struct OutfitBonus {
    int percent;
    int description;
};

class GameSettings {
public:
    unsigned char unknown_00[96];
    OutfitBonus bonus_60;
    OutfitBonus bonus_68;
    OutfitBonus bonus_70;
    OutfitBonus bonus_78;
};

class Application {
public:
    static Application *s_application;

    unsigned char unknown_00000[0x17ae8];
    StringManager *strings;
    GameSettings *settings;
};

struct PlayerCustoms {
    int unknown_00;
    int *levels;
};

class Player {
public:
    static Player *s_player;
    const PlayerCustoms *getCustoms() const;

    unsigned char unknown_000[1660];
    int unknown_67c;
};

static inline int getOutfitLevel(int part)
{
    const PlayerCustoms *customs = Player::s_player != 0 ? Player::s_player->getCustoms() : 0;
    return customs->levels[part];
}

// Returns the bonus of the selected outfit part and its explanation to the menu.
void NativeGetOutfitTooltips(const gameswf::FunctionCall &call)
{
    int part = static_cast<int>(call.arg(0).toNumber());
    gameswf::ASArray *result = call.arg(1).toArray();
    std::vector<GameString, GameAllocator<GameString> > lines;
    StringManager *strings = Application::s_application->strings;
    GameSettings *settings = Application::s_application->settings;
    glot::TrackingManager::GetInstance()->trackEvent(9163, Player::s_player->unknown_67c + 1);

    char title[256];
    switch (part) {
    case 0: {
        int level = getOutfitLevel(0);
        sprintf(title, "%s + %i%%", strings->getString(4387), settings->bonus_68.percent * level);
        lines.push_back(GameString(strings->getString(settings->bonus_68.description)));
        break;
    }
    case 1: {
        int level = getOutfitLevel(1);
        sprintf(title, "%s + %i%%", strings->getString(4389), settings->bonus_78.percent * level);
        lines.push_back(GameString(strings->getString(settings->bonus_78.description)));
        break;
    }
    case 2: {
        int level = getOutfitLevel(2);
        sprintf(title, "%s + %i%%", strings->getString(4391), settings->bonus_60.percent * level);
        lines.push_back(GameString(strings->getString(settings->bonus_60.description)));
        break;
    }
    case 3: {
        int level = getOutfitLevel(3);
        sprintf(title, "%s + %i%%", strings->getString(4393), settings->bonus_70.percent * level);
        lines.push_back(GameString(strings->getString(settings->bonus_70.description)));
        break;
    }
    }
    lines.push_back(GameString(title, title + strlen(title)));

    EraseArray(result);
    for (std::vector<GameString, GameAllocator<GameString> >::iterator line = lines.begin(); line != lines.end(); ++line)
        result->push(gameswf::ASValue(line->c_str()));
}
