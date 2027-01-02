// FLAGS: -O3 -fno-strict-aliasing -fsigned-char

typedef unsigned int size_t;

extern "C" {
int memcmp(const void *left, const void *right, size_t size);
size_t strlen(const char *text);
}

void CustomFree(void *memory, int hint);

namespace __gnu_cxx {
int __exchange_and_add(volatile int *value, int amount);
void __atomic_add(volatile int *value, int amount);
}

template <class T> class GameAllocator {
public:
    GameAllocator() {}
    ~GameAllocator() {}

    void deallocate(T *elements, size_t) { CustomFree(elements, 0); }
};

namespace std {

template <class T> inline const T &min(const T &left, const T &right)
{
    if (right < left)
        return right;
    return left;
}

template <class T> struct char_traits {
    static size_t length(const T *text) { return strlen(text); }
    static int compare(const T *left, const T *right, size_t size) { return memcmp(left, right, size); }
};

template <class T, class Traits, class Allocator> class basic_string {
public:
    basic_string() : data((T *)(&_Rep::_S_empty_rep() + 1)) {}
    basic_string(const basic_string &other) : data(other.rep()->_M_grab()) {}
    basic_string(const T *text, const Allocator &allocator = Allocator());
    ~basic_string() { rep()->_M_dispose(Allocator()); }

    const T *c_str() const { return data; }
    size_t size() const { return rep()->length; }
    int compare(const basic_string &other) const
    {
        const size_t length = size();
        const size_t otherLength = other.size();
        const size_t common = min(length, otherLength);
        int result = Traits::compare(data, other.data, common);
        if (!result)
            result = length - otherLength;
        return result;
    }
    int compare(const T *text) const
    {
        const size_t length = size();
        const size_t otherLength = Traits::length(text);
        const size_t common = min(length, otherLength);
        int result = Traits::compare(data, text, common);
        if (!result)
            result = length - otherLength;
        return result;
    }

private:
    struct _Rep {
        static size_t _S_empty_rep_storage[];
        static _Rep &_S_empty_rep() { return *(_Rep *)_S_empty_rep_storage; }

        T *_M_clone(const Allocator &allocator, size_t extra);
        T *_M_refdata() { return (T *)(this + 1); }
        T *_M_refcopy()
        {
            if (__builtin_expect(this != &_S_empty_rep(), false))
                __gnu_cxx::__atomic_add(&references, 1);
            return _M_refdata();
        }
        T *_M_grab() { return references >= 0 ? _M_refcopy() : _M_clone(Allocator(), 0); }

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

template <class T, class Traits, class Allocator>
inline bool operator==(const basic_string<T, Traits, Allocator> &left, const T *right)
{
    return left.compare(right) == 0;
}

template <class T, class Traits, class Allocator>
inline bool operator==(const basic_string<T, Traits, Allocator> &left, const basic_string<T, Traits, Allocator> &right)
{
    return left.compare(right) == 0;
}

template <class T> inline void _Destroy(T *first, T *last)
{
    for (; first != last; ++first)
        first->~T();
}

template <class T, class Allocator> class _Vector_base {
public:
    _Vector_base() : m_first(0), m_last(0), m_end(0) {}
    ~_Vector_base() { _M_deallocate(m_first, m_end - m_first); }

    void _M_deallocate(T *elements, size_t count)
    {
        if (elements)
            m_allocator().deallocate(elements, count);
    }

protected:
    Allocator m_allocator() const { return Allocator(); }

    T *m_first;
    T *m_last;
    T *m_end;
};

template <class T, class Allocator> class vector : protected _Vector_base<T, Allocator> {
public:
    class iterator {
    public:
        explicit iterator(T *element) : m_element(element) {}

        T &operator*() const { return *m_element; }
        T *operator->() const { return m_element; }
        iterator &operator++() { ++m_element; return *this; }
        bool operator!=(const iterator &other) const { return m_element != other.m_element; }

    private:
        T *m_element;
    };

    ~vector() { _Destroy(this->m_first, this->m_last); }

    iterator begin() { return iterator(this->m_first); }
    iterator end() { return iterator(this->m_last); }
    size_t size() const { return this->m_last - this->m_first; }
    bool empty() const { return this->m_first == this->m_last; }
    T &back() { return *(this->m_last - 1); }
    void push_back(const T &value);
};

}

typedef std::basic_string<char, std::char_traits<char>, GameAllocator<char> > GameString;

namespace glf {
struct Console {
    static void Println(const char *format, ...);
};
}

class StringManager {
public:
    const char *getString(int id) const;
};

class Application {
public:
    static Application *s_application;

    unsigned char unknown_00000[97000];
    StringManager *stringManager;
};

class SaveGame {
public:
    static bool s_isLoadingSaveGame;
};

class Player {
public:
    static Player *s_player;

    int getCash();
    void resetConsumables();

    virtual void unknown_v000(); virtual void unknown_v004(); virtual void unknown_v008();
    virtual void unknown_v00c(); virtual void unknown_v010(); virtual void unknown_v014();
    virtual void unknown_v018(); virtual void unknown_v01c(); virtual void unknown_v020();
    virtual void unknown_v024(); virtual void unknown_v028(); virtual void unknown_v02c();
    virtual void unknown_v030(); virtual void unknown_v034(); virtual void unknown_v038();
    virtual void unknown_v03c(); virtual void unknown_v040(); virtual void unknown_v044();
    virtual void unknown_v048(); virtual void unknown_v04c(); virtual void unknown_v050();
    virtual void unknown_v054(); virtual void unknown_v058(); virtual void unknown_v05c();
    virtual void unknown_v060(); virtual void unknown_v064(); virtual void unknown_v068();
    virtual void unknown_v06c(); virtual void unknown_v070(); virtual void unknown_v074();
    virtual void unknown_v078(); virtual void unknown_v07c(); virtual void unknown_v080();
    virtual void unknown_v084(); virtual void unknown_v088(); virtual void unknown_v08c();
    virtual void unknown_v090(); virtual void unknown_v094(); virtual void unknown_v098();
    virtual void unknown_v09c(); virtual void unknown_v0a0(); virtual void unknown_v0a4();
    virtual void unknown_v0a8(); virtual void unknown_v0ac(); virtual void unknown_v0b0();
    virtual void unknown_v0b4(); virtual void unknown_v0b8(); virtual void unknown_v0bc();
    virtual void unknown_v0c0(); virtual void unknown_v0c4(); virtual void unknown_v0c8();
    virtual void unknown_v0cc(); virtual void unknown_v0d0(); virtual void unknown_v0d4();
    virtual void unknown_v0d8(); virtual void unknown_v0dc(); virtual void unknown_v0e0();
    virtual void unknown_v0e4(); virtual void unknown_v0e8(); virtual void unknown_v0ec();
    virtual void unknown_v0f0(); virtual void unknown_v0f4(); virtual void unknown_v0f8();
    virtual void unknown_v0fc(); virtual void unknown_v100(); virtual void unknown_v104();
    virtual void unknown_v108(); virtual void unknown_v10c(); virtual void unknown_v110();
    virtual void unknown_v114(); virtual void unknown_v118(); virtual void unknown_v11c();
    virtual void setWeapon(int type);

    unsigned char unknown_004[3080];
    bool m_isRichAsCroesus;
};

// The virtual functions follow ShopItem.cpp; member names are inferred.
class ShopItem {
public:
    virtual bool isBought(Player *player) const;
    virtual bool Buy(Player *player, bool pay);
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

    int getNameId() const { return m_nameId; }
    int getIndex() const { return m_index; }

    int m_nameId;
    int m_price;
    int m_index;
    unsigned char unknown_10[40];
};

class WeaponItem : public ShopItem {
public:
    ~WeaponItem() {}
    virtual bool isBought(Player *player) const;

private:
    unsigned char unknown_38[24];
};

class CustomItem : public ShopItem {
public:
    ~CustomItem() {}
    int GetBodyPart();
    virtual bool isBought(Player *player) const;

private:
    unsigned char unknown_38[24];
};

class CarRentalItem : public ShopItem {
public:
    ~CarRentalItem() {}
    virtual bool isBought(Player *player) const;

    GameString getCategory() const { return m_category; }

private:
    GameString m_category;
};

typedef std::vector<WeaponItem, GameAllocator<WeaponItem> > WeaponItemList;
typedef std::vector<CustomItem, GameAllocator<CustomItem> > CustomItemList;
typedef std::vector<CarRentalItem, GameAllocator<CarRentalItem> > CarRentalItemList;

namespace std {
template <> vector<CustomItem, GameAllocator<CustomItem> >::~vector();
}

class RTTI {
public:
    const char *name;
    const RTTI *parent;
};

class GameState {
public:
    virtual void unknown_v000(); virtual void unknown_v004();
    virtual const RTTI *GetRtti() const;
};

template <class T> inline T *rtti_cast(GameState *state)
{
    if (state) {
        for (const RTTI *type = state->GetRtti(); type; type = type->parent) {
            if (type == &T::sRtti)
                return static_cast<T *>(state);
        }
    }
    return 0;
}

class StateMachine {
public:
    static StateMachine *getInstance();

    GameState *getCurrentState() { return m_states.size() ? m_states.back() : 0; }

private:
    unsigned char unknown_00[16];
    std::vector<GameState *, GameAllocator<GameState *> > m_states;
};

// The stock of the open car shop; layout inferred from its use.
struct CarRentalShop {
    unsigned char unknown_00[12];
    std::vector<CarRentalItem *, GameAllocator<CarRentalItem *> > vehicles;
};

class GSCarRentalMenu : public GameState {
public:
    static RTTI sRtti;

    CarRentalShop *m_shop;
};

// Member names are inferred from their use.
class ShopItemManager {
public:
    enum BodyPart {
        BODY_PART_WEAPON = 3
    };

    ShopItemManager();
    ~ShopItemManager();
    ShopItem *getShopItem(int item);
    ShopItem *getShopItem(const GameString &item);
    ShopItem *getShopItemByName(int item);
    WeaponItem *getWeaponItem(int item);
    WeaponItem *getWeaponItem(const GameString &item);
    WeaponItem *getWeaponItemByName(int nameId);
    CustomItem *getCustomItem(int item);
    CustomItem *getCustomItem(const GameString &item);
    CustomItem *getCustomItemByName(int nameId);
    CarRentalItem *getCarRentalItem(int item);
    CarRentalItem *getCarRentalItem(const GameString &item);
    CarRentalItem *getCarRentalItemByName(int nameId);
    void Preview(int item, Player *player);
    void PreviewByName(int item, Player *player);
    void ClearPreview(int item);
    bool Buy(int item, Player *player);
    bool Buy(const GameString &item, Player *player);
    bool BuyByName(int item, Player *player);
    bool IsBought(int item, Player *player);
    bool IsBought(const GameString &item, Player *player);
    bool IsBoughtByName(int item, Player *player);
    void ThrowOut(int item, Player *player);
    void ThrowOut(const GameString &item, Player *player);
    void ThrowOutByName(int item, Player *player);
    void ThrowOut(CustomItemList &items, Player *player);
    void ThrowOut(WeaponItemList &items, Player *player);
    void ThrowOut(CarRentalItemList &items, Player *player);
    void ThrowOutAllShopItems();
    void Equip(int item, Player *player);
    void EquipByName(int item, Player *player);
    void Lock(int item, Player *player);
    void Lock(const GameString &item, Player *player);
    void LockByName(int item, Player *player);
    void LockAllShopItems();
    void Lock(CustomItemList &items, Player *player);
    void Lock(WeaponItemList &items, Player *player);
    void Lock(CarRentalItemList &items, Player *player);
    void Unlock(int item, bool keepNew, Player *player);
    void Unlock(const GameString &item, bool keepNew, Player *player);
    void UnlockByName(int item, bool keepNew, Player *player);
    bool IsLocked(int item, Player *player);
    bool IsLocked(const GameString &item, Player *player);
    bool IsLockedByName(int item, Player *player);
    void Unequip(CustomItemList &items, Player *player);
    void Unequip(WeaponItemList &items, Player *player);
    void Unequip(CarRentalItemList &items, Player *player);
    void Unequip(BodyPart part);
    void UnequipAllShopItems();
    void Old(int item, Player *player);
    void OldByName(int item, Player *player);
    int getBodyPart(int item);
    int getBodyPart(const GameString &item);
    int getBodyPartByName(int item);
    void UnlockAllWeapons();
    void UnlockAllCloths();
    void BuyAllWeapons();
    void BuyAllCloths();
    int getName(int item);
    CarRentalItem *GetRentedCar();
    CarRentalItem *GetRentedBoat();
    CarRentalItem *GetRentedAir();
    void GetVehicleWithCategory(std::vector<CarRentalItem *, GameAllocator<CarRentalItem *> > &items, const GameString &category);
    void GetAllOwnedVehicles(std::vector<CarRentalItem *, GameAllocator<CarRentalItem *> > &items);
    bool GetCurrentlyEquippedVehicle(int *id);
    void GetAllOwnedClothes(std::vector<CustomItem *, GameAllocator<CustomItem *> > &items);
    void MarkNewItemsUpdate3();
    void Load(const GameString &fileName);

private:
    WeaponItemList m_weapons;
    WeaponItemList m_ammunitions;
    CustomItemList m_customs1;
    CustomItemList m_customs2;
    CustomItemList m_customs3;
    CarRentalItemList m_vehicles;
    GameString m_airCategory;
    GameString m_boatCategory;
    GameString m_carCategory;
    GameString m_string54;
    GameString m_string58;
    GameString m_string5c;
};

ShopItemManager::ShopItemManager()
{
    Load("./ShopItems.gmap");
}

ShopItemManager::~ShopItemManager()
{
}

ShopItem *ShopItemManager::getShopItem(int item)
{
    ShopItem *shopItem = getWeaponItem(item);
    if (shopItem)
        return shopItem;
    shopItem = getCustomItem(item);
    if (shopItem)
        return shopItem;
    return getCarRentalItem(item);
}

ShopItem *ShopItemManager::getShopItem(const GameString &item)
{
    ShopItem *shopItem = getWeaponItem(item);
    if (shopItem)
        return shopItem;
    shopItem = getCustomItem(item);
    if (shopItem)
        return shopItem;
    return getCarRentalItem(item);
}

ShopItem *ShopItemManager::getShopItemByName(int item)
{
    ShopItem *shopItem = getWeaponItemByName(item);
    if (shopItem)
        return shopItem;
    shopItem = getCustomItemByName(item);
    if (shopItem)
        return shopItem;
    return getCarRentalItemByName(item);
}

WeaponItem *ShopItemManager::getWeaponItem(int item)
{
    WeaponItemList::iterator it = m_weapons.begin();
    for (; it != m_weapons.end(); ++it) {
        if (it->getIndex() == item)
            return &*it;
    }
    it = m_ammunitions.begin();
    for (; it != m_ammunitions.end(); ++it) {
        if (it->getIndex() == item)
            return &*it;
    }
    return 0;
}

WeaponItem *ShopItemManager::getWeaponItem(const GameString &item)
{
    const StringManager *strings = Application::s_application->stringManager;
    WeaponItemList::iterator it = m_weapons.begin();
    for (; it != m_weapons.end(); ++it) {
        if (!item.compare(strings->getString(it->m_nameId)))
            return &*it;
    }
    it = m_ammunitions.begin();
    for (; it != m_ammunitions.end(); ++it) {
        if (!item.compare(strings->getString(it->m_nameId)))
            return &*it;
    }
    return 0;
}

WeaponItem *ShopItemManager::getWeaponItemByName(int nameId)
{
    WeaponItemList::iterator it = m_weapons.begin();
    for (; it != m_weapons.end(); ++it) {
        if (it->getNameId() == nameId)
            return &*it;
    }
    it = m_ammunitions.begin();
    for (; it != m_ammunitions.end(); ++it) {
        if (it->getNameId() == nameId)
            return &*it;
    }
    return 0;
}

CustomItem *ShopItemManager::getCustomItem(int item)
{
    CustomItemList::iterator it = m_customs1.begin();
    for (; it != m_customs1.end(); ++it) {
        if (it->getIndex() == item)
            return &*it;
    }
    it = m_customs2.begin();
    for (; it != m_customs2.end(); ++it) {
        if (it->getIndex() == item)
            return &*it;
    }
    it = m_customs3.begin();
    for (; it != m_customs3.end(); ++it) {
        if (it->getIndex() == item)
            return &*it;
    }
    return 0;
}

CustomItem *ShopItemManager::getCustomItem(const GameString &item)
{
    const StringManager *strings = Application::s_application->stringManager;
    CustomItemList::iterator it = m_customs1.begin();
    for (; it != m_customs1.end(); ++it) {
        if (item == strings->getString(it->m_nameId))
            return &*it;
    }
    it = m_customs2.begin();
    for (; it != m_customs2.end(); ++it) {
        if (item == strings->getString(it->m_nameId))
            return &*it;
    }
    it = m_customs3.begin();
    for (; it != m_customs3.end(); ++it) {
        if (item == strings->getString(it->m_nameId))
            return &*it;
    }
    return 0;
}

CustomItem *ShopItemManager::getCustomItemByName(int nameId)
{
    CustomItemList::iterator it = m_customs1.begin();
    for (; it != m_customs1.end(); ++it) {
        if (it->getNameId() == nameId)
            return &*it;
    }
    it = m_customs2.begin();
    for (; it != m_customs2.end(); ++it) {
        if (it->getNameId() == nameId)
            return &*it;
    }
    it = m_customs3.begin();
    for (; it != m_customs3.end(); ++it) {
        if (it->getNameId() == nameId)
            return &*it;
    }
    return 0;
}

CarRentalItem *ShopItemManager::getCarRentalItem(int item)
{
    CarRentalItemList::iterator it = m_vehicles.begin();
    for (; it != m_vehicles.end(); ++it) {
        if (it->getIndex() == item)
            return &*it;
    }
    return 0;
}

CarRentalItem *ShopItemManager::getCarRentalItem(const GameString &item)
{
    const StringManager *strings = Application::s_application->stringManager;
    CarRentalItemList::iterator it = m_vehicles.begin();
    for (; it != m_vehicles.end(); ++it) {
        if (item == strings->getString(it->m_nameId))
            return &*it;
    }
    return 0;
}

CarRentalItem *ShopItemManager::getCarRentalItemByName(int nameId)
{
    CarRentalItemList::iterator it = m_vehicles.begin();
    for (; it != m_vehicles.end(); ++it) {
        if (it->getNameId() == nameId)
            return &*it;
    }
    return 0;
}

void ShopItemManager::Preview(int item, Player *player)
{
    getShopItem(item)->Preview(player);
}

void ShopItemManager::PreviewByName(int item, Player *player)
{
    getShopItemByName(item)->Preview(player);
}

void ShopItemManager::ClearPreview(int item)
{
    getShopItem(item)->ClearPreview(0);
}

bool ShopItemManager::Buy(int item, Player *player)
{
    if (!player)
        player = Player::s_player;
    ShopItem *shopItem = getShopItem(item);
    if (shopItem && (player->getCash() >= shopItem->m_price || player->m_isRichAsCroesus || shopItem->isBought(player)))
        return shopItem->Buy(player, true);
    return false;
}

bool ShopItemManager::Buy(const GameString &item, Player *player)
{
    if (!player)
        player = Player::s_player;
    ShopItem *shopItem = getShopItem(item);
    if (shopItem && (player->getCash() >= shopItem->m_price || player->m_isRichAsCroesus || SaveGame::s_isLoadingSaveGame))
        return shopItem->Buy(player, true);
    return false;
}

bool ShopItemManager::BuyByName(int item, Player *player)
{
    if (!player)
        player = Player::s_player;
    ShopItem *shopItem = getShopItemByName(item);
    if (shopItem && (player->getCash() >= shopItem->m_price || player->m_isRichAsCroesus || SaveGame::s_isLoadingSaveGame))
        return shopItem->Buy(player, true);
    return false;
}

bool ShopItemManager::IsBought(int item, Player *player)
{
    if (!player)
        player = Player::s_player;
    ShopItem *shopItem = getShopItem(item);
    if (shopItem)
        return shopItem->isBought(player);
    glf::Console::Println("ShopItemManager::IsBought(), the item %d does not exist.\n", item);
    return false;
}

bool ShopItemManager::IsBought(const GameString &item, Player *player)
{
    if (!player)
        player = Player::s_player;
    ShopItem *shopItem = getShopItem(item);
    if (shopItem)
        return shopItem->isBought(player);
    glf::Console::Println("ShopItemManager::IsBought(), the item %s does not exist.\n", item.c_str());
    return false;
}

bool ShopItemManager::IsBoughtByName(int item, Player *player)
{
    if (!player)
        player = Player::s_player;
    ShopItem *shopItem = getShopItemByName(item);
    if (shopItem)
        return shopItem->isBought(player);
    glf::Console::Println("ShopItemManager::IsBoughtByName(), the item %d does not exist.\n", item);
    return false;
}

void ShopItemManager::ThrowOut(int item, Player *player)
{
    if (!player)
        player = Player::s_player;
    ShopItem *shopItem = getShopItem(item);
    if (shopItem) {
        shopItem->ThrowOut(player);
    }
}

void ShopItemManager::ThrowOut(const GameString &item, Player *player)
{
    if (!player)
        player = Player::s_player;
    ShopItem *shopItem = getShopItem(item);
    if (shopItem) {
        shopItem->ThrowOut(player);
    }
}

void ShopItemManager::ThrowOutByName(int item, Player *player)
{
    if (!player)
        player = Player::s_player;
    ShopItem *shopItem = getShopItemByName(item);
    if (shopItem) {
        shopItem->ThrowOut(player);
    }
}

void ShopItemManager::ThrowOut(CustomItemList &items, Player *player)
{
    if (!player)
        player = Player::s_player;
    for (CustomItemList::iterator it = items.begin(); it != items.end(); ++it)
        it->ThrowOut(player);
}

void ShopItemManager::ThrowOut(WeaponItemList &items, Player *player)
{
    if (!player)
        player = Player::s_player;
    for (WeaponItemList::iterator it = items.begin(); it != items.end(); ++it)
        it->ThrowOut(player);
}

void ShopItemManager::ThrowOut(CarRentalItemList &items, Player *player)
{
    if (!player)
        player = Player::s_player;
    for (CarRentalItemList::iterator it = items.begin(); it != items.end(); ++it)
        it->ThrowOut(player);
}

void ShopItemManager::ThrowOutAllShopItems()
{
    Player *player = Player::s_player;
    player->resetConsumables();
    ThrowOut(m_weapons, player);
    ThrowOut(m_ammunitions, player);
    ThrowOut(m_customs1, player);
    ThrowOut(m_customs2, player);
    ThrowOut(m_customs3, player);
    ThrowOut(m_vehicles, player);
}

void ShopItemManager::Equip(int item, Player *player)
{
    if (!player)
        player = Player::s_player;
    getShopItem(item)->Equip(player);
}

void ShopItemManager::EquipByName(int item, Player *player)
{
    if (!player)
        player = Player::s_player;
    getShopItemByName(item)->Equip(player);
}

void ShopItemManager::Lock(int item, Player *player)
{
    if (!player)
        player = Player::s_player;
    ShopItem *shopItem = getShopItem(item);
    if (shopItem) {
        shopItem->Lock(player);
    }
}

void ShopItemManager::Lock(const GameString &item, Player *player)
{
    if (!player)
        player = Player::s_player;
    ShopItem *shopItem = getShopItem(item);
    if (shopItem) {
        shopItem->Lock(player);
    }
}

void ShopItemManager::LockByName(int item, Player *player)
{
    if (!player)
        player = Player::s_player;
    ShopItem *shopItem = getShopItemByName(item);
    if (shopItem) {
        shopItem->Lock(player);
    }
}

void ShopItemManager::LockAllShopItems()
{
    Player *player = Player::s_player;
    Lock(m_weapons, player);
    Lock(m_ammunitions, player);
    Lock(m_customs1, player);
    Lock(m_customs2, player);
    Lock(m_customs3, player);
    Lock(m_vehicles, player);
}

void ShopItemManager::Lock(CustomItemList &items, Player *player)
{
    for (CustomItemList::iterator it = items.begin(); it != items.end(); ++it)
        it->Lock(player);
}

void ShopItemManager::Lock(WeaponItemList &items, Player *player)
{
    for (WeaponItemList::iterator it = items.begin(); it != items.end(); ++it)
        it->Lock(player);
}

void ShopItemManager::Lock(CarRentalItemList &items, Player *player)
{
    for (CarRentalItemList::iterator it = items.begin(); it != items.end(); ++it)
        it->Lock(player);
}

void ShopItemManager::Unlock(int item, bool keepNew, Player *player)
{
    if (!player)
        player = Player::s_player;
    ShopItem *shopItem = getShopItem(item);
    if (shopItem) {
        shopItem->Unlock(player);
        if (!keepNew)
            shopItem->Old(0);
    }
}

void ShopItemManager::Unlock(const GameString &item, bool keepNew, Player *player)
{
    if (!player)
        player = Player::s_player;
    ShopItem *shopItem = getShopItem(item);
    if (shopItem) {
        shopItem->Unlock(player);
        if (!keepNew)
            shopItem->Old(0);
    }
}

void ShopItemManager::UnlockByName(int item, bool keepNew, Player *player)
{
    if (!player)
        player = Player::s_player;
    ShopItem *shopItem = getShopItemByName(item);
    if (shopItem) {
        shopItem->Unlock(player);
        if (!keepNew)
            shopItem->Old(0);
    }
}

bool ShopItemManager::IsLocked(int item, Player *player)
{
    if (!player)
        player = Player::s_player;
    ShopItem *shopItem = getShopItem(item);
    if (shopItem)
        return shopItem->isLocked(player);
    glf::Console::Println("ShopItemManager::IsLocked(), the item %d does not exist.\n", item);
    return false;
}

bool ShopItemManager::IsLocked(const GameString &item, Player *player)
{
    if (!player)
        player = Player::s_player;
    ShopItem *shopItem = getShopItem(item);
    if (shopItem)
        return shopItem->isLocked(player);
    glf::Console::Println("ShopItemManager::IsLocked(), the item %s does not exist.\n", item.c_str());
    return false;
}

bool ShopItemManager::IsLockedByName(int item, Player *player)
{
    if (!player)
        player = Player::s_player;
    ShopItem *shopItem = getShopItemByName(item);
    if (shopItem)
        return shopItem->isLocked(player);
    glf::Console::Println("ShopItemManager::IsLocked(), the item %d does not exist.\n", item);
    return false;
}

void ShopItemManager::Unequip(CustomItemList &items, Player *player)
{
    for (CustomItemList::iterator it = items.begin(); it != items.end(); ++it)
        it->Unequip(player);
}

void ShopItemManager::Unequip(WeaponItemList &items, Player *player)
{
    for (WeaponItemList::iterator it = items.begin(); it != items.end(); ++it)
        it->Unequip(player);
}

void ShopItemManager::Unequip(CarRentalItemList &items, Player *player)
{
    for (CarRentalItemList::iterator it = items.begin(); it != items.end(); ++it)
        it->Unequip(player);
}

void ShopItemManager::Unequip(BodyPart part)
{
    if (part == BODY_PART_WEAPON)
        Player::s_player->setWeapon(1);
}

void ShopItemManager::UnequipAllShopItems()
{
    Player *player = Player::s_player;
    Unequip(m_customs1, player);
    Unequip(m_customs2, player);
    Unequip(m_customs3, player);
    Unequip(m_weapons, player);
    Unequip(m_ammunitions, player);
    Unequip(m_vehicles, player);
}

void ShopItemManager::Old(int item, Player *player)
{
    if (!player)
        player = Player::s_player;
    getShopItem(item)->Old(player);
}

void ShopItemManager::OldByName(int item, Player *player)
{
    if (!player)
        player = Player::s_player;
    getShopItemByName(item)->Old(player);
}

int ShopItemManager::getBodyPart(int item)
{
    return getCustomItem(item)->GetBodyPart();
}

int ShopItemManager::getBodyPart(const GameString &item)
{
    return getCustomItem(item)->GetBodyPart();
}

int ShopItemManager::getBodyPartByName(int item)
{
    return getCustomItemByName(item)->GetBodyPart();
}

void ShopItemManager::UnlockAllWeapons()
{
    for (WeaponItemList::iterator it = m_weapons.begin(); it != m_weapons.end(); ++it)
        it->Unlock(Player::s_player);
}

void ShopItemManager::UnlockAllCloths()
{
    for (CustomItemList::iterator it = m_customs1.begin(); it != m_customs1.end(); ++it)
        it->Unlock(Player::s_player);
    for (CustomItemList::iterator it = m_customs2.begin(); it != m_customs2.end(); ++it)
        it->Unlock(Player::s_player);
    for (CustomItemList::iterator it = m_customs3.begin(); it != m_customs3.end(); ++it)
        it->Unlock(Player::s_player);
}

void ShopItemManager::BuyAllWeapons()
{
    for (WeaponItemList::iterator it = m_weapons.begin(); it != m_weapons.end(); ++it)
        it->Buy(Player::s_player, true);
}

void ShopItemManager::BuyAllCloths()
{
    for (CustomItemList::iterator it = m_customs1.begin(); it != m_customs1.end(); ++it)
        it->Buy(Player::s_player, true);
    for (CustomItemList::iterator it = m_customs2.begin(); it != m_customs2.end(); ++it)
        it->Buy(Player::s_player, true);
    for (CustomItemList::iterator it = m_customs3.begin(); it != m_customs3.end(); ++it)
        it->Buy(Player::s_player, true);
}

int ShopItemManager::getName(int item)
{
    return getShopItem(item)->m_nameId;
}

void ShopItemManager::GetVehicleWithCategory(std::vector<CarRentalItem *, GameAllocator<CarRentalItem *> > &items, const GameString &category)
{
    GSCarRentalMenu *menu = rtti_cast<GSCarRentalMenu>(StateMachine::getInstance()->getCurrentState());
    CarRentalShop *shop = menu->m_shop;
    if (shop->vehicles.empty()) {
        for (CarRentalItemList::iterator it = m_vehicles.begin(); it != m_vehicles.end(); ++it) {
            if (it->getCategory() == category)
                items.push_back(&*it);
        }
    } else {
        for (std::vector<CarRentalItem *, GameAllocator<CarRentalItem *> >::iterator it = shop->vehicles.begin(); it != shop->vehicles.end(); ++it) {
            if ((*it)->getCategory() == category)
                items.push_back(*it);
        }
    }
}

void ShopItemManager::GetAllOwnedVehicles(std::vector<CarRentalItem *, GameAllocator<CarRentalItem *> > &items)
{
    for (CarRentalItemList::iterator it = m_vehicles.begin(); it != m_vehicles.end(); ++it) {
        if (it->isBought(Player::s_player))
            items.push_back(&*it);
    }
}

bool ShopItemManager::GetCurrentlyEquippedVehicle(int *id)
{
    for (CarRentalItemList::iterator it = m_vehicles.begin(); it != m_vehicles.end(); ++it) {
        if (it->isEquipped(Player::s_player)) {
            *id = it->m_index;
            return true;
        }
    }
    return false;
}

void ShopItemManager::GetAllOwnedClothes(std::vector<CustomItem *, GameAllocator<CustomItem *> > &items)
{
    for (CustomItemList::iterator it = m_customs1.begin(); it != m_customs1.end(); ++it) {
        if (it->isBought(Player::s_player))
            items.push_back(&*it);
    }
    for (CustomItemList::iterator it = m_customs2.begin(); it != m_customs2.end(); ++it) {
        if (it->isBought(Player::s_player))
            items.push_back(&*it);
    }
    for (CustomItemList::iterator it = m_customs3.begin(); it != m_customs3.end(); ++it) {
        if (it->isBought(Player::s_player))
            items.push_back(&*it);
    }
}

void ShopItemManager::MarkNewItemsUpdate3()
{
    getWeaponItemByName(12416)->New(0);
    getWeaponItemByName(12415)->New(0);
    getWeaponItemByName(12414)->New(0);
    getWeaponItemByName(12419)->New(0);
    getWeaponItemByName(12420)->New(0);
    getWeaponItemByName(12436)->New(0);
    getWeaponItemByName(12418)->New(0);
    getWeaponItemByName(12417)->New(0);
}
