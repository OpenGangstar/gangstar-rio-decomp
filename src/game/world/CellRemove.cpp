// FLAGS: -O3 -fno-strict-aliasing -fsigned-char --param large-unit-insns=0 --param inline-unit-growth=5
// The inlining limits are fitted and stand for the size of retail's larger source file: without them Cell::remove() has
// 636 bytes in place of 796.
// The game reached GCC's unit growth limit here: size() is inlined in some places and called in others.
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
    void destroy(T *at) { at->~T(); }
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
    __normal_iterator &operator++()
    {
        ++current;
        return *this;
    }
    const Iterator &base() const { return current; }

private:
    Iterator current;
};

template <typename Iterator, typename Container>
typename __normal_iterator<Iterator, Container>::difference_type operator-(
    const __normal_iterator<Iterator, Container> &a, const __normal_iterator<Iterator, Container> &b);

template <typename Left, typename Right, typename Container>
inline bool operator!=(const __normal_iterator<Left, Container> &a, const __normal_iterator<Right, Container> &b)
{
    return a.base() != b.base();
}

}

namespace std {

struct random_access_iterator_tag;

template <bool IsMove, bool IsSimple, typename Category>
struct __copy_move {
    template <typename T>
    static T *__copy_m(const T *first, const T *last, T *result);
};

template <typename T>
struct __niter_base {
    static T get(T it) { return it; }
};

template <typename Iterator, typename Container>
struct __niter_base<__gnu_cxx::__normal_iterator<Iterator, Container> > {
    static Iterator get(__gnu_cxx::__normal_iterator<Iterator, Container> it) { return it.base(); }
};

template <typename T>
inline T *copy_pointers(const T *first, const T *last, T *result)
{
    return __copy_move<false, true, random_access_iterator_tag>::__copy_m(first, last, result);
}

template <typename From, typename To>
inline To copy(From first, From last, To result)
{
    return To(copy_pointers(__niter_base<From>::get(first), __niter_base<From>::get(last),
                            __niter_base<To>::get(result)));
}

template <typename From, typename To>
To copy_backward(From first, From last, To result);

template <typename Iterator, typename T>
inline void fill(Iterator first, Iterator last, const T &value)
{
    const T copied = value;
    for (; first != last; ++first)
        *first = copied;
}

template <typename Iterator, typename Alloc>
inline void _Destroy(Iterator first, Iterator last, Alloc &allocator)
{
    for (; first != last; ++first)
        allocator.destroy(&*first);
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

template <typename Iterator, typename T, typename U>
inline void __uninitialized_fill_n_a(Iterator first, unsigned int count, const T &value, GameAllocator<U> &allocator)
{
    Iterator current = first;
    for (; count > 0; --count, ++current)
        allocator.construct(&*current, value);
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
    typedef __gnu_cxx::__normal_iterator<const T *, vector> const_iterator;

    vector &operator=(const vector &other)
    {
        if (&other != this) {
            const size_type length = other.size();
            if (length > capacity()) {
                pointer copied = _M_allocate_and_copy(length, other.begin(), other.end());
                std::_Destroy(_M_impl._M_start, _M_impl._M_finish, _M_get_Tp_allocator());
                _M_deallocate(_M_impl._M_start, _M_impl._M_end_of_storage - _M_impl._M_start);
                _M_impl._M_start = copied;
                _M_impl._M_end_of_storage = _M_impl._M_start + length;
            } else if (size() >= length) {
                std::_Destroy(std::copy(other.begin(), other.end(), begin()), end(), _M_get_Tp_allocator());
            } else {
                std::copy(other._M_impl._M_start, other._M_impl._M_start + size(), _M_impl._M_start);
                std::__uninitialized_copy_a(other._M_impl._M_start + size(), other._M_impl._M_finish,
                                            _M_impl._M_finish, _M_get_Tp_allocator());
            }
            _M_impl._M_finish = _M_impl._M_start + length;
        }
        return *this;
    }

    iterator begin() { return iterator(_M_impl._M_start); }
    const_iterator begin() const { return const_iterator(_M_impl._M_start); }
    iterator end() { return iterator(_M_impl._M_finish); }
    const_iterator end() const { return const_iterator(_M_impl._M_finish); }
    T &operator[](size_type index) { return *(_M_impl._M_start + index); }
    T &back() { return *(_M_impl._M_finish - 1); }
    size_type size() const { return size_type(_M_impl._M_finish - _M_impl._M_start); }
    size_type capacity() const { return size_type(_M_impl._M_end_of_storage - _M_impl._M_start); }

    void resize(size_type new_size, T value = T())
    {
        if (new_size < size())
            _M_erase_at_end(_M_impl._M_start + new_size);
        else
            insert(end(), new_size - size(), value);
    }
    void insert(iterator position, size_type count, const T &value) { _M_fill_insert(position, count, value); }

private:
    size_type _M_check_len(size_type count, const char *caller) const;

    template <typename Iterator>
    pointer _M_allocate_and_copy(size_type count, Iterator first, Iterator last)
    {
        pointer result = _M_allocate(count);
        std::__uninitialized_copy_a(first, last, result, _M_get_Tp_allocator());
        return result;
    }

    void _M_erase_at_end(pointer position)
    {
        std::_Destroy(position, _M_impl._M_finish, _M_get_Tp_allocator());
        _M_impl._M_finish = position;
    }

    void _M_fill_insert(iterator position, size_type count, const T &value)
    {
        if (count != 0) {
            if (size_type(_M_impl._M_end_of_storage - _M_impl._M_finish) >= count) {
                T copied = value;
                const size_type elements_after = end() - position;
                pointer old_finish(_M_impl._M_finish);
                if (elements_after > count) {
                    std::__uninitialized_move_a(_M_impl._M_finish - count, _M_impl._M_finish, _M_impl._M_finish,
                                                _M_get_Tp_allocator());
                    _M_impl._M_finish += count;
                    std::copy_backward(position.base(), old_finish - count, old_finish);
                    std::fill(position.base(), position.base() + count, copied);
                } else {
                    std::__uninitialized_fill_n_a(_M_impl._M_finish, count - elements_after, copied,
                                                  _M_get_Tp_allocator());
                    _M_impl._M_finish += count - elements_after;
                    std::__uninitialized_move_a(position.base(), old_finish, _M_impl._M_finish,
                                                _M_get_Tp_allocator());
                    _M_impl._M_finish += elements_after;
                    std::fill(position.base(), old_finish, copied);
                }
            } else {
                const size_type length = _M_check_len(count, "vector::_M_fill_insert");
                const size_type elements_before = position - begin();
                pointer new_start(_M_allocate(length));
                pointer new_finish(new_start);
                std::__uninitialized_fill_n_a(new_start + elements_before, count, value, _M_get_Tp_allocator());
                new_finish = 0;
                new_finish = std::__uninitialized_move_a(_M_impl._M_start, position.base(), new_start,
                                                         _M_get_Tp_allocator());
                new_finish += count;
                new_finish = std::__uninitialized_move_a(position.base(), _M_impl._M_finish, new_finish,
                                                         _M_get_Tp_allocator());
                std::_Destroy(_M_impl._M_start, _M_impl._M_finish, _M_get_Tp_allocator());
                _M_deallocate(_M_impl._M_start, _M_impl._M_end_of_storage - _M_impl._M_start);
                _M_impl._M_start = new_start;
                _M_impl._M_finish = new_finish;
                _M_impl._M_end_of_storage = new_start + length;
            }
        }
    }
};

}

class LevelObject;

// One square of the world grid.
class Cell {
public:
    // Stand-in for callers elsewhere in the retail file: without used Cell::remove does not match.
    __attribute__((used)) Cell &operator=(const Cell &other)
    {
        objects = other.objects;
        return *this;
    }
    void remove(LevelObject *object);

private:
    std::vector<LevelObject *, GameAllocator<LevelObject *> > objects;
};

// The last object takes the place of the removed one.
void Cell::remove(LevelObject *object)
{
    for (unsigned int i = 0; i < objects.size(); ++i) {
        if (objects[i] == object) {
            objects[i] = objects.back();
            objects.resize(objects.size() - 1);
            return;
        }
    }
}
