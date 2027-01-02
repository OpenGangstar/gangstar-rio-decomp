// FLAGS: -O3 -fno-strict-aliasing -fsigned-char

typedef unsigned int size_t;

extern "C" {
int memcmp(const void *left, const void *right, size_t size);
size_t strlen(const char *text);
}

inline void *operator new(size_t, void *memory) throw() { return memory; }
void operator delete(void *memory);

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
    size_t size() const { return ((const size_t *)data)[-3]; }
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
    T *data;
};

template <class T, class Traits, class Allocator>
inline bool operator==(const basic_string<T, Traits, Allocator> &left, const T *right)
{
    return left.compare(right) == 0;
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

    T *_M_allocate(size_t count) { return count ? Allocator().allocate(count) : 0; }
    void _M_deallocate(T *elements, size_t count)
    {
        if (elements)
            Allocator().deallocate(elements, count);
    }

protected:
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
        iterator &operator++() { ++m_element; return *this; }
        bool operator!=(const iterator &other) const { return m_element != other.m_element; }

    private:
        T *m_element;
    };

    vector() {}
    vector(const vector &other) : _Vector_base<T, Allocator>(other.size())
    {
        this->m_last = uninitialized_copy(other.m_first, other.m_last, this->m_first);
    }
    ~vector() {}

    iterator begin() { return iterator(this->m_first); }
    iterator end() { return iterator(this->m_last); }
    size_t size() const { return this->m_last - this->m_first; }

private:
    static T *uninitialized_copy(const T *first, const T *last, T *target)
    {
        for (; first != last; ++first, ++target)
            new (static_cast<void *>(target)) T(*first);
        return target;
    }
};

}

typedef std::basic_string<char, std::char_traits<char>, GameAllocator<char> > GameString;

class Player {
public:
    static Player *s_player;
};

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

class WeaponItem {
public:
    int getNameId() const { return m_nameId; }
    int getId() const { return m_id; }

private:
    void *vtable;
    int m_nameId;
    int unknown_08;
    int m_id;
};

namespace ShopItemType {
enum Enum { TYPE_2 = 2 };
}

class ShopManager {
public:
    enum ShopIDType { SHOP_ID_1 = 1 };
};

class CommonShop {
public:
    CommonShop(ShopItemType::Enum type, ShopManager::ShopIDType id);
    virtual ~CommonShop();
    // CommonShop's own versions return bool, those of WeaponShop set no result.
    virtual void Buy(int item, Player *player);
    virtual void Buy(const GameString &item, Player *player);
    virtual void LoadStock(const GameString &name) = 0;

private:
    int unknown_04;
    int unknown_08;
};

typedef std::vector<WeaponItem *, GameAllocator<WeaponItem *> > WeaponStock;

// Member names are inferred from their use.
class WeaponShop : public CommonShop {
public:
    WeaponShop(const GameString &fileName);
    virtual ~WeaponShop();

    virtual void Buy(int item, Player *player);
    virtual void Buy(const GameString &item, Player *player);
    virtual void LoadStock(const GameString &name);
    WeaponStock getWeaponStock();

private:
    void _Buy(WeaponItem *item, Player *player);
    void _updateWeaponStock(Player *player);

    WeaponStock m_weapons;
    WeaponStock m_ammunitions;
    WeaponStock m_stock;
    bool unknown_30;
    bool unknown_31;
};

WeaponShop::WeaponShop(const GameString &)
    : CommonShop(ShopItemType::TYPE_2, ShopManager::SHOP_ID_1), unknown_30(false), unknown_31(false)
{
}

WeaponShop::~WeaponShop()
{
}

void WeaponShop::Buy(const GameString &item, Player *player)
{
    const StringManager *strings = Application::s_application->stringManager;
    WeaponItem *weapon = 0;
    for (WeaponStock::iterator it = m_weapons.begin(); it != m_weapons.end(); ++it) {
        if (item == strings->getString((*it)->getNameId())) {
            weapon = *it;
            break;
        }
    }
    if (!weapon) {
        for (WeaponStock::iterator it = m_ammunitions.begin(); it != m_ammunitions.end(); ++it) {
            if (item == strings->getString((*it)->getNameId())) {
                weapon = *it;
                break;
            }
        }
    }
    _Buy(weapon, player);
}

WeaponStock WeaponShop::getWeaponStock()
{
    _updateWeaponStock(Player::s_player);
    return m_stock;
}
