// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// Members without a retail symbol are named after their use.
#include <stddef.h>

extern "C" size_t strlen(const char *text);

namespace std {
template <class Char> struct char_traits;

// The parts of the copy-on-write string that are used here.
template <class Char, class Traits, class Allocator> class basic_string {
public:
    // "used" delays the expansion until after branch prediction, which keeps the clearing of a null text out of the
    // test.
    __attribute__((used)) basic_string(const Char *text, const Allocator &allocator = Allocator())
        // The hint is the one of libstdc++'s string helpers; it keeps the strlen block out of line.
        : data(_S_construct(text, __builtin_expect(text != 0, 0) ? text + strlen(text) : text - 1, allocator))
    {
    }
    ~basic_string() { (reinterpret_cast<_Rep *>(data) - 1)->_M_dispose(Allocator()); }

private:
    struct _Rep {
        void _M_dispose(const Allocator &allocator);

        size_t length;
        size_t capacity;
        int references;
    };

    template <class Iterator> static Char *_S_construct(Iterator first, Iterator last, const Allocator &allocator);

    Char *data;
};
} // namespace std

template <class T> class GameAllocator {
public:
    GameAllocator() {}
    GameAllocator(const GameAllocator &) {}
    ~GameAllocator() {}
};

typedef std::basic_string<char, std::char_traits<char>, GameAllocator<char> > GameString;

namespace gameswf {

class ASObject;
class ASArray;

class ASValue {
public:
    explicit ASValue(int value) : type(NUMBER), flags(0)
    {
        const double number = value;
        __builtin_memcpy(data.number, &number, sizeof(number));
    }
    ~ASValue() { dropRefs(); }
    ASValue &operator=(const ASValue &other);
    void dropRefs();
    const char *toCStr() const;
    bool isString() const { return type == STRING || type == STRING_REFERENCE; }
    ASObject *toObject() const { return type == OBJECT ? data.object : 0; }

private:
    enum Type { NUMBER = 2, STRING, STRING_REFERENCE, OBJECT }; // Names inferred.

    signed char type;
    unsigned char flags;
    union {
        bool boolean;
        unsigned char number[8]; // An unaligned double.
        ASObject *object;
    } data;
};

struct Environment {
    ASValue *stack;
};

struct FunctionCall {
    const ASValue &arg(int index) const { return environment->stack[firstArgument - index]; }

    ASValue *result;
    unsigned char unknown_04[8];
    Environment *environment;
    int argumentCount;
    int firstArgument;
};

} // namespace gameswf

namespace glf {
int AndroidGetWifiState();
template <typename To, typename From> To *DynamicCast(From *object);
} // namespace glf

namespace glwt {
class Referencable {
public:
    virtual ~Referencable();

private:
    int unknown_04[2];
};

template <class T> class ObjectArrayRef : public Referencable {
public:
    ObjectArrayRef(const ObjectArrayRef &other);
    virtual ~ObjectArrayRef() {}
};
} // namespace glwt

namespace iap {
class StoreItem;
}

class InGameAppStore {
public:
    glwt::ObjectArrayRef<iap::StoreItem *> GetAllItems();

    int unknown_00[3];
    int state;
};

namespace glot {
class TrackingManager {
public:
    static TrackingManager *GetInstance();
};
} // namespace glot
void TrackEvent(glot::TrackingManager *manager, int event, int value); // Name inferred, at 0x5b4dbc.

class Application {
public:
    static Application *s_application;

    unsigned char unknown_00[97020];
    InGameAppStore *appStore;
};

class Player {
public:
    static Player *s_player;

    unsigned char unknown_00[1660];
    int level; // Meaning inferred.
};

class StateBase;

class StateMachine {
public:
    static StateMachine *getInstance();
    StateBase *getState();
};

class GSCashShopMenu {
public:
    int GetBestCheat(int kind, int amount);
};

class MenuMgr {
public:
    static MenuMgr *getInstance();

    unsigned char unknown_00[200];
    bool isOpenedForCheat; // 0xc8
    int unknown_cc[9];
    int wantedKind; // 0xf0
    int wantedAmount;
};

void InAppShopDisplayedMessage(int text);
void FillIAPArray(gameswf::ASArray *array, glwt::ObjectArrayRef<iap::StoreItem *> items, const GameString &category);
void SetPromotion(gameswf::ASObject *object);

extern int InitIAP;

// Fills the lists of the cash shop, or shows why the store cannot be reached.
void NativeShopGetItems(const gameswf::FunctionCall &call)
{
    const GameString category(call.arg(0).isString() ? call.arg(0).toCStr() : 0);
    gameswf::ASArray *const items = reinterpret_cast<gameswf::ASArray *>(call.arg(1).toObject());
    gameswf::ASObject *const promotion = call.arg(2).toObject();
    TrackEvent(glot::TrackingManager::GetInstance(), 9159, Player::s_player->level + 1);
    InGameAppStore *const store = Application::s_application->appStore;
    const int state = store->state;
    if (state == -2)
        InAppShopDisplayedMessage(4427);
    else if (state == -3)
        InAppShopDisplayedMessage(4427);
    else if (state <= 2) {
        if (InitIAP == 0)
            InAppShopDisplayedMessage(4426);
        else if (glf::AndroidGetWifiState() == 0)
            InAppShopDisplayedMessage(4427);
    } else {
        FillIAPArray(items, store->GetAllItems(), category);
        SetPromotion(promotion);
    }
    if (MenuMgr::getInstance()->isOpenedForCheat)
        *call.result = gameswf::ASValue(glf::DynamicCast<GSCashShopMenu>(StateMachine::getInstance()->getState())
                                            ->GetBestCheat(MenuMgr::getInstance()->wantedKind,
                                                           MenuMgr::getInstance()->wantedAmount));
    else
        *call.result = gameswf::ASValue(-1);
}
