// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// Kept apart from WeaponManager.cpp because it needs the string and shop declarations.
// Members without a retail name are placeholders by offset.

typedef unsigned int size_t;

void CustomFree(void *memory, int hint);

namespace __gnu_cxx {
int __exchange_and_add(volatile int *value, int amount);
}

template <class T> class GameAllocator {
public:
    GameAllocator() {}
    ~GameAllocator() {}

    void deallocate(T *elements, size_t) { CustomFree(elements, 0); }
};

namespace std {

template <class T> struct char_traits;

template <class T, class Traits, class Allocator> class basic_string {
public:
    basic_string(const T *text, const Allocator &allocator = Allocator());
    ~basic_string() { rep()->_M_dispose(Allocator()); }

private:
    struct _Rep {
        static size_t _S_empty_rep_storage[];
        static _Rep &_S_empty_rep() { return *(_Rep *)_S_empty_rep_storage; }

        void _M_destroy(const Allocator &) throw() { CustomFree(this, 0); }
        void _M_dispose(const Allocator &allocator)
        {
            if (__builtin_expect(this != &_S_empty_rep(), false) && __gnu_cxx::__exchange_and_add(&references, -1) <= 0)
                _M_destroy(allocator);
        }

        size_t length;
        size_t capacity;
        int references;
    };

    _Rep *rep() const { return (_Rep *)data - 1; }

    T *data;
};

}

typedef std::basic_string<char, std::char_traits<char>, GameAllocator<char> > GameString;

class StringManager {
public:
    const char *getString(int id) const;
};

class ShopItem {
public:
    virtual bool isBought(class Player *player) const;

    int nameId;
    int price;
};

class ShopItemManager {
public:
    ShopItem *getShopItem(const GameString &name);
};

class Application {
public:
    static Application *s_application;

    unsigned char unknown_00000[97000];
    StringManager *stringManager;
    ShopItemManager *shopItemManager;
};

class Weapon {
public:
    bool isLocked() const;
    bool isDouble() const;

    unsigned char unknown_00[80];
    int metatype;
};

class WeaponInfos {
public:
    enum { WEAPON_COUNT = 44, CLASS_COUNT = 6 };

    Weapon *weapons[WEAPON_COUNT];
    Weapon *carried[CLASS_COUNT];
};

class Player {
public:
    static Player *s_player;

    unsigned char unknown_000[1792];
    WeaponInfos *weaponInfos;
    unsigned char unknown_704[412];
    int armor;    // Name taken from the Miami Vindication source.
    int maxArmor; // Name inferred.
};

class WeaponManager {
public:
    int getKeepWeaponsWhenBustedCost(Player *player);
    int getStringIdFromMetatype(int metatype);
};

// A tenth of the shop price of every carried weapon and of the remaining armor.
int WeaponManager::getKeepWeaponsWhenBustedCost(Player *player)
{
    enum { ARMOR_TEXT = 12410 };

    int cost = 0;
    WeaponInfos *infos = player->weaponInfos;
    ShopItemManager *shop = Application::s_application->shopItemManager;
    StringManager *strings = Application::s_application->stringManager;
    for (int i = 0; i < WeaponInfos::CLASS_COUNT; ++i) {
        Weapon *weapon = infos->carried[i];
        if (weapon && !weapon->isLocked()) {
            int count = weapon->isDouble() ? 2 : 1;
            int text = getStringIdFromMetatype(weapon->metatype);
            if (text != -1) {
                GameString name(strings->getString(text));
                cost += shop->getShopItem(name)->price * 10 * count / 100;
            }
        }
    }
    if (player->armor > 0) {
        GameString name(strings->getString(ARMOR_TEXT));
        int price = shop->getShopItem(name)->price;
        cost += player->armor * price * 10 / (Player::s_player->maxArmor * 100);
    }
    return cost;
}
