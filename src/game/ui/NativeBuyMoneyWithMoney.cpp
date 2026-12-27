// FLAGS: -O3 -fno-strict-aliasing -fsigned-char

// Partial layouts; member names are inferred.
#include <stddef.h>

extern "C" size_t strlen(const char *text);

namespace std {

template <typename Char>
struct char_traits;

template <typename Char, typename Traits, typename Alloc>
class basic_string {
    struct _Rep {
        size_t length;
        size_t capacity;
        int references;

        void _M_dispose(const Alloc &allocator);
    };

public:
    basic_string(const Char *text, const Alloc &allocator = Alloc())
        : data(_S_construct(text, text ? text + strlen(text) : text + npos, allocator))
    {
    }
    ~basic_string() { rep()->_M_dispose(Alloc()); }
    int compare(const Char *text) const;

    static const size_t npos = static_cast<size_t>(-1);

private:
    template <typename Iterator>
    static Char *_S_construct(Iterator first, Iterator last, const Alloc &allocator);
    _Rep *rep() const { return reinterpret_cast<_Rep *>(data) - 1; }

    Char *data;
};

template <typename Char, typename Traits, typename Alloc>
inline bool operator==(const basic_string<Char, Traits, Alloc> &left, const Char *right)
{
    return left.compare(right) == 0;
}

}

// Only the destructor is declared: with a declared copy constructor GCC turns the null text of the
// first argument into a conditional move.
template <typename T>
class GameAllocator {
public:
    ~GameAllocator() {}
};

typedef std::basic_string<char, std::char_traits<char>, GameAllocator<char> > String;

namespace gameswf {

class ASValue {
public:
    enum { STRING = 3, STRING_OBJECT = 4 }; // Names inferred.

    bool isString() const { return type == STRING || type == STRING_OBJECT; }
    const char *toCStr() const;
    const char *toString() const { return isString() ? toCStr() : 0; } // Name inferred.

private:
    unsigned char type;
    unsigned char unknown_01[11];
};

struct ASEnvironment {
    ASValue *values;
};

class FunctionCall {
public:
    const ASValue &arg(int index) const { return environment->values[firstArgument + index]; }

private:
    unsigned char unknown_00[12];
    ASEnvironment *environment;
    int unknown_10;
    int firstArgument;
};

}

class CustomItem;

class ShopItemManager {
public:
    enum BodyPart { BODY_PART_0, BODY_PART_1, BODY_PART_2, BODY_PART_COUNT };
};

class PlayerCustoms {
public:
    void RevertPrevisualize(int part);
    void Equip(CustomItem *item);

    unsigned char unknown_00[32];
    CustomItem *previewed[ShopItemManager::BODY_PART_COUNT]; // Name inferred.
};

class Player {
public:
    PlayerCustoms *getCustoms() const;

    static Player *s_player;
};

class GSCustomShopMenu {
public:
    CustomItem *GetBackUpCustomItem(ShopItemManager::BodyPart part);
};

GSCustomShopMenu *GetShopState();
void NativeSwitchShopFromIGM(int shop);

class MenuMgr {
public:
    static MenuMgr *getInstance();

    unsigned char unknown_00[20];
    void *unknown_14;
    int unknown_18;
    void *unknown_1c;
    int unknown_20[2];
    void *unknown_28;
    unsigned char unknown_2c[156];
    bool unknown_c8;
};

extern int typeBegFor;
extern bool g_openWithIgm;

void NativeBuyMoneyWithMoney(const gameswf::FunctionCall &call)
{
    const String type(call.arg(0).toString());
    typeBegFor = type.compare("XP") != 0;
    if (Player::s_player) {
        PlayerCustoms *customs = Player::s_player->getCustoms();
        if (customs) {
            for (int i = 0; i < ShopItemManager::BODY_PART_COUNT; ++i) {
                if (customs->previewed[i]) {
                    customs->RevertPrevisualize(i);
                    customs->Equip(GetShopState()->GetBackUpCustomItem(ShopItemManager::BodyPart(i)));
                }
            }
        }
    }
    if (!g_openWithIgm) {
        MenuMgr::getInstance()->unknown_c8 = true;
        return;
    }
    if (MenuMgr::getInstance()->unknown_14 || MenuMgr::getInstance()->unknown_1c
        || MenuMgr::getInstance()->unknown_28)
        NativeSwitchShopFromIGM(type.compare("XP") == 0 ? 3 : 4);
}
