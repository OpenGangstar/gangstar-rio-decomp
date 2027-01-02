// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// 4 of 448 words differ: the loop over "cine_lights" compares unsigned in retail (lsrs/beq at +0x31c, bcs at +0x35c,
// bcc at +0x48c), here signed. Everything else, all registers included, agrees.
// With the unsigned "<" the size is right, but GCC swaps the operands of "first != last" in the copies made for the
// two zone loops. The cause is in the second value range pass: it replaces the old end by the end of the storage,
// under the name of an ASSERT_EXPR, and folding puts the lower SSA name number first. That number comes from the
// list of released names, so it depends on small details of the code before it.
// The empty loop of _Destroy is needed: GCC removes it, but it counts for the names and the block frequencies.
// push_back must test "!=" with the growth in the else part. With "==" and the unsigned "<" all registers agree too,
// but the growth then ends in a jump, and GCC orders the stores and loads after it differently (14 words).
// Attempts in round 5: 5 (shared container header, library details, forms of the loops, of push_back and of the last
// loop; about 150 variants in all).
// Attempts in round 6: 3, none better, so 8 in all. An explicit instance of vector<CLightSceneNode *>::size(), which
// retail has at 0x5d8670, changes nothing, because that member is a call here already. AddCineLight and RemoveCineLights
// as neighbours change nothing either. 32 forms of the loops, one helper for both loops among them, are worse.
// Attempts in round 8: 3, none better. Combinations of index and iterator forms of the three loops, int indexes against
// the unsigned size, other loop conditions, and an explicit instance of the destructor of intrusive_ptr<CMaterial>.
// Attempts in round 10: 6 and the usual flags, limit reached, none better. With unsigned loops two changes each correct
// the operands in part. (1) An early return in _M_check_len, with zone_lights[i]: the zone loop is then exact and only
// the cine loop has them swapped. (2) A "return" after the insertion in push_back instead of the else part, with the
// conditional expression in _M_check_len, a local copy of the element in the cine loop and "*(active.begin() + i)" in the
// last loop: all operands are right, but the copy of the element makes the code 8 bytes shorter. Not found: a form of (2)
// that keeps the reference to the element.
// Attempts in round 9: 1, not better. 24 forms of the first two insertions, of both zone loops as "while" or with a
// reference to the element, all with the unsigned size: the operands of "first != last" stay swapped.
// Attempts in round 12: 2, searches of 44 and 36 forms, none better. Eleven forms of the cine loop with both forms of
// _M_check_len, and three forms of push_back with two of the last loop. The best unsigned form differs in 58 words.
// Attempts in round 17: 4, none better (searches of 36, 48, 46 and 48 forms). The cause is now known for the cine loop.
// PRE numbers the old end ("prephitmp", its 23rd temporary) from the released names. With the unsigned "<" it gets a low
// number (232), below that of the end of the storage (363), and the operands swap. The names before it come in a run,
// one for each variable in memory that the loops merge (active, material, count four times, size() twice, one
// partition). The run is two names too short: the alias pass puts the size() temporaries of the first two insertions
// into the partition, because its estimate of the virtual operands is above 1000 until then (945 afterwards). The signed
// "<" releases more names elsewhere, which is why it fits. So look for a library form with about six calls or stores
// fewer before the alias pass; -fdump-tree-alias-all shows the count. copy_backward written out with
// __builtin_memmove, as in the library, makes the zone loop right with the unsigned "<", but not the cine loop (94
// words). Without effect on the partition: max_size() of the allocator, begin() + index, other forms of _M_check_len,
// a conversion operator, int or unsigned long indexes, the forms of the element in each loop.
// Round 18: the matching UpdateInfo as its neighbour, in front or behind, changes nothing here.
void *CustomAlloc(unsigned int size);
void CustomFree(void *pointer, int hint);

inline void *operator new(__SIZE_TYPE__, void *pointer) throw() { return pointer; }

template <typename T>
class GameAllocator {
public:
    typedef unsigned int size_type;
    typedef T *pointer;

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
    __normal_iterator operator+(const difference_type &count) const { return __normal_iterator(current + count); }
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

template <typename Left, typename Right, typename Container>
inline bool operator!=(const __normal_iterator<Left, Container> &a, const __normal_iterator<Right, Container> &b)
{
    return a.base() != b.base();
}

}

namespace std {

void __throw_length_error(const char *message) __attribute__((noreturn)); // Unnamed in retail.

template <typename T>
inline const T &max(const T &a, const T &b)
{
    return a < b ? b : a;
}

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
inline T *copy_pointers(T *first, T *last, T *result)
{
    return __copy_move<false, true, random_access_iterator_tag>::__copy_m(first, last, result);
}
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
    ~_Vector_base() { _M_deallocate(_M_impl._M_start, _M_impl._M_end_of_storage - _M_impl._M_start); }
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
    using _Base::_M_deallocate;
    using _Base::_M_impl;
    using _Base::_M_get_Tp_allocator;

public:
    typedef unsigned int size_type;
    typedef T *pointer;
    typedef __gnu_cxx::__normal_iterator<T *, vector> iterator;
    typedef __gnu_cxx::__normal_iterator<const T *, vector> const_iterator;

    vector() {}
    ~vector() { std::_Destroy(_M_impl._M_start, _M_impl._M_finish, _M_get_Tp_allocator()); }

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
    size_type max_size() const { return size_type(-1) / sizeof(T); }
    size_type capacity() const { return size_type(_M_impl._M_end_of_storage - _M_impl._M_start); }

    void push_back(const T &value)
    {
        if (_M_impl._M_finish != _M_impl._M_end_of_storage) {
            _M_impl.construct(_M_impl._M_finish, value);
            ++_M_impl._M_finish;
        } else {
            _M_insert_aux(end(), value);
        }
    }
    void resize(size_type new_size, T value = T())
    {
        if (new_size < size())
            _M_erase_at_end(_M_impl._M_start + new_size);
        else
            insert(end(), new_size - size(), value);
    }
    void insert(iterator position, size_type count, const T &value) { _M_fill_insert(position, count, value); }

private:
    size_type _M_check_len(size_type count, const char *caller) const
    {
        if (max_size() - size() < count)
            __throw_length_error(caller);
        const size_type length = size() + std::max(size(), count);
        return length < size() || length > max_size() ? max_size() : length;
    }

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


int subtractAndFetch(volatile int *value, int amount); // Unnamed in retail.
void operator delete(void *pointer) throw();

namespace glitch {
namespace video {

class CMaterial {
public:
    ~CMaterial();
    void removeFromRootSceneNode() const;

    void drop() const
    {
        if (subtractAndFetch(&references, 1) == 0)
            delete this;
    }

    mutable int references;
};

inline void intrusive_ptr_release(const CMaterial *material)
{
    if (material->references == 2)
        material->removeFromRootSceneNode();
    material->drop();
}

}
}

namespace boost {

template <typename T>
class intrusive_ptr {
public:
    intrusive_ptr() : px(0) {}
    ~intrusive_ptr()
    {
        if (px)
            intrusive_ptr_release(px);
    }

    T *get() const { return px; }

private:
    T *px;
};

}

namespace glitch {
namespace scene {

class ISceneNode;
class CLightSceneNode;

// Collects the nodes of a frame. The class name and the meaning of the arguments are not known.
class RenderList {
public:
    virtual void unknown_00();
    virtual void unknown_04();
    virtual void registerNode(CLightSceneNode *node, int unknown_1,
                              const boost::intrusive_ptr<video::CMaterial> &material, int unknown_3, int unknown_4,
                              int unknown_5, int unknown_6);
};

// Partial layout.
class CSceneManager {
public:
    unsigned char unknown_00[0x2c];
    RenderList *render_list;
};

}
}

// Partial layout.
class DayTime {
public:
    ~DayTime();
    void RegisterLights(glitch::scene::CSceneManager *manager);

private:
    typedef std::vector<glitch::scene::CLightSceneNode *, GameAllocator<glitch::scene::CLightSceneNode *> > LightList;

    unsigned char unknown_000[0x100];
    boost::intrusive_ptr<glitch::scene::CLightSceneNode> lights[2]; // +0x100
    unsigned char unknown_108[0x64];
    glitch::scene::ISceneNode *light_parents[2]; // +0x16c
    unsigned char unknown_174[0x14];
    LightList zone_lights; // +0x188
    LightList cine_lights; // +0x194
};

void DayTime::RegisterLights(glitch::scene::CSceneManager *manager)
{
    LightList active;
    if (light_parents[0])
        active.push_back(lights[0].get());
    if (light_parents[1])
        active.push_back(lights[1].get());
    for (unsigned int i = 0; i < zone_lights.size(); ++i)
        active.push_back(*(zone_lights.begin() + i));
    for (int i = 0; i < (int)cine_lights.size(); ++i)
        active.push_back(cine_lights[i]);
    for (unsigned int i = 0; i < active.size(); ++i) {
        glitch::scene::CLightSceneNode *light = active[i];
        boost::intrusive_ptr<glitch::video::CMaterial> material;
        manager->render_list->registerNode(light, 0, material, 0, 1, 0, 0);
    }
}
