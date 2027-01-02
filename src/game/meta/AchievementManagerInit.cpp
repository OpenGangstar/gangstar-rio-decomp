// FLAGS: -O3 -fno-strict-aliasing -fsigned-char --param large-unit-insns=255 --param inline-unit-growth=0
// AchievementManager::init at 0x45df70.
// The two --param values stand for the size of the original source file: GCC calls push_back() in the first loop and
// expands it in the second. The containers below are the members of libstdc++ 4.4.3 that push_back() uses, with the
// same levels of helpers, because these decide the order in which GCC expands them.

typedef __SIZE_TYPE__ size_t;
typedef __PTRDIFF_TYPE__ ptrdiff_t;

void *CustomAlloc(size_t size);
void CustomFree(void *memory, int hint);

inline void *operator new(size_t, void *place) throw() { return place; }

template <class T> class GameAllocator {
public:
    GameAllocator() {}
    GameAllocator(const GameAllocator &) {}
    ~GameAllocator() {}
    T *allocate(size_t count, const void * = 0) { return static_cast<T *>(CustomAlloc(count * sizeof(T))); }
    void deallocate(T *memory, size_t) { CustomFree(memory, 0); }
    void construct(T *place, const T &value) { ::new (static_cast<void *>(place)) T(value); }
    void destroy(T *object) { object->~T(); }
};

namespace __gnu_cxx {
template <class Pointer, class Container> class __normal_iterator {
public:
    typedef ptrdiff_t difference_type;

    explicit __normal_iterator(const Pointer &pointer) : current(pointer) {}
    __typeof__(*Pointer()) &operator*() const { return *current; }
    const Pointer &base() const { return current; }

protected:
    Pointer current;
};

template <class Pointer, class Container>
inline typename __normal_iterator<Pointer, Container>::difference_type
operator-(const __normal_iterator<Pointer, Container> &left, const __normal_iterator<Pointer, Container> &right)
{
    return left.base() - right.base();
}
}

namespace std {
template <class Iterator> struct __niter_base {
    static Iterator __b(Iterator iterator) { return iterator; }
};
template <class Iterator> struct __miter_base {
    static Iterator __b(Iterator iterator) { return iterator; }
};

// The form for types that can be copied as memory.
struct __copy_move_backward {
    template <class T> static T *__copy_move_b(const T *first, const T *last, T *result)
    {
        const ptrdiff_t count = last - first;
        __builtin_memmove(result - count, first, sizeof(T) * count);
        return result - count;
    }
};

template <class From, class To> inline To __copy_move_backward_a(From first, From last, To result)
{
    return __copy_move_backward::__copy_move_b(first, last, result);
}

template <class From, class To> inline To __copy_move_backward_a2(From first, From last, To result)
{
    return To(std::__copy_move_backward_a(__niter_base<From>::__b(first), __niter_base<From>::__b(last),
                                          __niter_base<To>::__b(result)));
}

template <class From, class To> inline To copy_backward(From first, From last, To result)
{
    return std::__copy_move_backward_a2(__miter_base<From>::__b(first), __miter_base<From>::__b(last), result);
}

template <class From, class To, class Allocator>
To __uninitialized_copy_a(From first, From last, To result, Allocator &allocator)
{
    To current = result;
    for (; first != last; ++first, ++current)
        allocator.construct(&*current, *first);
    return current;
}

template <class From, class To, class Allocator>
inline To __uninitialized_move_a(From first, From last, To result, Allocator &allocator)
{
    return std::__uninitialized_copy_a(first, last, result, allocator);
}

template <class Iterator, class Allocator> void _Destroy(Iterator first, Iterator last, Allocator &allocator)
{
    for (; first != last; ++first)
        allocator.destroy(&*first);
}

template <class T, class Allocator> struct _Vector_base {
    struct _Vector_impl : Allocator {
        _Vector_impl() : Allocator(), _M_start(0), _M_finish(0), _M_end_of_storage(0) {}

        T *_M_start;
        T *_M_finish;
        T *_M_end_of_storage;
    };

    ~_Vector_base() { _M_deallocate(_M_impl._M_start, _M_impl._M_end_of_storage - _M_impl._M_start); }
    Allocator &_M_get_Tp_allocator() { return *static_cast<Allocator *>(&_M_impl); }
    T *_M_allocate(size_t count) { return count != 0 ? _M_impl.allocate(count) : 0; }
    void _M_deallocate(T *memory, size_t count)
    {
        if (memory)
            _M_impl.deallocate(memory, count);
    }

    _Vector_impl _M_impl;
};

template <class T, class Allocator = GameAllocator<T> > class vector : protected _Vector_base<T, Allocator> {
    typedef _Vector_base<T, Allocator> _Base;
    using _Base::_M_allocate;
    using _Base::_M_deallocate;
    using _Base::_M_impl;
    using _Base::_M_get_Tp_allocator;

public:
    typedef __gnu_cxx::__normal_iterator<T *, vector> iterator;

    iterator begin() { return iterator(this->_M_impl._M_start); }
    iterator end() { return iterator(this->_M_impl._M_finish); }
    size_t size() const { return size_t(this->_M_impl._M_finish - this->_M_impl._M_start); }
    T &operator[](size_t index) { return *(this->_M_impl._M_start + index); }
    void push_back(const T &value)
    {
        if (this->_M_impl._M_finish != this->_M_impl._M_end_of_storage) {
            this->_M_impl.construct(this->_M_impl._M_finish, value);
            ++this->_M_impl._M_finish;
        } else {
            _M_insert_aux(end(), value);
        }
    }

protected:
    size_t _M_check_len(size_t count, const char *message) const; // defined in another file
    void _M_insert_aux(iterator position, const T &value);
};

template <class T, class Allocator> void vector<T, Allocator>::_M_insert_aux(iterator position, const T &value)
{
    if (this->_M_impl._M_finish != this->_M_impl._M_end_of_storage) {
        this->_M_impl.construct(this->_M_impl._M_finish, *(this->_M_impl._M_finish - 1));
        ++this->_M_impl._M_finish;
        T copy = value;
        std::copy_backward(position.base(), this->_M_impl._M_finish - 2, this->_M_impl._M_finish - 1);
        *position = copy;
    } else {
        const size_t length = _M_check_len(size_t(1), "vector::_M_insert_aux");
        const size_t before = position - begin();
        T *newStart(this->_M_allocate(length));
        T *newFinish(newStart);
        this->_M_impl.construct(newStart + before, value);
        newFinish = 0;
        newFinish = std::__uninitialized_move_a(this->_M_impl._M_start, position.base(), newStart,
                                                _M_get_Tp_allocator());
        ++newFinish;
        newFinish = std::__uninitialized_move_a(position.base(), this->_M_impl._M_finish, newFinish,
                                                _M_get_Tp_allocator());
        std::_Destroy(this->_M_impl._M_start, this->_M_impl._M_finish, _M_get_Tp_allocator());
        _M_deallocate(this->_M_impl._M_start, this->_M_impl._M_end_of_storage - this->_M_impl._M_start);
        this->_M_impl._M_start = newStart;
        this->_M_impl._M_finish = newFinish;
        this->_M_impl._M_end_of_storage = newStart + length;
    }
}
}

// Retail has shared copies of these three members (0x40a664, 0x4060d8 and 0x3f5bfc), because other functions of the
// original file use them too. Without the instances GCC expands the members in another order.
template int *std::copy_backward<int *, int *>(int *, int *, int *);
template std::vector<int>::iterator::difference_type __gnu_cxx::operator-(const std::vector<int>::iterator &,
                                                                          const std::vector<int>::iterator &);
template void std::vector<int>::push_back(const int &);

class AchievementManager {
public:
    class Stat {
    public:
        void addRule(int rule) { rules.push_back(rule); }

        int unknown_00;
        int format;
        int unknown_08;
        int key;
        int encoded;
        int value;
        std::vector<int> rules;
    };

    struct AchievementRule {
        unsigned int operation;
        int statId;
        int threshold;
        unsigned int flags; // 2 when the rule is fulfilled
        std::vector<int> achievements;
    };

    struct Achievement {
        int unknown_00;
        int unknown_04;
        std::vector<int> rules;
        int unknown_14;
        int unknown_18;
        int unknown_1c;
        int trophy;
        unsigned int flags; // 2 when the achievement is completed
    };

    void init();

    static int s_statCount;
    static int s_ruleCount;
    static int s_achievementCount;
    static Stat *s_stats;
    static AchievementRule *s_rules;
    static Achievement *s_achievements;
};

void AchievementManager::init()
{
    for (int i = 0; i < s_ruleCount; ++i) {
        int statId = s_rules[i].statId;
        if (statId >= 0 && statId < s_statCount)
            s_stats[statId].addRule(i);
    }
    for (int i = 0; i < s_achievementCount; ++i) {
        Achievement &achievement = s_achievements[i];
        for (int j = 0; j < achievement.rules.size(); ++j)
            s_rules[achievement.rules[j]].achievements.push_back(i);
    }
}
