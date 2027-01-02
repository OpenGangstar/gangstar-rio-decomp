// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// ShopItem's functions are declared here but defined in ShopItem's own file.
class WeaponInfos;

// Only the virtual function that this file calls is named.
class Player {
public:
#define SLOT(n) virtual void unknownVirtual##n()
    SLOT(00); SLOT(01); SLOT(02); SLOT(03); SLOT(04); SLOT(05); SLOT(06); SLOT(07); SLOT(08); SLOT(09);
    SLOT(10); SLOT(11); SLOT(12); SLOT(13); SLOT(14); SLOT(15); SLOT(16); SLOT(17); SLOT(18); SLOT(19);
    SLOT(20); SLOT(21); SLOT(22); SLOT(23); SLOT(24); SLOT(25); SLOT(26); SLOT(27); SLOT(28); SLOT(29);
    SLOT(30); SLOT(31); SLOT(32); SLOT(33); SLOT(34); SLOT(35); SLOT(36); SLOT(37); SLOT(38); SLOT(39);
    SLOT(40); SLOT(41); SLOT(42); SLOT(43); SLOT(44); SLOT(45); SLOT(46); SLOT(47); SLOT(48); SLOT(49);
    SLOT(50); SLOT(51); SLOT(52); SLOT(53); SLOT(54); SLOT(55); SLOT(56); SLOT(57); SLOT(58); SLOT(59);
    SLOT(60); SLOT(61); SLOT(62); SLOT(63); SLOT(64); SLOT(65); SLOT(66); SLOT(67); SLOT(68); SLOT(69);
    SLOT(70); SLOT(71);
#undef SLOT
    virtual void setWeapon(int type);

    int getNextWeaponType(int type);
    int getPrevWeaponType(int type);

    unsigned char unknown_004[1788];
    WeaponInfos *weaponInfos;
};

class Weapon {
public:
    bool isGrenade() const;
};

class WeaponManager {
public:
    static WeaponManager *getInstance();
    void lockWeapon(int type, WeaponInfos &infos);
    void setAmmo(int type, int count, WeaponInfos &infos);
    Weapon *getWeaponInList(int type, WeaponInfos &infos);
    int getWeaponTypeFromMetatype(int metatype);
};

namespace Structs {
struct ShopItem {
    int ammoType; // The name is a guess.
    unsigned char unknown_04[20];
    int unknown_18;
    unsigned char unknown_1c[12];
    int unknown_28;
    unsigned char unknown_2c[12];
    int metatype;
    unsigned char unknown_3c[8];
    int unknown_44;
};
}

class ShopItem {
public:
    ShopItem(Structs::ShopItem *data, int index);

    virtual bool isBought(Player *player) const;
    virtual bool Buy(Player *player, bool unknown);
    virtual void ThrowOut(Player *player);
    virtual bool isLocked(Player *player) const;
    virtual void Lock(Player *player);
    virtual void Unlock(Player *player);
    virtual bool isEquipped(Player *player) const;
    virtual void Equip(Player *player);
    virtual void Unequip(Player *player);
    virtual bool isNew(Player *player) const;
    virtual void New(Player *player);
    virtual void Old(Player *player);
    virtual void Preview(Player *player);
    virtual void ClearPreview(Player *player);

protected:
    int nameId;
    int price;
    int index;
    bool bought;
    bool locked;
    bool equipped;
    bool isNewItem;
    int iconId; // Name inferred.
    int trackingId; // Name inferred.
    int metatype; // Name inferred.
    int descriptionId;
    int previewScale; // Name inferred.
    bool hasLockedDescription;
    int lockedMetatype; // Name inferred.
    int lockedPreviewScale; // Name inferred.
    int lockedDescriptionId;
};

// A weapon, or the ammunition of one, that a shop sells.
class WeaponItem : public ShopItem {
public:
    WeaponItem(Structs::ShopItem *data, int index);

    virtual bool Buy(Player *player, bool unknown);
    virtual void ThrowOut(Player *player);
    virtual void Lock(Player *player);
    virtual void Unlock(Player *player);
    virtual bool isEquipped(Player *player) const;
    virtual void Equip(Player *player);
    virtual void Unequip(Player *player);
    virtual void Preview(Player *player);
    virtual bool isFull(Player *) const { return full; }
    virtual void Full(Player *) { full = true; }
    virtual void NotFull(Player *) { full = false; }

private:
    enum { NO_WEAPON = -1 };

    int ammoType;
    int armorPercentage; // Name inferred.
    int amount; // Name inferred.
    bool full;
    int metatype;
    int requiredItem; // Name inferred.
};

WeaponItem::WeaponItem(Structs::ShopItem *data, int index)
    : ShopItem(data, index), ammoType(data->ammoType), armorPercentage(data->unknown_18), amount(data->unknown_44),
      full(false), metatype(data->metatype), requiredItem(data->unknown_28)
{
}

bool WeaponItem::isEquipped(Player *player) const
{
    const int type = WeaponManager::getInstance()->getWeaponTypeFromMetatype(metatype);
    return type == player->getPrevWeaponType(player->getNextWeaponType(type));
}

void WeaponItem::Equip(Player *player)
{
    if (!bought)
        return;
    WeaponManager *manager = WeaponManager::getInstance();
    const int type = manager->getWeaponTypeFromMetatype(metatype);
    if (type == NO_WEAPON || !manager->getWeaponInList(type, *player->weaponInfos))
        return;
    if (!manager->getWeaponInList(type, *player->weaponInfos)->isGrenade())
        player->setWeapon(type);
}

void WeaponItem::Lock(Player *)
{
    locked = true;
}

void WeaponItem::Unlock(Player *)
{
    locked = false;
}

void WeaponItem::Unequip(Player *player)
{
    equipped = false;
    player->setWeapon(1);
}

void WeaponItem::ThrowOut(Player *player)
{
    bought = false;
    WeaponManager *manager = WeaponManager::getInstance();
    const int type = manager->getWeaponTypeFromMetatype(metatype);
    if (type != NO_WEAPON)
        manager->lockWeapon(type, *player->weaponInfos);
    else if (ammoType != NO_WEAPON)
        manager->setAmmo(ammoType, 0, *player->weaponInfos);
}

bool WeaponItem::Buy(Player *, bool)
{
    bought = true;
    return true;
}
