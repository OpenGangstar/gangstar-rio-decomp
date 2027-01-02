// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fstack-protector --param inline-unit-growth=0 --param large-unit-insns=506
// Gives the menu the texts of one skill: a name and its bonus in percent for each entry.
// Both unit limits are fitted and stand in for the size of the original file. 500 to 530 for the second one give the same code.
// The small functions isArray(), isAllocated(), isValid() and isEmpty() return their result from two places. GCC leaves a name behind
// for each such result, and these names decide the order of the operands at +0x12c. The names of the functions are inferred.
#include <stddef.h>

extern "C" {
int sprintf(char *text, const char *format, ...);
size_t strlen(const char *text);
void *memcpy(void *destination, const void *source, size_t size);
}

void *CustomAlloc(size_t size);
void CustomFree(void *memory, int hint);
inline void *operator new(size_t, void *place) throw() { return place; }

// Unnamed in the retail symbol table: an atomic operation of the C++ library that
// returns the old value.
int exchangeAndAdd(volatile int *value, int amount);
void atomicAdd(volatile int *value, int amount);
// Also unnamed: report a string that would be too long and a null text.
void throwLengthError(const char *message) __attribute__((noreturn));
void throwLogicError(const char *message) __attribute__((noreturn));
void throwBadAlloc() __attribute__((noreturn));

template <class T> class GameAllocator {
public:
    size_t max_size() const { return static_cast<size_t>(-1) / 2 / sizeof(T); }
    T *allocate(size_t count)
    {
        // The library has this test. Half of its limit is fitted: _S_create() has already limited the size, so GCC removes the test,
        // but only after it has estimated the frequencies. These then give the order of the cold blocks.
        if (count > max_size())
            throwBadAlloc();
        return static_cast<T *>(CustomAlloc(count * sizeof(T)));
    }
    void deallocate(T *memory, size_t) { CustomFree(memory, 0); }
};

template <class T>
inline bool operator==(const GameAllocator<T> &, const GameAllocator<T> &)
{
    return true;
}

namespace __gnu_cxx {

template <class Iterator, class Container> class __normal_iterator {
public:
    explicit __normal_iterator(const Iterator &pointer) : current(pointer) {}
    __typeof__(**(Iterator *)0) &operator*() const { return *current; }
    __normal_iterator &operator++()
    {
        ++current;
        return *this;
    }
    __normal_iterator operator++(int) { return __normal_iterator(current++); }
    const Iterator &base() const { return current; }

private:
    Iterator current;
};

template <class Iterator, class Container>
inline bool operator!=(const __normal_iterator<Iterator, Container> &left,
                       const __normal_iterator<Iterator, Container> &right)
{
    return left.base() != right.base();
}

}

// The parts of the libstdc++ string and vector that are used here.
namespace std {

template <class T>
inline bool isNullPointer(T *pointer)
{
    return pointer == 0;
}

template <class C> struct char_traits {
    static void assign(C &to, const C &from) { to = from; }
    static size_t length(const C *text) { return __builtin_strlen(text); }
    static C *copy(C *to, const C *from, size_t count)
    {
        return static_cast<C *>(__builtin_memcpy(to, from, count));
    }
};

struct input_iterator_tag {};
struct forward_iterator_tag : input_iterator_tag {};
struct random_access_iterator_tag : forward_iterator_tag {};
struct false_type {};

template <class Iterator>
inline ptrdiff_t distanceOf(Iterator first, Iterator last, random_access_iterator_tag)
{
    return last - first;
}

template <class Iterator>
inline ptrdiff_t distance(Iterator first, Iterator last)
{
    return distanceOf(first, last, random_access_iterator_tag());
}

// The functions and the calls between them follow libstdc++ 4.4.3: fewer layers number the temporaries in another way
// and change the order of the instructions before the loop.
template <class C, class Traits, class Allocator> class basic_string {
    struct _Rep_base {
        size_t length;
        size_t capacity;
        int references;
    };

    struct _Rep : _Rep_base {
        static const size_t MAX_SIZE = ((static_cast<size_t>(-1) - sizeof(_Rep_base)) / sizeof(C) - 1) / 4;
        static size_t _S_empty_rep_storage[];

        static _Rep &_S_empty_rep()
        {
            void *storage = reinterpret_cast<void *>(&_S_empty_rep_storage);
            return *reinterpret_cast<_Rep *>(storage);
        }
        void setSharable() { this->references = 0; }
        void setLengthAndSharable(size_t count)
        {
            this->setSharable();
            this->length = count;
            Traits::assign(this->characters()[count], C());
        }
        C *characters() throw() { return reinterpret_cast<C *>(this + 1); }

        static _Rep *_S_create(size_t capacity, size_t oldCapacity, const Allocator &allocator)
        {
            if (capacity > MAX_SIZE)
                throwLengthError("basic_string::_S_create");
            const size_t pageSize = 4096;
            const size_t mallocHeader = 4 * sizeof(void *);
            if (capacity > oldCapacity && capacity < 2 * oldCapacity)
                capacity = 2 * oldCapacity;
            size_t size = (capacity + 1) * sizeof(C) + sizeof(_Rep);
            const size_t adjusted = size + mallocHeader;
            if (adjusted > pageSize && capacity > oldCapacity) {
                const size_t extra = pageSize - adjusted % pageSize;
                capacity += extra / sizeof(C);
                if (capacity > MAX_SIZE)
                    capacity = MAX_SIZE;
                size = (capacity + 1) * sizeof(C) + sizeof(_Rep);
            }
            void *place = GameAllocator<char>(allocator).allocate(size);
            _Rep *rep = new (place) _Rep;
            rep->capacity = capacity;
            rep->setSharable();
            return rep;
        }
        bool _M_is_leaked() const { return this->references < 0; }
        C *_M_refcopy() throw()
        {
            if (__builtin_expect(this != &_S_empty_rep(), false))
                atomicAdd(&this->references, 1);
            return characters();
        }
        C *_M_clone(const Allocator &allocator, size_t extra = 0);
        C *_M_grab(const Allocator &own, const Allocator &other)
        {
            return (!_M_is_leaked() && own == other) ? _M_refcopy() : _M_clone(own);
        }
        void _M_dispose(const Allocator &allocator)
        {
            if (__builtin_expect(this != &_S_empty_rep(), false))
                if (exchangeAndAdd(&this->references, -1) <= 0)
                    _M_destroy(allocator);
        }
        void _M_destroy(const Allocator &allocator) throw()
        {
            const size_t size = sizeof(_Rep_base) + (this->capacity + 1) * sizeof(C);
            GameAllocator<char>(allocator).deallocate(reinterpret_cast<char *>(this), size);
        }
    };

    // The library derives the pointer to the text from the allocator.
    struct _Alloc_hider : Allocator {
        _Alloc_hider(C *data, const Allocator &allocator) : Allocator(allocator), data(data) {}
        void *data;
    };

public:
    static const size_t npos = static_cast<size_t>(-1);

    basic_string(const C *text, const Allocator &allocator = Allocator())
        : plus(_S_construct(text, text ? text + Traits::length(text) : text + npos, allocator), allocator)
    {
    }
    basic_string(const basic_string &other)
        : plus(other._M_rep()->_M_grab(Allocator(other.get_allocator()), other.get_allocator()), other.get_allocator())
    {
    }
    ~basic_string() { _M_rep()->_M_dispose(this->get_allocator()); }
    const C *c_str() const { return _M_data(); }
    Allocator get_allocator() const { return plus; }

private:
    C *_M_data() const { return static_cast<C *>(plus.data); }
    _Rep *_M_rep() const { return &reinterpret_cast<_Rep *>(_M_data())[-1]; }
    static _Rep &_S_empty_rep() { return _Rep::_S_empty_rep(); }

    // The inferred order of the two cases: with "count == 1" first GCC puts the single character in line, where retail has memcpy().
    static void _M_copy(C *to, const C *from, size_t count)
    {
        if (count != 1)
            Traits::copy(to, from, count);
        else
            Traits::assign(*to, *from);
    }
    static void _S_copy_chars(C *to, const C *first, const C *last) { _M_copy(to, first, last - first); }

    template <class Iterator>
    static C *_S_construct(Iterator first, Iterator last, const Allocator &allocator)
    {
        return _S_construct_aux(first, last, allocator, false_type());
    }
    template <class Iterator>
    static C *_S_construct_aux(Iterator first, Iterator last, const Allocator &allocator, false_type)
    {
        return _S_construct(first, last, allocator, random_access_iterator_tag());
    }
    template <class Iterator>
    static bool isEmpty(Iterator first, Iterator last, const Allocator &allocator)
    {
        if (first == last && allocator == Allocator())
            return true;
        return false;
    }
    // "used" is a stand-in for the other callers in the retail unit: with it GCC expands this function late.
    template <class Iterator>
    __attribute__((used)) static void checkRange(Iterator first, Iterator last)
    {
        if (isNullPointer(first) && first != last)
            throwLogicError("basic_string::_S_construct NULL not valid");
    }
    template <class Iterator>
    static C *_S_construct(Iterator first, Iterator last, const Allocator &allocator, forward_iterator_tag)
    {
        if (isEmpty(first, last, allocator))
            return _S_empty_rep().characters();
        // Fitted: this test repeats the one above. GCC removes it, but it lowers the estimate for the creation.
        if (first != last) {
            checkRange(first, last);
            const size_t length = static_cast<size_t>(distance(first, last));
            _Rep *rep = _Rep::_S_create(length, size_t(0), allocator);
            _S_copy_chars(rep->characters(), first, last);
            rep->setLengthAndSharable(length);
            return rep->characters();
        }
        return _S_empty_rep().characters();
    }

    _Alloc_hider plus;
};

template <class T, class Allocator> struct _Vector_base {
    _Vector_base() : start(0), finish(0), end_of_storage(0) {}
    bool isAllocated() const
    {
        if (start)
            return true;
        return false;
    }
    ~_Vector_base()
    {
        if (isAllocated())
            Allocator().deallocate(start, 0);
    }

    T *start;
    T *finish;
    T *end_of_storage;
};

template <class T, class Allocator> class vector : private _Vector_base<T, Allocator> {
    typedef _Vector_base<T, Allocator> Base;
    using Base::start;
    using Base::finish;
    using Base::end_of_storage;

public:
    typedef __gnu_cxx::__normal_iterator<T *, vector> iterator;

    ~vector() { destroy(start, finish); }
    iterator begin() { return iterator(start); }
    iterator end() { return iterator(finish); }
    void push_back(const T &value)
    {
        if (finish != end_of_storage) {
            ::new (static_cast<void *>(finish)) T(value);
            ++finish;
        } else {
            _M_insert_aux(end(), value);
        }
    }

private:
    static void destroy(T *item, T *last)
    {
        for (; item != last; ++item)
            item->~T();
    }
    void _M_insert_aux(iterator position, const T &value);
};

}

typedef std::basic_string<char, std::char_traits<char>, GameAllocator<char> > GameString;
// Stand-ins for the other callers in the retail unit: GCC keeps a copy of each of these functions and expands it late.
template GameString::basic_string(const char *, const GameAllocator<char> &);
template void GameString::_Rep::_M_dispose(const GameAllocator<char> &);
template char *GameString::_Rep::_M_grab(const GameAllocator<char> &, const GameAllocator<char> &);

namespace gameswf {

class ASArray;

class ASValue {
public:
    ASValue(const char *text) : type(0), flags(0) { setString(text); }
    ~ASValue() { dropRefs(); }
    void setString(const char *text);
    void dropRefs();
    double toNumber() const;
    bool isArray() const
    {
        if (type == 5)
            return true;
        return false;
    }
    ASArray *toArray() const { return isArray() ? array : 0; }

private:
    signed char type;
    unsigned char flags;
    ASArray *array;
    unsigned char unknown_08[4];
};

class ASArray {
public:
    void push(const ASValue &value);
};

struct Environment {
    ASValue *values;
};

struct FunctionCall {
    const ASValue &arg(int index) const { return environment->values[firstArgument - index]; }

    ASValue *result;
    unsigned char unknown_04[8];
    Environment *environment;
    int argumentCount;
    int firstArgument;
};

}

void EraseArray(gameswf::ASArray *array);

struct SkillBonuses {
    int unknown_00;
    int level;
    std::vector<int, GameAllocator<int> > bonuses; // The bonus of one level, in percent.
};

class Skill : public SkillBonuses, public std::vector<int, GameAllocator<int> > {
};

class Skills {
public:
    Skill *GetSkill(const GameString &name) const;

private:
    int unknown_00; // The full size is unknown.
};

class PlayerBase {
public:
    unsigned char unknown_000[1660];
    int level; // Uncertain; tracking events report it plus one.
    unsigned char unknown_680[1168];
};

class Player : public PlayerBase, public Skills {
public:
    static Player *s_player;
};

class StringManager {
public:
    const char *getString(int id) const;
};

class Application {
public:
    static Application *s_application;

    unsigned char unknown_00000[0x17ae8];
    StringManager *strings;
};

namespace glot {
class TrackingManager {
public:
    static TrackingManager *GetInstance();
};
}

// File-local in retail.
void TrackEvent(glot::TrackingManager *manager, int event, int level);

typedef std::vector<GameString, GameAllocator<GameString> > StringList;
typedef std::vector<int, GameAllocator<int> > NumberList;
// A stand-in: retail calls the shared copy of _M_insert_aux().
extern template class std::vector<GameString, GameAllocator<GameString> >;

inline bool isValid(const Skill *skill)
{
    if (skill)
        return true;
    return false;
}

void NativeGetSkillBonus(const gameswf::FunctionCall &call)
{
    const int index = static_cast<int>(call.arg(0).toNumber());
    gameswf::ASArray *result = call.arg(1).toArray();
    TrackEvent(glot::TrackingManager::GetInstance(), 9162, Player::s_player->level + 1);
    Skill *skill;
    switch (index) {
    case 0:
        skill = static_cast<const Skills *>(Player::s_player)->GetSkill("health");
        break;
    case 1:
        skill = static_cast<const Skills *>(Player::s_player)->GetSkill("strength");
        break;
    case 2:
        skill = static_cast<const Skills *>(Player::s_player)->GetSkill("driving");
        break;
    case 3:
        skill = static_cast<const Skills *>(Player::s_player)->GetSkill("shooting");
        break;
    default:
        skill = 0;
        break;
    }
    if (isValid(skill)) {
        StringList lines;
        StringManager *strings = Application::s_application->strings;
        NumberList::iterator bonus = skill->bonuses.begin();
        NumberList *const names = skill;
        NumberList::iterator name = names->begin();
        while (name != names->end()) {
            char text[128];
            sprintf(text, "%s: %i%%", strings->getString(*name++), *bonus * skill->level);
            ++bonus;
            lines.push_back(text);
        }
        EraseArray(result);
        for (StringList::iterator line = lines.begin(); line != lines.end(); ++line)
            result->push((*line).c_str());
    }
}
