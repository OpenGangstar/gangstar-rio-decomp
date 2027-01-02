// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// WeaponItem::Preview, apart from WeaponItem.cpp because it needs its own views of many classes.
// ShopItem's functions are declared here but defined in ShopItem's own file.
class WeaponInfos;

namespace glf {
class Console {
public:
    static void Println(const char *format, ...);
};
}

namespace glitch {
namespace core {
template <class T> struct vector3d {
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    vector3d(const vector3d &other) : X(other.X), Y(other.Y), Z(other.Z) {}
    vector3d operator+(const vector3d &other) const 
    {
        vector3d result(*this);
        result.X += other.X;
        result.Y += other.Y;
        result.Z += other.Z;
        return result;
    }

    T X, Y, Z;
};
}
}

typedef glitch::core::vector3d<float> Vector3;

// Unnamed slots keep the called virtual functions at their retail positions.
#define SLOT(n) virtual void unknownVirtual##n()

class SceneNode {
public:
    SLOT(00); SLOT(01); SLOT(02); SLOT(03); SLOT(04); SLOT(05); SLOT(06); SLOT(07); SLOT(08); SLOT(09); SLOT(10); SLOT(11); SLOT(12); SLOT(13); SLOT(14); SLOT(15); SLOT(16); SLOT(17); SLOT(18); SLOT(19); SLOT(20); SLOT(21); SLOT(22); SLOT(23); SLOT(24); SLOT(25); SLOT(26); SLOT(27); SLOT(28); SLOT(29); SLOT(30); SLOT(31); SLOT(32); SLOT(33); SLOT(34); SLOT(35); SLOT(36); SLOT(37);
    virtual void setScale(const Vector3 &scale);
};

class LevelObject {
public:
    SLOT(00); SLOT(01); SLOT(02); SLOT(03); SLOT(04); SLOT(05); SLOT(06); SLOT(07); SLOT(08); SLOT(09); SLOT(10); SLOT(11); SLOT(12); SLOT(13); SLOT(14); SLOT(15); SLOT(16); SLOT(17); SLOT(18); SLOT(19); SLOT(20); SLOT(21); SLOT(22); SLOT(23); SLOT(24); SLOT(25); SLOT(26);
    virtual Vector3 GetPosition() const;
    SLOT(27); SLOT(28); SLOT(29);
    virtual void SetPosition(const Vector3 &position);

    int unknown_04;
    unsigned int flags;
    unsigned char unknown_0c[24];
    SceneNode *node;
    unsigned char unknown_28[40];
    int metatype;
};

class Item : public LevelObject {
public:
    void show();
    void removeGlow();
};

class GameObjectManager {
public:
    Item *CreateGameObjectFromMetatype(int metatype);
    void Add(LevelObject *object, int unknown);
    LevelObject *GetGameObjectByName(const char *name, bool unknown) const;

    static GameObjectManager sGom;
};

struct Rtti {
    const char *name; // Name inferred.
    const Rtti *parent;
};

class StateBase {
public:
    virtual ~StateBase();
    virtual const Rtti &GetRtti() const;

    bool isKindOf(const Rtti &wanted) const
    {
        for (const Rtti *type = &GetRtti(); type; type = type->parent) {
            if (type == &wanted)
                return true;
        }
        return false;
    }
};

class GSWeaponShopMenu : public StateBase {
public:
    void clearSelectedItem();
    void setSelectedItem(Item *item);
    Item *getSelectedItem() const { return selectedItem; }

    static Rtti sRtti;

private:
    Item *selectedItem;
};

class StateMachine {
public:
    static StateMachine *getInstance();
    template <class T> T *getState()
    {
        StateBase *state = size() ? last[-1] : 0;
        return state && state->isKindOf(T::sRtti) ? static_cast<T *>(state) : 0;
    }

private:
    unsigned int size() const { return last - first; }

    int unknown_00[4];
    StateBase **first;
    StateBase **last;
};

Vector3 getShopModelOffsetForUpdate3(int metatype);

// Only the virtual function that this file calls is named.
class Player {
public:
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
    int getMetatypeFromAmmoType(int type);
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
    virtual bool isFull(Player *player) const;
    virtual void Full(Player *player);
    virtual void NotFull(Player *player);

private:
    enum { NO_WEAPON = -1 };

    int ammoType;
    int armorPercentage; // Name inferred.
    int amount; // Name inferred.
    bool full;
    int metatype;
    int requiredItem; // Name inferred.
};

// The model that stands for a weapon type in the shop, or -1.
static inline int getShopModel(int wanted)
{
    int model;
    switch (wanted) {
    case 1:
        model = 4;
        break;
    case 2:
        model = 3;
        break;
    case 8:
        model = 9;
        break;
    case 15:
        model = 16;
        break;
    case 17:
        model = 17;
        break;
    case 19:
        model = 19;
        break;
    case 273:
        model = 273;
        break;
    case 324:
        model = 324;
        break;
    case 336:
        model = 336;
        break;
    case 18:
        model = 18;
        break;
    case 51:
        model = 52;
        break;
    case 53:
        model = 53;
        break;
    case 80:
        model = 81;
        break;
    case 174:
        model = 175;
        break;
    case 176:
        model = 179;
        break;
    case 177:
        model = 178;
        break;
    case 181:
        model = 181;
        break;
    case 194:
        model = 195;
        break;
    case 196:
        model = 199;
        break;
    case 197:
        model = 198;
        break;
    case 200:
    case 401:
        model = 201;
        break;
    case 202:
        model = 205;
        break;
    case 203:
        model = 204;
        break;
    case 245:
        model = 246;
        break;
    case 248:
        model = 249;
        break;
    case 268:
        model = 269;
        break;
    case 294:
        model = 295;
        break;
    case 301:
        model = 302;
        break;
    case 309:
        model = 310;
        break;
    case 321:
        model = 322;
        break;
    case 326:
        model = 327;
        break;
    case 333:
        model = 334;
        break;
    case 379:
        model = 382;
        break;
    case 380:
        model = 381;
        break;
    case 398:
        model = 399;
        break;
    case 410:
        model = 411;
        break;
    case 416:
        model = 418;
        break;
    case 506:
        model = 509;
        break;
    case 507:
        model = 508;
        break;
    case 519:
        model = 520;
        break;
    case 522:
        model = 522;
        break;
    default:
        glf::Console::Println("WeaponShopState: can't create Item -> wrong itemType\n");
        return -1;
    }
    return model;
}

// Shows the model of the weapon in the shop, or the replacement of a locked one.
void WeaponItem::Preview(Player *)
{
    int wanted = metatype;
    if (ammoType != NO_WEAPON)
        wanted = WeaponManager::getInstance()->getMetatypeFromAmmoType(ammoType);
    const int model = getShopModel(wanted);
    if (model == -1)
        return;
    GSWeaponShopMenu *menu = StateMachine::getInstance()->getState<GSWeaponShopMenu>();
    if (menu->getSelectedItem() && menu->getSelectedItem()->metatype == model)
        return;
    int shown = model;
    if (hasLockedDescription && locked && lockedMetatype != -1)
        shown = lockedMetatype;
    Item *item = GameObjectManager::sGom.CreateGameObjectFromMetatype(shown);
    item->flags = (item->flags & ~137) | 128;
    GameObjectManager::sGom.Add(item, 1);
    Vector3 position = GameObjectManager::sGom.GetGameObjectByName("Angel_copy", false)->GetPosition()
        + getShopModelOffsetForUpdate3(shown);
    position.Z += 100.0f;
    item->SetPosition(position);
    item->show();
    item->removeGlow();
    if (item->node) {
        const float scale = previewScale / 100.0f;
        item->node->setScale(Vector3(scale, scale, scale));
    }
    menu->clearSelectedItem();
    menu->setSelectedItem(item);
}
