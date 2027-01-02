// FLAGS: -O3 -fno-strict-aliasing -fsigned-char --param large-unit-insns=0 --param inline-unit-growth=23
// SpawnMetatype::Grab and SpawnMgr::CheckDelayed, the two users of the list of delayed spawns. They share
// one file because each keeps members of the list out of line in the other. The two limits are fitted: they stand in
// for the inlining budget of the original translation unit (growth 23 gives both functions, 20 and 26 only one).
//
// The list is a partial std::deque of this file's own. Where retail keeps a member as a shared copy, the member is only
// declared here, or its second user is present, so that GCC decides as it did for the whole unit.
#include "SpawnMgr.h"

// A spawn that waits until its objects are loaded. It has no constructor: GCC would otherwise copy it without its tail
// padding, and retail copies three whole words.
struct DelayedSpawn {
    SpawnZone *zone;
    int type;
    bool isPreloading;
};

template <class T> class DequeAllocator : public std::allocator<T> {
public:
    DequeAllocator() {}
    template <class U> DequeAllocator(const DequeAllocator<U> &) {}
    T *allocate(size_t count) { return static_cast<T *>(CustomAlloc(count * sizeof(T))); }
    void deallocate(T *memory, size_t) { CustomFree(memory, 0); }
    void construct(T *place, const T &value) { ::new (static_cast<void *>(place)) T(value); }
    void destroy(T *object) { object->~T(); }
};
template <> class GameAllocator<DelayedSpawn> : public DequeAllocator<DelayedSpawn> {
};
template <> class GameAllocator<DelayedSpawn *> : public DequeAllocator<DelayedSpawn *> {
public:
    GameAllocator(const GameAllocator<DelayedSpawn> &) {}
};

// The parts of libstdc++ 4.4.3's deque that the two functions use, written anew with the library's member names and
// its division into members: that division decides what the inliner sees.
namespace std {

void __throw_length_error(const char *message) __attribute__((noreturn));

// The number of elements in a node. Retail has one shared copy of the library's function and calls it where
// CheckDelayed allocates or releases a node in a rare block. Elsewhere GCC expanded it: elementsPerNode() is the same
// function for the places where that happened after the early passes, _S_buffer_size() for the others.
size_t __deque_buf_size(size_t size);

inline size_t elementsPerNode(size_t size) { return size < 512 ? 512 / size : 1; }

template <class T>
inline const T &max(const T &a, const T &b)
{
    return a < b ? b : a;
}

template <class T, class Reference, class Pointer> struct _Deque_iterator {
    typedef _Deque_iterator<T, T &, T *> iterator;
    typedef int difference_type;
    typedef T **_Map_pointer;

    static size_t _S_buffer_size() { return sizeof(T) < 512 ? 512 / sizeof(T) : 1; }

    _Deque_iterator() : _M_cur(0), _M_first(0), _M_last(0), _M_node(0) {}
    _Deque_iterator(const iterator &other)
        : _M_cur(other._M_cur), _M_first(other._M_first), _M_last(other._M_last), _M_node(other._M_node)
    {
    }

    Reference operator*() const { return *_M_cur; }
    Pointer operator->() const { return _M_cur; }
    _Deque_iterator &operator++()
    {
        ++_M_cur;
        if (_M_cur == _M_last) {
            _M_set_node(_M_node + 1);
            _M_cur = _M_first;
        }
        return *this;
    }
    _Deque_iterator &operator--()
    {
        if (_M_cur == _M_first) {
            _M_set_node(_M_node - 1);
            _M_cur = _M_last;
        }
        --_M_cur;
        return *this;
    }
    _Deque_iterator &operator+=(difference_type count); // Only declared, like _M_set_node: retail calls both.
    _Deque_iterator operator+(difference_type count) const
    {
        _Deque_iterator moved = *this;
        return moved += count;
    }
    _Deque_iterator &operator-=(difference_type count) { return *this += -count; }
    _Deque_iterator operator-(difference_type count) const
    {
        _Deque_iterator moved = *this;
        return moved -= count;
    }
    void _M_set_node(_Map_pointer node);
    // The same as _M_set_node, for _M_reallocate_map, where retail has it in line.
    void enterNode(_Map_pointer node)
    {
        _M_node = node;
        _M_first = *node;
        _M_last = _M_first + difference_type(512 / sizeof(T));
    }

    T *_M_cur;
    T *_M_first;
    T *_M_last;
    _Map_pointer _M_node;
};

template <class T, class Reference, class Pointer>
inline bool operator==(const _Deque_iterator<T, Reference, Pointer> &left,
                       const _Deque_iterator<T, Reference, Pointer> &right)
{
    return left._M_cur == right._M_cur;
}

template <class T, class Reference, class Pointer>
inline bool operator!=(const _Deque_iterator<T, Reference, Pointer> &left,
                       const _Deque_iterator<T, Reference, Pointer> &right)
{
    return !(left == right);
}

template <class T, class Reference, class Pointer>
inline typename _Deque_iterator<T, Reference, Pointer>::difference_type
operator-(const _Deque_iterator<T, Reference, Pointer> &left, const _Deque_iterator<T, Reference, Pointer> &right)
{
    typedef _Deque_iterator<T, Reference, Pointer> Iterator;
    return typename Iterator::difference_type(Iterator::_S_buffer_size()) * (left._M_node - right._M_node - 1)
           + (left._M_cur - left._M_first) + (right._M_last - right._M_cur);
}

// Retail keeps these as functions of their own. The ones with a body below are further users of the iterator's
// operator++, which GCC would otherwise expand too early.
template <class From, class To> To copy(From first, From last, To result);
template <> DelayedSpawn **copy(DelayedSpawn **first, DelayedSpawn **last, DelayedSpawn **result);
template <class Iterator, class T, class Alloc>
void __uninitialized_fill_a(Iterator first, Iterator last, const T &value, Alloc &allocator);

template <class From, class To, class Alloc>
To __uninitialized_move_a(From first, From last, To result, Alloc &allocator);
template <class T>
void fill(const _Deque_iterator<T, T &, T *> &first, const _Deque_iterator<T, T &, T *> &last, const T &value);

template <class From, class To, class T, class Alloc>
inline void __uninitialized_move_fill(From first, From last, To result, To end, const T &value, Alloc &allocator)
{
    To middle = std::__uninitialized_move_a(first, last, result, allocator);
    std::__uninitialized_fill_a(middle, end, value, allocator);
}

template <class To, class T, class From, class Alloc>
inline To __uninitialized_fill_move(To result, To middle, const T &value, From first, From last, Alloc &allocator)
{
    std::__uninitialized_fill_a(result, middle, value, allocator);
    return std::__uninitialized_move_a(first, last, middle, allocator);
}

template <class T> inline T **copy_backward(T **first, T **last, T **result)
{
    const int count = last - first;
    memmove(result - count, first, count * sizeof(T *));
    return result - count;
}

template <class Iterator, class Alloc> void _Destroy(Iterator first, Iterator last, Alloc &allocator)
{
    for (; first != last; ++first)
        allocator.destroy(&*first);
}

template <class T, class Alloc> class _Deque_base {
public:
    typedef _Deque_iterator<T, T &, T *> iterator;

protected:
    struct _Deque_impl : public Alloc {
        T **_M_map;
        size_t _M_map_size;
        iterator _M_start;
        iterator _M_finish;
    };

    Alloc &_M_get_Tp_allocator() { return *static_cast<Alloc *>(&this->_M_impl); }
    const Alloc &_M_get_Tp_allocator() const { return *static_cast<const Alloc *>(&this->_M_impl); }
    GameAllocator<T *> _M_get_map_allocator() const { return GameAllocator<T *>(_M_get_Tp_allocator()); }
    // For the nodes that an insertion adds.
    T *_M_allocate_new_node() { return _M_impl.Alloc::allocate(elementsPerNode(sizeof(T))); }
    T *_M_allocate_node() { return _M_impl.Alloc::allocate(__deque_buf_size(sizeof(T))); }
    void _M_deallocate_node(T *node) { _M_impl.Alloc::deallocate(node, __deque_buf_size(sizeof(T))); }
    T **_M_allocate_map(size_t count) { return _M_get_map_allocator().allocate(count); }
    void _M_deallocate_map(T **map, size_t count) { _M_get_map_allocator().deallocate(map, count); }
    void _M_destroy_nodes(T **first, T **last)
    {
        for (T **node = first; node < last; ++node)
            _M_impl.Alloc::deallocate(*node, iterator::_S_buffer_size());
    }

    _Deque_impl _M_impl;
};

template <class T, class Alloc> class deque : protected _Deque_base<T, Alloc> {
public:
    typedef typename _Deque_base<T, Alloc>::iterator iterator;
    typedef int difference_type;

    iterator begin() { return this->_M_impl._M_start; }
    iterator end() { return this->_M_impl._M_finish; }
    size_t size() const { return this->_M_impl._M_finish - this->_M_impl._M_start; }
    bool empty() const { return this->_M_impl._M_finish == this->_M_impl._M_start; }
    T &front() { return *begin(); }
    T &back()
    {
        iterator last = end();
        --last;
        return *last;
    }
    void resize(size_t count, T value = T())
    {
        const size_t length = size();
        if (count < length)
            _M_erase_at_end(this->_M_impl._M_start + difference_type(count));
        else
            insert(this->_M_impl._M_finish, count - length, value);
    }
    void push_front(const T &value)
    {
        if (this->_M_impl._M_start._M_cur != this->_M_impl._M_start._M_first) {
            this->_M_impl.construct(this->_M_impl._M_start._M_cur - 1, value);
            --this->_M_impl._M_start._M_cur;
        } else {
            _M_push_front_aux(value);
        }
    }
    void pop_front()
    {
        if (this->_M_impl._M_start._M_cur != this->_M_impl._M_start._M_last - 1) {
            this->_M_impl.destroy(this->_M_impl._M_start._M_cur);
            ++this->_M_impl._M_start._M_cur;
        } else {
            _M_pop_front_aux();
        }
    }
    void pop_back()
    {
        if (this->_M_impl._M_finish._M_cur != this->_M_impl._M_finish._M_first) {
            --this->_M_impl._M_finish._M_cur;
            this->_M_impl.destroy(this->_M_impl._M_finish._M_cur);
        } else {
            _M_pop_back_aux();
        }
    }
    void insert(iterator position, size_t count, const T &value) { _M_fill_insert(position, count, value); }
    iterator erase(iterator position);

protected:
    void _M_destroy_data_aux(iterator first, iterator last);
    // For allocators other than std::allocator itself: they see every element, even if its destructor does nothing.
    template <class Other> void _M_destroy_data(iterator first, iterator last, const Other &)
    {
        _M_destroy_data_aux(first, last);
    }
    void _M_erase_at_end(iterator position)
    {
        _M_destroy_data(position, end(), this->_M_get_Tp_allocator());
        this->_M_destroy_nodes(position._M_node + 1, this->_M_impl._M_finish._M_node + 1);
        this->_M_impl._M_finish = position;
    }
    iterator _M_reserve_elements_at_front(size_t count)
    {
        const size_t vacant = this->_M_impl._M_start._M_cur - this->_M_impl._M_start._M_first;
        if (count > vacant)
            _M_new_elements_at_front(count - vacant);
        return this->_M_impl._M_start - difference_type(count);
    }
    iterator _M_reserve_elements_at_back(size_t count)
    {
        const size_t vacant = (this->_M_impl._M_finish._M_last - this->_M_impl._M_finish._M_cur) - 1;
        if (count > vacant)
            _M_new_elements_at_back(count - vacant);
        return this->_M_impl._M_finish + difference_type(count);
    }
    void _M_reserve_map_at_back(size_t nodes = 1)
    {
        if (nodes + 1 > this->_M_impl._M_map_size - (this->_M_impl._M_finish._M_node - this->_M_impl._M_map))
            _M_reallocate_map(nodes, false);
    }
    void _M_reserve_map_at_front(size_t nodes = 1)
    {
        if (nodes > size_t(this->_M_impl._M_start._M_node - this->_M_impl._M_map))
            _M_reallocate_map(nodes, true);
    }
    void _M_push_front_aux(const T &value);
    void _M_pop_front_aux();
    void _M_pop_back_aux();
    void _M_fill_insert(iterator position, size_t count, const T &value);
    void _M_insert_aux(iterator position, size_t count, const T &value);
    void _M_new_elements_at_front(size_t count);
    void _M_new_elements_at_back(size_t count);
    void _M_reallocate_map(size_t nodesToAdd, bool atFront);
};

template <class T, class Alloc>
typename deque<T, Alloc>::iterator deque<T, Alloc>::erase(iterator position)
{
    iterator next = position;
    ++next;
    const difference_type index = position - begin();
    if (size_t(index) < (size() >> 1)) {
        if (position != begin())
            std::copy_backward(begin(), position, next);
        pop_front();
    } else {
        if (next != end())
            std::copy(next, end(), position);
        pop_back();
    }
    return begin() + index;
}

template <class T, class Alloc> void deque<T, Alloc>::_M_fill_insert(iterator position, size_t count, const T &value)
{
    if (position._M_cur == this->_M_impl._M_start._M_cur) {
        iterator start = _M_reserve_elements_at_front(count);
        std::__uninitialized_fill_a(start, this->_M_impl._M_start, value, this->_M_get_Tp_allocator());
        this->_M_impl._M_start = start;
    } else if (position._M_cur == this->_M_impl._M_finish._M_cur) {
        iterator finish = _M_reserve_elements_at_back(count);
        std::__uninitialized_fill_a(this->_M_impl._M_finish, finish, value, this->_M_get_Tp_allocator());
        this->_M_impl._M_finish = finish;
    } else {
        _M_insert_aux(position, count, value);
    }
}

// The insertion in the middle. Neither function reaches it, but it is the second user of the two reserve functions and
// so keeps GCC from expanding them.
template <class T, class Alloc>
void deque<T, Alloc>::_M_insert_aux(iterator position, size_t count, const T &value)
{
    const difference_type before = position - this->_M_impl._M_start;
    const size_t length = this->size();
    T copied = value;
    if (before < difference_type(length / 2)) {
        iterator newStart = _M_reserve_elements_at_front(count);
        iterator oldStart = this->_M_impl._M_start;
        position = this->_M_impl._M_start + before;
        if (before >= difference_type(count)) {
            iterator moved = this->_M_impl._M_start + difference_type(count);
            std::__uninitialized_move_a(this->_M_impl._M_start, moved, newStart, this->_M_get_Tp_allocator());
            this->_M_impl._M_start = newStart;
            std::copy(moved, position, oldStart);
            std::fill(position - difference_type(count), position, copied);
        } else {
            std::__uninitialized_move_fill(this->_M_impl._M_start, position, newStart, this->_M_impl._M_start, copied,
                                           this->_M_get_Tp_allocator());
            this->_M_impl._M_start = newStart;
            std::fill(oldStart, position, copied);
        }
    } else {
        iterator newFinish = _M_reserve_elements_at_back(count);
        iterator oldFinish = this->_M_impl._M_finish;
        const difference_type after = difference_type(length) - before;
        position = this->_M_impl._M_finish - after;
        if (after > difference_type(count)) {
            iterator moved = this->_M_impl._M_finish - difference_type(count);
            std::__uninitialized_move_a(moved, this->_M_impl._M_finish, this->_M_impl._M_finish,
                                        this->_M_get_Tp_allocator());
            this->_M_impl._M_finish = newFinish;
            std::copy_backward(position, moved, oldFinish);
            std::fill(position, position + difference_type(count), copied);
        } else {
            std::__uninitialized_fill_move(this->_M_impl._M_finish, position + difference_type(count), copied, position,
                                           this->_M_impl._M_finish, this->_M_get_Tp_allocator());
            this->_M_impl._M_finish = newFinish;
            std::fill(position, oldFinish, copied);
        }
    }
}

template <class T, class Alloc> void deque<T, Alloc>::_M_push_front_aux(const T &value)
{
    _M_reserve_map_at_front();
    *(this->_M_impl._M_start._M_node - 1) = this->_M_allocate_node();
    this->_M_impl._M_start._M_set_node(this->_M_impl._M_start._M_node - 1);
    this->_M_impl._M_start._M_cur = this->_M_impl._M_start._M_last - 1;
    this->_M_impl.construct(this->_M_impl._M_start._M_cur, value);
}

template <class T, class Alloc> void deque<T, Alloc>::_M_pop_front_aux()
{
    this->_M_impl.destroy(this->_M_impl._M_start._M_cur);
    this->_M_deallocate_node(this->_M_impl._M_start._M_first);
    this->_M_impl._M_start._M_set_node(this->_M_impl._M_start._M_node + 1);
    this->_M_impl._M_start._M_cur = this->_M_impl._M_start._M_first;
}

template <class T, class Alloc> void deque<T, Alloc>::_M_pop_back_aux()
{
    this->_M_deallocate_node(this->_M_impl._M_finish._M_first);
    this->_M_impl._M_finish._M_set_node(this->_M_impl._M_finish._M_node - 1);
    this->_M_impl._M_finish._M_cur = this->_M_impl._M_finish._M_last - 1;
    this->_M_impl.destroy(this->_M_impl._M_finish._M_cur);
}

template <class T, class Alloc> void deque<T, Alloc>::_M_new_elements_at_front(size_t count)
{
    if (size_t(-1) / sizeof(T) - size() < count)
        __throw_length_error("deque::_M_new_elements_at_front");
    const size_t nodes = (count + elementsPerNode(sizeof(T)) - 1) / elementsPerNode(sizeof(T));
    _M_reserve_map_at_front(nodes);
    size_t i;
    for (i = 1; i <= nodes; ++i)
        *(this->_M_impl._M_start._M_node - i) = this->_M_allocate_new_node();
}

template <class T, class Alloc> void deque<T, Alloc>::_M_new_elements_at_back(size_t count)
{
    if (size_t(-1) / sizeof(T) - size() < count)
        __throw_length_error("deque::_M_new_elements_at_back");
    const size_t nodes = (count + elementsPerNode(sizeof(T)) - 1) / elementsPerNode(sizeof(T));
    _M_reserve_map_at_back(nodes);
    size_t i;
    for (i = 1; i <= nodes; ++i)
        *(this->_M_impl._M_finish._M_node + i) = this->_M_allocate_new_node();
}

// The destructor does nothing, so no code remains, but the loops weigh in GCC's block frequencies. The size of a node
// is taken from the first one, because a constant would change these frequencies.
template <class T, class Alloc> void deque<T, Alloc>::_M_destroy_data_aux(iterator first, iterator last)
{
    for (T **node = first._M_node + 1; node < last._M_node; ++node)
        std::_Destroy(*node, *node + (first._M_last - first._M_first), this->_M_get_Tp_allocator());
    if (first._M_node != last._M_node) {
        std::_Destroy(first._M_cur, first._M_last, this->_M_get_Tp_allocator());
        std::_Destroy(last._M_first, last._M_cur, this->_M_get_Tp_allocator());
    } else {
        std::_Destroy(first._M_cur, last._M_cur, this->_M_get_Tp_allocator());
    }
}

template <class T, class Alloc> void deque<T, Alloc>::_M_reallocate_map(size_t nodesToAdd, bool atFront)
{
    const size_t oldNodes = this->_M_impl._M_finish._M_node - this->_M_impl._M_start._M_node + 1;
    const size_t newNodes = oldNodes + nodesToAdd;
    T **start;
    if (this->_M_impl._M_map_size > 2 * newNodes) {
        start = this->_M_impl._M_map + (this->_M_impl._M_map_size - newNodes) / 2 + (atFront ? nodesToAdd : 0);
        if (start < this->_M_impl._M_start._M_node)
            std::copy(this->_M_impl._M_start._M_node, this->_M_impl._M_finish._M_node + 1, start);
        else
            std::copy_backward(this->_M_impl._M_start._M_node, this->_M_impl._M_finish._M_node + 1, start + oldNodes);
    } else {
        const size_t size = this->_M_impl._M_map_size + std::max(this->_M_impl._M_map_size, nodesToAdd) + 2;
        T **const map = this->_M_allocate_map(size);
        start = map + (size - newNodes) / 2 + (atFront ? nodesToAdd : 0);
        std::copy(this->_M_impl._M_start._M_node, this->_M_impl._M_finish._M_node + 1, start);
        this->_M_deallocate_map(this->_M_impl._M_map, this->_M_impl._M_map_size);
        this->_M_impl._M_map = map;
        this->_M_impl._M_map_size = size;
    }
    this->_M_impl._M_start.enterNode(start);
    this->_M_impl._M_finish.enterNode(start + oldNodes - 1);
}

template <class From, class To> To copy(From first, From last, To result)
{
    for (int count = last - first; count > 0; --count) {
        *result = *first;
        ++first;
        ++result;
    }
    return result;
}

template <class From, class To> To copy_backward(From first, From last, To result)
{
    for (int count = last - first; count > 0; --count)
        *--result = *--last;
    return result;
}

template <class From, class To, class Alloc>
To __uninitialized_move_a(From first, From last, To result, Alloc &allocator)
{
    To place = result;
    for (; first != last; ++first, ++place)
        allocator.construct(&*place, *first);
    return place;
}

}

// Both stay out of line in retail.
namespace boost {
template <> intrusive_ptr<glitch::scene::ISceneNode>::intrusive_ptr(glitch::scene::ISceneNode *pointer);
template <> intrusive_ptr<glitch::scene::ISceneNode>::~intrusive_ptr();
}

namespace glf {
class Mutex {
public:
    void Lock();
    void Unlock();
};

class Console {
public:
    static void Println(const char *format, ...);
};
}

// The thread that creates the object of gCurrentDelayedSpawn.
class DelayedSpawnTask {
public:
    DelayedSpawnTask();
    virtual ~DelayedSpawnTask();
    virtual void start();

    unsigned char unknown_04[49];
    bool isFinished;
};

template <class T> class ScopedPointer {
public:
    void reset(T *other)
    {
        if (pointer != other) {
            delete pointer;
            pointer = other;
        }
    }
    T *get() const { return pointer; }

    T *pointer;
};

extern std::deque<DelayedSpawn, GameAllocator<DelayedSpawn> > gDelayedSpawns;
extern glf::Mutex gDelayedSpawnMutex;
extern ScopedPointer<DelayedSpawnTask> gDelayedSpawnTask;
extern DelayedSpawn gCurrentDelayedSpawn;
extern LevelObject *gDelayedSpawnResult;

class World {
public:
    glitch::scene::ISceneNode *GetObjectRoot();

    static World sWorld;
};

struct PhonePerf {
    unsigned char unknown_00[156];
    int maxStreamedTypes;
};

extern PhonePerf *gPhonePerf;

class GS3DStuff {
public:
    static bool IsAllStreamingDone();
};

class GameState {
public:
    virtual ~GameState();
    virtual const glf::Rtti *GetRtti() const;
};

class GSInGameMenu : public GameState {
public:
    static const glf::Rtti sRtti;

    unsigned char unknown_04[124];
    bool areSpawnsReady;
};

class StateMachine {
public:
    static StateMachine *getInstance();
    GameState *getCurrentState() const { return states.size() ? states.back() : 0; }

    struct States {
        size_t size() const { return finish - start; }
        GameState *back() const { return finish[-1]; }

        GameState **start;
        GameState **finish;
    };

    unsigned char unknown_00[16];
    States states;
};

template <class T, class U> inline T *castTo(U *object)
{
    if (object) {
        const glf::Rtti *type = object->GetRtti();
        while (type) {
            if (type == &T::sRtti)
                return static_cast<T *>(object);
            type = type->parent;
        }
    }
    return 0;
}

// As in the library, where empty() compares two iterators.
template <class Vector> inline bool isEmpty(Vector &vector) { return vector.begin() == vector.end(); }

inline bool isLoaded(const MetatypeInfo &info)
{
    std::vector<Metatype::Enum, GameAllocator<Metatype::Enum> > &variants =
        const_cast<MetatypeInfo &>(info).variants;
    return !isEmpty(variants) && variants[0] >= 0;
}

namespace Structs {
struct Vehicle;
}

class Box2DUserInfo;

// The names and the parameters of the virtual functions are those of the retail virtual table; their return types are
// inferred.
class Vehicle : public LevelObject {
public:
    virtual void UpdateCarSounds();
    virtual void menuCleanup();
    virtual void crush(Vehicle *);
    virtual void Load(const Structs::Vehicle &);
    virtual void loadExtraNodeElements();
    virtual void startDriving();
    virtual void stopDriving();
    virtual void playDriveSfx(unsigned int);
    virtual void spinWheels(float);
    virtual void turn(bool, float);
    virtual void motionPitch(float);
    virtual void step();
    virtual void stepPhysic();
    virtual void CreateBody();
    virtual void CreateWheels(Box2DUserInfo *);
    virtual void DestroyWheels();
    virtual void ResetBodyPosition();
    virtual float GetTireGrip() const;
    virtual void setTransparent(bool, float);
    virtual bool hasWheels() const;
    virtual bool shouldOverrideCharacterTurn() const;
    virtual bool shouldOverrideCharacterLean() const;
    virtual float getTurnIntensity() const;
    virtual float turningRight() const;
    virtual float GetBraking();
    virtual void _processAccel(int);
    virtual void _processBrake(int);
    virtual void _processReverse(int);
    virtual void _applyStopCondition();
    virtual void _handleDestruction(int);
    virtual void _setFire(int);
    virtual void _cleanupSounds(bool);
    virtual void loadExplosion();
    virtual void loadExplosion(char const *);
    virtual bool isStopped() const;
    virtual void explode(bool, bool);
    virtual void postExplosion();
    virtual void UpdatePhysic(float);
    virtual void UpdateCarTireTrails(int, int);
    virtual void PostLoad(bool isStreamed);
};

typedef __gnu_cxx::__normal_iterator<LevelObject **, std::vector<LevelObject *, GameAllocator<LevelObject *> > >
    ObjectIterator;

template <class Iterator> inline int distanceOf(const Iterator &last, const Iterator &first)
{
    return last.base() - first.base();
}

// std::find as the library unrolls it, four elements at a time.
template <class Iterator, class T>
Iterator findUnrolled(Iterator first, Iterator last, const T &value, std::random_access_iterator_tag)
{
    int trips = distanceOf(last, first) >> 2;
    for (; trips > 0; --trips) {
        if (*first == value)
            return first;
        ++first;
        if (*first == value)
            return first;
        ++first;
        if (*first == value)
            return first;
        ++first;
        if (*first == value)
            return first;
        ++first;
    }
    switch (distanceOf(last, first)) {
    case 3:
        if (*first == value)
            return first;
        ++first;
    case 2:
        if (*first == value)
            return first;
        ++first;
    case 1:
        if (*first == value)
            return first;
        ++first;
    case 0:
    default:
        return last;
    }
}

template <class Iterator, class T> inline Iterator findObject(Iterator first, Iterator last, const T &value)
{
    return findUnrolled(first, last, value, std::random_access_iterator_tag());
}

// Other functions of the original unit use this too, so it is not expanded before the search itself. This only tells
// GCC that a copy exists elsewhere, and emits nothing.
extern template int distanceOf(const ObjectIterator &, const ObjectIterator &);

class SpawnMetatype : public MetatypeSpawns {
public:
    void Grab(SpawnZone *zone);
};

void SpawnMetatype::Grab(SpawnZone *zone)
{
    if (GameObjectManager::sGom.getMetatype(metatype).isVehicle) {
        if (unknown_2c++ == 0) {
            const int count = std::max(1, unknown_04);
            for (int i = 0; i < count; ++i) {
                gDelayedSpawns.resize(gDelayedSpawns.size() + 1);
                DelayedSpawn &spawn = gDelayedSpawns.back();
                spawn.zone = zone;
                spawn.type = metatype;
                spawn.isPreloading = true;
            }
        }
    }
}

void SpawnMgr::CheckDelayed()
{
    gDelayedSpawnMutex.Lock();
    if (gDelayedSpawnTask.get()) {
        if (gDelayedSpawnTask.get()->isFinished) {
            if (gDelayedSpawns.size()) {
                LevelObject *object = gDelayedSpawnResult;
                World::sWorld.GetObjectRoot()->addChild(SpawnPoint::view(object)->sceneNode.get());
                if (SpawnPoint::view(object)->metatypeInfo->isVehicle)
                    static_cast<Vehicle *>(object)->PostLoad(true);
                const int type = gCurrentDelayedSpawn.type;
                if (gSpawnMgr.spawns[type].type == 10)
                    glf::Console::Println("");
                gDelayedSpawnResult = 0;
                if (!gSpawnMgr.spawns[type].unknown_2c) {
                    gToDelete.push_back(object);
                } else {
                    gSpawnMgr.spawns[type].pool.push_back(object);
                    ++gSpawnMgr.spawns[type].vehicleCount;
                }
                gDelayedSpawns.pop_front();
                gDelayedSpawnTask.reset(0);
            }
        }
    }

    if (!gDelayedSpawns.empty()) {
        if (!gDelayedSpawnTask.get() && (unknown_e121 || GS3DStuff::IsAllStreamingDone())) {
            std::deque<DelayedSpawn, GameAllocator<DelayedSpawn> >::iterator spawn;
            for (spawn = gDelayedSpawns.begin(); spawn != gDelayedSpawns.end(); ++spawn) {
                if (isLoaded(GameObjectManager::sGom.getMetatype((*spawn).type))) {
                    const DelayedSpawn moved = *spawn;
                    gDelayedSpawns.erase(spawn);
                    gDelayedSpawns.push_front(moved);
                    break;
                }
            }
            DelayedSpawn &next = gDelayedSpawns.front();
            const MetatypeInfo &info = GameObjectManager::sGom.getMetatype(next.type);
            if (!info.isVehicle || isLoaded(info)) {
                gCurrentDelayedSpawn = next;
                gDelayedSpawnTask.reset(new ("e:\\HRP\\GangstarRio\\project_vs2008/../sources_spec/Game/Gangstar/SpawnPoint.cpp", 742, 1)
                                            DelayedSpawnTask);
                gDelayedSpawnTask.get()->start();
            } else {
                int streamedTypes = 0;
                for (int i = 0; i < GameObjectManager::sGom.getMetatypeCount(); ++i) {
                    if (GameObjectManager::sGom.getMetatype(spawns[i].metatype).isVehicle && spawns[i].vehicleCount > 0)
                        ++streamedTypes;
                }
                if (streamedTypes > gPhonePerf->maxStreamedTypes) {
                    gDelayedSpawns.pop_front();
                } else {
                    gCurrentDelayedSpawn = next;
                    gDelayedSpawnTask.reset(new ("e:\\HRP\\GangstarRio\\project_vs2008/../sources_spec/Game/Gangstar/SpawnPoint.cpp", 735, 1)
                                                DelayedSpawnTask);
                    gDelayedSpawnTask.get()->start();
                }
            }
        }
    }

    if (unknown_e121 && !gDelayedSpawns.size() && !gDelayedSpawnTask.get()) {
        unknown_e121 = false;
        LevelObject *object = GameObjectManager::sGom.GetFirst(0);
        while (object) {
            LevelObject *const next = SpawnPoint::getNext(object);
            const MetatypeInfo *const info = SpawnPoint::view(object)->metatypeInfo;
            if (info->isVehicle || (info->typeFlags & 2)
                || (!(info->typeFlags & 0x200000) && SpawnPoint::view(object)->metatype != 247)) {
                const std::vector<LevelObject *, GameAllocator<LevelObject *> >::iterator position =
                    findObject(gToDelete.begin(), gToDelete.end(), object);
                if (position == gToDelete.end())
                    GameObjectManager::sGom.despawn(object);
            }
            object = next;
        }
        castTo<GSInGameMenu>(StateMachine::getInstance()->getCurrentState())->areSpawnsReady = true;
    }
    gDelayedSpawnMutex.Unlock();
}
