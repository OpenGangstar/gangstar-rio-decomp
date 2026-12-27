// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
//
// WeaponShop::_Buy, apart from WeaponShop.cpp because it needs the classes that a purchase changes.
// Member names are inferred from use; unknown_ members are named after their offset.
//
// Not matching: control flow, calls and constants agree. Two differences remain:
// - After isBought() GCC lays out the return of false first; retail puts it behind the weapon branch.
//   A __builtin_expect on that test gives retail's order, but then r4/r5 and sl/fp are exchanged.
// - Retail tests the metatypes 174, 519 and 398 in that order with three branches; the switch here
//   tests 174 last.

extern "C" long lrand48();

class Player;
class WeaponInfos;

class Weapon {
public:
    bool isLocked() const;
    int getMetatype() const { return m_metatype; }

private:
    int unknown_00[20];
    int m_metatype;
};

class WeaponManager {
public:
    WeaponManager();
    ~WeaponManager();
    static WeaponManager *getInstance()
    {
        static WeaponManager s_weaponManager;
        return &s_weaponManager;
    }

    int getWeaponTypeFromMetatype(int metatype);
    int getWeaponTypeFromAmmoType(int ammoType);
    Weapon *getWeaponInList(int type, WeaponInfos &infos);
    void addWeapon(WeaponInfos &infos, int type, bool unknown);
    void addAmmo(int ammoType, int amount, WeaponInfos &infos);

private:
    int unknown_00[27];
};

class CHudManager {
public:
    CHudManager();
    ~CHudManager();
    static CHudManager *getInstance()
    {
        static CHudManager s_hudManager;
        return &s_hudManager;
    }

    void pokeHealthBar(bool unknown);

private:
    int unknown_00[64];
};

class ConsumableItem {
public:
    void addOne();
    int getAmount();
};

class WeaponItem {
public:
    virtual bool isBought(Player *player) const;
    virtual bool Buy(Player *player, bool unknown);

    int nameId;
    int price;
    int unknown_0c[3];
    int trackingId;
    int unknown_1c[7];
    int ammoType;
    int armorPercentage;
    int amount;
    int unknown_44;
    int metatype;
};

class Player {
public:
    int getCash();
    void subCash(int amount);
    void setArmor(int armor);
    void addWeapon(int type, bool unknown);
    void encode();
    void decode();

    static Player *s_player;

    int unknown_000[387];
    int unknown_60c;
    int unknown_610[27];
    int purchaseCount; // sent to the tracking service plus one
    int unknown_680[32];
    WeaponInfos *weaponInfos;
    int unknown_704[103];
    int armor;
    int unknown_8a4[166];
    int unknown_b3c;
    int unknown_b40[5];
    ConsumableItem *healthItem;
    ConsumableItem *unknown_b58;
    ConsumableItem *unknown_b5c;
    ConsumableItem *unknown_b60;
    int unknown_b64[42];
    bool unknown_c0c;
};

class Mission {
public:
    void decode()
    {
        int story = encodedStoryCompleted / key;
        int side = encodedSideCompleted / key;
        int other = encodedOtherCompleted / key;
        if (storyCompleted != story)
            storyCompleted = story;
        if (sideCompleted != side)
            sideCompleted = side;
        if (otherCompleted != other)
            otherCompleted = other;
    }
    void encode()
    {
        int keys[] = {13, 17, 19, 29, 31, 57, 97};
        key = keys[lrand48() % 7];
        encodedStoryCompleted = storyCompleted * key;
        encodedSideCompleted = sideCompleted * key;
        encodedOtherCompleted = otherCompleted * key;
    }
    void addOther(int count)
    {
        decode();
        otherCompleted = count + otherCompleted;
        if (otherCompleted > 99)
            otherCompleted = 99;
        encode();
    }

private:
    int unknown_00;
    int key;
    int encodedStoryCompleted;
    int encodedSideCompleted;
    int encodedOtherCompleted;
    int unknown_14[6];
    int storyCompleted;
    int unknown_30;
    int sideCompleted;
    int otherCompleted;
};

class StoryManager {
public:
    static StoryManager *getInstance();
    Mission *getMission() const { return m_mission; }

private:
    int unknown_00;
    Mission *m_mission;
};

enum TRACKING_SHOP_CATEGORY {
    TRACKING_SHOP_WEAPONS = 9010,
    TRACKING_SHOP_AMMUNITIONS = 9011,
    TRACKING_SHOP_MISSIONS = 9012,
    TRACKING_SHOP_CONSUMABLES = 55161
};

namespace glot {
class TrackingManager {
public:
    static TrackingManager *GetInstance();
};
}

// The three functions that report a purchase have no symbols; their names are inferred.
void addPurchaseEvent(glot::TrackingManager *tracking, TRACKING_SHOP_CATEGORY category, int item, int count, int price, int cash); // 0x634fb8
void addShopEvent(glot::TrackingManager *tracking, int event, TRACKING_SHOP_CATEGORY category, int item, int count, int price, int cash); // 0x635060
void addFirstPurchaseEvent(glot::TrackingManager *tracking, int item, int count); // 0x635030

class WeaponShop {
    bool _Buy(WeaponItem *item, Player *player);
};

// Takes the price from the player and hands out the weapon, the ammunition or the consumable.
bool WeaponShop::_Buy(WeaponItem *item, Player *player)
{
    WeaponManager::getInstance()->getWeaponTypeFromMetatype(item->metatype);
    bool result = false;
    if (!item->isBought(player)) {
        const int cash = player->getCash();
        const int price = item->price;
        const int trackingId = item->trackingId;
        const bool canBuy = cash >= price || player->unknown_c0c;
        if (canBuy) {
            player->subCash(price);

            WeaponManager *const manager = WeaponManager::getInstance();
            WeaponInfos &infos = *player->weaponInfos;
            const int metatype = item->metatype;
            const int ammoType = item->ammoType;
            const int type = manager->getWeaponTypeFromMetatype(metatype);
            const int amount = item->amount;
            if (type != -1) {
                manager->addWeapon(infos, type, true);
                result = item->Buy(player, true);
                if (result) {
                    TRACKING_SHOP_CATEGORY category;
                    switch (item->metatype) {
                    case 174:
                    case 519:
                    case 398:
                        category = TRACKING_SHOP_CONSUMABLES;
                        break;
                    default:
                        category = TRACKING_SHOP_WEAPONS;
                        break;
                    }
                    addShopEvent(glot::TrackingManager::GetInstance(), 9175, category, trackingId, Player::s_player->purchaseCount + 1, price, Player::s_player->getCash());
                }
            } else if (ammoType != -1) {
                manager->addAmmo(ammoType, amount, infos);
                const int weaponType = manager->getWeaponTypeFromAmmoType(ammoType);
                if (weaponType != -1) {
                    Weapon *const weapon = manager->getWeaponInList(weaponType, infos);
                    if (weapon && !weapon->isLocked()) {
                        if (weapon->getMetatype() == 326 || weapon->getMetatype() == 268 || weapon->getMetatype() == 248)
                            player->addWeapon(weaponType, false);
                        else
                            player->addWeapon(weaponType, true);
                    }
                }
                addPurchaseEvent(glot::TrackingManager::GetInstance(), TRACKING_SHOP_AMMUNITIONS, trackingId, Player::s_player->purchaseCount + 1, price, Player::s_player->getCash());
                result = true;
            } else if (metatype == 17 || metatype == 19 || metatype == 18) {
                const int previousArmor = player->armor;
                const int previousPercentage = player->unknown_60c;
                player->setArmor(amount);
                player->unknown_60c = item->armorPercentage;
                addPurchaseEvent(glot::TrackingManager::GetInstance(), TRACKING_SHOP_WEAPONS, trackingId, Player::s_player->purchaseCount + 1, price, Player::s_player->getCash());
                const bool better = previousArmor == 0 || previousPercentage < player->unknown_60c;
                if (better)
                    addFirstPurchaseEvent(glot::TrackingManager::GetInstance(), trackingId, Player::s_player->purchaseCount + 1);
                result = true;
            } else if (metatype == 273) {
                player->healthItem->addOne();
                CHudManager::getInstance()->pokeHealthBar(false);
                addPurchaseEvent(glot::TrackingManager::GetInstance(), TRACKING_SHOP_WEAPONS, trackingId, Player::s_player->purchaseCount + 1, price, Player::s_player->getCash());
                if (player->healthItem->getAmount() == 1)
                    addFirstPurchaseEvent(glot::TrackingManager::GetInstance(), trackingId, Player::s_player->purchaseCount + 1);
                result = true;
            } else if (metatype == 53) {
                player->unknown_b58->addOne();
                addPurchaseEvent(glot::TrackingManager::GetInstance(), TRACKING_SHOP_CONSUMABLES, trackingId, Player::s_player->purchaseCount + 1, price, Player::s_player->getCash());
                if (player->unknown_b58->getAmount() == 1)
                    addFirstPurchaseEvent(glot::TrackingManager::GetInstance(), trackingId, Player::s_player->purchaseCount + 1);
                result = true;
            } else if (metatype == 181) {
                player->unknown_b60->addOne();
                addPurchaseEvent(glot::TrackingManager::GetInstance(), TRACKING_SHOP_CONSUMABLES, trackingId, Player::s_player->purchaseCount + 1, price, Player::s_player->getCash());
                if (player->unknown_b60->getAmount() == 1)
                    addFirstPurchaseEvent(glot::TrackingManager::GetInstance(), trackingId, Player::s_player->purchaseCount + 1);
                result = true;
            } else if (metatype == 522) {
                player->unknown_b5c->addOne();
                addPurchaseEvent(glot::TrackingManager::GetInstance(), TRACKING_SHOP_CONSUMABLES, trackingId, Player::s_player->purchaseCount + 1, price, Player::s_player->getCash());
                if (player->unknown_b5c->getAmount() == 1)
                    addFirstPurchaseEvent(glot::TrackingManager::GetInstance(), trackingId, Player::s_player->purchaseCount + 1);
                result = true;
            } else if (metatype == 336) {
                player->decode();
                ++player->unknown_b3c;
                player->encode();
                addPurchaseEvent(glot::TrackingManager::GetInstance(), TRACKING_SHOP_WEAPONS, trackingId, Player::s_player->purchaseCount + 1, price, Player::s_player->getCash());
                player->decode();
                if (player->unknown_b3c == 1)
                    addFirstPurchaseEvent(glot::TrackingManager::GetInstance(), trackingId, Player::s_player->purchaseCount + 1);
                result = true;
            } else if (metatype == 324) {
                Mission *const mission = StoryManager::getInstance()->getMission();
                addPurchaseEvent(glot::TrackingManager::GetInstance(), TRACKING_SHOP_MISSIONS, trackingId, Player::s_player->purchaseCount + 1, price, Player::s_player->getCash());
                mission->addOther(amount);
            }
        }
    }
    return result;
}
