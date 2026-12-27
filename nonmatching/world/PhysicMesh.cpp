// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// PhysicMesh::operator=, apart from the copy constructor in PhysicMesh.cpp because it needs the
// assignment of the library's vector.
// PhysicMesh::operator= at 0x411bc8: 1136 bytes, retail 1140. Retail compares capacity() and
// size() with the length the other way round and iterates over the materials without a copy
// of the first pointer; the remaining differences follow from the registers that this moves.
// Tried: iterator and pointer arguments, other size() forms, second uses, -fno-early-inlining.
void *CustomAlloc(unsigned int size);
void CustomFree(void *memory, int pool);
inline void *operator new(unsigned int, void *place) throw() { return place; }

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
    const __normal_iterator<Iterator, Container> &a, const __normal_iterator<Iterator, Container> &b)
{
    return a.base() - b.base();
}

template <typename Left, typename Right, typename Container>
inline bool operator!=(const __normal_iterator<Left, Container> &a, const __normal_iterator<Right, Container> &b)
{
    return a.base() != b.base();
}

}

namespace std {

struct random_access_iterator_tag;

template <typename T>
struct __niter_base {
    static T get(T it) { return it; }
};

template <typename Iterator, typename Container>
struct __niter_base<__gnu_cxx::__normal_iterator<Iterator, Container> > {
    static Iterator get(__gnu_cxx::__normal_iterator<Iterator, Container> it) { return it.base(); }
};

template <bool IsMove, bool IsSimple, typename Category>
struct __copy_move {
    template <typename T>
    static T *__copy_m(const T *first, const T *last, T *result);
};

template <typename T>
inline T *copy_pointers(const T *first, const T *last, T *result)
{
    if (__has_trivial_assign(T) && __has_trivial_copy(T))
        return __copy_move<false, true, random_access_iterator_tag>::__copy_m(first, last, result);

    for (int count = last - first; count > 0; --count) {
        *result = *first;
        ++first;
        ++result;
    }
    return result;
}

template <typename From, typename To>
inline To copy(From first, From last, To result)
{
    return To(copy_pointers(__niter_base<From>::get(first), __niter_base<From>::get(last),
                            __niter_base<To>::get(result)));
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

template <typename T, typename Alloc>
struct _Vector_base {
    struct _Vector_impl : public Alloc {
        _Vector_impl() : Alloc(), _M_start(0), _M_finish(0), _M_end_of_storage(0) {}

        T *_M_start;
        T *_M_finish;
        T *_M_end_of_storage;
    };

    _Vector_base(unsigned int count)
    {
        _M_impl._M_start = _M_allocate(count);
        _M_impl._M_finish = _M_impl._M_start;
        _M_impl._M_end_of_storage = _M_impl._M_start + count;
    }
    ~_Vector_base() { _M_deallocate(_M_impl._M_start, _M_impl._M_end_of_storage - _M_impl._M_start); }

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

    vector(const vector &other) : _Base(other.sizeInline())
    {
        _M_impl._M_finish = std::__uninitialized_copy_a(other.begin(), other.end(), _M_impl._M_start, _M_get_Tp_allocator());
    }
    ~vector() { std::_Destroy(_M_impl._M_start, _M_impl._M_finish, _M_get_Tp_allocator()); }

    vector &operator=(const vector &other)
    {
        if (&other != this) {
            const size_type length = other.sizeInline();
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
                std::__uninitialized_move_a(other._M_impl._M_start + size(), other._M_impl._M_finish,
                                            _M_impl._M_finish, _M_get_Tp_allocator());
            }
            _M_impl._M_finish = _M_impl._M_start + length;
        }
        return *this;
    }

    template <typename Iterator>
    pointer _M_allocate_and_copy(size_type count, Iterator first, Iterator last)
    {
        pointer result = _M_allocate(count);
        std::__uninitialized_copy_a(first, last, result, _M_get_Tp_allocator());
        return result;
    }

    iterator begin() { return iterator(_M_impl._M_start); }
    const_iterator begin() const { return const_iterator(_M_impl._M_start); }
    iterator end() { return iterator(_M_impl._M_finish); }
    const_iterator end() const { return const_iterator(_M_impl._M_finish); }
    T &operator[](size_type index) { return *(_M_impl._M_start + index); }
    T &back() { return *(_M_impl._M_finish - 1); }
    size_type size() const { return size_type(_M_impl._M_finish - _M_impl._M_start); }
    size_type sizeInline() const { return size_type(_M_impl._M_finish - _M_impl._M_start); }
    size_type capacity() const { return size_type(_M_impl._M_end_of_storage - _M_impl._M_start); }
};

}

// Partial views. The fields follow their use in PhysicMgr::load2.
struct PackedPosition {
    short X, Y, Z;
};

struct Neighbor {
    int unknown_00[8];
};

class MaterialMesh {
public:
    MaterialMesh(const MaterialMesh &other);
    MaterialMesh &operator=(const MaterialMesh &other);

private:
    std::vector<Neighbor, GameAllocator<Neighbor> > neighbors;
    std::vector<unsigned short, GameAllocator<unsigned short> > unknown_0c;
    bool unknown_18;
};

class PhysicMesh {
public:
    __attribute__((used)) PhysicMesh &operator=(const PhysicMesh &other)
    {
        header = other.header;
        materials = other.materials;
        positions = other.positions;
        unknown_20 = other.unknown_20;
        return *this;
    }

private:
    struct Header {
        int unknown_00;
        int unknown_04;
    } header;
    std::vector<MaterialMesh, GameAllocator<MaterialMesh> > materials;
    std::vector<PackedPosition, GameAllocator<PackedPosition> > positions;
    int unknown_20;
};

namespace std {
// Retail calls these functions in the assignment.
template <> unsigned int vector<MaterialMesh, GameAllocator<MaterialMesh> >::size() const;
template <> unsigned int vector<PackedPosition, GameAllocator<PackedPosition> >::size() const;
}
