// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// Follows src/game/ui/CustomShop.cpp, whose Buy function is the same apart from the shop category.
void operator delete(void *memory) throw();
void CustomFree(void *memory, int type);

namespace std {
template <class T> struct char_traits;
template <class T, class Traits, class Allocator> class basic_string;

template <class T, class Allocator> class vector {
public:
    vector() : start(0), finish(0), endOfStorage(0) {}
    ~vector()
    {
        if (start)
            CustomFree(start, 0);
    }

private:
    T *start;
    T *finish;
    T *endOfStorage;
};
}

template <class T> class GameAllocator;
typedef std::basic_string<char, std::char_traits<char>, GameAllocator<char> > GameString;

class Player {
public:
    void subCash(int amount);
    int getCash();

    static Player *s_player;

    unsigned char unknown_000[1660];
    int purchaseCount;
};

struct ShopItem {
    unsigned char unknown_00[8];
    int price;
    unsigned char unknown_0c[12];
    int trackingId;
};

class ShopItemManager {
public:

    bool Buy(int item, Player *player);
    ShopItem *getShopItem(int item);
};

class Application {
public:
    static Application *GetInstance() { return s_application; }

    static Application *s_application;

    unsigned char unknown_00000[0x17aec];
    ShopItemManager *shopItemManager;
};

enum TRACKING_SHOP_CATEGORY { TRACKING_SHOP_CARS = 9014 };

namespace glot {
enum eventPriority { PRIORITY_0 };

class TrackingManager {
public:
    static TrackingManager *GetInstance();

    template <class T0, class T1, class T2, class T3, class T4, class T5, class T6, class T7, class T8, class T9,
              class T10, class T11, class T12, class T13, class T14, class T15, class T16, class T17, class T18, class T19>
    void AddEvent(int event, eventPriority priority, T0, T1, T2, T3, T4, T5, T6, T7, T8, T9, T10, T11, T12, T13, T14,
                  T15, T16, T17, T18, T19);
};
}

namespace ShopItemType {
enum Enum { TYPE_0 = 0 };
}

class ShopManager {
public:
    enum ShopIDType { SHOP_5 = 5 };
};

class CommonShop {
public:
    CommonShop(ShopItemType::Enum itemType, ShopManager::ShopIDType shopId);
    virtual ~CommonShop();
    virtual bool Buy(int item, Player *player);
    virtual bool Buy(const GameString &item, Player *player);
    virtual void LoadStock(const GameString &name) = 0;

private:
    ShopItemType::Enum itemType;
    ShopManager::ShopIDType shopId;
};

// The car on display; only the call that this file makes is known.
class PreviewVehicle {
public:
    virtual void unknown_00();
    virtual void unknown_04();
    virtual void unknown_08();
    virtual void unknown_0c();
    virtual void unknown_10();
    virtual void unknown_14();
    virtual void unknown_18();
    virtual void unknown_1c();
    virtual void unknown_20();
    virtual void unknown_24();
    virtual void unknown_28();
    virtual void unknown_2c();
    virtual void unknown_30();
    virtual void unknown_34(int unknown);
};

struct CarRentalItem;

class CarRentalShop : public CommonShop {
public:
    explicit CarRentalShop(const GameString &name);
    virtual ~CarRentalShop();
    virtual bool Buy(int item, Player *player);
    virtual void LoadStock(const GameString &name);

private:
    std::vector<CarRentalItem *, GameAllocator<CarRentalItem *> > vehicles;
    int unknown_18;
    PreviewVehicle *unknown_1c;
};

CarRentalShop::CarRentalShop(const GameString &)
    : CommonShop(ShopItemType::TYPE_0, ShopManager::SHOP_5), unknown_18(0), unknown_1c(0)
{
}

CarRentalShop::~CarRentalShop()
{
    if (unknown_1c)
        unknown_1c->unknown_34(0);
    unknown_1c = 0;
    unknown_18 = 0;
}

bool CarRentalShop::Buy(int item, Player *player)
{
    if (!player)
        player = Player::s_player;
    ShopItemManager *const manager = Application::GetInstance()->shopItemManager;
    const bool bought = manager->Buy(item, player);
    if (bought) {
        const int price = manager->getShopItem(item)->price;
        const int trackingId = manager->getShopItem(item)->trackingId;
        player->subCash(price);
        glot::TrackingManager::GetInstance()->AddEvent<TRACKING_SHOP_CATEGORY, int, int, int, int, int, int, int, int,
                                                       int, int, int, int, int, int, int, int, int, int, int>(
            9175, glot::PRIORITY_0, TRACKING_SHOP_CARS, trackingId, Player::s_player->purchaseCount + 1, price,
            Player::s_player->getCash(), 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0);
    }
    return bought;
}
