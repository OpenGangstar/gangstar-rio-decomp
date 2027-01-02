// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fno-early-inlining
// -fno-early-inlining is fitted and stands for other callers or larger helpers in retail's file, which are not known:
// without it NativeGetPlayerStats() has 212 bytes in place of 216.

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

void EraseArray(gameswf::ASArray *array);

template <typename T>
class GameAllocator {
};

namespace std {

template <typename T, typename Allocator>
class vector {
public:
    class const_iterator {
    public:
        explicit const_iterator(const T *const &current) : current(current) {}
        const T &operator*() const { return *current; }
        const_iterator &operator++()
        {
            ++current;
            return *this;
        }
        bool operator!=(const const_iterator &other) const { return base() != other.base(); }
        const T *const &base() const { return current; }

    private:
        const T *current;
    };

    const_iterator begin() const { return const_iterator(first); }
    const_iterator end() const { return const_iterator(last); }

private:
    T *first;
    T *last;
    T *endOfStorage;
};

}

// Partial layout: the values shown as the statistics of the player.
class PlayerCustoms {
public:
    const std::vector<int, GameAllocator<int> > &getStats() const { return stats; }

private:
    int unknown_00;
    std::vector<int, GameAllocator<int> > stats;
};

class Player {
public:
    const PlayerCustoms *getCustoms() const;

    static Player *s_player;
};

struct CustomShopLayout {
    unsigned char unknown_00[12];
    Player *preview; // inferred: the character on display
};

class MenuMgr {
public:
    static MenuMgr *getInstance();

    unsigned char unknown_00[20];
    CustomShopLayout *customShop;
};

void NativeGetPlayerStats(const gameswf::FunctionCall &call)
{
    const Player *player =
        MenuMgr::getInstance()->customShop ? MenuMgr::getInstance()->customShop->preview : Player::s_player;
    const PlayerCustoms *customs = player->getCustoms();
    gameswf::ASArray *stats = call.argument(0).toArray();
    EraseArray(stats);
    const std::vector<int, GameAllocator<int> > &values = customs->getStats();
    for (std::vector<int, GameAllocator<int> >::const_iterator value = values.begin(); value != values.end(); ++value)
        stats->push(static_cast<double>(*value));
}
