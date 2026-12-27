// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
//
// WeaponShop::_updateWeaponStock, apart from WeaponShop.cpp because it needs the whole
// reallocation of the GNU library's vector. Member names are inferred from use; unknown_ members
// are named after their offset.

typedef unsigned int size_t;

void *CustomAlloc(size_t size);
void CustomFree(void *memory, int hint);
inline void *operator new(size_t, void *memory) throw() { return memory; }

template <class T>
class GameAllocator {
public:
    T *allocate(size_t count) { return static_cast<T *>(CustomAlloc(count * sizeof(T))); }
    void deallocate(T *memory, size_t) { CustomFree(memory, 0); }
    void construct(T *place, const T &value) { ::new (static_cast<void *>(place)) T(value); }
    size_t max_size() const { return size_t(-1) / sizeof(T); }
};

namespace std {

void __throw_length_error(const char *message) __attribute__((noreturn));

template <class T>
inline const T &max(const T &first, const T &second) { return first < second ? second : first; }

template <class T, class Allocator>
class vector : private Allocator {
public:
    class iterator {
    public:
        explicit iterator(T *element) : m_element(element) {}
        T &operator*() const { return *m_element; }
        T *operator->() const { return m_element; }
        iterator &operator++() { ++m_element; return *this; }
        T *const &base() const { return m_element; }
        bool operator!=(const iterator &other) const { return m_element != other.m_element; }
    private:
        T *m_element;
    };

    iterator begin() { return iterator(m_first); }
    iterator end() { return iterator(m_last); }
    size_t size() const;
    void clear() { m_last = m_first; }
    // The reference to the end keeps the slow path free of code of its own, which decides the block order.
    void push_back(const T &value)
    {
        T *const &last = m_last;
        if (m_last != m_end) {
            this->construct(last, value);
            ++m_last;
        } else {
            _M_insert_aux(iterator(last), value);
        }
    }

private:
    size_t max_size() const { return Allocator::max_size(); }
    size_t _M_check_len(size_t count, const char *message) const
    {
        if (max_size() - size() < count)
            __throw_length_error(message);
        const size_t length = size() + max(size(), count);
        return length < size() || length > max_size() ? max_size() : length;
    }
    T *_M_allocate(size_t count) { return count != 0 ? this->allocate(count) : 0; }
    static T *uninitialized_copy(T *first, T *last, T *target)
    {
        for (; first != last; ++first, ++target)
            ::new (static_cast<void *>(target)) T(*first);
        return target;
    }
    void _M_insert_aux(iterator position, const T &value)
    {
        if (m_last != m_end) {
            this->construct(m_last, *(m_last - 1));
            ++m_last;
            T copy = value;
            for (T *target = m_last - 2; target != position.base(); --target)
                *target = *(target - 1);
            *position = copy;
        } else {
            const size_t length = _M_check_len(1, "vector::_M_insert_aux");
            const size_t before = position.base() - begin().base();
            T *first = _M_allocate(length);
            T *last = first;
            this->construct(first + before, value);
            last = uninitialized_copy(m_first, position.base(), first);
            ++last;
            last = uninitialized_copy(position.base(), m_last, last);
            if (m_first)
                this->deallocate(m_first, m_end - m_first);
            m_first = first;
            m_last = last;
            m_end = first + length;
        }
    }

    T *m_first;
    T *m_last;
    T *m_end;
};

}

class WeaponInfos;

class ConsumableItem {
public:
    int getAmount();
};

class Player {
public:
    int getCash();
    void decode();

    unsigned char unknown_000[1792];
    WeaponInfos *weaponInfos;
    unsigned char unknown_704[412];
    int armor;
    unsigned char unknown_8a4[664];
    int unknown_b3c;
    unsigned char unknown_b40[20];
    ConsumableItem *healthItem;
    ConsumableItem *unknown_b58;
    ConsumableItem *unknown_b5c;
    ConsumableItem *unknown_b60;
};

class Weapon {
public:
    bool isLocked() const;
    int getAmmoType() const;
    bool hasFullAmmo(WeaponInfos *infos) const;
};

class WeaponManager {
public:
    WeaponManager();
    ~WeaponManager();
    // Retail has this member as a function of its own; emitting it here too delays its inlining.
    __attribute__((used)) static WeaponManager *getInstance()
    {
        static WeaponManager s_weaponManager;
        return &s_weaponManager;
    }

    int getWeaponTypeFromMetatype(int metatype);
    Weapon *getWeaponInList(int type, WeaponInfos &infos);

private:
    int unknown_00[27];
};

class ShopItemManager {
public:
    bool IsBoughtByName(int item, Player *player);
};

class Application {
public:
    static Application *s_application;

    unsigned char unknown_00000[97004];
    ShopItemManager *shopItemManager;
};

class ShopItem {
public:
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
    virtual bool isFull(Player *player) const;
    virtual void Full(Player *player);
    virtual void NotFull(Player *player);

    int unknown_04[13];
};

class WeaponItem : public ShopItem {
public:
    int ammoType;
    int armorPercentage;
    int amount;
    int unknown_44;
    int metatype;
    int requiredItem; // must be bought before this item is sold
};

typedef std::vector<WeaponItem *, GameAllocator<WeaponItem *> > WeaponStock;

class WeaponShop {
    void _updateWeaponStock(Player *player);

    unsigned char unknown_00[12];
    WeaponStock m_weapons;
    WeaponStock m_ammunitions;
    WeaponStock m_stock;
};

// Lists what the shop sells to this player: the weapons that are still missing, and the ammunition of
// those already bought. Items of which the player can carry no more are marked as full.
void WeaponShop::_updateWeaponStock(Player *player)
{
    m_stock.clear();
    WeaponManager *const manager = WeaponManager::getInstance();
    WeaponInfos *const infos = player->weaponInfos;
    player->getCash();
    for (WeaponStock::iterator current = m_weapons.begin(); current != m_weapons.end(); ++current) {
        WeaponItem *item = *current;
        const int metatype = item->metatype;
        const int type = manager->getWeaponTypeFromMetatype(metatype);
        Weapon *weapon = 0;
        if (type != -1) {
            weapon = manager->getWeaponInList(type, *infos);
            if (weapon && !weapon->isLocked()) {
                item->Unlock(player);
                item->Buy(player, true);
            }
        }
        if (item->isBought(player)) {
            bool listed = false;
            if (weapon) {
                const int ammoType = weapon->getAmmoType();
                if (ammoType == -1)
                    continue;
                for (WeaponStock::iterator ammunition = m_ammunitions.begin(); ammunition != m_ammunitions.end(); ++ammunition) {
                    if ((*ammunition)->ammoType == ammoType) {
                        item = *ammunition;
                                               break;
                    }
                }
                for (WeaponStock::iterator other = m_stock.begin(); other != m_stock.end(); ++other) {
                    if ((*other)->metatype == -1 && (*other)->ammoType == item->ammoType) {
                        listed = true;
                        break;
                    }
                }
            }
            item->NotFull(player);
            if (weapon && weapon->hasFullAmmo(infos))
                item->Full(player);
            else if (metatype == 273 && player->healthItem->getAmount() >= 5)
                item->Full(player);
            else if (metatype == 53 && player->unknown_b58->getAmount() >= 5)
                item->Full(player);
            else if (metatype == 181 && player->unknown_b60->getAmount() >= 5)
                item->Full(player);
            else if (metatype == 522 && player->unknown_b5c->getAmount() >= 5)
                item->Full(player);
            else if (metatype == 336 && (player->decode(), player->unknown_b3c >= 10))
                item->Full(player);
            else if ((metatype == 17 || metatype == 19 || metatype == 18) && player->armor == item->amount)
                item->Full(player);
            if (!listed)
                m_stock.push_back(item);
        } else {
            if (item->requiredItem != -1) {
                // Retail passes no player here.
                if (!Application::s_application->shopItemManager->IsBoughtByName(item->requiredItem, 0))
                    continue;
            }
            item->NotFull(player);
            if (weapon && weapon->hasFullAmmo(infos))
                item->Full(player);
            else if (metatype == 336 && (player->decode(), player->unknown_b3c >= 10))
                item->Full(player);
            else if (metatype == 273 && player->healthItem->getAmount() >= 5)
                item->Full(player);
            else if (metatype == 53 && player->unknown_b58->getAmount() >= 5)
                item->Full(player);
            else if (metatype == 181 && player->unknown_b60->getAmount() >= 5)
                item->Full(player);
            else if (metatype == 522 && player->unknown_b5c->getAmount() >= 5)
                item->Full(player);
            else if ((metatype == 17 || metatype == 19 || metatype == 18) && player->armor >= item->amount)
                item->Full(player);
            m_stock.push_back(item);
        }
    }
}
