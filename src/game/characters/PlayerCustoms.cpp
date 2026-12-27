// FLAGS: -O3 -fno-strict-aliasing -fsigned-char

typedef unsigned int size_t;

extern "C" {
int memcmp(const void *left, const void *right, size_t size);
size_t strlen(const char *text);
}

inline void *operator new(size_t, void *memory) throw() { return memory; }

void *CustomAlloc(size_t size);
void CustomFree(void *memory, int hint);

template <class T> class GameAllocator {
public:
    GameAllocator() {}
    ~GameAllocator() {}

    T *allocate(size_t count) { return (T *)CustomAlloc(count * sizeof(T)); }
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
    static int compare(const T *left, const T *right, size_t size) { return memcmp(left, right, size); }
};

template <class T, class Traits, class Allocator> class basic_string {
public:
    basic_string(const basic_string &other) : data(other.rep()->_M_grab(Allocator(), other.get_allocator())) {}
    Allocator get_allocator() const { return Allocator(); }
    ~basic_string() { rep()->_M_dispose(get_allocator()); }

    const T *c_str() const { return data; }
    size_t size() const { return rep()->length; }
    int compare(const basic_string &other) const;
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
        T *_M_grab(const Allocator &allocator, const Allocator &otherAllocator);
        void _M_dispose(const Allocator &allocator);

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

template <class T> inline void uninitialized_fill_n(T *first, size_t count, const T &value)
{
    for (; count > 0; --count, ++first)
        new (static_cast<void *>(first)) T(value);
}

template <class T> inline const T &max(const T &left, const T &right)
{
    if (left < right)
        return right;
    return left;
}

template <class T, class Allocator> class _Vector_base {
public:
    _Vector_base() : m_first(0), m_last(0), m_end(0) {}
    explicit _Vector_base(size_t count) : m_first(0), m_last(0), m_end(0)
    {
        m_first = _M_allocate(count);
        m_last = m_first;
        m_end = m_first + count;
    }
    ~_Vector_base() { _M_deallocate(m_first, m_end - m_first); }

    void _M_deallocate(T *elements, size_t count)
    {
        if (elements)
            m_allocator().deallocate(elements, count);
    }

    T *_M_allocate(size_t count) { return count ? m_allocator().allocate(count) : 0; }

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

    vector() {}
    explicit vector(size_t count, const T &value = T()) : _Vector_base<T, Allocator>(count)
    {
        uninitialized_fill_n(this->m_first, count, value);
        this->m_last = this->m_end;
    }
    vector(const vector &other);
    ~vector() { _Destroy(this->m_first, this->m_last); }

    class const_iterator {
    public:
        explicit const_iterator(const T *element) : m_element(element) {}

        const T &operator*() const { return *m_element; }
        const T *operator->() const { return m_element; }
        const_iterator &operator++() { ++m_element; return *this; }
        bool operator!=(const const_iterator &other) const { return m_element != other.m_element; }

    private:
        const T *m_element;
    };

    const_iterator begin() const { return const_iterator(this->m_first); }
    const_iterator end() const { return const_iterator(this->m_last); }
    iterator begin() { return iterator(this->m_first); }
    iterator end() { return iterator(this->m_last); }
    T &operator[](size_t index) { return this->m_first[index]; }
    size_t max_size() const { return size_t(-1) / sizeof(T); }
    size_t size() const;
    void clear() { this->m_last = this->m_first; }
    void push_back(const T &value)
    {
        if (this->m_last != this->m_end) {
            new (static_cast<void *>(this->m_last)) T(value);
            ++this->m_last;
        } else {
            _M_insert_aux(this->m_last, value);
        }
    }

private:
    size_t _M_check_len(size_t count, const char *message) const
    {
        if (max_size() - size() < count)
            __throw_length_error(message);
        const size_t length = size() + max(size(), count);
        return length < size() ? max_size() : min(length, max_size());
    }

    static T *uninitialized_copy(T *first, T *last, T *target)
    {
        for (; first != last; ++first, ++target)
            new (static_cast<void *>(target)) T(*first);
        return target;
    }

    // Reallocates to make room for one element at the end.
    void _M_insert_aux(T *position, const T &value)
    {
        const size_t length = _M_check_len(1, "vector::_M_insert_aux");
        const size_t before = position - this->m_first;
        T *elements = this->_M_allocate(length);
        new (static_cast<void *>(elements + before)) T(value);
        T *last = uninitialized_copy(this->m_first, position, elements);
        ++last;
        last = uninitialized_copy(position, this->m_last, last);
        _Destroy(this->m_first, this->m_last);
        this->_M_deallocate(this->m_first, this->m_end - this->m_first);
        this->m_first = elements;
        this->m_last = last;
        this->m_end = elements + length;
    }
};

}

typedef std::basic_string<char, std::char_traits<char>, GameAllocator<char> > GameString;

class Player;
class CustomItem;
typedef std::vector<CustomItem, GameAllocator<CustomItem> > CustomItemList;
typedef std::vector<int, GameAllocator<int> > BonusList;

class StringManager {
public:
    const char *getString(int id) const;
};

// Four values per item. PlayerCustoms scales them with factors of the shop.
enum Bonus {
    BONUS_0,
    BONUS_1,
    BONUS_CLIP,
    BONUS_WANTED,
    BONUS_COUNT
};

class CustomItem {
public:
    void EquipSkinModule(Player *player);
    void UnEquipSkinModule(Player *player);

    GameString getCategory() const { return m_category; }
    const BonusList &getBonus() const { return m_bonus; }
    int getNameId() const { return m_nameId; }

    void *vtable;
    int m_nameId;
    unsigned char unknown_08[52];
    GameString m_category;
    BonusList m_bonus;
    int unknown_4c;
};

// Member names are inferred from their use.
class ShopItemManager {
public:
    enum BodyPart {
        BODY_PART_0,
        BODY_PART_1,
        BODY_PART_2
    };

    unsigned char unknown_00[24];
    CustomItemList m_customs1;
    CustomItemList m_customs2;
    CustomItemList m_customs3;
    unsigned char unknown_3c[24];
    GameString m_customCategory1;
    GameString m_customCategory3;
    GameString m_customCategory2;
    int m_clipBonusFactor;
    int unknown_64;
    int m_playerBonusFactor;
    int unknown_6c;
    int m_wantedBonusFactor;
};

class Application {
public:
    static Application *s_application;

    unsigned char unknown_00000[97000];
    StringManager *stringManager;
    ShopItemManager *shopItems;
};

class WeaponInfos;

class Player {
public:
    static Player *s_player;

    unsigned char unknown_000[1544];
    float m_bonus608;
    unsigned char unknown_60c[244];
    WeaponInfos *m_weaponInfos;
};

class WantedLevelManager {
public:
    static WantedLevelManager *getInstance();
    void setWantedBonus(int bonus);
};

class WeaponManager {
public:
    static WeaponManager *getInstance();
    void setClipBonus(WeaponInfos &infos, float bonus);
};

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
    static bool s_isInShopMenu;

    static StateMachine *getInstance();

    GameState *getCurrentState() { return getStateCount() ? m_last[-1] : 0; }

private:
    size_t getStateCount() const { return m_last - m_first; }

    unsigned char unknown_00[16];
    GameState **m_first;
    GameState **m_last;
    GameState **m_end;
};

class GSCustomShopMenu : public GameState {
public:
    static RTTI sRtti;

    unsigned char unknown_04[68];
    CustomItemList *m_items;
};

// The clothes a player wears or tries on. Member names are inferred from their use.
class PlayerCustoms {
public:
    PlayerCustoms(Player *player);
    ~PlayerCustoms();

    void SetPlayer(Player *player);
    void LoadCustom(const char *fileName);
    void CopyFrom(PlayerCustoms &other);
    void Equip(const GameString &item);
    void Equip(CustomItem *item);
    void UnEquip(CustomItem *item);
    void Previsualize(CustomItem *item);
    void RevertPrevisualize(CustomItem *item);
    void RevertPrevisualize(int part);
    void RevertPrevisualizeCustomList(const CustomItemList &items);
    void UnEquipCurrentCustomList();
    void UnEquipCustomList(CustomItemList &items);
    void UnEquipCustonList(ShopItemManager::BodyPart part);
    void SetBonus(const BonusList &bonus);

    CustomItem *GetCustomItem(int item) const;
    CustomItem *GetCustomItem(const GameString &item) const;
    CustomItem *GetCustomItemByID(int item, const CustomItemList &items) const;
    CustomItem *GetCustomItemByID(int item, const GameString &category) const;
    CustomItem *GetCustomItemByName(const GameString &item, const CustomItemList &items) const;
    CustomItem *GetCustomItemByName(const GameString &item, const GameString &category) const;

    bool isIn_m_equipped(const CustomItem *item) const { return item == m_equipped0 || item == m_equipped1 || item == m_equipped2; }
    bool isIn_m_previsualized(const CustomItem *item) const { return item == m_previsualized0 || item == m_previsualized1 || item == m_previsualized2; }

private:
    void doEquip(CustomItem *item);
    void doUnEquip(CustomItem *item);
    void doPrevisualize(CustomItem *item);
    void doRevertPrevisualize(CustomItem *item);

    int unknown_00;
    BonusList m_bonus;
    CustomItem *m_equipped0;
    CustomItem *m_equipped1;
    CustomItem *m_equipped2;
    CustomItem *m_equipped3;
    CustomItem *m_previsualized0;
    CustomItem *m_previsualized1;
    CustomItem *m_previsualized2;
    CustomItem *m_previsualized3;
    ShopItemManager *m_shopItems;
    Player *m_player;
};

PlayerCustoms::PlayerCustoms(Player *player) : unknown_00(0), m_bonus(BONUS_COUNT)
{
    m_shopItems = Application::s_application->shopItems;
    if (!player)
        player = Player::s_player;
    m_player = player;
    m_equipped0 = 0;
    m_previsualized0 = 0;
    m_equipped1 = 0;
    m_previsualized1 = 0;
    m_equipped2 = 0;
    m_previsualized2 = 0;
    m_equipped3 = 0;
    m_previsualized3 = 0;
    for (int i = 0; i < BONUS_COUNT; ++i)
        m_bonus[i] = 0;
}

PlayerCustoms::~PlayerCustoms()
{
}

void PlayerCustoms::SetPlayer(Player *player)
{
    m_player = player;
}

void PlayerCustoms::LoadCustom(const char *)
{
}

void PlayerCustoms::CopyFrom(PlayerCustoms &other)
{
    m_equipped0 = 0;
    m_equipped1 = 0;
    m_equipped2 = 0;
    UnEquip(other.m_equipped0);
    UnEquip(other.m_equipped1);
    UnEquip(other.m_equipped2);
    Equip(other.m_equipped0);
    Equip(other.m_equipped1);
    Equip(other.m_equipped2);
}

void PlayerCustoms::Equip(const GameString &item)
{
    CustomItem *customItem = GetCustomItem(item);
    if (customItem)
        Equip(customItem);
}

inline void PlayerCustoms::doEquip(CustomItem *item)
{
    item->EquipSkinModule(m_player);
    BonusList bonus(item->getBonus());
    m_bonus[BONUS_0] += bonus[BONUS_0];
    m_bonus[BONUS_1] += bonus[BONUS_1];
    m_bonus[BONUS_CLIP] += bonus[BONUS_CLIP];
    m_bonus[BONUS_WANTED] += bonus[BONUS_WANTED];

    GameString category = item->getCategory();
    if (category.compare(m_shopItems->m_customCategory1) == 0)
        m_equipped0 = item;
    if (category.compare(m_shopItems->m_customCategory2) == 0)
        m_equipped1 = item;
    if (category.compare(m_shopItems->m_customCategory3) == 0)
        m_equipped2 = item;

    ShopItemManager *shopItems = Application::s_application->shopItems;
    WantedLevelManager::getInstance()->setWantedBonus(shopItems->m_wantedBonusFactor * m_bonus[BONUS_WANTED]);
    Player::s_player->m_bonus608 = shopItems->m_playerBonusFactor * m_bonus[BONUS_0];
    WeaponManager::getInstance()->setClipBonus(*Player::s_player->m_weaponInfos, shopItems->m_clipBonusFactor * m_bonus[BONUS_CLIP]);
}

void PlayerCustoms::Equip(CustomItem *item)
{
    if (item && !isIn_m_equipped(item))
        doEquip(item);
}

inline void PlayerCustoms::doUnEquip(CustomItem *item)
{
    item->UnEquipSkinModule(m_player);
    BonusList bonus(item->getBonus());
    m_bonus[BONUS_0] -= bonus[BONUS_0];
    m_bonus[BONUS_1] -= bonus[BONUS_1];
    m_bonus[BONUS_CLIP] -= bonus[BONUS_CLIP];
    m_bonus[BONUS_WANTED] -= bonus[BONUS_WANTED];

    GameString category = item->getCategory();
    if (category.compare(m_shopItems->m_customCategory1) == 0)
        m_equipped0 = 0;
    if (category.compare(m_shopItems->m_customCategory2) == 0)
        m_equipped1 = 0;
    if (category.compare(m_shopItems->m_customCategory3) == 0)
        m_equipped2 = 0;

    ShopItemManager *shopItems = Application::s_application->shopItems;
    WantedLevelManager::getInstance()->setWantedBonus(shopItems->m_wantedBonusFactor * m_bonus[BONUS_WANTED]);
    WeaponManager::getInstance()->setClipBonus(*Player::s_player->m_weaponInfos, shopItems->m_clipBonusFactor * m_bonus[BONUS_CLIP]);
    Player::s_player->m_bonus608 = shopItems->m_playerBonusFactor * m_bonus[BONUS_0];
}

void PlayerCustoms::UnEquip(CustomItem *item)
{
    if (item && isIn_m_equipped(item))
        doUnEquip(item);
}

inline void PlayerCustoms::doPrevisualize(CustomItem *item)
{
    item->EquipSkinModule(m_player);
    BonusList bonus(item->getBonus());
    m_bonus[BONUS_0] += bonus[BONUS_0];
    m_bonus[BONUS_1] += bonus[BONUS_1];
    m_bonus[BONUS_CLIP] += bonus[BONUS_CLIP];
    m_bonus[BONUS_WANTED] += bonus[BONUS_WANTED];

    GameString category = item->getCategory();
    if (category.compare(m_shopItems->m_customCategory1) == 0)
        m_previsualized0 = item;
    if (category.compare(m_shopItems->m_customCategory2) == 0)
        m_previsualized1 = item;
    if (category.compare(m_shopItems->m_customCategory3) == 0)
        m_previsualized2 = item;
}

void PlayerCustoms::Previsualize(CustomItem *item)
{
    if (item && !isIn_m_previsualized(item))
        doPrevisualize(item);
}

inline void PlayerCustoms::doRevertPrevisualize(CustomItem *item)
{
    item->UnEquipSkinModule(m_player);
    BonusList bonus(item->getBonus());
    m_bonus[BONUS_0] -= bonus[BONUS_0];
    m_bonus[BONUS_1] -= bonus[BONUS_1];
    m_bonus[BONUS_CLIP] -= bonus[BONUS_CLIP];
    m_bonus[BONUS_WANTED] -= bonus[BONUS_WANTED];

    GameString category = item->getCategory();
    if (category.compare(m_shopItems->m_customCategory1) == 0)
        m_previsualized0 = 0;
    if (category.compare(m_shopItems->m_customCategory2) == 0)
        m_previsualized1 = 0;
    if (category.compare(m_shopItems->m_customCategory3) == 0)
        m_previsualized2 = 0;
}

void PlayerCustoms::RevertPrevisualize(CustomItem *item)
{
    if (item && isIn_m_previsualized(item))
        doRevertPrevisualize(item);
}

void PlayerCustoms::RevertPrevisualize(int part)
{
    switch (part) {
    case 0:
        RevertPrevisualize(m_previsualized0);
        Equip(m_equipped0);
        break;
    case 2:
        RevertPrevisualize(m_previsualized2);
        Equip(m_equipped2);
        break;
    case 1:
        RevertPrevisualize(m_previsualized1);
        Equip(m_equipped1);
        break;
    }
}

void PlayerCustoms::RevertPrevisualizeCustomList(const CustomItemList &)
{
}

void PlayerCustoms::UnEquipCurrentCustomList()
{
    if (StateMachine::s_isInShopMenu)
        UnEquipCustomList(*rtti_cast<GSCustomShopMenu>(StateMachine::getInstance()->getCurrentState())->m_items);
}

void PlayerCustoms::UnEquipCustomList(CustomItemList &items)
{
    for (CustomItemList::iterator it = items.begin(); it != items.end(); ++it)
        UnEquip(&*it);
}

void PlayerCustoms::UnEquipCustonList(ShopItemManager::BodyPart part)
{
    switch (part) {
    case ShopItemManager::BODY_PART_0:
        UnEquipCustomList(m_shopItems->m_customs1);
        break;
    case ShopItemManager::BODY_PART_2:
        UnEquipCustomList(m_shopItems->m_customs3);
        break;
    case ShopItemManager::BODY_PART_1:
        UnEquipCustomList(m_shopItems->m_customs2);
        break;
    }
}

CustomItem *PlayerCustoms::GetCustomItem(int item) const
{
    const ShopItemManager *shopItems = Application::s_application->shopItems;
    CustomItem *customItem = GetCustomItemByID(item, shopItems->m_customs1);
    if (customItem)
        return customItem;
    customItem = GetCustomItemByID(item, shopItems->m_customs2);
    if (customItem)
        return customItem;
    return GetCustomItemByID(item, shopItems->m_customs3);
}

CustomItem *PlayerCustoms::GetCustomItem(const GameString &item) const
{
    const ShopItemManager *shopItems = Application::s_application->shopItems;
    CustomItem *customItem = GetCustomItemByName(item, shopItems->m_customs1);
    if (customItem)
        return customItem;
    customItem = GetCustomItemByName(item, shopItems->m_customs2);
    if (customItem)
        return customItem;
    return GetCustomItemByName(item, shopItems->m_customs3);
}

CustomItem *PlayerCustoms::GetCustomItemByID(int item, const CustomItemList &items) const
{
    for (CustomItemList::const_iterator it = items.begin(); it != items.end(); ++it) {
        if (it->getNameId() == item)
            return const_cast<CustomItem *>(&*it);
    }
    return 0;
}

CustomItem *PlayerCustoms::GetCustomItemByID(int, const GameString &) const
{
    return 0;
}

CustomItem *PlayerCustoms::GetCustomItemByName(const GameString &item, const CustomItemList &items) const
{
    const StringManager *strings = Application::s_application->stringManager;
    for (CustomItemList::const_iterator it = items.begin(); it != items.end(); ++it) {
        if (item == strings->getString(it->m_nameId))
            return const_cast<CustomItem *>(&*it);
    }
    return 0;
}

CustomItem *PlayerCustoms::GetCustomItemByName(const GameString &, const GameString &) const
{
    return 0;
}
