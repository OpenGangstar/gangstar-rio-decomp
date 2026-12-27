// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
extern "C" long lrand48();

void operator delete(void *memory);
void CustomFree(void *memory, int pool);

template <class T> class GameAllocator {
public:
    void deallocate(T *memory, unsigned int) { CustomFree(memory, 0); }
};

namespace std {
template <class C> struct char_traits;
template <class C, class Traits, class Allocator> class basic_string;

// Partial storage.
template <class T, class Allocator>
class vector {
public:
    vector() : first(0), last(0), capacityEnd(0) {}
    ~vector()
    {
        if (first)
            Allocator().deallocate(first, 0);
    }

private:
    T *first;
    T *last;
    T *capacityEnd;
};
}

typedef std::basic_string<char, std::char_traits<char>, GameAllocator<char> > GameString;
typedef std::vector<int, GameAllocator<int> > ItemList;

namespace glf {
class Console {
public:
    static void Println(const char *format, ...);
};
}

namespace glitch {
class ITimer {
public:
    virtual void unknown_00();
    virtual void unknown_04();
    virtual void unknown_08();
    virtual void unknown_0c();
    virtual int getTime() const;
};

struct IDevice {
    unsigned char unknown_00[28];
    ITimer *timer;
};
}

struct AnimationManager {
    enum Clip { CLIP_0 }; // the retail names are unknown
};

class Character {
public:
    void setAnimation(int animation, float speed, int unknown,
                      bool (*callback)(Character *, AnimationManager::Clip), bool flag);
    void setNextAnimation(int animation, float speed, int unknown,
                          bool (*callback)(Character *, AnimationManager::Clip));
    static bool onAnimationEnd(Character *character, AnimationManager::Clip clip);
};

class Player : public Character {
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
    enum BodyPart { BODY_HEAD, BODY_TORSO, BODY_LEGS };

    bool Buy(int item, Player *player);
    ShopItem *getShopItem(int item);
};

class Application {
public:
    static Application *GetInstance() { return s_application; }
    int getTime() const { return device->timer->getTime(); }

    static Application *s_application;

    unsigned char unknown_00000[0x17abc];
    glitch::IDevice *device;
    unsigned char unknown_17ac0[0x2c];
    ShopItemManager *shopItemManager;
};

enum TRACKING_SHOP_CATEGORY { TRACKING_SHOP_CLOTHES = 9013 };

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
enum Enum { TYPE_1 = 1 };
}

class ShopManager {
public:
    enum ShopIDType { SHOP_3 = 3 };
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

class CustomShop : public CommonShop {
public:
    explicit CustomShop(const GameString &name);
    virtual ~CustomShop();
    virtual bool Buy(int item, Player *player);
    virtual void LoadStock(const GameString &name);
    void playAnimation(Player *player, ShopItemManager::BodyPart part);

private:
    ItemList unknown_0c;
    ItemList unknown_18;
    ItemList unknown_24;
    int nextAnimationTime;
};

CustomShop::CustomShop(const GameString &)
    : CommonShop(ShopItemType::TYPE_1, ShopManager::SHOP_3), nextAnimationTime(0)
{
}

CustomShop::~CustomShop()
{
}

void CustomShop::playAnimation(Player *player, ShopItemManager::BodyPart part)
{
    const int random = lrand48();
    if (Application::GetInstance()->getTime() == nextAnimationTime || random % 3 != 0)
        return;
    switch (part) {
    case ShopItemManager::BODY_HEAD:
        player->setAnimation(40, 1.0f, 125, Character::onAnimationEnd, false);
        glf::Console::Println("Play Animation Head\n");
        break;
    case ShopItemManager::BODY_TORSO:
        player->setAnimation(42, 1.0f, 125, Character::onAnimationEnd, false);
        glf::Console::Println("Play Animation Torso\n");
        break;
    case ShopItemManager::BODY_LEGS:
        player->setAnimation(41, 1.0f, 125, Character::onAnimationEnd, false);
        glf::Console::Println("Play Animation Legs\n");
        break;
    }
    player->setNextAnimation(79, 1.0f, 125, Character::onAnimationEnd);
    nextAnimationTime = Application::GetInstance()->getTime() + 5 + lrand48() % 5;
}

bool CustomShop::Buy(int item, Player *player)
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
            9175, glot::PRIORITY_0, TRACKING_SHOP_CLOTHES, trackingId, Player::s_player->purchaseCount + 1, price,
            Player::s_player->getCash(), 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0);
    }
    return bought;
}
