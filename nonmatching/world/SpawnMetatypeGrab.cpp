// FLAGS: -O3 -fno-strict-aliasing -fsigned-char --param large-unit-insns=0 --param inline-unit-growth=12
//
// 0x4bbe38: 844 bytes, retail 860. The blocks, the calls and the local copies of the deque
// functions equal retail: GCC passes &gDelayedSpawns into them as a constant only when the body of
// _M_insert_aux is present as well. Retail keeps the end of the last node in a register and in
// [sp, #8] and compares the counter as "cmp r8, r1; bge" where GCC gives "cmp ip, r8; ble"; the
// registers and spill slots follow from that. "noinline" stands for the other callers of
// _M_set_node and operator+= in the retail unit.
// Tried without a gain: the count as conditional, max or test, declared after the counter; back()
// through rbegin, end or a pointer; "used" on each helper of the deque; and each scalar pass switched
// off in turn (-fno-tree-copyrename with end() gives 860 bytes, but 184 words differ).
// Round 8, 6 attempts (one sweep of 45 forms of count, loop and element): 844 to 1084 bytes, none
// closer. The allocator spills "this" where retail spills the end of the last node. Reading the count
// again in the loop spills the right value (856 bytes), but retail computes the count once.
//
// SpawnMetatype::Grab, apart from the other spawn code because it expands the resize of the
// library's deque in line. The deque follows libstdc++ 4.4.3. The names of the members are
// inferred.

typedef unsigned int size_t;

void *CustomAlloc(size_t size);
void CustomFree(void *memory, int hint);

template <class T> class GameAllocator {
public:
    template <class U> struct rebind {
        typedef GameAllocator<U> other;
    };

    GameAllocator() throw() {}
    GameAllocator(const GameAllocator &) throw() {}
    template <class U> GameAllocator(const GameAllocator<U> &) throw() {}
    ~GameAllocator() throw() {}

    T *allocate(size_t count) { return static_cast<T *>(CustomAlloc(count * sizeof(T))); }
    void deallocate(T *memory, size_t) { CustomFree(memory, 0); }
};

extern "C" void *memmove(void *destination, const void *source, size_t size);

namespace std {

void __throw_length_error(const char *message) __attribute__((noreturn));

template <class T> inline const T &max(const T &left, const T &right) { return left < right ? right : left; }

template <class InputIterator, class OutputIterator>
OutputIterator copy(InputIterator first, InputIterator last, OutputIterator result);

template <class T> inline T *copy_backward(T *first, T *last, T *result)
{
    const int count = last - first;
    memmove(result - count, first, sizeof(T) * count);
    return result - count;
}

inline size_t __deque_buf_size(size_t size) { return size < 512 ? size_t(512 / size) : size_t(1); }

template <class T, class Reference, class Pointer> struct _Deque_iterator {
    typedef _Deque_iterator<T, T &, T *> iterator;
    typedef int difference_type;
    typedef T **_Map_pointer;

    static size_t _S_buffer_size() { return __deque_buf_size(sizeof(T)); }

    _Deque_iterator() : _M_cur(0), _M_first(0), _M_last(0), _M_node(0) {}
    _Deque_iterator(const iterator &other)
        : _M_cur(other._M_cur), _M_first(other._M_first), _M_last(other._M_last), _M_node(other._M_node)
    {
    }

    Reference operator*() const { return *_M_cur; }
    _Deque_iterator &operator--()
    {
        if (_M_cur == _M_first) {
            _M_set_node(_M_node - 1);
            _M_cur = _M_last;
        }
        --_M_cur;
        return *this;
    }
    __attribute__((noinline)) _Deque_iterator &operator+=(difference_type count)
    {
        const difference_type offset = count + (_M_cur - _M_first);
        if (offset >= 0 && offset < difference_type(_S_buffer_size())) {
            _M_cur += count;
        } else {
            const difference_type nodeOffset = offset > 0 ? offset / difference_type(_S_buffer_size())
                                                          : -difference_type((-offset - 1) / _S_buffer_size()) - 1;
            _M_set_node(_M_node + nodeOffset);
            _M_cur = _M_first + (offset - nodeOffset * difference_type(_S_buffer_size()));
        }
        return *this;
    }
    _Deque_iterator operator-(difference_type count) const
    {
        _Deque_iterator result = *this;
        return result -= count;
    }
    _Deque_iterator &operator-=(difference_type count) { return *this += -count; }
    _Deque_iterator operator+(difference_type count) const
    {
        _Deque_iterator result = *this;
        return result += count;
    }
    __attribute__((noinline)) void _M_set_node(_Map_pointer node)
    {
        _M_node = node;
        _M_first = *node;
        _M_last = _M_first + difference_type(_S_buffer_size());
    }

    T *_M_cur;
    T *_M_first;
    T *_M_last;
    _Map_pointer _M_node;
};

template <class T, class Reference, class Pointer>
inline typename _Deque_iterator<T, Reference, Pointer>::difference_type
operator-(const _Deque_iterator<T, Reference, Pointer> &left, const _Deque_iterator<T, Reference, Pointer> &right)
{
    return typename _Deque_iterator<T, Reference, Pointer>::difference_type(
               _Deque_iterator<T, Reference, Pointer>::_S_buffer_size())
        * (left._M_node - right._M_node - 1)
        + (left._M_cur - left._M_first) + (right._M_last - right._M_cur);
}

template <class ForwardIterator, class T, class Allocator>
void __uninitialized_fill_a(ForwardIterator first, ForwardIterator last, const T &value, Allocator &allocator);

template <class InputIterator, class ForwardIterator, class Allocator>
ForwardIterator __uninitialized_move_a(InputIterator first, InputIterator last, ForwardIterator result,
                                       Allocator &allocator);

template <class InputIterator, class ForwardIterator, class T, class Allocator>
void __uninitialized_move_fill(InputIterator first, InputIterator last, ForwardIterator start, ForwardIterator finish,
                               const T &value, Allocator &allocator);

template <class ForwardIterator, class T, class InputIterator, class Allocator>
ForwardIterator __uninitialized_fill_move(ForwardIterator result, ForwardIterator middle, const T &value,
                                          InputIterator first, InputIterator last, Allocator &allocator);

template <class ForwardIterator, class T> void fill(ForwardIterator first, ForwardIterator last, const T &value);

template <class T>
_Deque_iterator<T, T &, T *> copy_backward(_Deque_iterator<T, T &, T *> first, _Deque_iterator<T, T &, T *> last,
                                           _Deque_iterator<T, T &, T *> result);

template <class T, class Alloc> class _Deque_base {
public:
    typedef _Deque_iterator<T, T &, T *> iterator;

protected:
    struct _Deque_impl : Alloc {
        T **_M_map;
        size_t _M_map_size;
        iterator _M_start;
        iterator _M_finish;
    };

    Alloc &_M_get_Tp_allocator() { return *static_cast<Alloc *>(&_M_impl); }
    T *_M_allocate_node() { return _M_impl.Alloc::allocate(__deque_buf_size(sizeof(T))); }
    T **_M_allocate_map(size_t count)
    {
        return typename Alloc::template rebind<T *>::other(_M_get_Tp_allocator()).allocate(count);
    }
    void _M_deallocate_map(T **map, size_t count)
    {
        typename Alloc::template rebind<T *>::other(_M_get_Tp_allocator()).deallocate(map, count);
    }
    void _M_deallocate_node(T *node) { _M_impl.Alloc::deallocate(node, __deque_buf_size(sizeof(T))); }
    void _M_destroy_nodes(T **first, T **last)
    {
        for (T **node = first; node < last; ++node)
            _M_deallocate_node(*node);
    }

    _Deque_impl _M_impl;
};

template <class T, class Alloc> class deque : protected _Deque_base<T, Alloc> {
    typedef _Deque_base<T, Alloc> _Base;
    using _Base::_M_impl;
    using _Base::_M_allocate_map;
    using _Base::_M_allocate_node;
    using _Base::_M_deallocate_map;
    using _Base::_M_destroy_nodes;
    using _Base::_M_get_Tp_allocator;

public:
    typedef typename _Base::iterator iterator;
    typedef typename iterator::difference_type difference_type;

    iterator begin() { return _M_impl._M_start; }
    iterator end() { return _M_impl._M_finish; }
    size_t max_size() const { return size_t(-1) / sizeof(T); }
    size_t size() const { return _M_impl._M_finish - _M_impl._M_start; }
    T &back()
    {
        iterator last = end();
        --last;
        return *last;
    }
    void insert(iterator position, size_t count, const T &value) { _M_fill_insert(position, count, value); }
    void resize(size_t newSize, T value = T())
    {
        const size_t length = size();
        if (newSize < length)
            _M_erase_at_end(_M_impl._M_start + difference_type(newSize));
        else
            insert(_M_impl._M_finish, newSize - length, value);
    }

private:
    void _M_erase_at_end(iterator position)
    {
        _M_destroy_nodes(position._M_node + 1, _M_impl._M_finish._M_node + 1);
        _M_impl._M_finish = position;
    }
    static size_t _S_buffer_size() { return __deque_buf_size(sizeof(T)); }
    iterator _M_reserve_elements_at_front(size_t count)
    {
        const size_t vacancies = _M_impl._M_start._M_cur - _M_impl._M_start._M_first;
        if (count > vacancies)
            _M_new_elements_at_front(count - vacancies);
        return _M_impl._M_start - difference_type(count);
    }
    iterator _M_reserve_elements_at_back(size_t count)
    {
        const size_t vacancies = (_M_impl._M_finish._M_last - _M_impl._M_finish._M_cur) - 1;
        if (count > vacancies)
            _M_new_elements_at_back(count - vacancies);
        return _M_impl._M_finish + difference_type(count);
    }
    void _M_new_elements_at_front(size_t count);
    void _M_new_elements_at_back(size_t count);
    void _M_reallocate_map(size_t nodesToAdd, bool atFront);
    void _M_reserve_map_at_back(size_t nodesToAdd = 1)
    {
        if (nodesToAdd + 1 > _M_impl._M_map_size - (_M_impl._M_finish._M_node - _M_impl._M_map))
            _M_reallocate_map(nodesToAdd, false);
    }
    void _M_reserve_map_at_front(size_t nodesToAdd = 1)
    {
        if (nodesToAdd > size_t(_M_impl._M_start._M_node - _M_impl._M_map))
            _M_reallocate_map(nodesToAdd, true);
    }
    void _M_insert_aux(iterator position, size_t count, const T &value);
    void _M_fill_insert(iterator position, size_t count, const T &value)
    {
        if (position._M_cur == _M_impl._M_start._M_cur) {
            iterator newStart = _M_reserve_elements_at_front(count);
            __uninitialized_fill_a(newStart, _M_impl._M_start, value, _M_get_Tp_allocator());
            _M_impl._M_start = newStart;
        } else if (position._M_cur == _M_impl._M_finish._M_cur) {
            iterator newFinish = _M_reserve_elements_at_back(count);
            __uninitialized_fill_a(_M_impl._M_finish, newFinish, value, _M_get_Tp_allocator());
            _M_impl._M_finish = newFinish;
        } else {
            _M_insert_aux(position, count, value);
        }
    }
};

template <class T, class Alloc>
void deque<T, Alloc>::_M_insert_aux(iterator position, size_t count, const T &value)
{
    const difference_type before = position - _M_impl._M_start;
    const size_t length = size();
    T copied = value;
    if (before < difference_type(length / 2)) {
        iterator newStart = _M_reserve_elements_at_front(count);
        iterator oldStart = _M_impl._M_start;
        position = _M_impl._M_start + before;
        if (before >= difference_type(count)) {
            iterator middle = _M_impl._M_start + difference_type(count);
            __uninitialized_move_a(_M_impl._M_start, middle, newStart, _M_get_Tp_allocator());
            _M_impl._M_start = newStart;
            copy(middle, position, oldStart);
            fill(position - difference_type(count), position, copied);
        } else {
            __uninitialized_move_fill(_M_impl._M_start, position, newStart, _M_impl._M_start, copied,
                                      _M_get_Tp_allocator());
            _M_impl._M_start = newStart;
            fill(oldStart, position, copied);
        }
    } else {
        iterator newFinish = _M_reserve_elements_at_back(count);
        iterator oldFinish = _M_impl._M_finish;
        const difference_type after = difference_type(length) - before;
        position = _M_impl._M_finish - after;
        if (after > difference_type(count)) {
            iterator middle = _M_impl._M_finish - difference_type(count);
            __uninitialized_move_a(middle, _M_impl._M_finish, _M_impl._M_finish, _M_get_Tp_allocator());
            _M_impl._M_finish = newFinish;
            copy_backward(position, middle, oldFinish);
            fill(position, position + difference_type(count), copied);
        } else {
            __uninitialized_fill_move(_M_impl._M_finish, position + difference_type(count), copied, position,
                                      _M_impl._M_finish, _M_get_Tp_allocator());
            _M_impl._M_finish = newFinish;
            fill(position, oldFinish, copied);
        }
    }
}

template <class T, class Alloc> void deque<T, Alloc>::_M_new_elements_at_front(size_t count)
{
    if (max_size() - size() < count)
        __throw_length_error("deque::_M_new_elements_at_front");
    const size_t newNodes = (count + _S_buffer_size() - 1) / _S_buffer_size();
    _M_reserve_map_at_front(newNodes);
    for (size_t i = 1; i <= newNodes; ++i)
        *(_M_impl._M_start._M_node - i) = _M_allocate_node();
}

template <class T, class Alloc> void deque<T, Alloc>::_M_new_elements_at_back(size_t count)
{
    if (max_size() - size() < count)
        __throw_length_error("deque::_M_new_elements_at_back");
    const size_t newNodes = (count + _S_buffer_size() - 1) / _S_buffer_size();
    _M_reserve_map_at_back(newNodes);
    for (size_t i = 1; i <= newNodes; ++i)
        *(_M_impl._M_finish._M_node + i) = _M_allocate_node();
}

template <class T, class Alloc> void deque<T, Alloc>::_M_reallocate_map(size_t nodesToAdd, bool atFront)
{
    const size_t oldNodes = _M_impl._M_finish._M_node - _M_impl._M_start._M_node + 1;
    const size_t newNodes = oldNodes + nodesToAdd;
    T **newStart;
    if (_M_impl._M_map_size > 2 * newNodes) {
        newStart = _M_impl._M_map + (_M_impl._M_map_size - newNodes) / 2 + (atFront ? nodesToAdd : 0);
        if (newStart < _M_impl._M_start._M_node)
            copy(_M_impl._M_start._M_node, _M_impl._M_finish._M_node + 1, newStart);
        else
            copy_backward(_M_impl._M_start._M_node, _M_impl._M_finish._M_node + 1, newStart + oldNodes);
    } else {
        const size_t newMapSize = _M_impl._M_map_size + max(_M_impl._M_map_size, nodesToAdd) + 2;
        T **newMap = _M_allocate_map(newMapSize);
        newStart = newMap + (newMapSize - newNodes) / 2 + (atFront ? nodesToAdd : 0);
        copy(_M_impl._M_start._M_node, _M_impl._M_finish._M_node + 1, newStart);
        _M_deallocate_map(_M_impl._M_map, _M_impl._M_map_size);
        _M_impl._M_map = newMap;
        _M_impl._M_map_size = newMapSize;
    }
    _M_impl._M_start._M_set_node(newStart);
    _M_impl._M_finish._M_set_node(newStart + oldNodes - 1);
}
}

class SpawnZone;

// A spawn that waits until its objects are loaded.
struct DelayedSpawn {
    DelayedSpawn() : zone(0), type(0), isPreloading(false) {}

    SpawnZone *zone;
    int type;
    bool isPreloading;
};

extern std::deque<DelayedSpawn, GameAllocator<DelayedSpawn> > gDelayedSpawns;

class GameObjectManager {
public:
    // What the manager knows about one type of object.
    struct ObjectType {
        unsigned char unknown_00[32];
        bool isStreamed;
        unsigned char unknown_21[23];
    };

    static GameObjectManager sGom;

    unsigned char unknown_00[16];
    ObjectType *types;
};

class SpawnMetatype {
public:
    void Grab(SpawnZone *zone);

private:
    int type;
    int preloadCount;
    unsigned char unknown_08[36];
    int useCount;
};

void SpawnMetatype::Grab(SpawnZone *zone)
{
    if (GameObjectManager::sGom.types[type].isStreamed) {
        if (useCount++ == 0) {
            const int count = preloadCount < 1 ? 1 : preloadCount;
            for (int i = 0; i < count; ++i) {
                gDelayedSpawns.resize(gDelayedSpawns.size() + 1);
                DelayedSpawn &spawn = gDelayedSpawns.back();
                spawn.zone = zone;
                spawn.type = type;
                spawn.isPreloading = true;
            }
        }
    }
}
