// FLAGS: -O3 -fno-strict-aliasing -fsigned-char --param inline-unit-growth=0 --param large-unit-insns=430
// The constructor of CustomItem, which copies a list with vector::push_back.
// CustomItem::CustomItem(ShopItem *, int): C1 at 0x4ba9ec gives the retail bytes, C2 at 0x4ba6d8 has 792 bytes,
// retail 788. The explicit instances are named weak functions of retail. They let GCC decide about std::copy_backward
// last, and the fitted unit limit stops it after C1, so that C2 calls the function as in retail. What is left in C2 is
// the order of the operands in the test for free space, "cmp r1, r3" for "cmp r3, r1", with the registers that follow
// from it. The same functions in one file with the other members of the class give the same order.
// Round 7: that order follows from GCC's numbers for the versions of the two values; no source form changed it.
extern "C" void *memmove(void *destination, const void *source, unsigned int size);

void *CustomAlloc(unsigned int size);
void CustomFree(void *memory, int pool);

inline void *operator new(__SIZE_TYPE__, void *place) throw() { return place; }

// Unnamed in the retail symbol table.
extern void atomicAdd(volatile int *value, int amount);

template <class T> class GameAllocator {
public:
    T *allocate(unsigned int count) { return static_cast<T *>(CustomAlloc(count * sizeof(T))); }
    void deallocate(T *memory, unsigned int) { CustomFree(memory, 0); }
    void construct(T *place, const T &value) { ::new (static_cast<void *>(place)) T(value); }
};

namespace __gnu_cxx {
template <class Iterator, class Container> class __normal_iterator {
public:
    typedef int difference_type;

    explicit __normal_iterator(const Iterator &pointer) : current(pointer) {}
    __typeof__(**(Iterator *)0) &operator*() const { return *current; }
    const Iterator &base() const { return current; }

private:
    Iterator current;
};

template <class Iterator, class Container>
typename __normal_iterator<Iterator, Container>::difference_type operator-(
    const __normal_iterator<Iterator, Container> &left, const __normal_iterator<Iterator, Container> &right);
}

// The parts of the libstdc++ containers that this file uses, in the shape of GCC 4.4's headers.
// Functions that are only declared stay out of line in the game.
namespace std {
template <class C> struct char_traits;

template <class C, class Traits, class Allocator> class basic_string {
    struct _Rep {
        unsigned int length;
        unsigned int capacity;
        int references;

        static unsigned int _S_empty_rep_storage[];
        static _Rep &_S_empty_rep() { return *reinterpret_cast<_Rep *>(&_S_empty_rep_storage); }

        C *characters() { return reinterpret_cast<C *>(this + 1); }
        C *share()
        {
            if (__builtin_expect(this != &_S_empty_rep(), false))
                atomicAdd(&references, 1);
            return characters();
        }
        C *_M_clone(const Allocator &allocator, unsigned int extra = 0);
        C *grab(const Allocator &allocator, const Allocator &)
        {
            return references >= 0 ? share() : _M_clone(allocator);
        }
    };

public:
    basic_string(const basic_string &other) : data(other.rep()->grab(Allocator(), Allocator())) {}

private:
    _Rep *rep() const { return &reinterpret_cast<_Rep *>(data)[-1]; }

    C *data;
};

template <class From, class To> inline To copy_backward(From first, From last, To result)
{
    const int count = last - first;
    memmove(result - count, first, sizeof(*first) * count);
    return result - count;
}

template int *copy_backward(int *first, int *last, int *result);

template <class T, class Allocator>
inline T *__uninitialized_move_a(T *first, T *last, T *result, Allocator &allocator)
{
    T *current = result;
    for (; first != last; ++first, ++current)
        allocator.construct(&*current, *first);
    return current;
}

template <class T, class Allocator> struct _Vector_base {
    struct _Vector_impl : public Allocator {
        _Vector_impl() : Allocator(), _M_start(0), _M_finish(0), _M_end_of_storage(0) {}

        T *_M_start;
        T *_M_finish;
        T *_M_end_of_storage;
    };

    Allocator &_M_get_Tp_allocator() { return *static_cast<Allocator *>(&_M_impl); }
    T *_M_allocate(unsigned int count) { return count != 0 ? _M_impl.allocate(count) : 0; }
    void _M_deallocate(T *memory, unsigned int count)
    {
        if (memory)
            _M_impl.deallocate(memory, count);
    }

    _Vector_impl _M_impl;
};

template <class T, class Allocator> class vector : protected _Vector_base<T, Allocator> {
    typedef _Vector_base<T, Allocator> _Base;
    using _Base::_M_allocate;
    using _Base::_M_deallocate;
    using _Base::_M_get_Tp_allocator;
    using _Base::_M_impl;

public:
    typedef unsigned int size_type;
    typedef T *pointer;
    typedef __gnu_cxx::__normal_iterator<T *, vector> iterator;

    iterator begin() { return iterator(_M_impl._M_start); }
    iterator end() { return iterator(_M_impl._M_finish); }
    size_type size() const { return size_type(_M_impl._M_finish - _M_impl._M_start); }
    T &operator[](size_type index) { return *(_M_impl._M_start + index); }

    void push_back(const T &value)
    {
        if (_M_impl._M_finish != _M_impl._M_end_of_storage) {
            _M_impl.construct(_M_impl._M_finish, value);
            ++_M_impl._M_finish;
        } else {
            _M_insert_aux(end(), value);
        }
    }

private:
    size_type _M_check_len(size_type count, const char *caller) const;

    void _M_insert_aux(iterator position, const T &value)
    {
        if (_M_impl._M_finish != _M_impl._M_end_of_storage) {
            _M_impl.construct(_M_impl._M_finish, *(_M_impl._M_finish - 1));
            ++_M_impl._M_finish;
            T copied = value;
            std::copy_backward(position.base(), _M_impl._M_finish - 2, _M_impl._M_finish - 1);
            *position = copied;
        } else {
            const size_type length = _M_check_len(1, "vector::_M_insert_aux");
            const size_type elements_before = position - begin();
            pointer new_start(_M_allocate(length));
            pointer new_finish(new_start);
            _M_impl.construct(new_start + elements_before, value);
            new_finish = 0;
            new_finish = std::__uninitialized_move_a(_M_impl._M_start, position.base(), new_start, _M_get_Tp_allocator());
            ++new_finish;
            new_finish = std::__uninitialized_move_a(position.base(), _M_impl._M_finish, new_finish, _M_get_Tp_allocator());
            _M_deallocate(_M_impl._M_start, _M_impl._M_end_of_storage - _M_impl._M_start);
            _M_impl._M_start = new_start;
            _M_impl._M_finish = new_finish;
            _M_impl._M_end_of_storage = new_start + length;
        }
    }
};
}

template void std::vector<int, GameAllocator<int> >::push_back(const int &value);
template std::basic_string<char, std::char_traits<char>, GameAllocator<char> >::basic_string(const basic_string &other);

typedef std::basic_string<char, std::char_traits<char>, GameAllocator<char> > GameString;

class Player;

namespace Structs {
// Partial view.
struct ShopItem {
    int unknown_00;
    std::vector<int, GameAllocator<int> > unknown_04;
    GameString module;
    int unknown_14[10];
    GameString skin;
};
}

class ShopItem {
public:
    ShopItem(Structs::ShopItem *data, int index);

    virtual bool isBought(Player *) const;
    virtual bool Buy(Player *, bool);
    virtual void ThrowOut(Player *);
    virtual bool isLocked(Player *) const;
    virtual void Lock(Player *);
    virtual void Unlock(Player *);
    virtual bool isEquipped(Player *) const;
    virtual void Equip(Player *);
    virtual void Unequip(Player *);
    virtual bool isNew(Player *) const;
    virtual void New(Player *);
    virtual void Old(Player *);
    virtual void Preview(Player *);
    virtual void ClearPreview(Player *);

protected:
    int nameId;
    int price;
    int index;
    bool bought;
    bool locked;
    bool equipped;
    bool isNewItem;
    int unknown_14;
    int unknown_18;
    int unknown_1c;
    int descriptionId;
    int unknown_24;
    bool hasLockedDescription;
    int unknown_2c;
    int unknown_30;
    int lockedDescriptionId;
};

class CustomItem : public ShopItem {
public:
    CustomItem(Structs::ShopItem *data, int index);
    ~CustomItem();

    virtual bool Buy(Player *player, bool unknown);
    virtual void ThrowOut(Player *player);
    virtual void Equip(Player *player);
    virtual void Unequip(Player *player);
    virtual void Preview(Player *);
    virtual void ClearPreview();

private:
    GameString skin;   // +0x38
    GameString module; // +0x3c
    std::vector<int, GameAllocator<int> > unknown_40;
    int unknown_4c;
};

CustomItem::CustomItem(Structs::ShopItem *data, int index)
    : ShopItem(data, index), skin(data->skin), module(data->module)
{
    for (int i = 0; i < data->unknown_04.size(); ++i)
        unknown_40.push_back(data->unknown_04[i]);
}
