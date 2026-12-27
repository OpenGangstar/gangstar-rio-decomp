// FLAGS: -O3 -fno-strict-aliasing -fsigned-char --param inline-unit-growth=0 --param large-unit-insns=445
// The constructors of CustomItem, which copy a list with vector::push_back.
// The library classes keep the layers of the libstdc++ 4.4.3 headers: with shorter ones GCC numbers its temporaries
// differently and exchanges the operands of the test for free space in C2.
// The explicit instances are named weak functions of retail. Retail expands std::copy_backward in C1 and calls it in C2,
// so the budget of its file ran out between the two; the fitted unit limit (438 to 450) stands for that point.
extern "C" void *memmove(void *destination, const void *source, unsigned int size);

void *CustomAlloc(unsigned int size);
void CustomFree(void *memory, int pool);

inline void *operator new(__SIZE_TYPE__, void *place) throw() { return place; }

// Unnamed in the retail symbol table.
extern void atomicAdd(volatile int *value, int amount);

template <class T> class GameAllocator {
public:
    GameAllocator() throw() {}
    GameAllocator(const GameAllocator &) throw() {}
    ~GameAllocator() throw() {}

    T *allocate(unsigned int count) { return static_cast<T *>(CustomAlloc(count * sizeof(T))); }
    void deallocate(T *memory, unsigned int) { CustomFree(memory, 0); }
    void construct(T *place, const T &value) { ::new (static_cast<void *>(place)) T(value); }
    void destroy(T *object) { object->~T(); }
};

template <class T> inline bool operator==(const GameAllocator<T> &, const GameAllocator<T> &)
{
    return true;
}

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
        unsigned int _M_length;
        unsigned int _M_capacity;
        int _M_refcount;

        static unsigned int _S_empty_rep_storage[];
        static _Rep &_S_empty_rep()
        {
            void *storage = reinterpret_cast<void *>(&_S_empty_rep_storage);
            return *reinterpret_cast<_Rep *>(storage);
        }

        bool _M_is_leaked() const { return _M_refcount < 0; }
        C *_M_refdata() throw() { return reinterpret_cast<C *>(this + 1); }
        C *_M_refcopy() throw()
        {
            if (__builtin_expect(this != &_S_empty_rep(), false))
                atomicAdd(&_M_refcount, 1);
            return _M_refdata();
        }
        C *_M_clone(const Allocator &allocator, unsigned int extra = 0);
        C *_M_grab(const Allocator &first, const Allocator &second)
        {
            return (!_M_is_leaked() && first == second) ? _M_refcopy() : _M_clone(first);
        }
    };

    struct _Alloc_hider : Allocator {
        _Alloc_hider(C *text, const Allocator &allocator) : Allocator(allocator), _M_p(text) {}
        C *_M_p;
    };

public:
    basic_string(const basic_string &other)
        : _M_dataplus(other._M_rep()->_M_grab(Allocator(other.get_allocator()), other.get_allocator()),
                      other.get_allocator())
    {
    }
    Allocator get_allocator() const { return _M_dataplus; }

private:
    C *_M_data() const { return _M_dataplus._M_p; }
    _Rep *_M_rep() const { return &((reinterpret_cast<_Rep *>(_M_data()))[-1]); }

    mutable _Alloc_hider _M_dataplus;
};

// The library's layers below copy_backward, for elements that memmove can move.
template <class T> inline T *__copy_move_b(const T *first, const T *last, T *result)
{
    const int count = last - first;
    memmove(result - count, first, sizeof(T) * count);
    return result - count;
}

template <class From, class To> inline To __copy_move_backward_a(From first, From last, To result)
{
    return std::__copy_move_b(first, last, result);
}

template <class T> struct __niter_base {
    static T __b(T iterator) { return iterator; }
};

template <class T> struct __miter_base {
    static T __b(T iterator) { return iterator; }
};

template <class From, class To> inline To __copy_move_backward_a2(From first, From last, To result)
{
    return To(std::__copy_move_backward_a(std::__niter_base<From>::__b(first), std::__niter_base<From>::__b(last),
                                          std::__niter_base<To>::__b(result)));
}

template <class From, class To> inline To copy_backward(From first, From last, To result)
{
    return std::__copy_move_backward_a2(std::__miter_base<From>::__b(first), std::__miter_base<From>::__b(last), result);
}

template int *copy_backward(int *first, int *last, int *result);

template <class Input, class Output, class Allocator>
inline Output __uninitialized_copy_a(Input first, Input last, Output result, Allocator &allocator)
{
    Output current = result;
    for (; first != last; ++first, ++current)
        allocator.construct(&*current, *first);
    return current;
}

template <class Input, class Output, class Allocator>
inline Output __uninitialized_move_a(Input first, Input last, Output result, Allocator &allocator)
{
    return std::__uninitialized_copy_a(first, last, result, allocator);
}

template <class Iterator, class Allocator> void _Destroy(Iterator first, Iterator last, Allocator &allocator)
{
    for (; first != last; ++first)
        allocator.destroy(&*first);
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
    _Vector_base() : _M_impl() {}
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

    vector() : _Base() {}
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

    void _M_insert_aux(iterator position, const T &value);
};

template <class T, class Allocator> void vector<T, Allocator>::_M_insert_aux(iterator position, const T &value)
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
        std::_Destroy(_M_impl._M_start, _M_impl._M_finish, _M_get_Tp_allocator());
        _M_deallocate(_M_impl._M_start, _M_impl._M_end_of_storage - _M_impl._M_start);
        _M_impl._M_start = new_start;
        _M_impl._M_finish = new_finish;
        _M_impl._M_end_of_storage = new_start + length;
    }
}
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
