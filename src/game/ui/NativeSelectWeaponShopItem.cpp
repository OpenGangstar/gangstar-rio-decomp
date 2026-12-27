// FLAGS: -fno-strict-aliasing
namespace gameswf {

class ASValue;
class ASObject;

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

class Player;

struct ShopItem {
    int unknown_00;
    int nameId;
    int price;
};

class ShopItemManager {
public:
    bool IsLocked(int index, Player *player);
    void Old(int index, Player *player);
    void Preview(int index, Player *player);
    int getName(int index);
    ShopItem *getShopItem(int index);
};

class StoryManager {
public:
    static StoryManager *getInstance();
    int GetLevelThatUnlockWeaponItem(int nameId) const;
    int getReputation(int level) const;
};

class MenuMgr {
public:
    static MenuMgr *getInstance();
    void SaveDataForBestCheat(int reputation, int price);
};

class Application {
public:
    static Application *s_application;

    unsigned char unknown_00000[97004];
    ShopItemManager *shopItemManager;
};

void NativeSelectWeaponShopItem(const gameswf::FunctionCall &call)
{
    int index = int(call.arg(0).toNumber());
    ShopItemManager *shop = Application::s_application->shopItemManager;
    if (!shop->IsLocked(index, 0))
        shop->Old(index, 0);
    shop->Preview(index, 0);

    int level = StoryManager::getInstance()->GetLevelThatUnlockWeaponItem(shop->getName(index));
    int reputation = StoryManager::getInstance()->getReputation(level);
    int price = shop->getShopItem(index)->price;
    MenuMgr::getInstance()->SaveDataForBestCheat(reputation, price);
}
