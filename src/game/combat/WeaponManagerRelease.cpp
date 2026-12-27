// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// The weapon information pool, apart from WeaponManager.cpp because it needs a fuller vector.
extern "C" void *memmove(void *destination, const void *source, unsigned int size);
void *CustomAlloc(unsigned int size);
void CustomFree(void *pointer, int hint);

inline void *operator new(__SIZE_TYPE__, void *pointer) throw() { return pointer; }

template <typename T>
class GameAllocator {
public:
    typedef unsigned int size_type;

    T *allocate(size_type count, const void * = 0) { return static_cast<T *>(CustomAlloc(count * sizeof(T))); }
    void deallocate(T *memory, size_type) { CustomFree(memory, 0); }
    void construct(T *at, const T &value) { ::new (static_cast<void *>(at)) T(value); }
};

// The parts of the libstdc++ vector that this file uses, in the shape of GCC 4.4's headers.
// Functions that are only declared stay out of line in the game.
namespace __gnu_cxx {

template <typename Iterator, typename Container>
class __normal_iterator {
public:
    typedef int difference_type;

    explicit __normal_iterator(const Iterator &pointer) : current(pointer) {}
    __typeof__(**(Iterator *)0) &operator*() const { return *current; }
    __normal_iterator operator+(int count) const { return __normal_iterator(current + count); }
    bool operator!=(const __normal_iterator &other) const { return current != other.current; }
    const Iterator &base() const { return current; }

private:
    Iterator current;
};

template <typename Iterator, typename Container>
inline typename __normal_iterator<Iterator, Container>::difference_type operator-(
    const __normal_iterator<Iterator, Container> &a, const __normal_iterator<Iterator, Container> &b)
{
    return a.base() - b.base();
}

}

namespace std {

void __throw_length_error(const char *message) __attribute__((noreturn)); // Unnamed in retail.

template <typename T>
inline const T &max(const T &a, const T &b)
{
    return a < b ? b : a;
}

template <typename T, typename Container>
inline void copy(__gnu_cxx::__normal_iterator<T, Container> first, __gnu_cxx::__normal_iterator<T, Container> last,
                 __gnu_cxx::__normal_iterator<T, Container> result)
{
    memmove(result.base(), first.base(), (last.base() - first.base()) * sizeof(*first.base()));
}

template <typename From, typename To>
To copy_backward(From first, From last, To result);

template <typename Iterator, typename Alloc>
inline void _Destroy(Iterator, Iterator, Alloc &)
{
}

template <typename From, typename To, typename T>
inline To __uninitialized_copy_a(From first, From last, To result, GameAllocator<T> &allocator)
{
    To current = result;
    for (; first != last; ++first, ++current)
        allocator.construct(&*current, *first);
    return current;
}

template <typename From, typename To, typename Alloc>
inline To __uninitialized_move_a(From first, From last, To result, Alloc &allocator)
{
    return __uninitialized_copy_a(first, last, result, allocator);
}

template <typename T, typename Alloc>
struct _Vector_base {
    struct _Vector_impl : public Alloc {
        _Vector_impl() : Alloc(), _M_start(0), _M_finish(0), _M_end_of_storage(0) {}

        T *_M_start;
        T *_M_finish;
        T *_M_end_of_storage;
    };

    Alloc &_M_get_Tp_allocator() { return *static_cast<Alloc *>(&_M_impl); }
    T *_M_allocate(unsigned int count) { return count != 0 ? _M_impl.allocate(count) : 0; }
    void _M_deallocate(T *memory, unsigned int count)
    {
        if (memory)
            _M_impl.deallocate(memory, count);
    }

    _Vector_impl _M_impl;
};

template <typename T, typename Alloc>
class vector : protected _Vector_base<T, Alloc> {
    typedef _Vector_base<T, Alloc> _Base;
    using _Base::_M_allocate;
    using _Base::_M_impl;
    using _Base::_M_get_Tp_allocator;

public:
    typedef unsigned int size_type;
    typedef T *pointer;
    typedef __gnu_cxx::__normal_iterator<T *, vector> iterator;

    iterator begin() { return iterator(_M_impl._M_start); }
    iterator end() { return iterator(_M_impl._M_finish); }
    // Retail keeps one copy of this function and calls it.
    size_type size() const;
    size_type count() const { return size_type(_M_impl._M_finish - _M_impl._M_start); } // Inferred: end() - begin().
    bool empty() const { return _M_impl._M_start == _M_impl._M_finish; }
    T &operator[](size_type index) { return *(_M_impl._M_start + index); }
    size_type max_size() const { return size_type(-1) / sizeof(T); }

    iterator erase(iterator position)
    {
        if (position + 1 != end())
            std::copy(position + 1, end(), position);
        --_M_impl._M_finish;
        return position;
    }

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
    size_type _M_check_len(size_type count, const char *caller) const
    {
        if (max_size() - size() < count)
            __throw_length_error(caller);
        const size_type length = size() + std::max(size(), count);
        return length < size() || length > max_size() ? max_size() : length;
    }

    void _M_insert_aux(iterator position, const T &value)
    {
        if (_M_impl._M_finish != _M_impl._M_end_of_storage) {
            _M_impl.construct(_M_impl._M_finish, *(_M_impl._M_finish - 1));
            ++_M_impl._M_finish;
            T copied = value;
            std::copy_backward(position.base(), _M_impl._M_finish - 2, _M_impl._M_finish - 1);
            *position = copied;
        } else {
            const size_type length = _M_check_len(size_type(1), "vector::_M_insert_aux");
            const size_type elements_before = position - begin();
            pointer new_start(_M_allocate(length));
            pointer new_finish(new_start);
            _M_impl.construct(new_start + elements_before, value);
            new_finish = 0;
            new_finish = std::__uninitialized_move_a(_M_impl._M_start, position.base(), new_start,
                                                     _M_get_Tp_allocator());
            ++new_finish;
            new_finish = std::__uninitialized_move_a(position.base(), _M_impl._M_finish, new_finish,
                                                     _M_get_Tp_allocator());
            std::_Destroy(_M_impl._M_start, _M_impl._M_finish, _M_get_Tp_allocator());
            _M_deallocate(_M_impl._M_start, _M_impl._M_end_of_storage - _M_impl._M_start);
            _M_impl._M_start = new_start;
            _M_impl._M_finish = new_finish;
            _M_impl._M_end_of_storage = new_start + length;
        }
    }

};

}

class WeaponInfos {
public:
    ~WeaponInfos();

    unsigned char unknown_00[299];
    bool used; // Taken from the pool.
};

extern unsigned int gMaxWeaponInfoPoolSize;
extern unsigned int gInitialWeaponInfoPoolSize;

// These declarations delay the inlining of the functions, as in the original source file.
extern template WeaponInfos **const &__gnu_cxx::__normal_iterator<WeaponInfos **, std::vector<WeaponInfos *, GameAllocator<WeaponInfos *> > >::base() const;
extern template unsigned int std::vector<WeaponInfos *, GameAllocator<WeaponInfos *> >::count() const;

class WeaponManager {
public:
    void createWeaponInfoPool(int count);
    WeaponInfos *createWeaponInfos();
    WeaponInfos *grabWeaponInfos();
    void releaseWeaponInfos(WeaponInfos *infos);

private:
    std::vector<WeaponInfos *, GameAllocator<WeaponInfos *> > pool;
};

void WeaponManager::releaseWeaponInfos(WeaponInfos *infos)
{
    const unsigned int count = pool.count();
    if (count < gMaxWeaponInfoPoolSize) {
        infos->used = false;
        return;
    }
    for (unsigned int i = 0; i < count; ++i) {
        WeaponInfos *const current = pool[i];
        if (current == infos) {
            if (infos) {
                delete infos;
                infos = 0;
            }
            pool.erase(pool.begin() + i);
            break;
        }
    }
}
