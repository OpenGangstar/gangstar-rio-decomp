template <class T> class GameAllocator;

namespace std {
template <class C> struct char_traits;
template <class C, class Traits, class Allocator> class basic_string;
}

typedef std::basic_string<char, std::char_traits<char>, GameAllocator<char> > GameString;

class Player;

namespace ShopItemType {
enum Enum {
    UNKNOWN_0
};
}

class ShopManager {
public:
    enum ShopIDType {
        UNKNOWN_0
    };
};

class CommonShop {
public:
    CommonShop(ShopItemType::Enum itemType, ShopManager::ShopIDType shopId);
    virtual ~CommonShop();
    virtual bool Buy(int item, Player *player);
    virtual bool Buy(const GameString &item, Player *player);
    virtual void unknown_10() = 0;

private:
    ShopItemType::Enum itemType;
    ShopManager::ShopIDType shopId;
};

bool CommonShop::Buy(int, Player *)
{
    return false;
}

bool CommonShop::Buy(const GameString &, Player *)
{
    return false;
}

CommonShop::CommonShop(ShopItemType::Enum itemType, ShopManager::ShopIDType shopId)
    : itemType(itemType), shopId(shopId)
{
}

CommonShop::~CommonShop()
{
}
