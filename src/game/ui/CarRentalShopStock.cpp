// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fstack-protector
// CarRentalShop::LoadStock and CustomShop::LoadStock, apart from the other functions of the shops because they need
// whole vector and string types. Partial layouts; members without a name in the binary are named after their use,
// unknown_ members after their offset.
// The two functions must share a file: in retail all shops stand next to each other, from one source file. GCC
// inlines the three push_back calls of CustomShop::LoadStock in an order that is a tie in the inliner's heap,
// and only the calls of CarRentalShop::LoadStock in the same heap put the legs list last, as in retail.
#include <stddef.h>

extern "C" {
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
    Iterator operator++(int) { return Iterator(current++); }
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
        if (length < size() || length > max_size())
            return max_size();
        return length;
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

}

typedef std::basic_string<char, std::char_traits<char>, GameAllocator<char> > GameString;
typedef std::vector<int, GameAllocator<int> > IntVector;

// Retail has this member as a function of its own.
template int GameString::compare(const GameString &) const;

namespace glf {
class Console {
public:
    static void Println(const char *format, ...);
};
}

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

struct CarRentalItem {
    int unknown_00;
    int id;
    unsigned char unknown_08[52];
};

class StringManager {
public:
    const char *getString(int id) const;
};

class CustomItem {
public:
    int getId() const { return id; }

private:
    int unknown_00;
    int id;
    unsigned char unknown_08[72];
};

class ShopItemManager {
public:
    typedef std::vector<CustomItem, GameAllocator<CustomItem> > CustomItemList;
    typedef std::vector<CarRentalItem, GameAllocator<CarRentalItem> > CarList;

    CarList &getCars() { return cars; }

    unsigned char unknown_00[24];
    CustomItemList headItems;
    CustomItemList torsoItems;
    CustomItemList legsItems;
    CarList cars;
};

class Application {
public:
    static Application *GetInstance() { return s_application; }

    static Application *s_application;

    unsigned char unknown_00000[0x17ae8];
    StringManager *stringManager;
    ShopItemManager *shopItemManager;
};

typedef std::vector<CustomItem *, GameAllocator<CustomItem *> > CustomStock;

class CarRentalShop {
public:
    virtual ~CarRentalShop();
    virtual void LoadStock(const GameString &name);

private:
    int itemType;
    int shopId;
    std::vector<CarRentalItem *, GameAllocator<CarRentalItem *> > vehicles;
};

void CarRentalShop::LoadStock(const GameString &name)
{
    ResStream resource("./ShopStock.gmap", 1);
    DataStream data(resource, DataStream::LITTLE);
    const int count = data.ReadInt();
    vehicles.clear();
    ShopItemManager *const manager = Application::GetInstance()->shopItemManager;
    glf::Console::Println("ShopStock (size: %i) %s:\n", count, name.c_str());
    for (int i = 0; i < count; ++i) {
        data.Skip(4);
        Structs::ShopStock stock;
        stock.Read(data);
        glf::Console::Println("\t[%s]\n", stock.name.c_str());
        if (stock.name == name) {
            for (std::Iterator<int> item = stock.items.begin(), last = stock.items.end(); item != last; ++item) {
                ShopItemManager::CarList &cars = manager->getCars();
                for (std::Iterator<CarRentalItem> car = cars.begin(), lastCar = cars.end(); car != lastCar; ++car) {
                    if (*item == (*car).id) {
                        glf::Console::Println("\t\t[%s]\n",
                                              Application::GetInstance()->stringManager->getString((*car).id));
                        vehicles.push_back(&*car);
                    }
                }
            }
        }
    }
}

class CustomShop {
public:
    virtual ~CustomShop();
    virtual void LoadStock(const GameString &name);

private:
    int itemType;
    int shopId;
    CustomStock unknown_0c;
    CustomStock unknown_18;
    CustomStock unknown_24;
};

void CustomShop::LoadStock(const GameString &name)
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
            for (std::Iterator<CustomItem> item = manager->headItems.begin(); item != manager->headItems.end(); ++item) {
                for (std::Iterator<int> id = stock.unknown_10.begin(); id != stock.unknown_10.end();) {
                    if (*id++ == (*item).getId())
                        unknown_0c.push_back(&*item);
                }
            }
            for (std::Iterator<CustomItem> item = manager->torsoItems.begin(); item != manager->torsoItems.end(); ++item) {
                for (std::Iterator<int> id = stock.unknown_30.begin(); id != stock.unknown_30.end();) {
                    if (*id++ == (*item).getId())
                        unknown_18.push_back(&*item);
                }
            }
            for (std::Iterator<CustomItem> item = manager->legsItems.begin(); item != manager->legsItems.end(); ++item) {
                for (std::Iterator<int> id = stock.unknown_1c.begin(); id != stock.unknown_1c.end();) {
                    if (*id++ == (*item).getId())
                        unknown_24.push_back(&*item);
                }
            }
        }
    }
}
