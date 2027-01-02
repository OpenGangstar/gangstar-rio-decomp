// FLAGS: -O3 -fno-strict-aliasing -fsigned-char

typedef unsigned int size_t;

extern "C" {
int memcmp(const void *left, const void *right, size_t size);
size_t strlen(const char *text);
void *memcpy(void *target, const void *source, size_t size);
}

void *CustomAlloc(size_t size);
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

void __throw_length_error(const char *message) __attribute__((noreturn));

template <class T> inline const T &min(const T &left, const T &right)
{
    if (right < left)
        return right;
    return left;
}

template <class T> struct char_traits {
    static size_t length(const T *text) { return strlen(text); }
    static void assign(T &target, const T &source) { target = source; }
    static T *copy(T *target, const T *source, size_t size) { return (T *)memcpy(target, source, size); }
    static int compare(const T *left, const T *right, size_t size) { return memcmp(left, right, size); }
};

template <class T, class Traits, class Allocator> class basic_string {
public:
    basic_string() : data((T *)(&_Rep::_S_empty_rep() + 1)) {}
    basic_string(const basic_string &other) : data(other.rep()->_M_grab(Allocator(), Allocator())) {}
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

    static void _M_copy(T *target, const T *source, size_t size)
    {
        if (size == 1)
            Traits::assign(*target, *source);
        else
            Traits::copy(target, source, size);
    }
private:
    struct _Rep {
        static size_t _S_empty_rep_storage[];
        static _Rep &_S_empty_rep() { return *(_Rep *)_S_empty_rep_storage; }

        static _Rep *_S_create(size_t capacity, size_t oldCapacity, const Allocator &allocator);
        T *_M_clone(const Allocator &allocator, size_t extra = 0);

        void _M_set_length_and_sharable(size_t size)
        {
            references = 0;
            length = size;
            _M_refdata()[size] = T();
        }
        T *_M_refdata() { return (T *)(this + 1); }
        T *_M_refcopy()
        {
            if (__builtin_expect(this != &_S_empty_rep(), false))
                __gnu_cxx::__atomic_add(&references, 1);
            return _M_refdata();
        }
        bool _M_is_leaked() const { return references < 0; }
        T *_M_grab(const Allocator &allocator, const Allocator &) { return !_M_is_leaked() ? _M_refcopy() : _M_clone(allocator); }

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

// Retail's larger source file also kept these two string helpers as separate functions, so GCC
// inlined them only late, after it had predicted the branches of the functions around them. The
// explicit instantiations reproduce that; without them the block order of _M_clone differs.
template void std::basic_string<char, std::char_traits<char>, GameAllocator<char> >::_M_copy(char *, const char *, size_t);
template char *std::basic_string<char, std::char_traits<char>, GameAllocator<char> >::_Rep::_M_grab(const GameAllocator<char> &, const GameAllocator<char> &);

CarRentalItem *ShopItemManager::GetRentedCar()
{
    for (CarRentalItemList::iterator it = m_vehicles.begin(); it != m_vehicles.end(); ++it) {
        CarRentalItem &vehicle = *it;
        if (vehicle.getCategory() == m_carCategory) {
            if (vehicle.isEquipped(Player::s_player))
                return &vehicle;
        }
    }
    return 0;
}

CarRentalItem *ShopItemManager::GetRentedBoat()
{
    for (CarRentalItemList::iterator it = m_vehicles.begin(); it != m_vehicles.end(); ++it) {
        CarRentalItem &vehicle = *it;
        if (vehicle.getCategory() == m_boatCategory) {
            if (vehicle.isEquipped(Player::s_player))
                return &vehicle;
        }
    }
    return 0;
}

CarRentalItem *ShopItemManager::GetRentedAir()
{
    for (CarRentalItemList::iterator it = m_vehicles.begin(); it != m_vehicles.end(); ++it) {
        CarRentalItem &vehicle = *it;
        if (vehicle.getCategory() == m_airCategory) {
            if (vehicle.isEquipped(Player::s_player))
                return &vehicle;
        }
    }
    return 0;
}

namespace std {

template <class T, class Traits, class Allocator>
typename basic_string<T, Traits, Allocator>::_Rep *basic_string<T, Traits, Allocator>::_Rep::_S_create(size_t capacity, size_t oldCapacity, const Allocator &)
{
    const size_t maximum = ((size_t(-1) - sizeof(_Rep)) / sizeof(T) - 1) / 4;
    if (capacity > maximum)
        __throw_length_error("basic_string::_S_create");

    const size_t pageSize = 4096;
    const size_t headerSize = 4 * sizeof(void *);
    if (capacity > oldCapacity && capacity < 2 * oldCapacity)
        capacity = 2 * oldCapacity;

    size_t size = (capacity + 1) * sizeof(T) + sizeof(_Rep);
    const size_t adjustedSize = size + headerSize;
    if (adjustedSize > pageSize && capacity > oldCapacity) {
        const size_t extra = pageSize - adjustedSize % pageSize;
        capacity += extra / sizeof(T);
        if (capacity > maximum)
            capacity = maximum;
        size = (capacity + 1) * sizeof(T) + sizeof(_Rep);
    }

    _Rep *rep = (_Rep *)CustomAlloc(size);
    rep->capacity = capacity;
    rep->references = 0;
    return rep;
}

template <class T, class Traits, class Allocator>
T *basic_string<T, Traits, Allocator>::_Rep::_M_clone(const Allocator &allocator, size_t extra)
{
    _Rep *copy = _S_create(length + extra, capacity, allocator);
    if (length)
        _M_copy(copy->_M_refdata(), _M_refdata(), length);
    copy->_M_set_length_and_sharable(length);
    return copy->_M_refdata();
}
}
