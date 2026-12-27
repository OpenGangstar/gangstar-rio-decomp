// FLAGS: -fno-strict-aliasing
class Player;

namespace gameswf {

class ASValue {
public:
    double toNumber() const;

private:
    unsigned char unknown_00[12];
};

struct ASEnvironment {
    ASValue *m_stack;
};

struct FunctionCall {
    const ASValue &arg(int index) const { return m_env->m_stack[m_firstArg - index]; }

    ASValue *m_result;
    int unknown_04;
    int unknown_08;
    ASEnvironment *m_env;
    int m_argCount;
    int m_firstArg;
};

}

struct ShopItem {
    int unknown_00;
    int unknown_04;
    int unknown_08;
};

class ShopItemManager {
public:
    enum BodyPart {
        BODY_PART_FIRST
    };

    void Equip(int item, Player *player);
    BodyPart getBodyPart(int item);
    const char *getName(int item);
    ShopItem *getShopItem(int item);
};

class CustomShop {
public:
    void playAnimation(Player *player, ShopItemManager::BodyPart part);
};

struct ShopHolder {
    unsigned char unknown_00[16];
    CustomShop *m_customShop;
};

class Application {
public:
    static Application *s_application;

    unsigned char unknown_00000[97004];
    ShopItemManager *m_shopItems;
    ShopHolder *m_shopHolder;
};

struct MenuPlayerHolder {
    unsigned char unknown_00[12];
    Player *m_player;
};

class MenuMgr {
public:
    static MenuMgr *getInstance();
    void SaveDataForBestCheat(int reputation, int price);

    unsigned char unknown_00[20];
    MenuPlayerHolder *unknown_14;
};

class StoryManager {
public:
    static StoryManager *getInstance();
    int GetLevelThatUnlockCustomItem(int name) const;
    int getReputation(int level) const;
};

void NativeEquipCustom(const gameswf::FunctionCall &call)
{
    int item = (int)call.arg(0).toNumber();
    ShopItemManager *items = Application::s_application->m_shopItems;
    Player *player = MenuMgr::getInstance()->unknown_14->m_player;

    items->Equip(item, player);
    ShopItemManager::BodyPart part = items->getBodyPart(item);
    CustomShop *shop = Application::s_application->m_shopHolder->m_customShop;
    if (shop)
        shop->playAnimation(player, part);

    int level = StoryManager::getInstance()->GetLevelThatUnlockCustomItem((int)items->getName(item));
    int reputation = StoryManager::getInstance()->getReputation(level);
    int price = items->getShopItem(item)->unknown_08;
    MenuMgr::getInstance()->SaveDataForBestCheat(reputation, price);
}
