// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fstack-protector
// WeaponShop::LoadStock, apart from WeaponShop.cpp because it needs whole vector and string types. Partial
// layouts; members without a name in the binary are named after their use, unknown_ members after their offset.
#include <stddef.h>

extern "C" {
long lrand48();
int memcmp(const void *left, const void *right, size_t size);
void *memmove(void *destination, const void *source, size_t size);
}

void *CustomAlloc(size_t size);
void CustomFree(void *memory, int type);
inline void *operator new(size_t, void *place) throw() { return place; }

// The compiler library's atomic helper; retail keeps it unnamed.
int exchangeAndAdd(volatile int *value, int amount);

template <class T>
class GameAllocator {
public:
    GameAllocator() {}
    GameAllocator(const GameAllocator &) {}
};

namespace std {

void throwLengthError(const char *message) __attribute__((noreturn));

template <class T>
struct char_traits;

// The parts of the reference-counted libstdc++ string that this file uses.
template <class T, class Traits, class Allocator>
class basic_string {
    struct _Rep {
        size_t length;
        size_t capacity;
        int references;

        static size_t _S_empty_rep_storage[];

        static _Rep &empty() { return *reinterpret_cast<_Rep *>(&_S_empty_rep_storage); }
        T *text() { return reinterpret_cast<T *>(this + 1); }
        void _M_dispose(const Allocator &)
        {
            if (__builtin_expect(this != &empty(), false) && exchangeAndAdd(&references, -1) <= 0)
                CustomFree(this, 0);
        }
    };

public:
    basic_string() : data(_Rep::empty().text()) {}
    ~basic_string() { rep()->_M_dispose(Allocator()); }

    const T *c_str() const { return data; }
    size_t size() const { return rep()->length; }
    int compare(const basic_string &other) const
    {
        const size_t length = size();
        const size_t otherLength = other.size();
        const size_t shortest = otherLength < length ? otherLength : length;
        int result = memcmp(data, other.data, shortest);
        if (!result)
            result = length - otherLength;
        return result;
    }

private:
    _Rep *rep() const { return &reinterpret_cast<_Rep *>(data)[-1]; }

    T *data;
};

template <class T, class Traits, class Allocator>
inline bool operator==(const basic_string<T, Traits, Allocator> &left, const basic_string<T, Traits, Allocator> &right)
{
    return left.compare(right) == 0;
}

template<class T> class Iterator {
public:
    explicit Iterator(T *const &current) : current(current) {}
    T *const &base() const { return current; }
    T &operator*() const { return *current; }
    Iterator &operator++()
    {
        ++current;
        return *this;
    }
    Iterator operator+(int count) const { return Iterator(current + count); }
    bool operator==(const Iterator &other) const { return current == other.current; }
    bool operator!=(const Iterator &other) const { return current != other.current; }

private:
    T *current;
};

template <class T>
inline int operator-(const Iterator<T> &left, const Iterator<T> &right) { return left.base() - right.base(); }

inline const unsigned int &maximum(const unsigned int &a, const unsigned int &b) { return a < b ? b : a; }

template <class T, class Alloc>
struct _Vector_base {
    struct _Vector_impl : public Alloc {
        _Vector_impl() : start(0), finish(0), endOfStorage(0) {}
        void deallocate(T *memory, size_t) { CustomFree(memory, 0); }
        void destroy(T *place) { place->~T(); }

        T *start;
        T *finish;
        T *endOfStorage;
    } impl;

    ~_Vector_base() { release(impl.start, impl.endOfStorage - impl.start); }
    void release(T *memory, size_t count)
    {
        if (memory)
            impl.deallocate(memory, count);
    }
    void destroy(T *first, T *last)
    {
        for (; first != last; ++first)
            impl.destroy(&*first);
    }
    static void construct(T *place, const T &value) { new (static_cast<void *>(place)) T(value); }
    static T *copy(T *first, T *last, T *result)
    {
        for (; first != last; ++first, ++result)
            construct(result, *first);
        return result;
    }
    static T *allocate(size_t count)
    {
        return count != 0 ? static_cast<T *>(CustomAlloc(count * sizeof(T))) : 0;
    }
    // The end of _M_insert_aux: moves the elements to new storage.
    void insertGrown(T *const &position, const T &value, size_t length, size_t before)
    {
        T *newStart = allocate(length);
        construct(newStart + before, value);
        T *newFinish = copy(impl.start, position, newStart);
        ++newFinish;
        newFinish = copy(position, impl.finish, newFinish);
        destroy(impl.start, impl.finish);
        release(impl.start, impl.endOfStorage - impl.start);
        impl.start = newStart;
        impl.finish = newFinish;
        impl.endOfStorage = newStart + length;
    }
};

template <class T, class Allocator>
class vector : protected _Vector_base<T, Allocator> {
    typedef _Vector_base<T, Allocator> Base;
    using Base::destroy;
    using Base::impl;

public:
    vector() {}
    ~vector() { destroy(impl.start, impl.finish); }
    unsigned int size() const { return impl.finish - impl.start; }
    bool empty() const { return impl.start == impl.finish; }
    T &front() { return *impl.start; }
    void clear() { impl.finish = impl.start; }
    Iterator<T> begin() { return Iterator<T>(impl.start); }
    Iterator<T> end() { return Iterator<T>(impl.finish); }
    void push_back(const T &value)
    {
        if (impl.finish != impl.endOfStorage) {
            this->construct(impl.finish, value);
            ++impl.finish;
        } else {
            _M_insert_aux(Iterator<T>(impl.finish), value);
        }
    }

private:
    unsigned int max_size() const { return 0x3fffffff; }
    unsigned int _M_check_len(unsigned int count, const char *message) const
    {
        if (max_size() - size() < count)
            throwLengthError(message);
        const unsigned int length = size() + maximum(size(), count);
        return length < size() || length > max_size() ? max_size() : length;
    }
    void _M_insert_aux(Iterator<T> position, const T &value)
    {
        if (impl.finish != impl.endOfStorage) {
            this->construct(impl.finish, *(impl.finish - 1));
            ++impl.finish;
            const T copied = value;
            memmove(position.base() + 1, position.base(), (impl.finish - 2 - position.base()) * sizeof(T));
            *position = copied;
            return;
        }
        const unsigned int length = _M_check_len(1, "vector::_M_insert_aux");
        const unsigned int before = position - Iterator<T>(impl.start);
        this->insertGrown(position.base(), value, length, before);
    }
};

template <class T>
inline void iter_swap(Iterator<T> left, Iterator<T> right)
{
    T value = *left;
    *left = *right;
    *right = value;
}

template <class T>
inline void random_shuffle(Iterator<T> first, Iterator<T> last)
{
    if (first == last)
        return;
    for (Iterator<T> i = first + 1; i != last; ++i)
        iter_swap(i, first + lrand48() % ((i - first) + 1));
}

}

typedef std::basic_string<char, std::char_traits<char>, GameAllocator<char> > GameString;
typedef std::vector<int, GameAllocator<int> > IntVector;

// Retail has this member and WeaponManager::getInstance as functions of their own. Emitting them here too
// delays their inlining until after branch prediction, which decides the block order of LoadStock.
template int GameString::compare(const GameString &) const;

class Stream {
public:
    Stream();
    virtual ~Stream() {}
    virtual void Close();

private:
    bool isOpen;
};

class ResStream : public Stream {
public:
    ResStream(const char *name, int mode);
    virtual ~ResStream();

private:
    unsigned char unknown_08[1048];
};

class DataStream : public Stream {
public:
    enum endian { LITTLE, BIG };

    DataStream(Stream &stream, endian order);
    virtual ~DataStream() {}
    virtual void Close();
    int ReadInt();
    void ReadString(GameString &text);
    void Skip(int count);

private:
    Stream *stream;
    int unknown_0c;
};

namespace Structs {
struct ShopStock {
    void Read(DataStream &stream);

    bool unknown_00;
    IntVector items; // Identifiers of shop items.
    IntVector unknown_10;
    IntVector unknown_1c;
    GameString name;
    bool unknown_2c;
    IntVector unknown_30;
    IntVector unknown_3c;
};
}

class Player;
class WeaponInfos;

class PlayerBase {
public:
    unsigned char unknown_000[1792];
    WeaponInfos *weaponInfos;
};

class Player : public PlayerBase {
public:
    static Player *s_player;
};

class Weapon {
public:
    int getAmmoType() const;
};

class WeaponManager {
public:
    WeaponManager();
    ~WeaponManager();
    // Stand-in for callers elsewhere in the retail file: without used WeaponShop::LoadStock does not match.
    __attribute__((used)) static WeaponManager *getInstance()
    {
        static WeaponManager s_weaponManager;
        return &s_weaponManager;
    }

    int getWeaponTypeFromMetatype(int metatype);
    Weapon *getWeaponInList(int type, WeaponInfos &infos);
    bool hasWeapon(int type, WeaponInfos &infos) const;

private:
    int unknown_00[27];
};

class WeaponItem {
public:
    virtual bool isBought(Player *player) const;
    virtual bool Buy(Player *player, bool unknown);
    virtual void ThrowOut(Player *player);
    virtual bool isLocked(Player *player) const;

    int id;
    unsigned char unknown_08[48];
    int ammoType;
    unsigned char unknown_3c[12];
    int metatype;
    int requiredItem; // Must be bought before this item is sold.
};

class ShopItemManager {
public:
    typedef std::vector<WeaponItem, GameAllocator<WeaponItem> > WeaponList;

    bool IsBoughtByName(int item, Player *player);

    WeaponList weapons;
    WeaponList ammunitions;
};

class Application {
public:
    static Application *GetInstance() { return s_application; }

    static Application *s_application;

    unsigned char unknown_00000[0x17aec];
    ShopItemManager *shopItemManager;
};

typedef std::vector<WeaponItem *, GameAllocator<WeaponItem *> > WeaponStock;

class WeaponShop {
public:
    virtual ~WeaponShop();
    virtual void LoadStock(const GameString &name);

private:
    int itemType;
    int shopId;
    WeaponStock m_weapons;
    WeaponStock m_ammunitions;
    WeaponStock m_stock;
    bool m_addsRandomWeapon;
    bool m_addsOwnedWeapons;
};

void WeaponShop::LoadStock(const GameString &name)
{
    ResStream resource("./ShopStock.gmap", 1);
    DataStream data(resource, DataStream::LITTLE);
    const int count = data.ReadInt();
    ShopItemManager *const manager = Application::GetInstance()->shopItemManager;
    for (int i = 0; i < count; ++i) {
        data.Skip(4);
        Structs::ShopStock stock;
        stock.Read(data);
        if (stock.name == name) {
            Player *const player = Player::s_player;
            WeaponManager *const weaponManager = WeaponManager::getInstance();
            WeaponInfos *const infos = player->weaponInfos;
            m_addsRandomWeapon = stock.unknown_2c;
            m_addsOwnedWeapons = stock.unknown_00;
            for (std::Iterator<int> id = stock.unknown_3c.begin(); id != stock.unknown_3c.end(); ++id) {
                for (std::Iterator<WeaponItem> item = manager->weapons.begin(); item != manager->weapons.end(); ++item) {
                    if (*id == (*item).id)
                        m_weapons.push_back(&*item);
                }
            }
            if (m_addsRandomWeapon) {
                WeaponStock candidates;
                for (std::Iterator<WeaponItem> item = manager->weapons.begin(); item != manager->weapons.end(); ++item) {
                    const int type = weaponManager->getWeaponTypeFromMetatype((*item).metatype);
                    if (type != -1 && !(*item).isLocked(player) && !(*item).isBought(player)
                        && ((*item).requiredItem == -1 || manager->IsBoughtByName((*item).requiredItem, 0))) {
                        bool listed = false;
                        for (std::Iterator<WeaponItem *> weapon = m_weapons.begin(); weapon != m_weapons.end(); ++weapon) {
                            if (*weapon == &*item)
                                listed = true;
                        }
                        if (!listed)
                            candidates.push_back(&*item);
                    }
                }
                if (!candidates.empty()) {
                    std::random_shuffle(candidates.begin(), candidates.end());
                    m_weapons.push_back(candidates.front());
                }
            }
            if (m_addsOwnedWeapons) {
                for (std::Iterator<WeaponItem> item = manager->weapons.begin(); item != manager->weapons.end(); ++item) {
                    const int type = weaponManager->getWeaponTypeFromMetatype((*item).metatype);
                    if (type != -1 && weaponManager->hasWeapon(type, *infos))
                        m_weapons.push_back(&*item);
                }
            }
            for (std::Iterator<WeaponItem *> weapon = m_weapons.begin(); weapon != m_weapons.end(); ++weapon) {
                for (std::Iterator<WeaponItem> item = manager->ammunitions.begin(); item != manager->ammunitions.end(); ++item) {
                    const int type = weaponManager->getWeaponTypeFromMetatype((*weapon)->metatype);
                    if (type != -1) {
                        Weapon *const owned = weaponManager->getWeaponInList(type, *infos);
                        if (owned && owned->getAmmoType() == (*item).ammoType)
                            m_ammunitions.push_back(&*item);
                    }
                }
            }
        }
    }
}
